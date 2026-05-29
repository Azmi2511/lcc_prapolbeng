---
name: Tunas Unggul
colors:
  surface: '#161311'
  surface-dim: '#161311'
  surface-bright: '#3d3836'
  surface-container-lowest: '#110d0c'
  surface-container-low: '#1f1b19'
  surface-container: '#231f1d'
  surface-container-high: '#2e2927'
  surface-container-highest: '#393431'
  on-surface: '#eae1dd'
  on-surface-variant: '#d6c3ba'
  inverse-surface: '#eae1dd'
  inverse-on-surface: '#342f2d'
  outline: '#9e8d85'
  outline-variant: '#51443e'
  surface-tint: '#f7b999'
  primary: '#f7b999'
  on-primary: '#4c2610'
  primary-container: '#633921'
  on-primary-container: '#dfa384'
  inverse-primary: '#825339'
  secondary: '#fff9ef'
  on-secondary: '#3a3000'
  secondary-container: '#ffdb3c'
  on-secondary-container: '#725f00'
  tertiary: '#00e1ab'
  on-tertiary: '#003828'
  tertiary-container: '#004e39'
  on-tertiary-container: '#00c998'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#ffdbca'
  primary-fixed-dim: '#f7b999'
  on-primary-fixed: '#321201'
  on-primary-fixed-variant: '#673c24'
  secondary-fixed: '#ffe16d'
  secondary-fixed-dim: '#e9c400'
  on-secondary-fixed: '#221b00'
  on-secondary-fixed-variant: '#544600'
  tertiary-fixed: '#36ffc4'
  tertiary-fixed-dim: '#00e1ab'
  on-tertiary-fixed: '#002116'
  on-tertiary-fixed-variant: '#00513c'
  background: '#161311'
  on-background: '#eae1dd'
  surface-variant: '#393431'
typography:
  headline-xl:
    fontFamily: Montserrat
    fontSize: 48px
    fontWeight: '800'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Montserrat
    fontSize: 32px
    fontWeight: '700'
    lineHeight: '1.2'
  headline-md:
    fontFamily: Montserrat
    fontSize: 24px
    fontWeight: '700'
    lineHeight: '1.2'
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-timer:
    fontFamily: JetBrains Mono
    fontSize: 40px
    fontWeight: '700'
    lineHeight: '1'
    letterSpacing: 0.05em
  label-caps:
    fontFamily: Montserrat
    fontSize: 12px
    fontWeight: '700'
    lineHeight: '1'
    letterSpacing: 0.1em
  headline-xl-mobile:
    fontFamily: Montserrat
    fontSize: 32px
    fontWeight: '800'
    lineHeight: '1.1'
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  base: 8px
  gutter: 16px
  margin-mobile: 20px
  margin-desktop: 40px
  container-max: 1280px
---

## Brand & Style
Sistem desain ini menangkap esensi kepanduan (Pramuka) yang disiplin, tangguh, dan berjiwa petualang, namun dikemas dalam estetika manajemen acara modern yang profesional. Fokus utamanya adalah fungsionalitas tinggi dan keterbacaan cepat dalam situasi lapangan atau kompetisi yang dinamis.

Gaya visual yang diusung adalah **High-Contrast Modern** dengan sentuhan **Tactile**. Penggunaan ruang yang berani, tipografi yang otoriter, dan elemen UI yang memiliki bobot fisik menciptakan kesan keandalan. Meskipun terinspirasi dari elemen tradisional seperti kayu dan seragam cokelat, desain tetap terasa futuristik melalui penggunaan aksen pendar neon pada elemen kritis seperti pengukur waktu dan status aktif.

**Respon Emosional:**
*   Disiplin dan Terstruktur
*   Siaga dan Responsif
*   Bangga dan Berwibawa
*   Modern namun Berakar pada Tradisi

## Colors
Palet warna didominasi oleh hierarki warna Pramuka yang autentik dengan penyesuaian untuk kontras layar digital.

*   **Primary (Cokelat Pramuka):** `#633921`. Digunakan sebagai warna identitas utama pada header, elemen brand, dan aksi primer.
*   **Secondary (Golden Yellow):** `#FFD700`. Warna aksen untuk elemen penting, medali, skor tertinggi, dan status "Penting". Memberikan kontras tinggi di atas latar belakang gelap.
*   **Neutral (Dark Wood):** `#1A1614`. Digunakan sebagai latar belakang utama (surface) untuk menciptakan kedalaman dan kesan profesional.
*   **Accent (Neon Glow):** `#00FFC2`. Warna fungsional khusus untuk timer dan indikator aktif guna memberikan visibilitas maksimal dalam kondisi cahaya rendah.

