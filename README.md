# GİB Kart Doldurma

[dijital.gib.gov.tr](https://dijital.gib.gov.tr) üzerinden vergi öderken kart formu, tarayıcının kayıtlı kartları otomatik doldurmasına izin vermiyor; tarayıcı kart yerine parola öneriyor. Bu küçük eklenti formu düzeltir, böylece Safari ve Chrome kayıtlı kartlarınızı her zamanki gibi önerir.

> **Resmi bir ürün değildir.** Gelir İdaresi Başkanlığı ile hiçbir bağlantısı yoktur.

- **Kart bilgilerinizi saklamaz, hiçbir yere göndermez.** Doldurma işini tarayıcınız yapar; eklenti yalnızca form alanlarını tarayıcıya doğru tanıtır.
- **Yalnızca ödeme formunda çalışır** (`spos.gib.gov.tr`). Başka hiçbir siteye erişmez.
- **Kodu kısa ve açıktır.** Tamamı [`extension`](extension) klasöründedir.

## Hangisini yüklemeliyim?

| Kartınız nerede kayıtlı? | Kullanacağınız tarayıcı |
|---|---|
| iCloud / Safari | [Safari](#safari-mac) |
| Chrome / Google hesabı | [Chrome](#chrome-mac-windows-linux) |

Zaten Tampermonkey, Violentmonkey veya Userscripts kullanıyorsanız eklenti yerine [userscript](#userscript) sürümünü de kurabilirsiniz.

Chrome, iCloud'da kayıtlı kartları göremez; iCloud Passwords eklentisi de bunu değiştirmez. Chrome'da kullanmak için kartınızın Chrome'da kayıtlı olması gerekir.

iPhone ve iPad şu an desteklenmiyor.

## Safari (Mac)

Safari 18 veya üzeri gerekir.

1. [**GIBKart-Safari.zip**](https://github.com/keremerkan/GIBKart/releases/latest/download/GIBKart-Safari.zip) dosyasını indirin ve çift tıklayarak açın.
2. Çıkan **GIBKart** uygulamasını **Uygulamalar** klasörüne taşıyın.
3. Uygulamayı açın. macOS, internetten indirildiği için onay isterse **Aç**'ı seçin.
4. Uygulamadaki **Safari Genişletme Ayarlarını Aç** düğmesine tıklayın ve listede **GİB Kart Doldurma**'yı işaretleyin. Uygulamayı artık kapatabilirsiniz, ama silmeyin; silerseniz eklenti de gider.
5. Safari'de ödeme sayfasında kart formuna gelin. Safari, eklentinin `spos.gib.gov.tr` sitesine erişmesi için izin isterse izin verin. İzin sorusu çıkmazsa araç çubuğundaki eklenti simgesine tıklayın.
6. Sayfayı yenileyip kart formuna yeniden gelin ve **Kart Numarası** alanına tıklayın.

## Chrome (Mac, Windows, Linux)

Chrome 111 veya üzeri gerekir. Eklenti Chrome Web Mağazası'nda olmadığı için elle yüklenir:

1. [**GIBKart-Chrome.zip**](https://github.com/keremerkan/GIBKart/releases/latest/download/GIBKart-Chrome.zip) dosyasını indirin ve açın (Windows'ta sağ tıklayıp **Tümünü ayıkla**).
2. Çıkan **GIBKart-Chrome** klasörünü kalıcı bir yere, örneğin Belgeler'e taşıyın. Chrome eklentiyi her açılışta bu klasörden okur; klasörü silerseniz eklenti çalışmaz.
3. Chrome'un adres çubuğuna `chrome://extensions` yazıp Enter'a basın.
4. Sağ üstteki **Geliştirici modu**'nu açın.
5. **Paketlenmemiş öğe yükle**'ye tıklayın ve **GIBKart-Chrome** klasörünü seçin. İçinde `manifest.json` dosyası bulunan klasörü seçmelisiniz.
6. Ödeme sayfası açıksa yenileyin, kart formuna yeniden gelin ve **Kart Numarası** alanına tıklayın.

Kartınız Chrome'da kayıtlı değilse `chrome://settings/payments` sayfasından ekleyebilirsiniz.

## Userscript

Eklentiyle aynı koddur, bir userscript yöneticisiyle çalışır: Chrome, Edge ve Firefox'ta [Tampermonkey](https://www.tampermonkey.net/) veya [Violentmonkey](https://violentmonkey.github.io/), Safari'de [Userscripts](https://apps.apple.com/app/userscripts/id1463298887).

1. Yöneticiyi kurun. Chrome'da Tampermonkey için eklentinin ayrıntılarında **Kullanıcı komut dosyalarına izin ver** seçeneğini açmanız gerekebilir.
2. [**GIBKart.user.js**](https://github.com/keremerkan/GIBKart/releases/latest/download/GIBKart.user.js) bağlantısını açın ve yöneticinin gösterdiği sayfada **Yükle**'ye tıklayın.
3. Ödeme sayfası açıksa yenileyin, kart formuna yeniden gelin ve **Kart Numarası** alanına tıklayın.

Eklentiyi de kurduysanız ikisinden birini kapatın.

## Çalışmıyorsa

- **Hiçbir şey değişmediyse** ödeme sayfasını tamamen yenileyip kart formuna baştan gelin. Eklenti, yüklenmeden önce açılmış bir formu düzeltemez.
- **Safari kart önermiyorsa** Safari → Ayarlar → Otomatik Doldur bölümünde kredi kartlarının açık olduğuna ve eklentinin `spos.gib.gov.tr` için izni olduğuna bakın.
- **Chrome kart önermiyorsa** kartınızın Chrome'da kayıtlı olduğuna bakın. Bir parola yöneticisi eklentisi araya giriyorsa geçici olarak kapatıp deneyin.
- **CVV dolmuyorsa** tarayıcınız onu kaydetmemiş olabilir; elle girin.
- **Yabancı kartlar:** Yalnızca **Yurtiçi Kartlar** sekmesi destekleniyor.

Ödemeden önce doldurulan bilgileri her zaman kontrol edin. Sorun devam ederse [bildirin](https://github.com/keremerkan/GIBKart/issues); **kart bilgilerinizi veya dolu formun ekran görüntüsünü paylaşmayın**.

## Güncelleme ve kaldırma

Eklenti kendiliğinden güncellenmez (userscript, yöneticiniz izin veriyorsa yeni sürümleri kendisi alır). Yeni sürümler [Releases](https://github.com/keremerkan/GIBKart/releases) sayfasında yayımlanır.

- **Safari:** Yeni uygulamayı eskisinin üzerine kopyalayıp bir kez açın. Kaldırmak için uygulamayı silin.
- **Chrome:** Klasörün içeriğini yenisiyle değiştirip `chrome://extensions` sayfasında eklentinin yenile düğmesine basın. Kaldırmak için aynı sayfada **Kaldır**'a tıklayın.
- **Userscript:** Güncellemeyi elle yapmak için yükleme bağlantısını yeniden açın. Kaldırmak için yöneticinin panelinden silin.

Güvenliğiniz için yalnızca bu sayfadan indirin.

## In English

A small, unofficial Safari and Chrome extension (also available as a userscript) that makes the browser's own card autofill work in the payment step of the Turkish Revenue Administration's site. It never stores or sends card data and only runs on `spos.gib.gov.tr`. How it works and how to build it: [DEVELOPMENT.md](DEVELOPMENT.md).

## Lisans

[MIT](LICENSE)
