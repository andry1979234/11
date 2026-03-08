// Lightweight shim for browser environment. The original main.js is Electron-only.
// This file provides minimal emulation so UI scripts that expect `main.js` can run in browser.

// Provide a dummy ipc invocation for file picker (will return empty array in browser)
window.ipcInvoke = async function(name) {
  return [];
};

// The original app's main.js for Electron isn't used in browser builds; keep this as placeholder.
console.log('docs/main.js loaded — browser shim');
