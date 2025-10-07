import { Communicator } from './wasm/communicator';

export interface LoadingAppState {
  type: "loading",
}

export interface LoadedAppState {
  type: "loaded",
  communicator: Communicator,
}

export type AppState = LoadingAppState | LoadedAppState;
