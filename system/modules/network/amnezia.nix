{...}: {
  programs.amnezia-vpn.enable = true;

  programs.clash-verge = {
    enable = true;
    tunMode = true; # Выдает права для создания виртуального сетевого интерфейса (TUN)
    serviceMode = true; # Поднимает фоновый сервис ядра Mihomo (избавляет от ошибки "installer not found")
    # autoStart = true;  # Опционально: автозапуск при входе в систему
    group = "russell";
  };
}
