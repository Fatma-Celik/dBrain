# Kudüs haçı için 120 ek örnek planı: hac_ek_plan.csv dosyasını üretir
# Gerekenler: numpy, scipy ve aynı klasörde hac_plan.csv. Ölçüler mm, frekanslar GHz.
#
# Örnekler üç bölgeye konur:
#   dar_kose : yarık ve komşu haçlar arasındaki bakır çok dar; modelin hatası en yüksek
#   8GHz     : PSO doğrulamasında YSA'nın CST'den en çok ayrıldığı hedef
#   12GHz    : ilk 300 örnekte iki şartı sağlayan yalnız 4 tasarım var
# 8 ve 12 GHz'te w, 1,8 mm'ye kadar çıkar; PSO ilk aralığın üst sınırına (1,4) dayanmıştı.
import csv
import numpy as np
from scipy.stats import qmc
from scipy.spatial.distance import cdist, pdist

ESKI, DOSYA = "hac_plan.csv", "hac_ek_plan.csv"
# bölge: (eğitim, test_ek, ilk tohum, alt sınırlar, üst sınırlar)
#                          hedef tepe, Lc/L,  w,  p-L
BOLGELER = {
    "dar_kose": (37, 8, 30000, [7.0, 0.3, 0.2, 0.2], [13.0, 0.7, 0.4, 0.4]),
    "8GHz":     (29, 6, 40000, [7.3, 0.3, 0.6, 0.2], [8.7, 0.7, 1.8, 0.6]),
    "12GHz":    (34, 6, 50000, [11.3, 0.3, 0.9, 0.2], [12.8, 0.7, 1.8, 0.6]),
}
DENEME = 200
ISIK = 299.792458                # mm.GHz


def kol_uzunlugu(tepe, oran, w, bosluk):
    """İlk 300 CST sonucuna uydurulan bağıntı (ortalama sapma yaklaşık %1,4):
    dalga boyu = 3,976 L + 4,625 Lc - 7,905 w - 4,313 (p - L) + 3,762"""
    return (ISIK/tepe + 7.905*w + 4.313*bosluk - 3.762) / (3.976 + 4.625*oran)


def tasarimlar(u, alt, ust):
    """0-1 arasındaki LHS noktalarını boyutlara çevirir, geçersizleri atar."""
    tepe, oran, w, bosluk = (alt + (ust - alt)*u).T
    L = kol_uzunlugu(tepe, oran, w, bosluk)
    w, L = w.round(2), L.round(2)
    Lc, p = (oran*L).round(2), (L + bosluk).round(2)
    e = 1e-9
    uygun = ((Lc >= w + 0.4 - e) & (Lc <= L - 2*w - 0.4 + e) & (L - 3*w >= 0.4 - e)
             & (p - L >= 0.2 - e) & (L >= 3.5) & (L <= 8.5))
    return np.c_[p, L, Lc, w][uygun]


def olcekle(X):
    """Uzaklık hesabı için L, Lc, w, p-L'yi yaklaşık 0-1 aralığına getirir."""
    p, L, Lc, w = X.T
    return np.c_[L/5, Lc/2.8, w/1.6, p - L]


def plan(n, tohum, alt, ust, mevcut):
    alt, ust = np.array(alt), np.array(ust)
    m = n
    while min(len(tasarimlar(qmc.LatinHypercube(4, seed=tohum+i).random(m), alt, ust))
              for i in range(5)) < n:
        m += 5
    en_iyi = None
    for i in range(DENEME):
        X = tasarimlar(qmc.LatinHypercube(4, seed=tohum + i).random(m), alt, ust)
        if len(X) < n:
            continue
        # fazlalar atılırken bölgenin bir ucu boş kalmasın diye rastgele seç
        X = X[np.random.default_rng(tohum + i).permutation(len(X))[:n]]
        Z = olcekle(X)
        uzak = min(pdist(Z).min(), cdist(Z, mevcut).min())   # eski örneklere de yaklaşma
        if en_iyi is None or uzak > en_iyi[0]:
            en_iyi = (uzak, X)
    return en_iyi[1]


with open(ESKI, encoding="utf-8") as f:
    eski = np.array([[float(r[k]) for k in ("p", "L", "Lc", "w")] for r in csv.DictReader(f)])
mevcut, satirlar = olcekle(eski), []
for bolge, (n_egitim, n_test, tohum, alt, ust) in BOLGELER.items():
    for kume, n, t in (("egitim", n_egitim, tohum), ("test_ek", n_test, tohum + 5000)):
        X = plan(n, t, alt, ust, mevcut)
        mevcut = np.r_[mevcut, olcekle(X)]
        satirlar += [(*x, kume, bolge) for x in X]
sira = np.random.default_rng(2).permutation(len(satirlar))
with open(DOSYA, "w", encoding="utf-8") as f:
    f.write("id,p,L,Lc,w,kume,bolge\n")
    for no, j in enumerate(sira, len(eski) + 1):
        f.write("%d,%.2f,%.2f,%.2f,%.2f,%s,%s\n" % (no, *satirlar[j]))
print(f"{len(satirlar)} tasarım yazıldı: {DOSYA}")
