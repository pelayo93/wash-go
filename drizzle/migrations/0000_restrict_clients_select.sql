DROP POLICY "Authenticated can view clients" ON public.clients;
CREATE POLICY "Users can view own clients" ON public.clients FOR SELECT TO authenticated USING ((select auth.uid()) = created_by);