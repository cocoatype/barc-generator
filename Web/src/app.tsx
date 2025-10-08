import { useState, useEffect } from 'preact/hooks'
import './app.css'

import type { AppState } from './appstate';
import { Communicator } from './wasm/communicator';

export function App() {
  const [appState, setAppState] = useState<AppState>({ type: "loading" });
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
    return (
      <>
      <div>{ appState.communicator.generateBarcode("444444444444") }</div>
      </>
    )
  }
}
