% Adım 16: Zuhal'in Kudüs haçı PSO adaylarını CST'de doğrula
% Asıl model değişmez, çözümler kudus_haci_dogrula.cst kopyasında yapılır.
kok    = 'C:\projs\CST_Modeling';
kaynak = fullfile(kok, 'kudus_haci_xbandi.cst');
kopya  = fullfile(kok, 'kudus_haci_dogrula.cst');
aday   = readtable(fullfile(kok, 'otomasyon', 'hac_pso_adaylari.csv'));
klasor = fullfile(kok, 'otomasyon', 'hac_pso_dogrulama');
if ~isfolder(klasor), mkdir(klasor); end
n = numel(aday.f0);
assert(n == 6, 'Listede 6 aday olmali, okunan: %d', n);
assert(isfile(kaynak), '%s bulunamadi', kaynak);

fprintf('Hedef Aday   p     L     Lc    w\n');
for i = 1:n
    fprintf('%4g %4d  %5.2f %5.2f %5.2f %5.2f\n', aday.f0(i), aday.aday(i), ...
        aday.p(i), aday.L(i), aday.Lc(i), aday.w(i));
end

cst = actxserver('CSTStudio.Application');
if isfile(kopya)
    invoke(cst, 'OpenFile', kopya);
else
    invoke(cst, 'OpenFile', kaynak);
    mws = invoke(cst, 'Active3D');
    invoke(mws, 'SaveAs', kopya, false);
end
mws = invoke(cst, 'Active3D');
yol = invoke(mws, 'GetProjectPath', 'Project');
assert(contains(yol, 'kudus_haci_dogrula'), 'Kopya acilmadi, durduruldu!');
adlar = {'h', 'eps', 'lossT', 't'};
deger = [1.6, 4.4, 0.02, 0.035];
for j = 1:numel(adlar)
    v = invoke(mws, 'RestoreDoubleParameter', adlar{j});
    assert(abs(v - deger(j)) < 1e-6, '%s = %g, beklenen %g', adlar{j}, v, deger(j));
end

S11 = nan(n, 1);  S21 = nan(n, 1);  alt = nan(n, 1);  ust = nan(n, 1);
kayip = nan(n, 1);  sonuc = repmat({'HATA'}, n, 1);
ef = [];  e11 = nan(1001, n);  e21 = nan(1001, n);
figure
for i = 1:n
    f0 = aday.f0(i);
    try
        s = run_one_hac(mws, struct('p', aday.p(i), 'L', aday.L(i), ...
            'Lc', aday.Lc(i), 'w', aday.w(i)));
        assert(numel(s.f) == 1001 && abs(s.f(1) - 2) < 0.01 && abs(s.f(end) - 18) < 0.01, ...
            'Frekans araligi 2-18 GHz degil');
        s.prm = struct('p', aday.p(i), 'L', aday.L(i), 'Lc', aday.Lc(i), 'w', aday.w(i));
        save(fullfile(klasor, sprintf('hac_pso_%02dGHz_aday%d.mat', f0, aday.aday(i))), ...
            '-struct', 's');
    catch hata
        fprintf('%g GHz aday %d | HATA: %s\n', f0, aday.aday(i), hata.message);
        continue
    end

    % Hedef frekanstaki değerler
    z11 = interp1(s.f, s.S11, f0);
    z21 = interp1(s.f, s.S21, f0);
    S11(i) = 20*log10(abs(z11));
    S21(i) = 20*log10(abs(z21));
    kayip(i) = 100*(1 - abs(z11)^2 - abs(z21)^2);

    % İki şartın birlikte sağlandığı, hedefi içeren bant (8-12 GHz içinde)
    ef = s.f;  e11(:, i) = 20*log10(abs(s.S11));  e21(:, i) = 20*log10(abs(s.S21));
    fb = linspace(8, 12, 2001).';
    uygun = interp1(ef, e11(:, i), fb) < -10 & interp1(ef, e21(:, i), fb) > -1;
    if S11(i) < -10 && S21(i) > -1
        sonuc{i} = 'GECTI';
        [~, k] = min(abs(fb - f0));
        a = k;  while a > 1 && uygun(a-1),           a = a - 1; end
        b = k;  while b < numel(fb) && uygun(b+1),   b = b + 1; end
        alt(i) = fb(a);  ust(i) = fb(b);
    else
        sonuc{i} = 'KALDI';
    end

    fprintf(['%g GHz aday %d | S11: YSA %.2f, GPR %.2f, CST %.2f | ' ...
        'S21: YSA %.2f, GPR %.2f, CST %.2f dB | bant %.2f-%.2f GHz | ' ...
        'kayip %%%.1f | %.1f dk | %s\n'], f0, aday.aday(i), ...
        aday.YSA_S11(i), aday.GPR_S11(i), S11(i), ...
        aday.YSA_S21(i), aday.GPR_S21(i), S21(i), ...
        alt(i), ust(i), kayip(i), s.sure/60, sonuc{i});

    subplot(2, 3, i); hold on; grid on
    plot(ef, e11(:, i), 'LineWidth', 1.5);
    plot(ef, e21(:, i), 'LineWidth', 1.5);
    plot(f0, aday.YSA_S11(i), 'ko', 'MarkerFaceColor', 'k');
    plot(f0, aday.YSA_S21(i), 'ks', 'MarkerFaceColor', 'k');
    plot([6 14], [-10 -10], 'k--');
    axis([6 14 -25 0]);
    xlabel('Frekans (GHz)'); ylabel('dB');
    title(sprintf('%g GHz, aday %d: %s', f0, aday.aday(i), sonuc{i}));
    if i == 1
        legend('S11 (CST)', 'S21 (CST)', 'S11 (YSA)', 'S21 (YSA)', '-10 dB', ...
            'Location', 'southeast');
    end
    drawnow
end

% Zuhal'e gidecek dosyalar
T = table(aday.f0, aday.aday, aday.p, aday.L, aday.Lc, aday.w, ...
    aday.YSA_S11, aday.GPR_S11, S11, aday.YSA_S21, aday.GPR_S21, S21, ...
    alt, ust, kayip, sonuc, 'VariableNames', {'f0', 'aday', 'p', 'L', 'Lc', 'w', ...
    'YSA_S11', 'GPR_S11', 'CST_S11', 'YSA_S21', 'GPR_S21', 'CST_S21', ...
    'CST_bant_alt', 'CST_bant_ust', 'kayip_yuzde', 'sonuc'});
writetable(T, fullfile(klasor, 'hac_pso_cst_sonuc.csv'));
if ~isempty(ef)
    basliklar = {'f_GHz'};
    for i = 1:n
        ek = sprintf('%dGHz_aday%d', aday.f0(i), aday.aday(i));
        basliklar = [basliklar, {['S11_' ek], ['S21_' ek]}]; %#ok<AGROW>
    end
    M = nan(1001, 2*n + 1);
    M(:, 1) = ef;  M(:, 2:2:end) = e11;  M(:, 3:2:end) = e21;
    writetable(array2table(M, 'VariableNames', basliklar), ...
        fullfile(klasor, 'hac_pso_cst_egriler.csv'));
    saveas(gcf, fullfile(klasor, 'hac_pso_cst.png'));
end
fprintf('Gecen: %d / %d. Dosyalar: %s\n', sum(strcmp(sonuc, 'GECTI')), n, klasor);