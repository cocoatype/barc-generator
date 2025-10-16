//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'
import PNGDownloadButton from './PNGDownloadButton'
import SVGDownloadButton from './SVGDownloadButton'

type Props = {
  svgContents: string,
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
}

const EntryResults: FunctionComponent<Props> = ({ svgContents, barcodeInput, barcodeFormat }) => {
  const html = { __html: svgContents }

  return (
    <div
      id="result"
    >
      <div
        id="result-contents"
        dangerouslySetInnerHTML={ html }
      />
      <div
        class="download-buttons"
      >
        <SVGDownloadButton
          barcodeInput={ barcodeInput }
          barcodeFormat= { barcodeFormat }
        />
        <PNGDownloadButton
          barcodeInput={ barcodeInput }
          barcodeFormat= { barcodeFormat }
        />
      </div>
    </div>
  )
}

export default EntryResults
