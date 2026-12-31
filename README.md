<div align="center">

<img src="gorseller/uni_logo.png" alt="KTO Karatay Üniversitesi logosu" height="120">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<img src="gorseller/logo.png" alt="dBrain logosu" height="120">

# dBrain

**Makine Öğrenmesi Tabanlı Vekil Modellerle Optimize Edilmiş Frekans Seçici Yüzey Birim Hücre Tasarımı**

KTO Karatay Üniversitesi · Mühendislik ve Doğa Bilimleri Fakültesi · Bitirme Projesi 2026–2027

</div>

## Projenin Amacı

**Radom**, anteni yağmur, rüzgâr ve darbe gibi dış etkilerden koruyan kapaktır. Antenin sinyali bu kapağın içinden geçtiği için radomun sinyali olabildiğince az zayıflatması gerekir.

**Frekans seçici yüzey (FSS)**, aynı küçük metal desenin yan yana tekrarlanmasıyla oluşan bir yüzeydir. Tekrar eden bu desene **birim hücre** denir. FSS bir filtre gibi çalışır: bazı frekansları geçirir, diğerlerini yansıtır. Radomda kullanıldığında antenin çalıştığı bandı geçirir, bant dışındaki sinyalleri yansıtır.

Hangi frekansın geçeceğini birim hücrenin şekli, boyutları ve malzemesi belirler. Zor olan, istenen frekansı geçiren boyutları bulmaktır. Bugün bu iş büyük ölçüde deneme-yanılmayla yapılıyor ve her deneme ayrı bir bilgisayar simülasyonu gerektiriyor.

**Amacımız bu süreci hızlandırmak.** Bunun için:

1. Çok sayıda birim hücreyi otomatik olarak simüle edip bir veri kümesi oluşturuyoruz.
2. Bu veriyle, simülasyonun sonucunu tahmin eden makine öğrenmesi modelleri eğitiyoruz. Simülasyonun yerine geçtiği için buna **vekil model** denir.
3. Bir optimizasyon algoritması, vekil modeli kullanarak en uygun boyutları arıyor.
4. Bulunan tasarımları önce simülasyonla doğruluyoruz. Seçilen bir tasarımı daha sonra üretip ölçeceğiz.

Proje sonunda kullanıcı X bandı (8–12 GHz) içinden bir hedef frekans girecek, araç da uygun birim hücre boyutlarını ve beklenen frekans yanıtını gösterecek.

### Hedeflediğimiz Frekans Yanıtı

Amacımız, X bandında (8–12 GHz) istenen frekansı en az kayıpla geçiren ve bu özelliği olabildiğince geniş bir bantta koruyan birim hücre tasarımını bulmak.

<div align="center">
<img src="gorseller/hedef_grafik.png" alt="Hedeflenen S11 ve S21 grafiği" width="650">
<br>
<em>Hedeflenen frekans yanıtı</em>
</div>

**Bu aşamadaki hedef:** Kullanıcının seçtiği frekansta iki şart birlikte sağlanmalı.

- **S21 > −1 dB:** Gücün en az %79'u karşıya geçmeli.
- **S11 < −10 dB:** Gücün en fazla %10'u geri yansımalı.

**Sonraki aşama:** 7 GHz altında ve 13 GHz üstünde S21 < −10 dB, yani bant dışındaki sinyalin zayıflatılması.

## Son Durum

PSO'nun 8, 9, 10, 11 ve 12 GHz için önerdiği 5 tasarım CST'de çözüldü. **5'i de hedef frekansta S11 < −10 dB ve S21 > −1 dB şartını sağladı.**

<div align="center">
<img src="elektrik/dogrulama/pso_cst_grafik.png" alt="Beş PSO tasarımında YSA tahmini ile CST sonucunun karşılaştırması" width="900">
<br>
<em>PSO tasarımları: YSA tahmini ve CST sonucu</em>
</div>

Doğrulama simülasyonla yapıldı, üretim ve ölçüm henüz yok. Sayısal sonuçlar aşağıdaki **Kare Yarık** bölümünde.

İkinci hücre türü olan **Kudüs haçı** için 300 tasarımlık CST veri kümesi de tamamlandı. Sıradaki iş, bu veriyle vekil modeli eğitmek.

