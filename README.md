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

Her iki hücre için de veri kümesi, vekil model, PSO ve CST doğrulaması tamamlandı. **PSO'nun önerdiği 11 tasarımın 11'i de hedef frekansta S11 < −10 dB ve S21 > −1 dB şartını sağladı.**

| Birim hücre | CST veri kümesi | Doğrulanan tasarım | En geniş bant |
|---|---|---|---|
| Kare yarık | 250 örnek | 5 / 5 | 8,24–11,34 GHz (3,1 GHz) |
| Kudüs haçı | 300 örnek (+120 ek örnek) | 6 / 6 | 8,19–9,69 GHz (1,5 GHz) |

<div align="center">
<img src="elektrik/dogrulama/pso_cst_grafik.png" alt="Beş PSO tasarımında YSA tahmini ile CST sonucunun karşılaştırması" width="900">
<br>
<em>Kare yarık: PSO tasarımlarında YSA tahmini ve CST sonucu</em>
</div>

<br>

<div align="center">
<img src="elektrik/dogrulama/hac_pso_cst.png" alt="Altı Kudüs haçı PSO tasarımının CST sonuçları" width="900">
<br>
<em>Kudüs haçı: PSO tasarımlarının CST sonuçları</em>
</div>

Doğrulama simülasyonla yapıldı, üretim ve ölçüm henüz yok. Sayısal sonuçlar aşağıdaki **Kare Yarık** ve **Kudüs Haçı** bölümlerinde.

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

### Sorun: Her deneme yeni bir simülasyon

Bir FSS tasarlarken asıl iş, istenen frekansı geçiren boyutları bulmaktır. CST Studio Suite gibi programlar bir hücrenin davranışını ayrıntılı hesaplar, ama boyut her değiştiğinde hesabı baştan yapar. Bizim kare yarık çalışmamızda tek bir tasarımın çözümü ortalama 2 dakikadan uzun sürdü; 250 tasarım yaklaşık 9,7 saat aldı.

Bu süre tek bir deneme için kısa görünür. Ama iyi bir tasarım ararken binlerce aday denemek gerekir. Elle arayan bir tasarımcı ise sonuca büyük ölçüde deneyimiyle ulaşır.

### Çözümümüz: Önce öğren, sonra ara

Simülasyonları rastgele denemelerle değil, baştan planlı bir şekilde yapıyoruz. Sonuçlardan öğrenen vekil model, yeni bir tasarımın S11 ve S21 eğrisini simülasyon yapmadan tahmin ediyor. Optimizasyon binlerce adayı bu modelle deniyor, CST'yi yalnızca en iyi adayları doğrulamak için kullanıyoruz.

Kare yarıkta beş hedef frekans için birer PSO koşusu karşılaştırması:

| | PSO doğrudan CST ile yapılsaydı | Bizim yöntemimiz |
|---|---|---|
| Gereken simülasyon | 9.150 | 255 (250 veri + 5 doğrulama) |
| Yaklaşık süre | 355 saat | 10 saat |

Yani simülasyon sayısı **yaklaşık %97 azalıyor**. Süreler, 250 tasarımın ölçülen hızıyla hesaplandı. Veri bir kez hazırlandıktan sonra yeni bir hedef frekans için yeni eğitim verisi de gerekmiyor.

### Farkımız: Hepsi tek bir akışta

Vekil modelle FSS tasarımı yeni bir fikir değil. Ancak benzer çalışmalar çoğunlukla tek bir hücre şekli ve sabit malzemeyle sınırlı. Biz şunları tek bir akışta birleştirmeyi hedefliyoruz:

| Hedef | Durum |
|---|---|
| En az iki farklı birim hücre | ✅ Kare yarık ve Kudüs haçı |
| S11 ve S21'in tek frekansta değil, bant boyunca tahmin edilmesi | ✅ Tamamlandı |
| Önerilen tasarımların CST ile doğrulanması | ✅ 11 tasarımın 11'i geçti |
| Kullanıcının hedef frekansı girip tasarımı aldığı arayüz | 🔜 Planlandı |
| Malzemenin dielektrik sabitinin ve kalınlığının da değişken olması | 🔜 Planlandı |
| Sonucun prototip ölçümüyle doğrulanması | 🔜 Planlandı |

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
| Kudüs haçı | Veri kümesi, vekil model, PSO ve CST doğrulaması tamamlandı |

