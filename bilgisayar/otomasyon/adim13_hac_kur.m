% Adım 13: çizdiğin Kudüs haçını X bandına uyarla, 3 tasarımla dene
% Asıl dosyan değişmez, işlemler kudus_haci_xbandi.cst kopyasında yapılır.
hedef = 'C:\projs\CST_Modeling\kudus_haci_xbandi.cst';

if isfile(hedef)
    cst = actxserver('CSTStudio.Application');
    invoke(cst, 'OpenFile', hedef);
    mws = invoke(cst, 'Active3D');
else
    [ad, yer] = uigetfile('*.cst', 'Cizdigin Kudus haci dosyasini sec');
    assert(~isequal(ad, 0), 'Dosya secilmedi.');
    cst = actxserver('CSTStudio.Application');
    invoke(cst, 'OpenFile', fullfile(yer, ad));
    mws = invoke(cst, 'Active3D');
    % Doğru dosya mı? Haç parametreleri yoksa kopyalamadan dur
    try
        eskiL  = invoke(mws, 'RestoreDoubleParameter', 'L');
        eskiLc = invoke(mws, 'RestoreDoubleParameter', 'Lc');
    catch
        error('Bu dosyada L ve Lc parametreleri yok, hac dosyasi degil: %s', ad);
    end
    fprintf('Secilen: %s (L = %.2f, Lc = %.2f mm)\n', ad, eskiL, eskiLc);

    invoke(mws, 'SaveAs', hedef, false);           % asıl çizim korunur
    mws = invoke(cst, 'Active3D');
    yol = invoke(mws, 'GetProjectPath', 'Project');
    assert(contains(yol, 'kudus_haci_xbandi'), 'Kopya acilmadi, durduruldu!');
    invoke(mws, 'DeleteResults');

    % Tek katman: alt bakır varsa sil
    for alt = {'FSS:cu_bot', 'FSS:cu_top_1'}
        if double(invoke(invoke(mws, 'Solid'), 'DoesExist', alt{1})) ~= 0
            invoke(mws, 'AddToHistory', 'alt bakiri sil', sprintf('Solid.Delete "%s"', alt{1}));
            fprintf('Alt bakir silindi: %s\n', alt{1});
        end
    end

    % Kare yarıkla aynı alt tabaka, ilk deneme tasarımının boyutları
    adlar = {'h', 'eps', 'lossT', 't',   'p', 'L', 'Lc', 'w', 'a'};
    deger = [1.6, 4.4,   0.02,    0.035, 8.0, 7.4, 2.6,  0.8, 7.2];
    for i = 1:numel(adlar)
        invoke(mws, 'StoreDoubleParameter', adlar{i}, deger(i));
    end
    invoke(mws, 'Rebuild');
    invoke(mws, 'AddToHistory', 'X bandi frekans araligi', ...
        'Solver.FrequencyRange "2", "18"');
end

% Denenecek tasarımlar ve kendi hesabımızın (CST değil) beklediği tepe frekansı
D = [8.0 7.4 2.6 0.8  8.25                          % p, L, Lc, w, beklenen GHz
     6.6 6.0 2.4 0.8 10.00
     5.4 5.0 2.0 0.6 11.25];
figure; hold on; grid on
for i = 1:size(D, 1)
    s  = run_one_hac(mws, struct('p', D(i,1), 'L', D(i,2), 'Lc', D(i,3), 'w', D(i,4)));
    dB = 20*log10(abs(s.S21));
    b  = s.f >= 6 & s.f <= 15;
    fb = s.f(b);
    [tepe, k] = max(dB(b));
    x = s.f >= 8 & s.f <= 12;
    fprintf(['p=%.1f L=%.1f Lc=%.1f w=%.1f | tepe %.2f dB, %.2f GHz (beklenen %.2f) | ' ...
        'S11 en dusuk %.1f dB | 8-12 en kotu S21 %.2f dB | enerji %.4f | ' ...
        '%.0f-%.0f GHz | %.1f dk\n'], D(i,1:4), tepe, fb(k), D(i,5), ...
        min(20*log10(abs(s.S11(x)))), min(dB(x)), s.enerji_tum, min(s.f), max(s.f), s.sure/60);
    plot(s.f, dB, 'LineWidth', 1.5, 'DisplayName', ...
        sprintf('p=%.1f L=%.1f Lc=%.1f w=%.1f', D(i,1:4)));
end
xline([8 12], '--', 'HandleVisibility', 'off');
xlabel('Frekans (GHz)'); ylabel('S21 (dB)'); legend show
title('Kudüs haçı yarık: 3 deneme tasarımı');
invoke(mws, 'Save');