---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
Terminal = "foot"
FileManager = "nemo"
Menu = "noctalia msg panel-toggle launcher"

local vga = string.lower(RunCommand("lspci | grep -i 'vga\\|3d\\|display'"))

HOSTNAME = Trim(RunCommand("cat /etc/hostname"))
NVIDIA = string.find(vga, "nvidia")
AMD = string.find(vga, "amd")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Capitaine Cursors")
hl.env("GDK_BACKEND", "wayland,x11")

hl.env("GTK_THEME", "adw-gtk3-dark:dark")
hl.env("GTK_ICON_THEME", "Papirus-Dark")
hl.env("XCURSOR_THEME", "Capitaine Cursors")

-- hl.env("PROTON_ENABLE_WAYLAND", "1")
-- hl.env("PROTON_ENABLE_HDR", "1")
hl.env("PROTON_USE_NTSYNC", "1")
hl.env("WAYLANDDRV_PRIMARY_MONITOR", "DP-3")

hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XDG_MENU_PREFIX", "arch-")

if NVIDIA then
	hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/10_nvidia.json")
	hl.env("LIBVA_DRIVER_NAME", "nvidia")
	hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
	hl.env("PROTON_ENABLE_NVAPI", "1")
	hl.env("PROTON_DLSS_UPGRADE", "1")
	hl.env("__GL_SHADER_DISK_CACHE", "1")
	hl.env("__GL_SHADER_DISK_CACHE_SIZE", "10737418240")
	hl.env("__GL_SHADER_DISK_CACHE_SKIP_CLEANUP", "1")
end
