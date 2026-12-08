import { defineConfig, globalIgnores } from 'eslint/config';
import famiglio from '@famiglio/eslint-plugin';

export default defineConfig([
  // The rede rules and standards are copied from famiglio/rede: fix them there.
  globalIgnores(['docs/rules/**', 'docs/standards/**']),
  famiglio.configs.recommended,
  {
    files: ['**/*.md'],
    rules: {
      // GitHub alerts, such as > [!WARNING], are not label references.
      'markdown/no-missing-label-refs': [
        'error',
        {
          allowLabels: ['!NOTE', '!TIP', '!IMPORTANT', '!WARNING', '!CAUTION'],
        },
      ],
    },
  },
]);
