//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'
import DownloadButton from './DownloadButton'

type Props = {
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
  isDisabled: boolean,
}

const SVGDownloadButton: FunctionComponent<Props> = (props) => {
  return (
    <DownloadButton
      exportPath="/generate-svg"
      exportFormatName="SVG"
      barcodeInput={ props.barcodeInput }
      barcodeFormat={ props.barcodeFormat }
      isDisabled={ props.isDisabled }
    />
  )
}

export default SVGDownloadButton
