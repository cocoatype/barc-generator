//  Created by Geoff Pado on 10/23/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import type { FunctionComponent } from "preact";

type Props = {
  contents: string,
  label?: string,
  isInvalid?: boolean,
}

const SVGComponent: FunctionComponent<Props> = ({ contents, label, isInvalid }) => {
  // Create a temporary div to parse the SVG string
  const parser = new DOMParser();
  const doc = parser.parseFromString(contents, "image/svg+xml");
  const svgElement = doc.documentElement;

  // Get all attributes from the parsed SVG
  const props: Record<string, string> = {};
  Array.from(svgElement.attributes).forEach(attr => {
    props[attr.name] = attr.value;
  });

  // Return the SVG with its inner content
  return (
    <svg {...props} 
      role="img"
      aria-label={ label }
      aria-invalid={ isInvalid ? "true" : "false" }
      dangerouslySetInnerHTML={{ __html: svgElement.innerHTML }} 
    />
  );
}

export default SVGComponent