## Ekip

| Ad | Bölüm | Projedeki alanı | Bağlantı |
|---|---|---|---|
| **Fatma Çelik** | Bilgisayar / Elektrik-Elektronik Mühendisliği | CST modelleri, MATLAB–CST otomasyonu, üretim ve ölçüm | [GitHub](https://github.com/Fatma-Celik) · [LinkedIn](https://www.linkedin.com/in/fatmaacelik/) |
| **Zuhal Güler** | Bilgisayar / Endüstri Mühendisliği | Örnekleme, vekil modeller, optimizasyon, arayüz | [GitHub](https://github.com/ZuhalGuler) · [LinkedIn](https://www.linkedin.com/in/zuhal-güler-b0943b389/) |

**Danışmanlar:** Dr. Öğr. Üyesi Fatih Tutar · Dr. Öğr. Üyesi Sümeyye Bakım · Doç. Dr. Esra Boz

## Gantt Şeması ve İş Paketleri

<div align="center">
<img src="gorseller/gantt.png" alt="Gantt şeması: yedi iş paketinin zaman planı" width="900">
</div>

<details>
<summary><b>📅 Tüm görevleri göster</b></summary>
<br>

<div align="center">
<img src="gorseller/gantt_semasi.png" alt="Ayrıntılı Gantt şeması: 39 görev" width="900">
</div>

</details>

---

# Proje Detayları

Başlıklara tıklayarak ayrıntıları açabilirsiniz.

<details>
<summary><b>📖 Hangi sorunu çözüyoruz?</b></summary>
<br>

**Sorun:** CST Studio Suite gibi programlar bir FSS'nin davranışını ayrıntılı olarak hesaplar, ama her yeni boyut için hesabı baştan yapar. Pilot çalışmamızda 250 örneğin çözümü yaklaşık 9,7 saat sürdü. Boyutları elle arayan bir tasarımcı her denemede yeni bir simülasyonu bekler ve sonuç büyük ölçüde onun deneyimine bağlı kalır.

**Çözümümüz:** Simülasyonları baştan, planlı bir şekilde yapıp sonuçlarından öğrenen bir model eğitmek. Optimizasyon binlerce adayı bu modelle değerlendirecek, simülasyon yalnızca en iyi adayları doğrulamak için kullanılacak.

**Farkımız:** Vekil modelle FSS tasarımı yeni bir fikir değil. Ancak benzer çalışmalar çoğunlukla tek bir hücre şekli ve sabit malzemeyle sınırlı. Biz şunları tek bir akışta birleştirmeyi hedefliyoruz:

- En az iki farklı birim hücre
- Boyutların yanında malzemenin dielektrik sabitinin ve kalınlığının da değişken olması
- S11 ve S21'in tek bir frekansta değil, tüm bant boyunca tahmin edilmesi
- Sonucun prototip ölçümüyle doğrulanması

**Proje sonunda elde edilecekler:** birim hücre kütüphanesi, simülasyon veri kümesi, eğitilmiş modeller, tasarım arayüzü, ölçülmüş bir prototip, kaynak kodlar ve kullanıcı kılavuzu.

</details>

<details>
<summary><b>⚙️ Yöntem: Sistem nasıl çalışacak?</b></summary>
<br>

```mermaid
flowchart TD
    A["Örnekleme planı (LHS)"] --> B["MATLAB–CST otomasyonu"]
    B --> C["S11 / S21 veri kümesi"]
    C --> D["Vekil modeller: YSA, rastgele orman, GPR"]
    D --> E["PSO ile boyut optimizasyonu"]
    E --> F["CST ile doğrulama"]
    F -->|"yeni veri"| C
    F --> G["Prototip üretimi ve ölçüm"]
```

| Adım | Ne yapılıyor? | Çıktısı |
|---|---|---|
| **1. Örnekleme** | Simüle edilecek boyutlar Latin hiperküp örneklemeyle (LHS) seçilir. Bu yöntem, az sayıda örneği tasarım aralığına dengeli dağıtır. | Örnek listesi |
| **2. Simülasyon** | MATLAB, listedeki boyutları sırayla CST'ye yazar ve çözdürür. | S11 ve S21 eğrileri |
| **3. Veri kontrolü** | Fiziksel olarak tutarsız sonuçlar ayrılır, veri eğitim ve test olarak bölünür. | Temiz veri kümesi |
| **4. Model eğitimi** | En az üç model eğitilir ve modelin hiç görmediği test verisiyle karşılaştırılır. | Seçilen vekil model |
| **5. Optimizasyon** | PSO, hedefe en çok yaklaşan boyutları vekil model üzerinde arar. | Aday tasarımlar |
| **6. Doğrulama** | Adaylar CST'de yeniden çözülür. Sonuçlar veri kümesine eklenir ve model güncellenir. | Doğrulanmış tasarım |
| **7. Üretim ve ölçüm** | Seçilen tasarım üretilir ve laboratuvarda ölçülür. | Ölçülmüş prototip |

**Sonuçları okumak için iki temel terim**

- **S21 (iletim):** Sinyalin ne kadarının karşıya geçtiğini gösterir. 0 dB'ye yaklaştıkça geçiş artar. −1 dB'de gücün yaklaşık %79'u, −10 dB'de %10'u geçer.
- **S11 (yansıma):** Sinyalin ne kadarının geri yansıdığını gösterir. Geçirme bandında düşük olması istenir.

</details>

<details>
<summary><b>📡 Elektrik-Elektronik Mühendisliği: FSS'nin tasarımı ve doğrulanması</b></summary>
<br>

**Sorumlu:** Fatma Çelik · **Klasör:** [`elektrik/`](elektrik/)

**Bu bölümün amacı:** Birim hücreyi fiziksel olarak doğru tasarlamak, simülasyon modelini kurmak ve önerilen tasarımın gerçekte de çalıştığını göstermek.

### 1. Teorik analiz
Birim hücrenin frekans yanıtı eşdeğer devre yaklaşımıyla incelenir. Metal desen bobin ve kondansatör gibi davranır; ikisi birlikte rezonans frekansını, yani sinyalin en iyi geçtiği frekansı belirler. Bu analiz, hangi boyutun sonucu nasıl etkilediğini anlamamızı sağlar.

### 2. CST modeli
Birim hücreler CST Studio Suite'te parametrik olarak modellenir. Yani boyutlar değiştirildiğinde geometri kendiliğinden güncellenir. İki hücre türü üzerinde çalışıyoruz:

| Birim hücre | Durum |
|---|---|
| Kare yarık | Veri kümesi, vekil model, PSO ve CST doğrulaması tamamlandı |
| Kudüs haçı | Veri kümesi tamamlandı, vekil model sırada |

Boyutlar, görseller ve sonuçlar aşağıdaki **Kare Yarık** ve **Kudüs Haçı** bölümlerindedir.

### 3. Tasarım hedefi

| Aşama | Bölge | Hedef |
|---|---|---|
| Şimdi | 8–12 GHz içinde seçilen frekans | S11 < −10 dB ve S21 > −1 dB, bu şartları sağlayan bant olabildiğince geniş |
| Sonra | 7 GHz altı ve 13 GHz üstü | S21 < −10 dB, sinyal geçmesin |

### 4. Doğrulama, üretim ve ölçüm
Optimizasyonun önerdiği 5 tasarım CST'de yeniden çözüldü ve 5'i de hedefi sağladı. Sonuç dosyaları [`elektrik/dogrulama/`](elektrik/dogrulama/) klasöründedir.

Sonraki adımda seçilen tasarım düşük kayıplı bir alt tabaka üzerinde üretilir ve yankısız odada serbest uzay yöntemiyle ölçülür. Son olarak ölçüm, simülasyon ve model tahmini karşılaştırılır.

<!-- GÖRSEL: CST S11/S21 grafiği -->
<!-- ![S11 ve S21 grafiği](gorseller/cst_s_parametreleri.png) -->

</details>

<details>
<summary><b>💻 Bilgisayar Mühendisliği: Otomasyon, vekil model ve arayüz</b></summary>
<br>

**Sorumlular:** Fatma Çelik, Zuhal Güler · **Klasör:** [`bilgisayar/`](bilgisayar/)

**Bu bölümün amacı:** Simülasyonları elle müdahale olmadan çalıştırmak, sonuçlardan öğrenen modeli eğitmek ve sistemi kullanıcının kolayca kullanabileceği bir araca dönüştürmek.

### 1. MATLAB–CST otomasyonu
**Sorumlu:** Fatma Çelik · **Durum:** Çalışıyor

Her örnek için şu adımlar otomatik yapılır:

1. Boyutlar CST modeline yazılır (kare yarıkta `p`, `a`, `w`; Kudüs haçında `p`, `L`, `Lc`, `w`).
2. Geometrinin doğru oluştuğu kontrol edilir.
3. Simülasyon çalıştırılır.
4. S11 ve S21 sonuçları okunur.
5. Enerji kontrolü yapılır: yansıyan ve geçen gücün toplamı, gelen güçten fazla olamaz. Küçük sayısal hatalar için sınır 1,01 alınmıştır.

Bir örnek hata verirse döngü durmaz. Koşu yarıda kesilirse kaldığı yerden devam eder.

<div align="center">
<img src="bilgisayar/otomasyon/matlab_pso_dogrulama.png" alt="MATLAB'da PSO tasarımlarını CST'de doğrulayan betik ve sonuç tablosu" width="900">
<br>
<em>PSO tasarımlarını CST'de doğrulayan MATLAB betiği ve sonuçları</em>
</div>

### 2. Vekil model
**Sorumlu:** Zuhal Güler (lider), Fatma Çelik · **Durum:** Kare yarık için üç model eğitildi ve karşılaştırıldı, Kudüs haçı sırada

- **Girdi:** Birim hücrenin boyutları. İleride malzeme özellikleri de eklenecek.
- **Çıktı:** Frekansa göre S11 ve S21 eğrileri.
- **Denenen modeller:** Yapay sinir ağı (YSA), Gauss süreç regresyonu (GPR) ve rastgele orman.

| Ölçüt | Ne söyler? |
|---|---|
| MAE | Tahminler ortalama ne kadar yanılıyor? |
| RMSE | Büyük hatalar ne kadar etkili? |
| R² | Model verideki değişimi ne kadar açıklıyor? 1'e yakın olması istenir. |
| Tahmin süresi | Model ne kadar hızlı cevap veriyor? |

Karşılaştırma sonuçları **Kare Yarık** bölümündedir.

### 3. Tasarım arayüzü
**Sorumlu:** Zuhal Güler · **Durum:** Planlandı

- **Kullanıcı girer:** hücre türü ve 8–12 GHz içinden hedef frekans.
- **Araç gösterir:** önerilen boyutlar ve tahmini S-parametresi grafiği.
- **CST'ye aktarma:** Önerilen tasarımı doğrulama için CST'ye gönderen modülü Fatma Çelik geliştirecek.

<!-- GÖRSEL: Vekil model tahmini ile CST sonucunun karşılaştırması -->
<!-- ![Model tahmini ve CST](gorseller/model_tahmini.png) -->

<!-- GÖRSEL: Arayüz ekranı -->
<!-- ![Tasarım arayüzü](gorseller/arayuz.png) -->

</details>

<details>
<summary><b>📊 Endüstri Mühendisliği: Deney tasarımı, optimizasyon ve yönetim</b></summary>
<br>

**Sorumlu:** Zuhal Güler · **Klasör:** [`endustri/`](endustri/)

**Bu bölümün amacı:** Az sayıda simülasyondan en çok bilgiyi almak, hedefe en uygun tasarımı sistemli biçimde bulmak ve projeyi zaman, risk ve maliyet açısından yönetmek.

### 1. Deney tasarımı
Bütün boyut kombinasyonlarını simüle etmek mümkün değildir. Latin hiperküp örnekleme her değişkenin aralığını eşit parçalara böler ve her parçadan örnek alır. Böylece örnekler tek bir bölgede toplanmaz.

| Örneklenen büyüklük | Kare yarık için pilot aralık (mm) |
|---|---|
| `a − w` | 3,8–6,2 |
| `w` | 0,2–1,8 |
| `p − a` | 0,2–1,2 |

Kare yarık planında 200 eğitim ve 50 bağımsız test örneği vardır.

| Örneklenen büyüklük | Kudüs haçı için aralık |
|---|---|
| Hedef tepe frekansı | 7–13 GHz (`L` bundan hesaplanır) |
| `Lc / L` | 0,3–0,7 |
| `w` | 0,2–1,4 mm |
| `p − L` | 0,2–1,2 mm |

Kudüs haçında bir değişken daha olduğu için örnek sayısı artırıldı: 240 eğitim ve 60 bağımsız test.

### 2. Amaç fonksiyonu
Amaç fonksiyonu, bir tasarımın hedefe ne kadar yakın olduğunu tek bir sayıyla gösterir. Hedef frekansta üç şeye birlikte bakar: kaybın az olması (S21), yansımanın az olması (S11) ve iki şartı sağlayan bandın geniş olması. S11 veya S21 şartı sağlanmazsa tasarıma ceza puanı eklenir. En düşük puanlı tasarım en iyisidir.

### 3. Optimizasyon
Ana yöntem **parçacık sürüsü optimizasyonudur (PSO)**. Çok sayıda aday tasarım aynı anda arama yapar; her aday kendi en iyi sonucuna ve grubun en iyi sonucuna bakarak ilerler.

- Her hücre türü için ayrı optimizasyon yapılır.
- Boyutlar eğitim verisinin aralığıyla sınırlanır, çünkü model bu aralığın dışında güvenilir değildir.
- Malzeme, piyasada bulunan standart değerlerden seçilir. Böylece tasarım üretilebilir olur.
- PSO; genetik algoritma ve diferansiyel evrimle, her biri en az 30 bağımsız koşuda karşılaştırılır.

### 4. Proje yönetimi
Zaman planı, risk yönetimi, üretim maliyeti ve tedarik analizi bu bölümde yürütülür.

<!-- GÖRSEL: Örnekleme dağılımı -->
<!-- ![LHS örnek dağılımı](gorseller/lhs_dagilimi.png) -->

<!-- GÖRSEL: PSO yakınsama grafiği -->
<!-- ![PSO yakınsaması](gorseller/pso_yakinsama.png) -->

</details>

<details>
<summary><b>🔲 Kare Yarık: Model, Veri ve Sonuçlar</b></summary>
<br>

**Durum:** Veri kümesi, vekil model, PSO ve CST doğrulaması tamamlandı.

### 1. Birim hücre
Bakır yüzeyde kare çerçeve biçiminde bir boşluk bulunur. Bu yapı bant geçirendir.

| Özellik | Değer |
|---|---|
| Alt tabaka | FR-4, εr = 4,4, tan δ = 0,02, kalınlık 1,6 mm |
| İletken | Bakır, 0,035 mm |
| Katman sayısı | Tek katman |
| Simülasyon aralığı | 2–18 GHz, dik geliş |

| Değişken | Anlamı |
|---|---|
| `p` | Birim hücrenin kenar uzunluğu (periyot) |
| `a` | Kare yarığın dış kenar uzunluğu |
| `w` | Yarığın genişliği |

Görsellerde sarı bölge bakırı, mavi bölge alt tabakayı gösterir. Boyutlar temsilidir.

<div align="center">
<img src="elektrik/cst_modelleri/kare_yarik_on.png" alt="Kare yarık birim hücrenin CST'de önden görünümü" height="260">
&nbsp;&nbsp;
<img src="elektrik/cst_modelleri/kare_yarik_3b.png" alt="Kare yarık birim hücrenin CST'de üç boyutlu görünümü" height="260">
<br>
<em>Kare yarık birim hücre: önden ve üç boyutlu görünüm (CST)</em>
</div>

### 2. Pilot veri

| Pilot koşu | Sonuç |
|---|---|
| Planlanan örnek | 250 (200 eğitim, 50 test) |
| Kaydedilen örnek | 241 (191 eğitim, 50 test) |
| Enerji kontrolüne takılan örnek | 9 (inceleniyor) |
| Toplam çözüm süresi | Yaklaşık 9,7 saat |
| Tepe frekansı aralığı | 6,30–13,28 GHz |

Kaydedilen 241 tasarım arasında 8–12 GHz bandının tamamında S21'i en yüksek tutan tasarım: p = 6,90 mm, a = 6,56 mm, w = 1,78 mm. Bu tasarımda S21 bandın en kötü noktasında −0,97 dB.

**Şu anki sınır:** 241 tasarımın hiçbiri, 7 GHz altında ve 13 GHz üstünde S21 < −10 dB şartını birlikte sağlamıyor. Bant dışı zayıflatma sonraki aşamada ele alınacak.

<!-- GÖRSEL: En iyi pilot tasarımın S21 eğrisi -->
<!-- ![En iyi pilot tasarım](gorseller/pilot_en_iyi_s21.png) -->

### 3. Vekil model sonuçları

Modellerin eğitimde görmediği 50 test tasarımında, 8–12 GHz aralığındaki ortalama hata (MAE):

| Model | S11 (dB) | S21 (dB) |
|---|---|---|
| **YSA** | **0,054** | **0,020** |
| GPR | 0,087 | 0,021 |
| Rastgele orman | 1,461 | 0,403 |

En düşük hatayı YSA verdi.

### 4. PSO tasarımlarının CST doğrulaması

| Hedef (GHz) | p / a / w (mm) | YSA S11 (dB) | CST S11 (dB) | YSA S21 (dB) | CST S21 (dB) | Şartları sağlayan bant (GHz) |
|---|---|---|---|---|---|---|
| 8 | 7,65 / 7,45 / 1,80 | −16,82 | −16,95 | −0,24 | −0,24 | 8,00–9,52 |
| 9 | 7,00 / 6,80 / 1,80 | −14,79 | −14,88 | −0,28 | −0,30 | 8,00–10,72 |
| 10 | 6,61 / 6,41 / 1,80 | −13,49 | −13,46 | −0,34 | −0,35 | 8,24–11,34 |
| 11 | 6,24 / 6,04 / 1,80 | −12,09 | −11,93 | −0,46 | −0,44 | 8,94–11,92 |
| 12 | 5,94 / 5,74 / 1,79 | −10,51 | −10,48 | −0,57 | −0,56 | 9,55–12,00 |

- **Tahmin başarısı:** Hedef frekansta YSA ile CST arasındaki S11 farkı ortalama 0,09, en fazla 0,16 dB.
- **En geniş bant:** 10 GHz tasarımında, 3,1 GHz.
- **En az pay:** 12 GHz tasarımında. S11 = −10,48 dB ile sınıra çok yakın.

Bant yalnızca 8–12 GHz içinde değerlendirildi. Dosyalar: [sonuç tablosu](elektrik/dogrulama/pso_cst_sonuc.csv) · [S11 ve S21 eğrileri](elektrik/dogrulama/pso_cst_egriler.csv)

</details>

<details>
<summary><b>✚ Kudüs Haçı: Model ve Veri</b></summary>
<br>

**Durum:** 300 tasarımlık CST veri kümesi tamamlandı. Vekil model ve PSO sonucu henüz yok.

### 1. Birim hücre
Bakır yüzeyde, kollarının ucunda birer başlık bulunan haç biçiminde bir boşluk vardır.

| Değişken | Anlamı |
|---|---|
| `p` | Birim hücrenin kenar uzunluğu (periyot) |
| `L` | Haçın bir uçtan diğer uca uzunluğu |
| `Lc` | Kol ucundaki başlığın uzunluğu |
| `w` | Yarığın genişliği |

<div align="center">
<img src="elektrik/cst_modelleri/kudus_haci_on.png" alt="Kudüs haçı birim hücrenin CST'de önden görünümü" height="260">
&nbsp;&nbsp;
<img src="elektrik/cst_modelleri/kudus_haci_3b.png" alt="Kudüs haçı birim hücrenin CST'de üç boyutlu görünümü" height="260">
<br>
<em>Kudüs haçı birim hücre: ön çalışma modeli (CST). X bandı modeli aynı şeklin küçük ve tek katmanlı hâlidir.</em>
</div>

### 2. Ön çalışma

| Özellik | Değer |
|---|---|
| Boyutlar | p = 17,86, L = 16, Lc = 8, w = 0,8 mm |
| Alt tabaka | FR-4, kalınlık 3,17 mm |
| Yarık | Alt tabakanın iki yüzünde |
| −3 dB geçirme bandı (CST) | 3,17–3,91 GHz |

Bu model X bandının (8–12 GHz) altında çalışıyordu. Hücre daha sonra küçültülerek ve tek katmana indirilerek X bandına uyarlandı.

### 3. X bandı veri kümesi

Alt tabaka, iletken ve simülasyon aralığı kare yarıkla aynıdır: tek katman, 1,6 mm FR-4, 2–18 GHz, dik geliş.

| Veri kümesi | Sonuç |
|---|---|
| Tamamlanan örnek | 300 / 300 (240 eğitim, 60 test) |
| Enerji kontrolüne takılan örnek | Yok (4–18 GHz) |
| Tepe frekansı aralığı | 7,07–13,62 GHz |
| Tepe noktasındaki S21 | −1,16 ile −0,37 dB arası |

<div align="center">
<img src="gorseller/matlab/hac_s21_300_tasarim.png" alt="300 Kudüs haçı tasarımının 2–18 GHz arasındaki S21 eğrileri" width="650">
<br>
<em>300 Kudüs haçı tasarımının S21 eğrileri. Kesikli çizgiler 8 ve 12 GHz'i gösterir (CST verisi, MATLAB grafiği).</em>
</div>

Hedef frekansta S11 < −10 dB ve S21 > −1 dB şartını birlikte sağlayan tasarım sayısı:

| Hedef (GHz) | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|
| Tasarım sayısı (300 içinde) | 43 | 48 | 54 | 38 | 4 |

- **En geniş bant:** 8,58–10,03 GHz (yaklaşık 1,5 GHz). Boyutlar: p = 7,12, L = 6,90, Lc = 2,67, w = 1,37 mm.
- **Kare yarıkla karşılaştırma:** Kudüs haçının bandı daha dar. Kare yarığın 250 örnekli veri kümesinde en geniş bant 2,78 GHz.
- **Şu anki sınır:** 12 GHz'te şartları yalnızca 4 tasarım sağlıyor. En iyisinde S11 = −10,24 dB.

Dosyalar: [örnek planı](veri/hac_plan.csv) · [özet tablo](veri/hac_ozet.csv) · [S11 ve S21 verisi](veri/hac_veri.mat)

### 4. İş adımları

| Adım | Durum |
|---|---|
| Ön çalışma modeli | Tamamlandı |
| X bandı için parametrik model | Tamamlandı |
| Veri kümesi (MATLAB–CST) | Tamamlandı |
| Vekil model eğitimi | Sırada |
| PSO ve CST doğrulaması | Bekliyor |

<!-- Vekil model ve PSO sonuçları geldikçe Kare Yarık bölümündeki başlıklarla aynı düzende buraya eklenecek -->

</details>

<details>
<summary><b>🏭 Prototip Üretimi ve Ölçüm</b></summary>
<br>

**Durum:** Planlandı. Seçilen tasarım düşük kayıplı bir alt tabaka üzerinde üretilecek ve yankısız odada serbest uzay yöntemiyle ölçülecek. Ölçüm, simülasyon ve model tahmini birlikte karşılaştırılacak.

<!-- GÖRSEL: Üretilen prototip panel -->
<!-- ![Prototip panel](gorseller/prototip.png) -->

<!-- GÖRSEL: Ölçüm düzeneği -->
<!-- ![Ölçüm düzeneği](gorseller/olcum_duzenegi.png) -->

</details>

<details>
<summary><b>📁 Klasör Yapısı ve Çalışma Kuralları</b></summary>
<br>

```text
├── elektrik/      cst_modelleri, teori, dogrulama, uretim_olcum
├── bilgisayar/    otomasyon, vekil_model, arayuz
├── endustri/      ornekleme, optimizasyon, yonetim
├── veri/          ortak veri, tek kopya
├── rapor/         bitirme raporu
└── gorseller/     README görselleri; matlab/ altında rapor grafikleri
```

- Commit etiketleri: `[EE]`, `[CENG]`, `[IE]`
- `veri/` içindeki dosyanın üzerine yazılmaz, yeni sürüm yeni adla eklenir.

</details>

---

## Kullanılan Teknolojiler

| Alan | Araç |
|---|---|
| Elektromanyetik simülasyon | CST Studio Suite 2023 |
| Otomasyon | MATLAB |
| Vekil modeller | Python, Google Colab |
| Sürüm kontrolü | Git, GitHub, VS Code |