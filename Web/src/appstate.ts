//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import { Communicator } from './wasm/communicator';

export interface LoadingAppState {
  type: "loading",
}

export interface LoadedAppState {
  type: "loaded",
  communicator: Communicator,
}

export type AppState = LoadingAppState | LoadedAppState;
