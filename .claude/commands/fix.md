Run lint fix and format on the entire monorepo, then resolve any issues that remain.

## Steps

1. Run `pnpm lint:fix` to auto-fix all ESLint issues across the monorepo.
2. Run `pnpm format` to format all files with Prettier.
3. Run `pnpm lint` to check if any lint issues remain after the auto-fix.
4. If there are remaining lint errors that `--fix` could not resolve:
   - Read each file with errors.
   - Fix the issues manually (edit the code).
   - Re-run `pnpm lint` to verify the fix.
5. Run `pnpm check-types` to verify no type errors were introduced.
6. If there are type errors, fix them and re-run `pnpm check-types`.
7. Repeat steps 3-6 until all checks pass (max 3 cycles, then report remaining issues to the user).
8. Report a summary of what was fixed.
