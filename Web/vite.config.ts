import { defineConfig } from 'vite'
import preact from '@preact/preset-vite'
import path from 'path'

// https://vite.dev/config/
export default defineConfig(({ mode }) => ({
  resolve: {
    alias: {
      '@wasm': mode === 'development'
        ? path.resolve(__dirname, '../.build/release')
        : '/app'
    },
  },
  plugins: [preact()],
  server: {
    allowedHosts: mode === 'development'
        ? true
        : undefined
  },
}))
