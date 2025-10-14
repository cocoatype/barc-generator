//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { useState } from 'preact/hooks';

import { Communicator } from '../wasm/communicator';

export default function EntryForm({ communicator }: { communicator: Communicator }) {
  const [barcodeValue, setBarcodeValue] = useState<string>("");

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
