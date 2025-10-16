//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'
import DownloadButton from './DownloadButton'

type Props = {
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
}

const SVGDownloadButton: FunctionComponent<Props> = ({ barcodeInput, barcodeFormat }) => {
  return (
    <DownloadButton
      exportPath="/generate-svg"
      exportFormatName="SVG"
      barcodeInput={ barcodeInput }
      barcodeFormat={ barcodeFormat }
    />
  )
}

export default SVGDownloadButton
