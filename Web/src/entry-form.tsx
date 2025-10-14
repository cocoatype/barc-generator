import { useState } from 'preact/hooks';

import { Communicator } from './wasm/communicator';

export default function EntryForm({ communicator }: { communicator: Communicator }) {
  const [barcodeValue, setBarcodeValue] = useState<string>("444444444444");

  const svgContents = { __html: communicator.generateBarcode(barcodeValue) };
  return (
    <>
      <input
        value={ barcodeValue }
        onInput={ event => setBarcodeValue(event.currentTarget.value) }
      />
      <div dangerouslySetInnerHTML={ svgContents } />
    </>
  )
}
