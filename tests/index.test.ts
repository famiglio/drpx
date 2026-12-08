import { describe, expect, it } from 'vitest';

import { SUPPORTED_ENGINES } from '../src/index.js';

describe('SUPPORTED_ENGINES', () => {
  it('includes changeset', () => {
    expect(SUPPORTED_ENGINES).toContain('changeset');
  });
});
