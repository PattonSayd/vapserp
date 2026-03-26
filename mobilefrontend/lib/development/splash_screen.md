flutter_native_splash:
  # Этот пакет генерирует нативный код для кастомизации стандартного белого экрана загрузки Flutter
  # с фоновым цветом и изображением-заставкой.
  # Настройте параметры ниже и выполните в терминале следующую команду:
  # dart run flutter_native_splash:create
  # Чтобы восстановить стандартный белый экран загрузки Flutter, выполните:
  # dart run flutter_native_splash:remove

  # ВАЖНО: Эти параметры не влияют на настройку Android 12 и новее, поскольку там
  # экран загрузки обрабатывается иначе. Android 12+ нужно настраивать отдельно в секции android_12 ниже.

  # color или background_image — обязательный параметр. Используйте color для задания
  # фонового цвета экрана загрузки. Используйте background_image для задания фонового
  # изображения в формате PNG (например, градиент). Изображение будет растянуто на весь экран.
  # Можно использовать только один параметр: либо color, либо background_image.
  color: "#42a5f5"
  #background_image: "assets/background.png"

  # Ниже перечислены необязательные параметры. Чтобы активировать параметр,
  # уберите символ # в начале строки.

  # Параметр image задаёт изображение-заставку. Это должен быть PNG-файл,
  # подготовленный для плотности 4x.
  #image: assets/splash.png

  # Параметр branding позволяет указать логотип (брендинг), отображаемый на экране загрузки.
  # Это должен быть PNG-файл. Поддерживается на Android, iOS и Web.
  # Для Android 12 см. секцию android_12.
  #branding: assets/dart.png

  # Чтобы разместить брендинг внизу, используйте значения: bottom, bottomRight, bottomLeft.
  # По умолчанию — bottom.
  #branding_mode: bottom

  # Отступ брендинга от нижнего края экрана (в пикселях). По умолчанию: 0.
  # (Ещё не поддерживается в Web)
  #branding_bottom_padding: 24

  # color_dark, background_image_dark, image_dark и branding_dark задают цвета и изображения
  # для тёмной темы. Если не указаны, используются значения из светлой темы.
  # Если указан image_dark, обязательно также указать color_dark или background_image_dark.
  # color_dark и background_image_dark нельзя указывать одновременно.
  #color_dark: "#042a49"
  #background_image_dark: "assets/dark-background.png"
  #image_dark: assets/splash-invert.png
  #branding_dark: assets/dart_dark.png

  # Android 12 и новее: экран загрузки настраивается иначе. Подробнее:
  # https://developer.android.com/guide/topics/ui/splash-screen
  android_12:
    # Параметр image задаёт иконку-заставку. Если не указан, используется иконка приложения.
    # Splash иконка обрезается до круга в центре экрана.
    #
    # Иконка с фоном: 960×960 пикселей, элементы внутри круга диаметром 640 пикселей.
    # Без фона: 1152×1152 пикселей, элементы внутри круга 768 пикселей.
    #image: assets/android12splash.png

    # Цвет фона экрана загрузки.
    #color: "#42a5f5"

    # Цвет фона под иконкой.
    #icon_background_color: "#111111"

    # Логотип (брендинг).
    #branding: assets/dart.png

    # Значения для тёмной темы:
    #image_dark: assets/android12splash-invert.png
    #color_dark: "#042a49"
    #icon_background_color_dark: "#eeeeee"

  # Можно отключить генерацию splash screen для определённых платформ.
  #android: false
  #ios: false
  #web: false

  # Платформенно-специфичные параметры, переопределяющие общие:
  #color_android: "#42a5f5"
  #color_dark_android: "#042a49"
  #color_ios: "#42a5f5"
  #color_dark_ios: "#042a49"
  #color_web: "#42a5f5"
  #color_dark_web: "#042a49"
  #image_android: assets/splash-android.png
  #image_dark_android: assets/splash-invert-android.png
  #image_ios: assets/splash-ios.png
  #image_dark_ios: assets/splash-invert-ios.png
  #image_web: assets/splash-web.gif
  #image_dark_web: assets/splash-invert-web.gif
  #background_image_android: "assets/background-android.png"
  #background_image_dark_android: "assets/dark-background-android.png"
  #background_image_ios: "assets/background-ios.png"
  #background_image_dark_ios: "assets/dark-background-ios.png"
  #background_image_web: "assets/background-web.png"
  #background_image_dark_web: "assets/dark-background-web.png"
  #branding_android: assets/brand-android.png
  #branding_bottom_padding_android: 24
  #branding_dark_android: assets/dart_dark-android.png
  #branding_ios: assets/brand-ios.png
  #branding_bottom_padding_ios: 24
  #branding_dark_ios: assets/dart_dark-ios.png
  #branding_web: assets/brand-web.gif
  #branding_dark_web: assets/dart_dark-web.gif

  # Положение заставки можно настроить через:
  #
  # android_gravity — соответствует Android Gravity:
  # bottom, center, center_horizontal, center_vertical, clip_horizontal, clip_vertical,
  # end, fill, fill_horizontal, fill_vertical, left, right, start, top.
  # Можно комбинировать с помощью `|`, напр.:
  # android_gravity: fill|clip_vertical
  #android_gravity: center
  #
  # ios_content_mode — соответствует iOS UIView.ContentMode:
  # scaleToFill, scaleAspectFit, scaleAspectFill, center, top, bottom, left, right,
  # topLeft, topRight, bottomLeft, bottomRight.
  #ios_content_mode: center
  #
  # web_image_mode: center, contain, stretch, cover
  #web_image_mode: center

  # Параметр для ориентации экрана на Android:
  # https://developer.android.com/guide/topics/manifest/activity-element#screen
  #android_screen_orientation: sensorLandscape

  # Чтобы скрыть панель уведомлений, установите fullscreen: true
  # В Web не работает. На iOS нужно вручную включить панель уведомлений через код:
  # WidgetsFlutterBinding.ensureInitialized();
  # SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom, SystemUiOverlay.top], );
  #fullscreen: true

  # Если вы переименовали Info.plist, укажите путь:
  #info_plist_files:
  #  - 'ios/Runner/Info-Debug.plist'
  #  - 'ios/Runner/Info-Release.plist'
