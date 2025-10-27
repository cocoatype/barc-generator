//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import download from '../assets/download.svg?raw'
import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'
import SVGComponent from '../SVGComponent'

type Props = {
  exportPath: string,
  exportFormatName: string,
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
  isDisabled: boolean,
}

const DownloadButton: FunctionComponent<Props> = (props) => {
  const downloadAction = () => {
    const downloadQuery = `?input=${encodeURIComponent(props.barcodeInput)}&format=${encodeURIComponent(props.barcodeFormat.id)}`
    location.href=`${props.exportPath}/${downloadQuery}`
  }

  return (
    <button
      class="download-button"
      onClick={ downloadAction }
      disabled={ props.isDisabled }
    >
     <SVGComponent contents={ download } />
      <div class="download-button-body">
        <div class="download-button-title">Download</div>
        <div class="download-button-format">{ props.exportFormatName }</div>
       </div>
    </button>
  )
}

export default DownloadButton
