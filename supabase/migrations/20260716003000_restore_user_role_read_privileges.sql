-- The frontend resolves the signed-in user's effective role from user_roles.
-- RLS already limits members to their own row and lets administrators manage
-- all rows; restore only the table privileges required for those policies to
-- be reached through PostgREST.
REVOKE ALL ON TABLE public.user_roles FROM PUBLIC, anon;
GRANT SELECT ON TABLE public.user_roles TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.user_roles TO service_role;
