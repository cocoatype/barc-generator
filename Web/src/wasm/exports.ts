export interface WasmExports {
  memory: WebAssembly.Memory;
  allocate(size: number): number;
  deallocate(size: number): void;
  generateBarcode(inputPointer: number, inputLength: number, format: number): number;
}

declare module '../../../.build/release/WebAssembly.wasm?init' {
  export default function(imports?: WebAssembly.Imports): Promise<{ exports: WasmExports }>;
}
