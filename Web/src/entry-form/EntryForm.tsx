//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { useState } from 'preact/hooks'

import { Communicator } from '../wasm/communicator'
import EntryTextField from './EntryTextField'
import EntryFormatPicker from './EntryFormatPicker'
import type { FunctionComponent } from 'preact'
import { QR, type BarcodeFormat } from '../barcodes/formats'

type Props = {
  communicator: Communicator,
}

const EntryForm: FunctionComponent<Props> = ({ communicator }) => {
  const [barcodeValue, setBarcodeValue] = useState<string>("")
  const [barcodeFormat, setBarcodeFormat] = useState<BarcodeFormat>(QR)

  const svgContents = { __html: communicator.generateBarcode(barcodeValue, barcodeFormat) }
  return (
    <>
      <EntryTextField
        barcodeValue={ barcodeValue }
        setBarcodeValue = { setBarcodeValue }
      />
      <EntryFormatPicker
          barcodeFormat={ barcodeFormat }
          setBarcodeFormat={ setBarcodeFormat }
      />
      <hr />
      <div dangerouslySetInnerHTML={ svgContents } />
    </>
  )
}

export default EntryForm
