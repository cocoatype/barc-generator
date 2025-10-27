//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from "preact"
import { allFormats, type BarcodeFormat } from "../barcodes/formats"

function EntryFormatOption({ format }: { format: BarcodeFormat }) {
  return (
    <option value={ format.id }>{ format.title }</option>
  )
}

type Props = {
  barcodeFormat: BarcodeFormat,
  setBarcodeFormat: (format: BarcodeFormat) => void
}

const EntryFormatPicker: FunctionComponent<Props> = ({ barcodeFormat, setBarcodeFormat }) => {
  const allOptions = allFormats.map(f => <EntryFormatOption key={f.id} format={f} /> )
  
  function updateBarcodeFormat(value: string) {
    const foundFormat = allFormats.find(f => f.id == value)
    if (foundFormat !== undefined) {
      setBarcodeFormat(foundFormat)
    }
  }

  return (
    <select
      id="format"
      value={ barcodeFormat.id }
      onInput={ event => updateBarcodeFormat(event.currentTarget.value) }
      aria-label={ "Barcode Format" }
    >
      { allOptions }
    </select>
  )
}

export default EntryFormatPicker