Boyutlar, görseller ve sonuçlar aşağıdaki **Kare Yarık** ve **Kudüs Haçı** bölümlerindedir.

### 3. Tasarım hedefi

| Aşama | Bölge | Hedef |
|---|---|---|
| Şimdi | 8–12 GHz içinde seçilen frekans | S11 < −10 dB ve S21 > −1 dB, bu şartları sağlayan bant olabildiğince geniş |
| Sonra | 7 GHz altı ve 13 GHz üstü | S21 < −10 dB, sinyal geçmesin |

### 4. Doğrulama, üretim ve ölçüm
Optimizasyonun önerdiği 11 tasarım (5 kare yarık, 6 Kudüs haçı) CST'de yeniden çözüldü ve hepsi hedefi sağladı. Sonuç dosyaları [`elektrik/dogrulama/`](elektrik/dogrulama/) klasöründedir.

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
**Sorumlu:** Zuhal Güler (lider), Fatma Çelik · **Durum:** İki hücre için de üç model eğitildi ve karşılaştırıldı

- **Girdi:** Birim hücrenin boyutları. İleride malzeme özellikleri de eklenecek.
- **Çıktı:** Frekansa göre S11 ve S21 eğrileri.
- **Denenen modeller:** Yapay sinir ağı (YSA), Gauss süreç regresyonu (GPR) ve rastgele orman.

| Ölçüt | Ne söyler? |
|---|---|
| MAE | Tahminler ortalama ne kadar yanılıyor? |
| RMSE | Büyük hatalar ne kadar etkili? |
| R² | Model verideki değişimi ne kadar açıklıyor? 1'e yakın olması istenir. |
| Tahmin süresi | Model ne kadar hızlı cevap veriyor? |

Karşılaştırma sonuçları **Kare Yarık** ve **Kudüs Haçı** bölümlerindedir. İki hücrede de en düşük hatayı YSA verdi.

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

### 5. Bakır şerit genişliği incelemesi

Komşu yarıklar arasındaki bakır şeridin genişliği `p − a` kadardır. PSO tasarımlarında bu değer 0,2 mm, yani izin verilen en küçük değer çıktı. Şerit genişletilirse tasarımların hâlâ çalışıp çalışmadığını görmek için 24 tasarım daha CST'de çözüldü.

- **Sonuç:** 24 tasarımın 24'ü de hedef frekansta S11 < −10 dB ve S21 > −1 dB şartını sağladı.
- **Bedeli:** Şerit genişledikçe bant daralıyor.

| Hedef (GHz) | Bant, şerit 0,2 mm | Bant, şerit 0,6 mm |
|---|---|---|
| 10 | 3,10 GHz | 2,51 GHz |
| 12 | 2,42 GHz | 1,76 GHz |

- **Tahmin başarısı:** YSA ile CST arasındaki S11 farkı ortalama 0,08, en fazla 0,26 dB.

Dosyalar: [tasarım listesi](endustri/optimizasyon/serit_adaylari.csv) · [MATLAB betiği](bilgisayar/otomasyon/adim20_serit_dogrula.m) · [sonuç tablosu](elektrik/dogrulama/serit_cst_sonuc.csv) · [S11 ve S21 eğrileri](elektrik/dogrulama/serit_cst_egriler.csv)

</details>

<details>
<summary><b>✚ Kudüs Haçı: Model, Veri ve Sonuçlar</b></summary>
<br>

**Durum:** Veri kümesi, vekil model, PSO ve CST doğrulaması tamamlandı.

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

