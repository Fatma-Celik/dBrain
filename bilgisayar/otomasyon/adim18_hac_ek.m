% Adım 18: Kudüs haçı için 120 ek örnek (dar köşe, 8 GHz ve 12 GHz çevresi).
% İlk 300 örneğin klasörüne (veri_hac) dokunmaz.
% Durursa tekrar çalıştır, kaldığı yerden devam eder.
kok    = 'C:\projs\CST_Modeling';
proje  = fullfile(kok, 'kudus_haci_xbandi.cst');
plan   = readtable(fullfile(kok, 'otomasyon', 'hac_ek_plan.csv'));
klasor = fullfile(kok, 'otomasyon', 'veri_hac_ek');
if ~isfolder(klasor), mkdir(klasor); end
assert(height(plan) == 120, 'Plan 120 satir olmali, okunan: %d', height(plan));
assert(isfile(proje), 'Once adim13_hac_kur.m calismali: %s yok', proje);

cst = []; mws = [];
artarda = 0;                                   % arka arkaya hata sayısı
for i = 1:height(plan)
    dosya = fullfile(klasor, sprintf('hac_%04d.mat', plan.id(i)));
    if isfile(dosya), continue, end
    prm = struct('p', plan.p(i), 'L', plan.L(i), 'Lc', plan.Lc(i), 'w', plan.w(i));
    try
        if ~bagli_mi(mws), [cst, mws] = baglan(proje); end
        s = run_one_hac(mws, prm);
        assert(abs(min(s.f) - 2) < 0.01 && abs(max(s.f) - 18) < 0.01, ...
            'Frekans araligi 2-18 GHz degil');
        s.prm = prm;
        gecici = fullfile(klasor, 'gecici.mat');
        save(gecici, '-struct', 's');
        movefile(gecici, dosya);
        mesaj = sprintf('tamam (%.1f dk)', s.sure/60);
        artarda = 0;
    catch hata
        mesaj = ['HATA: ' hata.message];
        artarda = artarda + 1;
    end
    fprintf('%d/%d: %s\n', i, height(plan), mesaj);
    fid = fopen(fullfile(klasor, 'gunluk.txt'), 'a');
    fprintf(fid, '%s | %d | %s\n', char(datetime('now')), plan.id(i), mesaj);
    fclose(fid);
    if artarda >= 5
        error('Arka arkaya 5 hata: durduruldu. gunluk.txt dosyasina bak.');
    end
end
biten = numel(dir(fullfile(klasor, 'hac_*.mat')));
fprintf('Biten ornek: %d / %d\n', biten, height(plan));

function ok = bagli_mi(mws)
    try
        invoke(mws, 'RestoreDoubleParameter', 'Lc');
        ok = true;
    catch
        ok = false;
    end
end

function [cst, mws] = baglan(proje)
    cst = actxserver('CSTStudio.Application');
    invoke(cst, 'OpenFile', proje);
    mws = invoke(cst, 'Active3D');
    % Sabitler kare yarıktakiyle aynı mı?
    adlar = {'h', 'eps', 'lossT', 't'};
    deger = [1.6, 4.4, 0.02, 0.035];
    for j = 1:numel(adlar)
        v = invoke(mws, 'RestoreDoubleParameter', adlar{j});
        assert(abs(v - deger(j)) < 1e-6, '%s = %g, beklenen %g', adlar{j}, v, deger(j));
    end
end
