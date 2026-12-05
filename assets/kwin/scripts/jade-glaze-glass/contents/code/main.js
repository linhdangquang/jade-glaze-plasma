// Text-first apps (browsers, editors, terminals) stay opaque so their text keeps full contrast.
const classes = [
    "org.kde.dolphin",
    "systemsettings",
    "plasma-discover",
];
const opacity = 0.62;

function frost(window) {
    if (window.normalWindow && classes.includes(window.resourceClass)) {
        window.opacity = opacity;
    }
}

workspace.windowList().forEach(frost);
workspace.windowAdded.connect(frost);
