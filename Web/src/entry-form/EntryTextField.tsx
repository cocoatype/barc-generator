//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from "preact"

type Props = {
  barcodeInput: string,
  setBarcodeInput: (value: string) => void
}

const EntryTextField: FunctionComponent<Props> = ({ barcodeInput, setBarcodeInput }) => {
  return (
    <input
      id="content"
      placeholder="Barcode Content"
      aria-label="Barcode Value"
      value={ barcodeInput }
      autofocus={ true }
      onInput={ event => setBarcodeInput(event.currentTarget.value) }
    />
  )
}

export default EntryTextField
