// Kvantum already paints Qt apps translucent; this covers GTK and Electron apps.
const classes = [
    "google-chrome",
    "tabby",
    "com.microsoft.VSCode",
    "ai.opencode.desktop",
];
const opacity = 0.95;

function frost(window) {
    if (window.normalWindow && classes.includes(window.resourceClass)) {
        window.opacity = opacity;
    }
}

workspace.windowList().forEach(frost);
workspace.windowAdded.connect(frost);
