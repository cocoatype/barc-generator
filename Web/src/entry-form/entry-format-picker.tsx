//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { allFormats, type BarcodeFormat } from "../barcodes/formats";

function EntryFormatOption({ format }: { format: BarcodeFormat }) {
  return (
    <option value={ format.id }>{ format.title }</option>
  )
}

export default function EntryFormatPicker() {
  const allOptions = allFormats.map(f => <EntryFormatOption key={f.id} format={f} /> );
  return (
    <select>{ allOptions }</select>
  )
}
