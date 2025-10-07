import { useState, useEffect } from 'preact/hooks'
// import preactLogo from './assets/preact.svg'
// import viteLogo from '/vite.svg'
import './app.css'

import { Communicator } from './wasm/communicator';

export function App() {
  const [value, setValue] = useState("Loading");
  useEffect(() => { 
    async function generateBarcode() {
      const communicator = await Communicator.create();
      const newValue = communicator.generateBarcode("Twitch chat!");
      setValue(newValue);
    }

    generateBarcode();
  }, []);

  return (
    <>
      <div>Hello, world!</div>
      <div>{ value }</div>
    </>
  )
}
