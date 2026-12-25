# AktifSDK (iOS)

AktifSDK'nın Swift Package Manager paketi. SDK, derlenmiş `AktifSDK.xcframework` olarak dağıtılır.

## Gereksinimler

- iOS 15 ve üstü
- Bu repoya okuma erişimi
- Paket sunucusu için size iletilen kullanıcı adı ve şifre

## Kurulum

### 1. Paket sunucusu erişimi

Xcode, xcframework'ü şifre korumalı bir sunucudan indirir ve giriş bilgisini `~/.netrc` dosyasından okur. Dosyaya şunu ekleyin:

```
machine build.tradesoft.com.tr
login <kullanıcı adı>
password <şifre>
```

Dosyayı yalnızca kendi kullanıcınızın okuyabileceği hale getirin:

```bash
chmod 600 ~/.netrc
```

Bu adım, projeyi derleyen CI makinelerinde de gereklidir. Kullanıcı adını ve şifreyi projenize ya da git'e eklemeyin.

### 2. Paketi ekleme

Xcode'da **File → Add Package Dependencies…** ile şu adresi ekleyin, **Exact Version** seçip size bildirilen sürümü yazın:

```
https://github.com/tsngmobile/nextgen-ios-aktif
```

`AktifSDK` ürününü uygulama hedefinize ekleyin.

### 3. Kullanım

```swift
import AktifSDK
```

## Sorun giderme

- **İndirme 401 veriyor:** `~/.netrc` içindeki sunucu adını, kullanıcı adını ve şifreyi kontrol edin.
- **İndirme 403 veriyor:** `~/.netrc` içindeki kullanıcının bu pakete erişimi yok. Dosyada aynı sunucu için başka bir kullanıcı kayıtlıysa onun yerine size bu paket için iletilen kullanıcıyı yazın.
- **Checksum uyuşmuyor:** Xcode'da **File → Packages → Reset Package Caches** çalıştırın.
