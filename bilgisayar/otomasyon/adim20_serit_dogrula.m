% Adım 20: Farklı bakır şerit genişlikleri için bulunan kare yarık tasarımlarını
% CST'de doğrula (run_one.m gerekir). Yarıda kalırsa kaldığı yerden devam eder.
kok    = 'C:\projs\CST_Modeling';
liste  = fullfile(kok, 'otomasyon', 'serit_adaylari.csv');
kaynak = fullfile(kok, 'kare_yarik_xbandi.cst');
hedef  = fullfile(kok, 'kare_yarik_serit.cst');      % asıl model korunur
klasor = fullfile(kok, 'otomasyon', 'serit_dogrulama');
if ~isfolder(klasor), mkdir(klasor); end
assert(isfile(liste), 'serit_adaylari.csv bulunamadi: %s', liste);
A = readtable(liste);
disp(A(:, {'sinir', 'f0', 'p', 'a', 'w', 'YSA_S11', 'YSA_S21'}))

% CST'yi aç, ayarları açıkça yaz
cst = actxserver('CSTStudio.Application');
if isfile(hedef)
    invoke(cst, 'OpenFile', hedef);
    mws = invoke(cst, 'Active3D');
else
    invoke(cst, 'OpenFile', kaynak);
    mws = invoke(cst, 'Active3D');
    invoke(mws, 'SaveAs', hedef, false);
    mws = invoke(cst, 'Active3D');
end
invoke(mws, 'DeleteResults');
adlar = {'h', 'eps', 'lossT', 't'};
deger = [1.6, 4.4, 0.02, 0.035];
for j = 1:numel(adlar)
    invoke(mws, 'StoreDoubleParameter', adlar{j}, deger(j));
end
invoke(mws, 'AddToHistory', 'frekans araligi 2-18 GHz', ...
    'Solver.FrequencyRange "2", "18"');

n = height(A);
CST_S11 = nan(n,1);  CST_S21 = nan(n,1);  bant_alt = nan(n,1);  bant_ust = nan(n,1);
sonuc = repmat({'COZULEMEDI'}, n, 1);
egriler = table();
for i = 1:n
    prm = struct('p', A.p(i), 'a', A.a(i), 'w', A.w(i));
    dosya = fullfile(klasor, sprintf('serit_%03d_%gGHz.mat', round(100*A.sinir(i)), A.f0(i)));
    hazir = isfile(dosya);
    if hazir
        s = load(dosya);                   % daha önce çözülmüş
        if max(abs([s.prm.p - prm.p, s.prm.a - prm.a, s.prm.w - prm.w])) > 1e-9
            hazir = false;                 % liste değişmiş, yeniden çöz
        end
    end
    if ~hazir
        try
            s = run_one(mws, prm);
        catch hata
            if ~contains(hata.message, 'Enerji')
                fprintf('%.1f mm, %g GHz: HATA: %s\n', A.sinir(i), A.f0(i), hata.message);
                continue
            end
            s = oku(mws);                  % 2-4 GHz aşımı olabilir, 4-18'e aşağıda bakılıyor
        end
    end
    assert(abs(min(s.f) - 2) < 0.01 && abs(max(s.f) - 18) < 0.01, ...
        'Frekans araligi 2-18 GHz degil, durduruldu');
    q = s.f >= 3.999;
    f = s.f(q);  d11 = 20*log10(abs(s.S11(q)));  d21 = 20*log10(abs(s.S21(q)));
    E = max(abs(s.S11(q)).^2 + abs(s.S21(q)).^2);
    if E > 1.01
        fprintf('%g GHz: 4-18 GHz enerji toplami %.4f, sonuc guvenilir degil\n', A.f0(i), E);
        sonuc{i} = 'ENERJI HATASI';
        continue
    end
    s.prm = prm;  s.f0 = A.f0(i);
    save(dosya, '-struct', 's');

    % Hedef frekanstaki değerler ve iki şartı sağlayan bant (8-12 GHz içinde)
    CST_S11(i) = interp1(f, d11, A.f0(i));
    CST_S21(i) = interp1(f, d21, A.f0(i));
    if CST_S11(i) < -10 && CST_S21(i) > -1, sonuc{i} = 'GECTI'; else, sonuc{i} = 'KALDI'; end
    uygun = d11 < -10 & d21 > -1 & f >= 7.999 & f <= 12.001;
    [~, k] = min(abs(f - A.f0(i)));
    if uygun(k)
        alt = k;  while alt > 1 && uygun(alt-1), alt = alt - 1; end
        ust = k;  while ust < numel(f) && uygun(ust+1), ust = ust + 1; end
        bant_alt(i) = f(alt);  bant_ust(i) = f(ust);
    end
    fprintf(['%.1f mm | %g GHz | S11: YSA %.2f, CST %.2f | S21: YSA %.2f, CST %.2f dB | ' ...
        'bant %.2f-%.2f GHz | %s\n'], A.sinir(i), A.f0(i), A.YSA_S11(i), CST_S11(i), ...
        A.YSA_S21(i), CST_S21(i), bant_alt(i), bant_ust(i), sonuc{i});

    m = numel(f);
    egriler = [egriler; table(repmat(A.sinir(i), m, 1), repmat(A.f0(i), m, 1), f, d11, d21, ...
        'VariableNames', {'sinir', 'f0', 'f_GHz', 'CST_S11_dB', 'CST_S21_dB'})]; %#ok<AGROW>
end

A.CST_S11 = CST_S11;  A.CST_S21 = CST_S21;
A.fark_S11 = CST_S11 - A.YSA_S11;  A.fark_S21 = CST_S21 - A.YSA_S21;
A.bant_alt_GHz = bant_alt;  A.bant_ust_GHz = bant_ust;
A.CST_BG = bant_ust - bant_alt;  A.sonuc = sonuc;
writetable(A, fullfile(klasor, 'serit_cst_sonuc.csv'));
if ~isempty(egriler), writetable(egriler, fullfile(klasor, 'serit_cst_egriler.csv')); end
fprintf('Gecen: %d / %d. Dosyalar: %s\n', sum(strcmp(sonuc, 'GECTI')), n, klasor);

function s = oku(mws)
    agac = invoke(mws, 'Resulttree');
    yol  = '1D Results\S-Parameters\';
    r11 = invoke(agac, 'GetResultFromTreeItem', [yol 'SZmax(1),Zmax(1)'], '3D:RunID:0');
    r21 = invoke(agac, 'GetResultFromTreeItem', [yol 'SZmin(1),Zmax(1)'], '3D:RunID:0');
    al  = @(r, ad) reshape(double(invoke(r, 'GetArray', ad)), [], 1);
    s.f   = al(r21, 'x');
    s.S11 = complex(al(r11, 'yre'), al(r11, 'yim'));
    s.S21 = complex(al(r21, 'yre'), al(r21, 'yim'));
end