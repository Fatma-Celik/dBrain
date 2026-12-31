function s = run_one_hac(mws, prm)
% Kudüs haçı yarık: prm.p, prm.L, prm.Lc, prm.w (mm)
%   -> s.f (GHz), s.S11, s.S21, s.sure (s), s.enerji_4_18, s.enerji_tum
% run_one.m'nin haç sürümü. Kare yarığın run_one.m dosyasına dokunmaz.

p = prm.p;  L = prm.L;  Lc = prm.Lc;  w = prm.w;

% 1) Kısıtlar: geçersiz geometri CST'ye gitmesin
tol = 1e-9;
assert(w >= 0.1 - tol,           'Kisit: w >= 0.1 mm olmali');
assert(p - L >= 0.2 - tol,       'Kisit: p - L >= 0.2 mm olmali');
assert(Lc >= w + 0.4 - tol,      'Kisit: Lc >= w + 0.4 mm olmali');
assert(Lc <= L - 2*w - 0.4 + tol, 'Kisit: Lc <= L - 2w - 0.4 mm olmali');
assert(L - 3*w >= 0.4 - tol,     'Kisit: L - 3w >= 0.4 mm olmali');

% 2) Eski sonucu sil, parametreleri yaz, geometriyi kur
invoke(mws, 'DeleteResults');
invoke(mws, 'StoreDoubleParameter', 'p',  p);
invoke(mws, 'StoreDoubleParameter', 'L',  L);
invoke(mws, 'StoreDoubleParameter', 'Lc', Lc);
invoke(mws, 'StoreDoubleParameter', 'w',  w);
% Geçmişte silinen kare yarık hâlâ yeniden çiziliyor; a onu geçerli tutar.
% Haçın geometrisine etkisi yoktur.
invoke(mws, 'StoreDoubleParameter', 'a', 0.9*p);
invoke(mws, 'Rebuild');

% 3) Geometri gerçekten güncellendi mi? (bakır hacmi = levha - haç)
t = invoke(mws, 'RestoreDoubleParameter', 't');
hacAlani = w*(2*L + 4*Lc - 5*w);
beklenen = (p^2 - hacAlani) * t;
hacim = invoke(invoke(mws, 'Solid'), 'GetVolume', 'FSS:cu_top');
assert(abs(hacim - beklenen) < 1e-3*beklenen, ...
    'Geometri guncellenmedi! hacim %.5f, beklenen %.5f', hacim, beklenen);

% 4) Simülasyon
tic
durum = invoke(invoke(mws, 'FDSolver'), 'Start');
s.sure = toc;
assert(double(durum) == 1, 'Cozucu basarisiz, donus degeri: %s', num2str(durum));

% 5) Sonuçları oku
agac = invoke(mws, 'Resulttree');
kok  = '1D Results\S-Parameters\';
r11 = invoke(agac, 'GetResultFromTreeItem', [kok 'SZmax(1),Zmax(1)'], '3D:RunID:0');
r21 = invoke(agac, 'GetResultFromTreeItem', [kok 'SZmin(1),Zmax(1)'], '3D:RunID:0');
al  = @(r, ad) reshape(double(invoke(r, 'GetArray', ad)), [], 1);
s.f   = al(r21, 'x');
s.S11 = complex(al(r11, 'yre'), al(r11, 'yim'));
s.S21 = complex(al(r21, 'yre'), al(r21, 'yim'));

% 6) Fizik kontrolü: pasif yapı enerji üretemez
% Kare yarıkta 9 örnek yalnız 2-3 GHz civarında takılmıştı ve model 4-18 GHz
% kullanıyor. Bu yüzden ölçüt 4-18 GHz'te uygulanır, tüm aralık ayrıca kaydedilir.
E = abs(s.S11).^2 + abs(s.S21).^2;
s.enerji_tum  = max(E);
s.enerji_4_18 = max(E(s.f >= 4));
assert(s.enerji_4_18 <= 1.01, 'Enerji toplami 4-18 GHz''te 1''i asti: %.4f', s.enerji_4_18);
end
