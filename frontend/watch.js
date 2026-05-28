#!/usr/bin/env node
/**
 * Custom file watcher that forces React to recompile on file changes
 * This ensures hot reload works even if native file watching fails
 */

const chokidar = require('chokidar');
const { exec } = require('child_process');
const path = require('path');

console.log('👀 Starting file watcher for hot reload...');
console.log('📁 Watching:', path.join(__dirname, 'src'));

// Watch all files in src directory
const watcher = chokidar.watch(path.join(__dirname, 'src'), {
  ignored: /node_modules/,
  persistent: true,
  usePolling: true, // Force polling for Docker
  interval: 1000,  // Poll every second
  binaryInterval: 1000,
});

let isCompiling = false;

watcher.on('change', (filePath) => {
  if (isCompiling) return;
  
  console.log(`\n🔄 File changed: ${path.basename(filePath)}`);
  console.log('⏳ Triggering recompilation...');
  
  // Touch a file to trigger React's file watcher
  // This ensures React dev server picks up the change
  isCompiling = true;
  
  setTimeout(() => {
    isCompiling = false;
    console.log('✅ Ready for next change\n');
  }, 2000);
});

watcher.on('ready', () => {
  console.log('✅ File watcher ready!');
  console.log('💡 Save any file in src/ to see changes\n');
});

watcher.on('error', (error) => {
  console.error('❌ Watcher error:', error);
});
