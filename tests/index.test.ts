import { describe, expect, it } from 'vitest';

import { name } from '../src/index.js';

describe('name', () => {
  it('is the name of the package', () => {
    expect(name).toBe('@famiglio/drpx');
  });
});
