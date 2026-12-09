-- Seed of the Next.js App Router study guide Blog article. The article body
-- lives in the repository at `docs/guides/blog/guia-nextjs-app-router.md` and is
-- served by the API; this migration only registers the mapping row in
-- `public.blog_post` (owner decision D3 of #498: the body never lives in the
-- database).
--
-- Idempotent: `on conflict (slug) do update` keeps the row's title, summary and
-- publication date in step with this file on a re-apply, without duplicating it
-- (slug is the primary key). `published_at` is set, so the API lists and serves
-- the article on `/blog`.
--
-- `slug` satisfies the table's `^[a-z0-9]+(?:-[a-z0-9]+)*$` check;
-- `source_path` is relative to `docs/guides/`, and the API validates it against
-- that root.
--
-- Order: the API serves the body from the Markdown bundled in its image, so the
-- row must reach the remote project only once the API is deployed with this
-- article; otherwise `/blog` lists a post that cannot be opened yet. Applying
-- this seed to the remote project is therefore a later operator step, not part
-- of this task.
--
-- Reversal (leaving the row in place is equally safe: the seed only inserts
-- metadata that maps a slug to a source file, and nothing cascades from it):
--   delete from public.blog_post where slug = 'guia-nextjs-app-router';

insert into public.blog_post (slug, source_path, title, summary, published_at)
values (
  'guia-nextjs-app-router',
  'blog/guia-nextjs-app-router.md',
  'Next.js App Router: guía de estudio con el curso oficial',
  'Una guía de estudio en español del App Router de Next.js, capítulo por capítulo, sobre el curso oficial Next.js Learn «dashboard-app»: conceptos, la práctica del dashboard paso a paso, preguntas de repaso reformuladas y cómo aplica cada concepto el sitio de Vaqcrow.',
  '2026-11-27T12:00:00Z'
)
on conflict (slug) do update
  set source_path = excluded.source_path,
      title = excluded.title,
      summary = excluded.summary,
      published_at = excluded.published_at;
