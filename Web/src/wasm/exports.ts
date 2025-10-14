//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

export interface WasmExports {
  memory: WebAssembly.Memory;
  allocate(size: number): number;
  deallocate(size: number): void;
  generateBarcode(inputPointer: number, inputLength: number, format: number): number;
}

declare module '../../../.build/release/WebAssembly.wasm?init' {
  export default function(imports?: WebAssembly.Imports): Promise<{ exports: WasmExports }>;
}
