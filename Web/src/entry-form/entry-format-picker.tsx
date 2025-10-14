//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { BarcodeFormat } from "../barcodes/formats";

function EntryFormatOption({ format, title }: { format: BarcodeFormat, title: string }) {
  return (
    <option value={ format }>{ title }</option>
  )
}

export default function EntryFormatPicker() {
  return (
    <select>
      <EntryFormatOption format="codabar" title="Codabar" />
      <EntryFormatOption format="code39" title="Code 39" />
      <EntryFormatOption format="code128" title="Code 128" />
      <EntryFormatOption format="itf" title="ITF" />
      <EntryFormatOption format="ean" title="UPC/EAN-13" />
      <EntryFormatOption format="qr" title="QR" />
    </select>
  )
}
