% Adım 15: haç verisinin kalite kontrolü ve tek dosyada toplanması (CST gerekmez)
kok    = 'C:\projs\CST_Modeling\otomasyon';
plan   = readtable(fullfile(kok, 'hac_plan.csv'), 'TextType', 'char');
klasor = fullfile(kok, 'veri_hac');

id = []; X = []; S11 = []; S21 = []; kume = {}; f = []; e418 = []; etum = [];
for i = 1:height(plan)
    dosya = fullfile(klasor, sprintf('hac_%04d.mat', plan.id(i)));
    if ~isfile(dosya)
        fprintf('EKSIK: id %d\n', plan.id(i));
        continue
    end
    s = load(dosya);
    if isempty(f), f = s.f(:).'; end
    assert(numel(s.f) == numel(f) && max(abs(s.f(:).' - f)) < 1e-6, ...
        'id %d: frekans ekseni farkli', plan.id(i));
    x = [s.prm.p, s.prm.L, s.prm.Lc, s.prm.w];
    assert(max(abs(x - [plan.p(i), plan.L(i), plan.Lc(i), plan.w(i)])) < 1e-6, ...
        'id %d: dosyadaki boyutlar planla uyusmuyor', plan.id(i));
    id(end+1,1)   = plan.id(i);            %#ok<*SAGROW>
    X(end+1,:)    = x;
    kume{end+1,1} = plan.kume{i};
    S11(end+1,:)  = s.S11(:).';
    S21(end+1,:)  = s.S21(:).';
    e418(end+1,1) = s.enerji_4_18;
    etum(end+1,1) = s.enerji_tum;
end
assert(~isempty(id), 'veri_hac klasorunde sonuc yok');

dB11 = 20*log10(abs(S11));
dB21 = 20*log10(abs(S21));
b = f >= 7 & f <= 14;                      % tepeyi üst frekanslardaki etkilerden ayır
[tepe, k] = max(dB21(:, b), [], 2);
fb = f(b);  f0 = fb(k).';
bant_ici = min(dB21(:, f >= 8 & f <= 12), [], 2);

ozet = table(id, X(:,1), X(:,2), X(:,3), X(:,4), kume, tepe, f0, bant_ici, e418, etum, ...
    'VariableNames', {'id','p','L','Lc','w','kume','tepe_dB','tepe_GHz', ...
    'bant_ici_dB','enerji_4_18','enerji_tum'});
writetable(ozet, fullfile(kok, 'hac_ozet.csv'));
save(fullfile(kok, 'hac_veri.mat'), 'f', 'X', 'S11', 'S21', 'id', 'kume');

fprintf('Ornek: %d (egitim %d, test %d)\n', numel(id), ...
    sum(strcmp(kume, 'egitim')), sum(strcmp(kume, 'test')));
fprintf('En buyuk enerji toplami, 4-18 GHz: %.4f | 2-18 GHz: %.4f\n', max(e418), max(etum));
fprintf('Tepe frekansi: %.2f - %.2f GHz\n', min(f0), max(f0));
for hedef = 8:12
    [~, n] = min(abs(f - hedef));
    uygun = dB11(:, n) < -10 & dB21(:, n) > -1;
    fprintf('%d GHz: S11 < -10 ve S21 > -1 dB saglayan %d tasarim\n', hedef, sum(uygun));
end

figure; plot(f, dB21.', 'Color', [0.2 0.4 0.8 0.2]); grid on
xline([8 12], 'k--'); xlabel('Frekans (GHz)'); ylabel('S21 (dB)');
title(sprintf('Kudüs haçı pilot veri: %d tasarım', numel(id)));