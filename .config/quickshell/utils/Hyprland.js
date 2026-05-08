.pragma library

var listeners = []

function onFullscreenChanged(cb) {
    listeners.push(cb)
}

// Здесь предполагается интеграция через IPC hyprctl
// В реальной системе:
// hyprctl -j activewindow

function poll() {
    // MOCK (замени на реальный IPC)
    var fullscreen = false

    for (var i = 0; i < listeners.length; i++) {
        listeners[i](fullscreen)
    }
}
