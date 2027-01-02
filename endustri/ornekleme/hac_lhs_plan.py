# Kudüs haçı yarık için LHS planı: hac_plan.csv dosyasını üretir (240 eğitim + 60 test)
# Gerekenler: numpy, scipy. Bütün ölçüler mm, frekanslar GHz.
#
# Kol uzunluğu L doğrudan örneklenmez. Önce hedef tepe frekansı örneklenir, L ondan
# hesaplanır. Böylece tasarımlar X bandının çevresine dengeli yayılır.
import numpy as np
from scipy.stats import qmc
from scipy.spatial.distance import pdist

DOSYA = "hac_plan_yeni.csv"      # simülasyonlar hac_plan.csv'ye bağlı, üzerine yazma
KUMELER = [("egitim", 240, 0), ("test", 60, 10000)]     # ad, örnek sayısı, ilk tohum
#                 hedef tepe  Lc/L    w   p-L
ALT = np.array([     7.0,     0.3,  0.2,  0.2])
UST = np.array([    13.0,     0.7,  1.4,  1.2])
DENEME = 200                     # bu kadar LHS'den noktaları en iyi dağılan seçilir
ISIK = 299.792458                # mm.GHz


def kol_uzunlugu(tepe, oran, w, bosluk):
    """Dalga boyu = 3,891 L + 5,119 Lc - 8,564 w - 5,639 (p - L) + 5,044 bağıntısından L.
    Katsayılar 80 tasarımlık yaklaşık MoM hesabına uyduruldu; yalnız aralık seçmek içindir."""
    return (ISIK/tepe + 8.564*w + 5.639*bosluk - 5.044) / (3.891 + 5.119*oran)


def tasarimlar(u):
    """0-1 arasındaki LHS noktalarını boyutlara çevirir, geçersizleri atar."""
    tepe, oran, w, bosluk = (ALT + (UST - ALT)*u).T
    L = kol_uzunlugu(tepe, oran, w, bosluk)
    w = w.round(2)
    L = L.round(2)
    Lc = (oran*L).round(2)
    p = (L + bosluk).round(2)
    uygun = ((Lc >= w + 0.4) & (Lc <= L - 2*w - 0.4) & (L - 3*w >= 0.4)
             & (L >= 3.5) & (L <= 8.5))
    return np.c_[p, L, Lc, w][uygun], u[uygun]


def plan(n, tohum):
    # Geçersizler atılınca en az n tasarım kalacak havuz büyüklüğü
    for k in range(1, 60):
        m = n + 5*k
        if len(tasarimlar(qmc.LatinHypercube(4, seed=tohum).random(m))[0]) >= n:
            break
    en_iyi = None
    for i in range(DENEME):
        X, u = tasarimlar(qmc.LatinHypercube(4, seed=tohum + i).random(m))
        if len(X) < n:
            continue
        en_yakin = pdist(u[:n]).min()          # en yakın iki nokta ne kadar uzaksa o kadar iyi
        if en_iyi is None or en_yakin > en_iyi[0]:
            en_iyi = (en_yakin, X[:n])
    return en_iyi[1]


satirlar = []
for ad, n, tohum in KUMELER:
    satirlar += [(*x, ad) for x in plan(n, tohum)]
# Eğitim ve test karışık sırada dursun: koşu yarıda kalsa da iki kümeden de örnek olur
sira = np.random.default_rng(1).permutation(len(satirlar))
with open(DOSYA, "w", encoding="utf-8") as f:
    f.write("id,p,L,Lc,w,kume\n")
    for no, j in enumerate(sira, 1):
        f.write("%d,%.2f,%.2f,%.2f,%.2f,%s\n" % (no, *satirlar[j]))
print(f"{len(satirlar)} tasarım yazıldı: {DOSYA}")
