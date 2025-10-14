//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { useState } from 'preact/hooks';

import { Communicator } from '../wasm/communicator';
import EntryTextField from './entry-text-field';
import EntryFormatPicker from './entry-format-picker';
import type { FunctionComponent } from 'preact';

type Props = {
  communicator: Communicator,
}

const EntryForm: FunctionComponent<Props> = ({ communicator }) => {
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

export default EntryForm;
