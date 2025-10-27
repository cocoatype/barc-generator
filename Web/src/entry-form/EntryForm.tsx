//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from 'preact'
import { useState } from 'preact/hooks'

import { Communicator } from '../wasm/communicator'
import { QR, type BarcodeFormat } from '../barcodes/formats'
import EntryInput from './EntryInput'
import EntryResults from './EntryResults'

type Props = {
  communicator: Communicator,
}

const EntryForm: FunctionComponent<Props> = ({ communicator }) => {
  const [barcodeInput, setBarcodeInput] = useState<string>("")
  const [barcodeFormat, setBarcodeFormat] = useState<BarcodeFormat>(QR)

  return (
    <>
      <EntryInput
        barcodeInput={ barcodeInput }
        setBarcodeInput={ setBarcodeInput }
        barcodeFormat={ barcodeFormat }
        setBarcodeFormat={ setBarcodeFormat }
      />
      <hr aria-hidden="true" />
      <EntryResults
        result={ communicator.generateBarcode(barcodeInput, barcodeFormat) }
        barcodeInput={ barcodeInput }
        barcodeFormat={ barcodeFormat }
      />
    </>
  )
}

export default EntryForm
