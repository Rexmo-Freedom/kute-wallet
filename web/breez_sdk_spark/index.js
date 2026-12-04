// Web/Browser entry point for Breez SDK with automatic IndexedDB storage support
import wasmInit, * as wasmModule from './breez_sdk_spark_wasm.js';

// Automatically import and set up the IndexedDB storage for web/browser environments
let storageSetupComplete = false;

const setupWebStorage = async () => {
    if (storageSetupComplete) return;
    
    // The WASM bridge calls the storage factories as globals. When a storage module fails to
    // load, its factory rejects with the load error, so only an app that uses that storage
    // gets it.
    try {
        const { createDefaultStorage } = await import('./storage/index.js');
        globalThis.createDefaultStorage = createDefaultStorage;
        storageSetupComplete = true;
    } catch (error) {
        globalThis.createDefaultStorage = () => Promise.reject(error);
    }

    try {
        // The browser tree store uses its own `-tree` database.
        const { createWebTreeStore } = await import('./tree-store/index.js');
        globalThis.createDefaultTreeStore = (dbName, logger) =>
            createWebTreeStore(`${dbName}-tree`, logger);
    } catch (error) {
        globalThis.createDefaultTreeStore = () => Promise.reject(error);
    }
};

// Initialize WASM and storage
const initBreezSDK = async () => {
    await setupWebStorage();
    return await wasmInit();
};

// Export the initialization function and all WASM functions
export default initBreezSDK;
export * from './breez_sdk_spark_wasm.js';
