//  Created by Geoff Pado on 10/23/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from 'preact'

import EntryTextField from './EntryTextField'
import EntryFormatPicker from './EntryFormatPicker'
import { type BarcodeFormat } from '../barcodes/formats'

type Props = {
  barcodeInput: string,
  setBarcodeInput: (value: string) => void,
  barcodeFormat: BarcodeFormat,
  setBarcodeFormat: (format: BarcodeFormat) => void,
}

const EntryInput: FunctionComponent<Props> = (props) => {
  return (
    <div id="input">
      <EntryTextField
        barcodeInput={ props.barcodeInput }
        setBarcodeInput={ props.setBarcodeInput }
      />
      <EntryFormatPicker
        barcodeFormat={ props.barcodeFormat }
        setBarcodeFormat={ props.setBarcodeFormat }
      />
    </div>
  )
}

export default EntryInput
