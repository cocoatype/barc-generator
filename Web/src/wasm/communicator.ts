import wasmBundle from '../../../.build/release/WebAssembly.wasm?init'

type Exports = {
  memory: WebAssembly.Memory
  allocate(size: number): number
  deallocate(size: number): void
  generateBarcode(inputPointer: number, inputLength: number, format: number): number
}

export class Communicator {
  private exports: Exports;

  private constructor() {}

  private async init() {
    const shims = {
      args_get: () => 0,
      args_sizes_get: () => 0,
      fd_write: () => 0,
      fd_close: () => 0,
      fd_seek: () => 0,
      fd_read: () => 0,
      proc_exit: () => {},
      environ_sizes_get: () => 0,
      environ_get: () => 0,
      random_get: () => 0,
      clock_time_get: () => 0,
      poll_oneoff: () => 0,
      fd_fdstat_get: () => 0,
      fd_prestat_get: () => 0,
      fd_prestat_dir_name: () => 0,
      path_open: () => 0,
    };

    const response = await fetch(wasmBundle);
    const buffer = await response.arrayBuffer();

    const instance = await wasmBundle(
      { wasi_snapshot_preview1: shims }
    );

    this.exports = instance.exports as Exports;
  }

  static async create(): Promise<Communicator> {
    let communicator = new Communicator();
    await communicator.init();
    return communicator;
  }

  private readString(pointer: number): string {
    const memory = this.exports.memory;
    const buffer = memory.buffer;
    const bytes = new Uint8Array(buffer);
    const length = new DataView(buffer).getUint32(pointer, true);
    const stringBytes = bytes.slice(pointer + 4, pointer + 4 + length);

    return new TextDecoder().decode(stringBytes);
  }

  private writeString(string: string): { pointer: number, length: number } {
    const utf8Bytes = new TextEncoder().encode(string);
    const length = utf8Bytes.length;

    const pointer = this.exports.allocate(length);

    const memory = this.exports.memory;
    const buffer = memory.buffer;

    const bytes = new Uint8Array(buffer);
    bytes.set(utf8Bytes, pointer);

    return { pointer, length };
  }

  generateBarcode(input: string): string {
    const { pointer: inputPointer, length: inputLength } = this.writeString(input);
    const resultPointer = this.exports.generateBarcode(inputPointer, inputLength, 0);
    return this.readString(resultPointer);
  }
}
