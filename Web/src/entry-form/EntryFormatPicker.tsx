//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from "preact";
import { allFormats, type BarcodeFormat } from "../barcodes/formats";

function EntryFormatOption({ format }: { format: BarcodeFormat }) {
  return (
    <option value={ format.id }>{ format.title }</option>
  )
}

const EntryFormatPicker: FunctionComponent = () => {
  const allOptions = allFormats.map(f => <EntryFormatOption key={f.id} format={f} /> );
  return (
    <select>{ allOptions }</select>
  )
}

export default EntryFormatPicker;
