//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import download from '../assets/download.svg?raw'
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
  const iconSVG = { __html: download }

  return (
    <a
      class="download-button"
      href={`${props.exportPath}/${downloadQuery}`}
    >
      <div
        class="download-icon"
        dangerouslySetInnerHTML={ iconSVG }
      />
      <div class="download-button-body">
        <div class="download-button-title">Download</div>
        <div class="download-button-format">{ props.exportFormatName }</div>
       </div>
    </a>
  )
}

export default DownloadButton
