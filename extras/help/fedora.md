# Hyprland + Noctalia

### Dependencies
```
aquamarine-devel glslang-devel hyprcursor-devel hyprutils-devel hyprgraphics-devel libinput-devel muParser-devel libeis-devel re2-devel hyprwayland-scanner-devel xcb-util-wm-devel xcb-util-errors-devel hyprwire-devel readline-devel tomlplusplus-devel meson glibmm2.4-devel qt6-qtsvg-devel layer-shell-qt-devel qt6-qtwayland-devel json-devel gpu-screen-recorder hyprpolkitagent xcb-util-cursor liberation-fonts-all
```

### Fix font problem
```bash
sudo ln -s /usr/share/fontconfig/conf.avail/70-no-bitmaps.conf /etc/fonts/conf.d/
fc-cache -fv
```

### Install Nerf fonts
```bash
sudo dnf copr enable che/nerd-fonts
sudo dnf install nerd-fonts
```

### Failed unit started : dbus-_3a1.2-com.redhat.imsettings@0.service
`imsettings` is Fedora's legacy Input Method framework (for managing IBus, Fcitx, XIM, etc.). When logging into a standalone Wayland compositor like Hyprland, imsettings-daemon tries to start via D-Bus activation, fails because it expects a standard desktop environment session (GNOME/X11), and registers as a failed unit
```bash
systemctl --user mask "dbus-:1.2-com.redhat.imsettings@0.service"
systemctl --user mask imsettings-daemon.service
systemctl --user reset-failed

```

### Failed unit detected : dbus-_3a1.2-org.kde.KSplash@1.service 

### Hyprland plugins
```bash
hyprpm update
hyprpm add https://github.com/hyprwm/hyprland-plugins
hyprpm add https://github.com/horriblename/hyprgrass
hyprpm add https://github.com/sandwichfarm/hyprexpo
hyprpm add https://github.com/gfhdhytghd/HyprCapture
hyprpm enable hyprbars hyprgrass hyprexpo hyprcapture
```

### Build Lua5.5 from fedora
```bash
sudo dnf install rpm-build rpmdevtools
# Find the Lua .src.rpm from the Fedora Koji Build System and rebuild it:
# https://koji.fedoraproject.org/koji/packageinfo?packageID=129
rpmbuild --rebuild lua-5.5.*.fc45.src.rpm
sudo dnf install ~/rpmbuild/RPMS/x86_64/<corresponding>
```

### Enable passwordless sync for greeter
```bash
sudo noctalia-greeter passwordless-sync enable gaybe
```
