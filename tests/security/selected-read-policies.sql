-- Run through Lovable Cloud's read-only query tool after migrations.
-- Each result must be true; unrelated write policies are intentionally excluded.
SELECT 'timeline_reads_are_owner_scoped' AS rule,
  count(*) = 1
  AND bool_and(roles = ARRAY['authenticated']::name[])
  AND bool_and(qual LIKE '%user_id =%auth.uid()%') AS passed
FROM pg_policies
WHERE schemaname = 'public' AND tablename = 'timeline_milestones' AND cmd IN ('SELECT', 'ALL')
UNION ALL
SELECT 'memory_file_reads_are_owner_scoped',
  count(*) = 1
  AND bool_and(roles = ARRAY['authenticated']::name[])
  AND bool_and(qual LIKE '%bucket_id = ''memories''%')
  AND bool_and(qual LIKE '%storage.foldername(name)%auth.uid()%')
  AND bool_and(qual LIKE '%owner_id =%auth.uid()%')
FROM pg_policies
WHERE schemaname = 'storage' AND tablename = 'objects' AND cmd IN ('SELECT', 'ALL');
