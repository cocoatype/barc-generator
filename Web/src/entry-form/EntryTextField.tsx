//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from "preact"

type Props = {
  barcodeValue: string,
  setBarcodeValue: (value: string) => void 
}

const EntryTextField: FunctionComponent<Props> = ({ barcodeValue, setBarcodeValue }) => {
  return (
    <input
      id="content"
      value={ barcodeValue }
      onInput={ event => setBarcodeValue(event.currentTarget.value) }
    />
  )
}

export default EntryTextField
