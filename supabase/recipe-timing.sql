BEGIN;
SET LOCAL lock_timeout = '5s';
ALTER TABLE public.recipes
  ADD COLUMN prep_minutes integer CHECK (prep_minutes BETWEEN 0 AND 599999),
  ADD COLUMN cook_minutes integer CHECK (cook_minutes BETWEEN 0 AND 599999),
  ADD COLUMN additional_minutes integer CHECK (additional_minutes BETWEEN 0 AND 599999);
NOTIFY pgrst, 'reload schema';
COMMIT;
