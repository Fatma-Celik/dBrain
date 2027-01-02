% Adım 19: haçın ek örneklerini kontrol et ve 300 örnekle yeni dosyada birleştir
% CST gerekmez. hac_veri.mat değişmez; birleşik veri hac_veri_v2.mat olur.
kok    = 'C:\projs\CST_Modeling\otomasyon';
plan   = readtable(fullfile(kok, 'hac_ek_plan.csv'), 'TextType', 'char');
klasor = fullfile(kok, 'veri_hac_ek');
eski   = load(fullfile(kok, 'hac_veri.mat'));
assert(size(eski.X, 1) == 300, 'hac_veri.mat 300 ornek olmali, okunan: %d', size(eski.X, 1));
f = eski.f(:).';

id = []; X = []; S11 = []; S21 = []; kume = {}; bolge = {}; e418 = [];
for i = 1:height(plan)
    dosya = fullfile(klasor, sprintf('hac_%04d.mat', plan.id(i)));
    if ~isfile(dosya)
        fprintf('EKSIK: id %d\n', plan.id(i));
        continue
    end
    s = load(dosya);
    assert(numel(s.f) == numel(f) && max(abs(s.f(:).' - f)) < 1e-6, ...
        'id %d: frekans ekseni ilk veriden farkli', plan.id(i));
    x = [s.prm.p, s.prm.L, s.prm.Lc, s.prm.w];
    assert(max(abs(x - [plan.p(i), plan.L(i), plan.Lc(i), plan.w(i)])) < 1e-6, ...
        'id %d: dosyadaki boyutlar planla uyusmuyor', plan.id(i));
    id(end+1,1)    = plan.id(i);           %#ok<*SAGROW>
    X(end+1,:)     = x;
    kume{end+1,1}  = plan.kume{i};
    bolge{end+1,1} = plan.bolge{i};
    S11(end+1,:)   = s.S11(:).';
    S21(end+1,:)   = s.S21(:).';
    e418(end+1,1)  = s.enerji_4_18;
end
assert(~isempty(id), 'veri_hac_ek klasorunde sonuc yok');
assert(isempty(intersect(double(eski.id(:)), id)), 'Ek id''ler eskilerle cakisiyor');

dB11 = 20*log10(abs(S11));
dB21 = 20*log10(abs(S21));
b = f >= 6 & f <= 15;
[tepe, k] = max(dB21(:, b), [], 2);
fb = f(b);  f0 = fb(k).';

fprintf('Ek ornek: %d / %d (egitim %d, test_ek %d)\n', numel(id), height(plan), ...
    sum(strcmp(kume, 'egitim')), sum(strcmp(kume, 'test_ek')));
fprintf('En buyuk enerji toplami, 4-18 GHz: %.4f\n', max(e418));
adlar = unique(bolge);
for i = 1:numel(adlar)
    q = strcmp(bolge, adlar{i});
    fprintf('%-10s %3d ornek, tepe %.2f - %.2f GHz\n', adlar{i}, sum(q), min(f0(q)), max(f0(q)));
end
eski11 = 20*log10(abs(eski.S11));
eski21 = 20*log10(abs(eski.S21));
for hedef = 8:12
    [~, n] = min(abs(f - hedef));
    uygun = dB11(:, n) < -10 & dB21(:, n) > -1;
    once  = eski11(:, n) < -10 & eski21(:, n) > -1;
    enIyi = NaN;
    if any(uygun), enIyi = min(dB11(uygun, n)); end
    fprintf(['%d GHz: iki sarti saglayan %d ek tasarim (ilk 300''de %d) | ' ...
        'S11 en iyi: ek %.2f, ilk 300 %.2f dB\n'], hedef, sum(uygun), sum(once), ...
        enIyi, min(eski11(once, n)));
end

T = table(id, X(:,1), X(:,2), X(:,3), X(:,4), kume, bolge, tepe, f0, e418, ...
    'VariableNames', {'id','p','L','Lc','w','kume','bolge','tepe_dB','tepe_GHz','enerji_4_18'});
writetable(T, fullfile(kok, 'hac_ek_ozet.csv'));

% Birleşik veri: ilk 300 örnek önce, aynı sırayla
id    = [double(eski.id(:)); id];
X     = [eski.X; X];
S11   = [eski.S11; S11];
S21   = [eski.S21; S21];
kume  = [eski.kume(:); kume];
bolge = [repmat({'ilk300'}, 300, 1); bolge];
save(fullfile(kok, 'hac_veri_v2.mat'), 'f', 'X', 'S11', 'S21', 'id', 'kume', 'bolge');
fprintf('hac_veri_v2.mat: %d ornek (egitim %d, test %d, test_ek %d)\n', numel(id), ...
    sum(strcmp(kume, 'egitim')), sum(strcmp(kume, 'test')), sum(strcmp(kume, 'test_ek')));

figure; plot(f, dB21.', 'Color', [0.85 0.33 0.1 0.3]); grid on
xline([8 12], 'k--'); xlabel('Frekans (GHz)'); ylabel('S21 (dB)');
title(sprintf('Kudüs haçı ek veri: %d tasarım', size(dB21, 1)));
