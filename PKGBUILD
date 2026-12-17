# Maintainer: mikhailde

pkgname=burpsuite-professional
pkgver=2026.12.4
pkgrel=1
pkgdesc="Burp Suite Professional for Arch Linux (community maintained, requires loader)"
arch=('any')
url="https://portswigger.net/burp/pro"
license=('custom:Proprietary')
depends=('java-runtime-openjdk>=21' 'hicolor-icon-theme')

source=(
  "burpsuite-${pkgver}.jar::https://portswigger-cdn.net/burp/releases/download?product=desktop&version=${pkgver}&type=Jar"
  "loader.jar"
  "icon.svg"
  "${pkgname}.desktop"
  "${pkgname}.sh"
)
sha256sums=('52c8562165b23322092c1e670966a342f430e8131eec811bf90cd70530dac87c'
            '671781ec9784e91ef947a0b1ff3f10790fe315c83d6c3d82166d8a1d10f5799d'
            '8777077ed5b1809c8adde4c056a315f8ec8f1b79f4c4c0e60eb3582c4d7ab71d'
            'c92a9a6fc89af7d8eaf805ea4d255c32b86242851546eaec0e81879ef92062d1'
            'e9b84fd1286d78d6e3d0c93574d083d69ed208b34c730d0c8e64bd0d0adb0684')

package() {
  install -Dm644 "burpsuite-${pkgver}.jar" "${pkgdir}/opt/${pkgname}/burpsuite_pro.jar"
  install -m644 "loader.jar" "${pkgdir}/opt/${pkgname}/loader.jar"

  install -Dm755 "${pkgname}.sh" "${pkgdir}/usr/bin/${pkgname}"
  install -Dm644 "${pkgname}.desktop" "${pkgdir}/usr/share/applications/${pkgname}.desktop"
  install -Dm644 "icon.svg" "${pkgdir}/usr/share/icons/hicolor/scalable/apps/${pkgname}.svg"

  install -dm755 "${pkgdir}/usr/share/licenses/${pkgname}"
  cat > "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE" <<EOF
Burp Suite Professional is proprietary software owned by PortSwigger Ltd.
Use of this software is subject to PortSwigger's End User License Agreement (EULA).
EOF
}
