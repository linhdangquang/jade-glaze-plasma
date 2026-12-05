// Text-first apps (browsers, editors, terminals) stay opaque so their text keeps full contrast.
const classes = [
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
