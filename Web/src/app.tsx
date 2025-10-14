//  Created by Geoff Pado on 10/6/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { useState, useEffect } from 'preact/hooks'
import './app.css'

import type { AppState } from './appstate';
import { Communicator } from './wasm/communicator';
import LoadingState from './loading-state';
import EntryForm from './entry-form/EntryForm';
import type { FunctionComponent } from 'preact';

export const App: FunctionComponent = () => {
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
    return <LoadingState />
  } else if (appState.type === "loaded") {
    return (
      <EntryForm communicator={ appState.communicator } />
    )
  }
}