## Typography
Tipografi dipilih untuk menunjukkan otoritas dan kejelasan.

1.  **Montserrat (Headings):** Digunakan untuk semua judul besar. Karakter geometrisnya memberikan kesan kokoh dan formal. Gunakan *Heavy* atau *ExtraBold* untuk judul utama guna menciptakan hierarki yang jelas.
2.  **Plus Jakarta Sans (UI/Body):** Font sans-serif yang lebih modern dan hangat untuk keterbacaan teks panjang dan elemen antarmuka standar.
3.  **JetBrains Mono (Data/Timer):** Digunakan khusus untuk angka, skor, dan timer. Sifat monospaced memastikan angka tidak bergeser saat nilai berubah, sangat penting untuk fungsionalitas stopwatch atau skor real-time.

Semua judul dalam huruf kapital (All-caps) sangat disarankan untuk label kategori guna memperkuat kesan militeristik/organisasi.

## Layout & Spacing
Sistem ini menggunakan **Fixed Grid** untuk desktop untuk menjaga integritas struktural, dan **Fluid Grid** untuk mobile guna fleksibilitas di lapangan.

*   **Grid:** Menggunakan sistem 12 kolom pada desktop dengan *gutter* yang lebar (24px) untuk memisahkan kartu informasi dengan jelas.
*   **Rhythm:** Kelipatan 8px digunakan untuk semua margin dan padding.
*   **Density:** Gunakan padding yang luas pada kartu skor, namun padding yang sangat ketat pada daftar peserta untuk memaksimalkan informasi dalam satu layar.

## Elevation & Depth
Hierarki visual dalam desain ini tidak menggunakan bayangan lembut tradisional, melainkan menggunakan:

1.  **Tonal Layering:** Menggunakan variasi tingkat kegelapan cokelat dan hitam kayu untuk memisahkan latar belakang dengan kontainer.
2.  **Hard Strokes:** Garis tepi (border) tipis (1px) dengan warna yang sedikit lebih terang dari latar belakang untuk mendefinisikan bentuk elemen tanpa kesan melayang yang berlebihan.
3.  **Neon Bloom:** Elemen aktif seperti timer atau tombol "Mulai" menggunakan efek pendar luar (outer glow) tipis dengan warna aksen untuk memberikan kesan kedalaman berbasis cahaya.

## Shapes
Bentuk yang digunakan cenderung tegas namun tidak tajam (Soft).

*   **Elemen Standar:** Radius 4px (`rounded-sm`) hingga 8px (`rounded-lg`) digunakan untuk menjaga tampilan tetap modern namun tetap memiliki disiplin bentuk.
*   **Tactile Buttons:** Menggunakan radius yang sedikit lebih besar (12px) untuk memberikan area sentuh yang nyaman pada perangkat seluler.
*   **Visual Motif:** Sudut 45 derajat (beveled corners) dapat digunakan sebagai elemen dekoratif pada header kartu skor untuk memperkuat estetika lencana kepanduan.

## Components

**1. Large Tactile Buttons:**
Tombol harus memiliki tinggi minimal 56px untuk penggunaan mobile. Menggunakan warna dasar `primary_color` dengan border bawah 4px yang lebih gelap untuk memberikan efek fisik "bisa ditekan". Teks menggunakan Montserrat Bold, All-caps.

**2. Score Cards:**
Kartu informasi dengan latar belakang `neutral_color` yang lebih terang dari base background. Menampilkan angka skor besar di sisi kanan menggunakan `secondary_color` (Golden Yellow). Gunakan border-left setebal 4px dengan warna kategori (misal: merah untuk gagal, hijau untuk lulus).

**3. Neon-Glow Timers:**
Komponen pusat perhatian. Angka monospaced besar dengan warna `tertiary_color` (Neon Mint). Berikan efek `drop-shadow` pendar warna yang sama dengan opasitas 30% untuk mensimulasikan layar digital di malam hari.

**4. Chips & Badges:**
Elemen kecil berbentuk kapsul untuk status (Lunas, Hadir, Juara). Menggunakan outline tipis tanpa isi (ghost style) untuk menjaga kebersihan visual, kecuali untuk status pemenang yang menggunakan fill warna emas.

**5. Input Fields:**
Gaya minimalis dengan border bawah saja saat diam, dan berubah menjadi border penuh dengan pendar tipis saat fokus. Label selalu berada di atas input dalam format All-caps kecil.

**6. Leaderboard List:**
Daftar baris dengan zebra-striping (perbedaan warna latar antar baris) yang sangat halus. Nama peserta menggunakan font `body-lg` berbobot tebal untuk keterbacaan instan.