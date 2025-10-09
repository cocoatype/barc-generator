import { useState, useEffect } from 'preact/hooks'
import './app.css'

import type { AppState } from './appstate';
import { Communicator } from './wasm/communicator';

export function App() {
  const [appState, setAppState] = useState<AppState>({ type: "loading" });
  const [barcodeValue, setBarcodeValue] = useState<string>("https://apialerts.com");

  useEffect(() => { 
    async function loadCommunicator() {
      const communicator = await Communicator.create();
      setAppState({ type: "loaded", communicator: communicator });
    }

    if (appState.type === "loading") {
      loadCommunicator();
    }
  }, []);

  if (appState.type === "loading") {
    return (
      <>
      <div>Loading…</div>
      </>
    )
  } else if (appState.type === "loaded") {
    const svgContents = { __html: appState.communicator.generateBarcode(barcodeValue) };
    return (
      <>
        <input value={ barcodeValue } onInput={ event => setBarcodeValue(event.currentTarget.value) } />
        <div dangerouslySetInnerHTML={ svgContents } />
      </>
    )
  }
}
