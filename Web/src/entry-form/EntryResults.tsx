//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { type FunctionComponent } from 'preact'

import { type BarcodeFormat } from '../barcodes/formats'
import PNGDownloadButton from './PNGDownloadButton'
import SVGDownloadButton from './SVGDownloadButton'
import SVGComponent from '../SVGComponent'

import unknown from '../assets/unknown.svg?raw'

type Props = {
  result: string,
  barcodeInput: string,
  barcodeFormat: BarcodeFormat,
}

function isError(result: string): boolean {
  return result.startsWith("Error")
}

const ResultContents: FunctionComponent<{ result: string }> = ({ result }) => {
  if (isError(result)) {
    return (
      <SVGComponent
        contents={ unknown }
        label={ "Invalid Barcode" }
        isInvalid={ true }
      />
    )
  } else {
    return (
      <SVGComponent
        contents={ result }
        label={ "Barcode" }
        isInvalid={ false }
      />
    )
  }
}

const EntryResults: FunctionComponent<Props> = ({ result, barcodeInput, barcodeFormat }) => {
  return (
    <div id="result">
      <div id="result-contents">
        <ResultContents result={ result } />
      </div>
      <div class="download-buttons">
        <SVGDownloadButton
          barcodeInput={ barcodeInput }
          barcodeFormat={ barcodeFormat }
          isDisabled={ isError(result) }
        />
        <PNGDownloadButton
          barcodeInput={ barcodeInput }
          barcodeFormat={ barcodeFormat }
          isDisabled={ isError(result) }
        />
      </div>
    </div>
  )
}

export default EntryResults
