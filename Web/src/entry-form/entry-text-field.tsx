//  Created by Geoff Pado on 10/13/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

type Props = {
  barcodeValue: string,
  setBarcodeValue: (value: string) => void 
}

export default function EntryTextField({ barcodeValue, setBarcodeValue }: Props) {
  return (
    <input
      value={ barcodeValue }
      onInput={ event => setBarcodeValue(event.currentTarget.value) }
    />
  )
}
