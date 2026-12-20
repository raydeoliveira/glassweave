# GlassWeave · 3D

[English](../README.md) · [简体中文](#zh-cn) · [Español](#es) · [Português (Brasil)](#pt-br) · [Français](#fr) · [日本語](#ja) · [Deutsch](#de) · [Русский](#ru) · [한국어](#ko) · [العربية](#ar)

<a id="zh-cn"></a>

## 简体中文

[在浏览器中测试 3D 显示效果](https://raydeoliveira.github.io/glassweave/)

[XREAL One 系列](https://tutorials.xreal.com/zh-CN/docs/glasses/one-series/osd/3d-mode/)的全宽左右模式对应 Full SBS，半宽左右模式对应 Half SBS。

[下载立体测试页](../examples/stereo-check.html)，点击 GitHub 的下载原始文件按钮，在浏览器中打开保存的 HTML。选择与眼镜或投影仪相同的 3D 格式。也可以直接下载 [Full SBS 测试图](../examples/full-sbs.png)。

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

在设备上开启 3D 模式后，左眼应看到 L，右眼应看到 R。若圆形变成椭圆，请核对全宽和半宽模式。以上命令适用于已安装 Homebrew 的 Apple 芯片 Mac 或 x86_64 Linux，模拟结果为 `Odyssey 3D G90XF`。不会切换镜片，内置配置尚未在实体显示器上验证。

<a id="es"></a>

## Español

[Abrir la prueba 3D en el navegador](https://raydeoliveira.github.io/glassweave/)

[Descarga la prueba 3D](../examples/stereo-check.html) con **Download raw file** y abre el HTML en el navegador. Elige el mismo formato en la pantalla y en la página. También puedes usar la [imagen Full SBS](../examples/full-sbs.png).

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

En modo 3D, el ojo izquierdo debe ver la L y el derecho la R. Si el círculo se ve ovalado, comprueba el formato. Con Homebrew en un Mac con chip de Apple o en Linux x86_64, los comandos simulan un `Odyssey 3D G90XF` sin cambiar la pantalla. Los perfiles aún no se han probado en monitores físicos.

<a id="pt-br"></a>

## Português (Brasil)

[Abrir o teste 3D no navegador](https://raydeoliveira.github.io/glassweave/)

O [manual da Epson para o PowerLite Home Cinema 750HD](https://files.support.epson.com/htmldocs/plhc750/plhc750ug7/source/product_info/concepts/projector_features_plhc750hd.html) indica os formatos lado a lado e superior e inferior. Confira a resolução e a frequência aceitas pelo projetor.

[Baixe o teste 3D](../examples/stereo-check.html) em **Download raw file** e abra o HTML no navegador. Escolha o mesmo formato na página e no aparelho. Se o projetor usa duas imagens sobrepostas de meia altura, abra o [teste Half TAB](../examples/half-tab.png).

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

No modo 3D, o olho esquerdo deve ver L e o direito, R. Se o círculo parecer oval, confira o formato. Com Homebrew em um Mac com chip da Apple ou Linux x86_64, os comandos simulam um `Odyssey 3D G90XF` sem alterar a tela. Os perfis ainda não foram testados em monitores físicos.

<a id="fr"></a>

## Français

[Ouvrir le test 3D dans le navigateur](https://raydeoliveira.github.io/glassweave/)

[Téléchargez le test 3D](../examples/stereo-check.html) avec **Download raw file** et ouvrez le fichier HTML dans votre navigateur. Choisissez le même format sur la page et sur l’écran. Vous pouvez aussi utiliser [la mire Full SBS](../examples/full-sbs.png).

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

En mode 3D, l’œil gauche doit voir le L et le droit le R. Si le cercle paraît ovale, vérifiez le format. Avec Homebrew sur Mac à puce Apple ou Linux x86_64, ces commandes simulent un `Odyssey 3D G90XF` sans modifier l’écran. Aucun profil n’a été validé sur un moniteur physique.

<a id="ja"></a>

## 日本語

[ブラウザーで3D表示をテストする](https://raydeoliveira.github.io/glassweave/)

[3D テストページ](../examples/stereo-check.html)を **Download raw file** で保存し、ブラウザーで開きます。機器と同じ 3D 形式を選び、機器側で 3D 表示を有効にします。片目ずつ閉じて、左目で L、右目で R が見えることを確認してください。円が楕円に見えたら、表示形式と縦横比を確認します。

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

Apple シリコン搭載の Mac または x86_64 Linux で Homebrew を使う例です。表示される `Odyssey 3D G90XF` はシミュレーション結果です。画面設定は変更しません。各プロファイルは実機では未検証です。

<a id="de"></a>

## Deutsch

[3D-Test im Browser öffnen](https://raydeoliveira.github.io/glassweave/)

Speichere die [3D-Testseite](../examples/stereo-check.html) mit **Download raw file** und öffne sie im Browser. Wähle auf der Seite und am Gerät dasselbe 3D-Format. Schalte am Gerät den 3D-Modus ein. Decke jeweils ein Auge ab. Links solltest du L sehen, rechts R. Wirkt der Kreis oval, prüfe Format und Seitenverhältnis.

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

Die Befehle verwenden Homebrew auf einem Mac mit Apple-Chip oder unter Linux x86_64. Die Simulation meldet `Odyssey 3D G90XF` und ändert keine Einstellungen. Die Profile wurden noch an keinem echten Monitor geprüft.

<a id="ru"></a>

## Русский

[Открыть 3D-тест в браузере](https://raydeoliveira.github.io/glassweave/)

Сохраните [страницу проверки 3D](../examples/stereo-check.html) кнопкой **Download raw file** и откройте файл в браузере. Выберите одинаковый формат на странице и на устройстве. Включите режим 3D на устройстве. Поочерёдно закрывайте глаза. Левым глазом должна быть видна буква L, правым — R. Если круг выглядит овальным, проверьте формат и пропорции изображения.

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

Команды используют Homebrew на Mac с чипом Apple или Linux x86_64. В режиме имитации появится `Odyssey 3D G90XF`. Настройки экрана не изменятся. Профили ещё не проверены на реальных мониторах.

<a id="ko"></a>

## 한국어

[브라우저에서 3D 표시 테스트하기](https://raydeoliveira.github.io/glassweave/)

**Download raw file** 버튼으로 [3D 테스트 페이지](../examples/stereo-check.html)를 저장하고 브라우저에서 여세요. 페이지와 기기에서 같은 3D 형식을 선택한 뒤 기기의 3D 모드를 켜세요. 한쪽 눈씩 감았을 때 왼쪽 눈에는 L, 오른쪽 눈에는 R이 보여야 합니다. 원이 타원으로 보이면 형식과 화면 비율을 확인하세요.

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

Apple Silicon Mac 또는 x86_64 Linux에서 Homebrew를 사용하는 예입니다. 시뮬레이션 결과에 `Odyssey 3D G90XF`가 표시됩니다. 화면 설정은 바뀌지 않습니다. 아직 실제 모니터에서 검증한 프로필은 없습니다.

<a id="ar"></a>

## العربية

[فتح اختبار العرض ثلاثي الأبعاد في المتصفح](https://raydeoliveira.github.io/glassweave/)

يدعم جهاز العرض [Epson EH-TW7100](https://www.epson-middleeast.com/en/projectors/home/entertainment/eh-tw7100-with-hc-lamp-warranty-v11h959040) صورتين متجاورتين أو إحداهما فوق الأخرى. تأكد من أن دقة الإشارة ومعدل التحديث يتوافقان مع دليل الجهاز.

[نزّل صفحة اختبار العرض](../examples/stereo-check.html) بالضغط على **Download raw file** وافتح ملف HTML في المتصفح. اختر التنسيق نفسه في الصفحة وعلى الشاشة. يمكنك أيضًا استخدام [صورة Full SBS](../examples/full-sbs.png).

```sh
brew install raydeoliveira/tap/glassweave
glassweave probe --fixture samsung-odyssey-3d --json
```

بعد تفعيل الوضع ثلاثي الأبعاد على الجهاز يجب أن ترى حرف L بالعين اليسرى وحرف R باليمنى. إذا بدت الدائرة بيضاوية فتحقق من التنسيق. تستخدم الأوامر Homebrew على أجهزة Mac بمعالج Apple أو Linux x86_64 لمحاكاة شاشة `Odyssey 3D G90XF` دون تغيير إعدادات الشاشة. لم تُختبر ملفات التعريف على شاشات فعلية.
