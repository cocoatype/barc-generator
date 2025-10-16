//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from 'preact'
import { useState } from 'preact/hooks'

import { Communicator } from '../wasm/communicator'
import EntryTextField from './EntryTextField'
import EntryFormatPicker from './EntryFormatPicker'
import { QR, type BarcodeFormat } from '../barcodes/formats'
import EntryResults from './EntryResults'

type Props = {
  communicator: Communicator,
}

const EntryForm: FunctionComponent<Props> = ({ communicator }) => {
  const [barcodeInput, setBarcodeInput] = useState<string>("")
  const [barcodeFormat, setBarcodeFormat] = useState<BarcodeFormat>(QR)

  return (
    <>
      <EntryTextField
        barcodeInput={ barcodeInput }
        setBarcodeInput={ setBarcodeInput }
      />
      <EntryFormatPicker
        barcodeFormat={ barcodeFormat }
        setBarcodeFormat={ setBarcodeFormat }
      />
      <hr />
      <EntryResults
        svgContents={ communicator.generateBarcode(barcodeInput, barcodeFormat) }
        barcodeInput={ barcodeInput }
        barcodeFormat={ barcodeFormat }
      />
    </>
  )
}

export default EntryForm
