const Codabar = {
  id: "codabar",
  title: "Codabar",
  wasmValue: 0,
}

const Code39 = {
  id: "code39",
  title: "Code 39",
  wasmValue: 1,
}

const Code128 = {
  id: "code128",
  title: "Code 128",
  wasmValue: 2,
}

const ITF = {
  id: "itf",
  title: "ITF",
  wasmValue: 3,
}

const EAN13 = {
  id: "ean13",
  title: "UPC/EAN-13",
  wasmValue: 4,
}

const PDF417 = {
  id: "pdf417",
  title: "PDF 417",
  wasmValue: 5,
}

const QR = {
  id: "qr",
  title: "QR",
  wasmValue: 6,
}

export const allFormats = [
  Codabar,
  Code39,
  Code128,
  ITF,
  EAN13,
  // PDF417,
  QR,
]

export type BarcodeFormat = 
  | typeof Codabar 
  | typeof Code39 
  | typeof Code128
  | typeof ITF 
  | typeof EAN13 
  | typeof PDF417
  | typeof QR