- **Veri kümesindeki en geniş bant:** 8,58–10,03 GHz (yaklaşık 1,5 GHz). Boyutlar: p = 7,12, L = 6,90, Lc = 2,67, w = 1,37 mm.
- **Zor bölge:** 12 GHz'te şartları yalnızca 4 tasarım sağlıyor. En iyisinde S11 = −10,24 dB.

Dosyalar: [örnek planı](veri/hac_plan.csv) · [özet tablo](veri/hac_ozet.csv) · [S11 ve S21 verisi](veri/hac_veri.mat)

**Ek veri kümesi (120 örnek)**

Modelin zayıf kaldığı veya uygun tasarımın az olduğu bölgelere 120 yeni tasarım eklendi. Hepsi CST'de çözüldü ve enerji kontrolünden geçti.

| Bölge | Ek örnek | Neden? |
|---|---|---|
| Dar köşe (`w` ve `p − L` 0,2–0,4 mm) | 45 | Modelin hatası en çok burada yüksekti |
| 8 GHz çevresi | 35 | YSA ile CST arasındaki fark en çok burada çıktı |
| 12 GHz çevresi | 40 | Şartları sağlayan yalnızca 4 tasarım vardı |

- **Toplam:** 420 örnek (340 eğitim, ilk 60 test, 20 yeni test). Yeni test örnekleri `test_ek` adıyla ayrı tutulur.
- **12 GHz:** Şartları sağlayan tasarım sayısı 4'ten 19'a çıktı.
- **Tasarım kazancı az:** 12 GHz'te en iyi S11 −10,38 dB, PSO tasarımında −10,35 dB. Yani PSO, yeni örneklerin en iyisine çok yakın bir sonuç bulmuştu.
- **Ön kontrol (GPR):** Aynı ayarlarla eğitilen GPR'de ilk 60 test tasarımının ortalama S11 hatası 0,18'den 0,14 dB'ye indi.

**Aşağıdaki vekil model ve PSO sonuçları ilk 300 örnekle elde edildi.** YSA yeni veriyle henüz yeniden eğitilmedi, bu iş bahar döneminde yapılacak.

Dosyalar: [ek örnek planı](veri/hac_ek_plan.csv) · [ek özet tablo](veri/hac_ek_ozet.csv) · [420 örneklik veri](veri/hac_veri_v2.mat)

### 4. Vekil model sonuçları

Kare yarığın modeli bu hücrede kullanılamaz, bu yüzden modeller Kudüs haçı verisiyle yeniden eğitildi. Modele `p` yerine `p − L` verildi. Eğitimde kullanılmayan 60 test tasarımında, 8–12 GHz aralığındaki ortalama hata (MAE):

| Model | S11 (dB) | S21 (dB) |
|---|---|---|
| **YSA (5 ağın ortalaması)** | **0,093** | **0,069** |
| YSA (tek ağ) | 0,112 | 0,083 |
| GPR | 0,184 | 0,150 |
| Rastgele orman | 1,364 | 0,871 |

En düşük hatayı 5 YSA'nın ortalaması verdi, PSO'da bu model kullanıldı.

### 5. PSO tasarımlarının CST doğrulaması

12 GHz zor bir hedef olduğu için orada iki aday denendi.

| Hedef (GHz) | p / L / Lc / w (mm) | YSA S11 (dB) | CST S11 (dB) | YSA S21 (dB) | CST S21 (dB) | Şartları sağlayan bant (GHz) |
|---|---|---|---|---|---|---|
| 8 | 7,59 / 7,39 / 3,37 / 1,40 | −16,99 | −16,19 | −0,23 | −0,37 | 8,00–8,76 |
| 9 | 6,30 / 6,10 / 3,17 / 1,12 | −14,76 | −14,52 | −0,38 | −0,43 | 8,19–9,69 |
| 10 | 6,34 / 6,10 / 2,71 / 1,22 | −12,96 | −13,01 | −0,50 | −0,49 | 9,25–10,72 |
| 11 | 6,31 / 6,11 / 2,37 / 1,40 | −11,69 | −11,67 | −0,55 | −0,56 | 10,12–11,55 |
| 12 (aday 1) | 6,31 / 6,11 / 1,83 / 1,40 | −10,40 | −10,32 | −0,67 | −0,69 | 11,25–12,00 |
| 12 (aday 2) | 5,91 / 5,54 / 2,41 / 1,23 | −10,36 | −10,35 | −0,68 | −0,68 | 11,37–12,00 |

