//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'

type Props = {
  exportPath: string,
  exportFormatName: string,
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
}

const DownloadButton: FunctionComponent<Props> = (props) => {
  const downloadQuery = `?input=${encodeURIComponent(props.barcodeInput)}&format=${encodeURIComponent(props.barcodeFormat.id)}`

  return (
    <a
      class="download-button"
      href={`${props.exportPath}/${downloadQuery}`}
    >
      Download { props.exportFormatName }
    </a>
  )
}

export default DownloadButton
