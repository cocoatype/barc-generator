//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { useState } from 'preact/hooks';

import { Communicator } from '../wasm/communicator';
import EntryTextField from './entry-text-field';
import EntryFormatPicker from './entry-format-picker';

export default function EntryForm({ communicator }: { communicator: Communicator }) {
  const [barcodeValue, setBarcodeValue] = useState<string>("");

  const svgContents = { __html: communicator.generateBarcode(barcodeValue) };
  return (
    <>
      <EntryTextField
        barcodeValue={ barcodeValue }
        setBarcodeValue = { setBarcodeValue }
      />
      <EntryFormatPicker/>
      <div dangerouslySetInnerHTML={ svgContents } />
    </>
  )
}
