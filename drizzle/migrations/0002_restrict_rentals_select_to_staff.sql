DROP POLICY "Authenticated users can view rentals" ON public.rentals;
CREATE POLICY "Staff can view rentals" ON public.rentals FOR SELECT TO authenticated
USING ((select public.has_role((select auth.uid()), 'admin'::app_role)) OR (select public.has_role((select auth.uid()), 'entrega'::app_role)));