- **Tahmin başarısı:** Hedef frekansta YSA ile CST arasındaki S11 farkı ortalama 0,20, en fazla 0,80 dB. En büyük fark 8 GHz tasarımında.
- **En geniş bant:** 9 GHz tasarımında, 1,5 GHz.
- **En az pay:** 12 GHz tasarımlarında. S11 yaklaşık −10,3 dB ile sınıra çok yakın.
- **12 GHz seçimi:** Aday 2. Başarımı aday 1 ile neredeyse aynı, `p − L` ise 0,20 yerine 0,37 mm olduğu için üretimi daha kolay.

Bant yalnızca 8–12 GHz içinde değerlendirildi. Üretim ve ölçüm henüz yok. Dosyalar: [sonuç tablosu](elektrik/dogrulama/hac_pso_cst_sonuc.csv) · [S11 ve S21 eğrileri](elektrik/dogrulama/hac_pso_cst_egriler.csv)

### 6. Kare yarıkla karşılaştırma

CST'de doğrulanan PSO tasarımları (12 GHz'te Kudüs haçının seçilen 2. adayı):

| Hedef (GHz) | Kare yarık S11 (dB) | Kudüs haçı S11 (dB) | Kare yarık bant (GHz) | Kudüs haçı bant (GHz) |
|---|---|---|---|---|
| 8 | −16,95 | −16,19 | 1,5 | 0,8 |
| 9 | −14,88 | −14,52 | 2,7 | 1,5 |
| 10 | −13,46 | −13,01 | 3,1 | 1,5 |
| 11 | −11,93 | −11,67 | 3,0 | 1,4 |
| 12 | −10,48 | −10,35 | 2,4 | 0,6 |

İki hücre de şartları sağlıyor. Kare yarık beş hedefin hepsinde daha düşük yansıma ve daha geniş bant veriyor.

</details>

<details>
<summary><b>🎨 Kendi Tasarladığımız Hücreler</b></summary>
<br>

Ana çalışmadaki iki hücrenin yanında, FSS'nin davranışını öğrenmek için ikimiz de birer özgün hücre çizip CST'de çözdük. Bu hücrelerde LHS, vekil model ve PSO kullanılmadı.

| | Diatom esinli hücre | Piksel desenli hücre |
|---|---|---|
| **Tasarlayan** | Fatma Çelik | Zuhal Güler |
| **Fikir** | Diatom adı verilen alglerin kabuklarından esinlenen yarık tipi hücre | Küçük kare metal parçalardan oluşan simetrik desen |
| **Ne öğrendik?** | Yarık tipi hücre X bandını geçirebiliyor; eğik gelişte açı büyüdükçe kayıp değişiyor | Metal desen rezonansta dalgayı yansıtıyor; X bandını geçirmek için yarık tipi hücre daha uygun |

Bu hücreler ayrıca yayımlanmak üzere çalışıldığı için görselleri, boyutları ve sonuçları şimdilik burada paylaşılmıyor.

</details>

<details>
<summary><b>📄 Raporlarımız</b></summary>
<br>

| Rapor | Kapsamı |
|---|---|
| Senior Design Project I | Üç mühendislik alanının ortak dönem sonu raporu |
| Endüstri Mühendisliği | Deney tasarımı, model karşılaştırması ve PSO |
| Elektrik-Elektronik Mühendisliği | Radomlar, FSS teorisi ve diatom esinli hücre |

Raporların tam metni bu depoda paylaşılmıyor. İncelemek için ekiple iletişime geçebilirsiniz.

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
├── rapor/         rapor klasörü (tam metinler paylaşılmaz)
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
