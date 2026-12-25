DROP POLICY "Anyone can view milestones" ON public.timeline_milestones;
CREATE POLICY "Users can view own milestones" ON public.timeline_milestones FOR SELECT TO authenticated USING (user_id = (select auth.uid()));
DROP POLICY "Anyone can view memory files" ON storage.objects;
ALTER POLICY "Users can view own media" ON storage.objects TO authenticated USING (bucket_id = 'memories' AND ((storage.foldername(name))[1] = (select auth.uid()::text) OR owner_id = (select auth.uid()::text)));