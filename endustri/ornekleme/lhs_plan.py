"""Kare yarık FSS için Latin hiperküp örnekleme (LHS) planı.
Çıktı: pilot_plan.csv (id, p, a, w, kume), 200 eğitim + 50 test"""
import csv
import numpy as np
from scipy.stats import qmc
from scipy.spatial.distance import pdist

# Örneklenen büyüklükler (mm): a - w, w, p - a
ALT_SINIR = [3.8, 0.2, 0.2]
UST_SINIR = [6.2, 1.8, 1.2]
N_EGITIM, N_TEST, DENEME = 200, 50, 400

def lhs(n, ilk_tohum):
    """400 LHS üretir, noktaları birbirinden en uzak olanı seçer (maximin)."""
    adaylar = (qmc.LatinHypercube(3, seed=ilk_tohum + i).random(n)
               for i in range(DENEME))
    en_iyi = max(adaylar, key=lambda u: pdist(u).min())
    return qmc.scale(en_iyi, ALT_SINIR, UST_SINIR)

# Eğitim ve test için iki ayrı LHS, sonra sıra karıştırılır
ornekler = ([(x, 'egitim') for x in lhs(N_EGITIM, 0)]
            + [(x, 'test') for x in lhs(N_TEST, 10000)])
ornekler = np.array(ornekler, dtype=object)
np.random.default_rng(1).shuffle(ornekler)

satirlar = []
for i, (x, kume) in enumerate(ornekler, 1):
    a_eksi_w, w, p_eksi_a = x
    w = round(w, 2)
    a = round(a_eksi_w + w, 2)
    p = round(a + p_eksi_a, 2)
    assert a < p and 2 * w < a, f'Kısıt bozuldu: {i}'
    satirlar.append((i, p, a, w, kume))

with open('pilot_plan.csv', 'w', newline='') as dosya:
    yaz = csv.writer(dosya)
    yaz.writerow(['id', 'p', 'a', 'w', 'kume'])
    yaz.writerows(satirlar)
