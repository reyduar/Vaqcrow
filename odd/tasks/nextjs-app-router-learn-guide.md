# Next.js App Router: guía de estudio para el blog

Objetivo: un artículo nuevo del blog, en español, que use como índice los 17 capítulos (0–16) de Next.js Learn «dashboard-app» (App Router), con explicación propia, preguntas de repaso reformuladas, la práctica del dashboard y un recuadro «Así lo hace Vaqcrow»; publicado en el blog y en la wiki del asistente.
Rama: `Feat_Next_js_App_Router_learn_study_guide_blog` (sin issue, decisión del owner) · Slug: `guia-nextjs-app-router` · Runner: `pnpm run verify` (+ `pnpm run test:db` para la seed). Precedente: `odd/tasks/react-essentials-blog-and-wiki.md`.

## Specs

- **S1 — Idioma.** «Todo el contenido del blog en espanhol».
- **S2 — Índice.** «Tomar como indice de contenido todos los items del Next learn». Los 17 capítulos, en orden, son las secciones `##` del artículo, con tabla de contenidos enlazada al inicio (anclas que resuelven en el blog renderizado, gate `article-index.test.ts`).
- **S3 — Preguntas y respuestas.** «Entiendo que cada contenido tiene ejercicios y problemas que resolver, usar el contenido como material de estudio y ver la preguntas y respuestas de cada en el blog.» Decisión del owner: preguntas **reformuladas** con su respuesta y el porqué, nunca copiadas textualmente.
- **S4 — La práctica.** «Me gusta todo el contendio que tiene el sitio para ir desarrollando una app, si podemos agregar al blog todo eso seria buenisimo como una practica.» Cada capítulo incluye los pasos de la práctica del dashboard resumidos, con el código necesario (código de `vercel/next-learn`, MIT, citado).
- **S5 — Fuentes.** Las 17 URLs del L1. Decisión del owner: «Guía original + preguntas reformuladas» — prosa propia, sin traducir el curso textualmente, link al capítulo original en cada sección.
- **S6 — Publicación.** «Ya sabes donde crear el archivo .md y como publicar el blog en la app». Alcance (precedente React Essentials): `docs/guides/blog/guia-nextjs-app-router.md`, seed migration en `public.blog_post`, test pgTAP, alta en `public-copy-prohibited-terms.test.ts` y `article-index.test.ts` si lo requieren, conteo de artículos del README.
- **S7 — Wiki del asistente.** Decisión del owner: página `docs/wiki/<slug>.md` + `index.md` + `log.md`.
- **S8 — «Así lo hace Vaqcrow».** Decisión del owner: por capítulo, cómo `apps/web` (Next `^16.3.5`, React `^19.3.0`) aplica el concepto, con rutas reales del repo; si Vaqcrow no lo aplica, se dice.
- **S9 — Atribución.** Decisión del owner: sección final `## Autoría` con «Pensado por Ariel Duarte. Redactado y mejorado con AI.» y crédito a Next.js Learn como fuente.
- **S10 — Veracidad.** Cada API y afirmación técnica se verifica contra la documentación oficial vigente de Next.js; si el curso quedó atrás respecto de Next 16, se advierte con un callout.
- **S11 — Estrategias de renderizado (ampliación del owner).** Cubrir explícitamente, en español y verificado contra la documentación de Next 16, cada uno de estos puntos con la definición textual del owner: «SSR (Server-Side Rendering): renderizado HTML en el servidor.» · «CSR (Client-Side Rendering): renderizado en el navegador.» · «React Server Components (RSC): componentes que se ejecutan en el servidor.» · «Client Components: componentes que utilizan "use client".» · «Hydration: cómo React incorpora interactividad al HTML.» · «Streaming: entrega progresiva de contenido.» · «SSG e ISR: generación estática y regeneración incremental.» · «Hybrid Rendering: combinación de diferentes estrategias de renderizado.» Decisión del owner: **repartido en los capítulos** (7: RSC, Client Components, Hydration · 8: SSR, CSR, SSG, ISR · 9: Streaming ampliado, Hybrid Rendering y tabla comparativa de las ocho estrategias), **solo App Router** (sin comparación con el Pages Router). Cada concepto: qué es, cuándo conviene, ejemplo Next 16, pregunta de repaso y nota en «Así lo hace Vaqcrow».

## Tasks

- [~] T1–T5 — (abandonado, ver L4) cinco writers con 3–4 capítulos cada uno.
- [x] T1 — Un capítulo por writer: `odd/tasks/nextjs-app-router-learn-guide-parts/chNN.md` para N = 00…16, escrito en tramos cortos. `S1-S5,S8,S10` · delegated · —
- [x] T6 — Ensamblado: artículo final con frontmatter, introducción, índice, cierre y autoría. `S1,S2,S9` · delegated · —
- [x] T7 — Publicación: seed, pgTAP, gates de copy e índice, README, wiki. `S6,S7` · delegated · —
- [x] T9 — Ampliar capítulo 7: RSC, Client Components, Hydration. `S11,S10,S1,S5` · delegated · —
- [x] T10 — Ampliar capítulo 8: SSR, CSR, SSG, ISR. `S11,S10,S1,S5` · delegated · —
- [x] T11 — Ampliar capítulo 9: Streaming, Hybrid Rendering, tabla comparativa. `S11,S10,S1,S5` · delegated · —
- [x] T8 — Verificación final (verify OK; pgTAP de la seed PASS en local; remoto pendiente del despliegue) (`pnpm run verify`, `pnpm run test:db` si Docker corre). `S1-S10` · parent · —

## Log

### L1 — Pedido original (verbatim)

> estoy queriendo armar un nuevo post para mi blog sobre next.js y quiero tomar como fuente el sitio learn que tiene Next de App Router https://nextjs.org/learn#course-chapters con sus 0-16 chapters, voy a dejar mis ideas;
> 1. Todo el contenido del blog en espanhol
> 2. Tomar como indice de contenido todos los items del Next learn
> 3. Entiendo que cada contenido tiene ejercicios y problemas que resolver, usar el contenido como material de estudio y ver la preguntas y respuestas de cada en el blog.
> 4. Me gusta todo el contendio que tiene el sitio para ir desarrollando una app, si podemos agregar al blog todo eso seria buenisimo como una practica.
> 5. Te voy a dejar todos los links de contenido;
> https://nextjs.org/learn/dashboard-app
> https://nextjs.org/learn/dashboard-app/getting-started
> https://nextjs.org/learn/dashboard-app/css-styling
> https://nextjs.org/learn/dashboard-app/optimizing-fonts-images
> https://nextjs.org/learn/dashboard-app/creating-layouts-and-pages
> https://nextjs.org/learn/dashboard-app/navigating-between-pages
> https://nextjs.org/learn/dashboard-app/setting-up-your-database
> https://nextjs.org/learn/dashboard-app/fetching-data
> https://nextjs.org/learn/dashboard-app/static-and-dynamic-rendering
> https://nextjs.org/learn/dashboard-app/streaming
> https://nextjs.org/learn/dashboard-app/adding-search-and-pagination
> https://nextjs.org/learn/dashboard-app/mutating-data
> https://nextjs.org/learn/dashboard-app/error-handling
> https://nextjs.org/learn/dashboard-app/improving-accessibility
> https://nextjs.org/learn/dashboard-app/adding-authentication
> https://nextjs.org/learn/dashboard-app/adding-metadata
> https://nextjs.org/learn/dashboard-app/next-steps
> 6. Ya sabes donde crear el archivo .md y como publicar el blog en la app, cualquier acceso que te este faltando solo hazmelo saber

### L2 — Decisiones del owner (2026-11-27)

- Advertencia previa: el texto y los quizzes de Next.js Learn tienen derechos de Vercel; el código de `vercel/next-learn` es MIT.
- Formato: **una guía única con índice**.
- Fuente: **guía original + preguntas reformuladas**.
- Extras: **página en la wiki del asistente**, **recuadro «Así lo hace Vaqcrow»**, **atribución al final**.
- GitHub: **solo rama, sin issue**.

### L3 — Hallazgos de exploración

- Las páginas del curso se pueden descargar con `curl -sL -A "Mozilla/5.0"`; el texto del capítulo está en el HTML. El quiz no aparece en el texto visible: viaja en el payload embebido en `<script>` (hay que buscarlo ahí).
- Pipeline de publicación: igual que React Essentials (L3 de su bitácora): `GET /blog` lista filas de `blog_post`; el cuerpo sale del `.md` empaquetado en la imagen de la API; la seed se aplica al remoto recién después del despliegue.

### L4 — Primer intento fallido y cambio de enfoque (2026-11-27)

- Los cinco writers (T1–T5 originales, 3–4 capítulos cada uno) terminaron sin escribir ningún archivo: tres `timed_out: stalled for 4 min` y dos `failed: process cleanup unconfirmed`, después de 26–42 llamadas a herramientas cada uno.
- Hipótesis: cada writer intentaba emitir ~800–1.000 líneas en una sola escritura después de una investigación larga; la generación sin actividad de herramientas supera la ventana de bloqueo de 4 minutos.
- Cambio: el padre pre-descarga el curso a `/tmp/nextlearn/chNN.html` y extrae texto visible + quiz a `/tmp/nextlearn/chNN.txt` (quiz hallado en el payload RSC para 02–10, 12 y 14; 11, 13, 15 y 16 sin quiz detectado por la extracción; `ch00.txt` vacío, la intro se lee del HTML). Un writer por capítulo, escribiendo sección por sección (tramos de ≤ ~80 líneas).

### L5 — T1 completo: 17 borradores (2026-11-27)

- Tres lotes de writers en paralelo (00–05, 06–11, 12–16), uno por capítulo, escribiendo sección por sección: **17/17 terminaron**, sin bloqueos. El cambio de L4 resolvió el problema.
- Medido por el padre: 17 archivos, **3.323 líneas** en total, fences balanceados en todos, cinco `###` fijos por capítulo (cuatro en el 16, que no tiene práctica).
- Quiz del curso usado donde existe; capítulos sin quiz detectado (00, 01, 11, 13, 15, 16) llevan preguntas propias.
- Desvíos respecto de Next 16 advertidos con `> [!warning]` (p. ej. `middleware.ts` → `proxy.ts`, `params`/`searchParams` como `Promise`, caché de `fetch` y Cache Components, `prefetch`).
- «Así lo hace Vaqcrow» cita rutas reales; hallazgos honestos: `apps/web` no usa `next/image`, Server Actions, `error.tsx`/`not-found.tsx` ni la Metadata API por ruta, y la web nunca habla con Postgres.
- Pendiente para el ensamblado: los cinco `###` fijos se repiten 17 veces y deben desambiguarse (el gate `article-index.test.ts` rechaza slugs duplicados).

### L6 — T6 completo: artículo ensamblado (2026-11-27)

- `docs/guides/blog/guia-nextjs-app-router.md` construido por script desde los 17 borradores (sin re-tipear contenido): **3.474 líneas**, 20 `##`, 84 `###` (numerados `N.1`…`N.5`; el 16 sin práctica), 98 `####` únicos, **101 entradas de índice, 101/101 anclas resuelven** con `github-slugger`.
- Prueba de preservación del writer: las 3.323 líneas de los borradores (menos los 84 `###` renombrados) aparecen textuales y en orden en el artículo.
- `article-index.test.ts` pasa a una tabla `ARTICLES` con `describe.each`: React Essentials y la guía corren los mismos tres chequeos. RED (`ENOENT`, el artículo no existía) → GREEN `6 passed (6)`; spot check del padre: `6 passed (6)`.
- Denylist de copy público: 0 hits; sin HTML crudo ni wikilinks; 222 fences (par).
- Título propuesto: «Next.js App Router: guía de estudio con el curso oficial» (el owner puede ajustarlo).
- Los borradores se quitaron del árbol con `git rm` en el commit del artículo (el guard del writer rechaza borrar); quedan en `2f7aabd`.

### L7 — T7 completo: publicación en blog y wiki (2026-11-27)

- Seed `supabase/migrations/20261127120000_seed_blog_post_nextjs_guide.sql` (idempotente, misma cabecera y reversa que React Essentials, `published_at` `2026-11-27T12:00:00Z`) y pgTAP `supabase/tests/blog_post_nextjs_guide_seed.sql` (`plan(6)`).
- Gate de copy público: el artículo y el resumen de la seed entran en `PUBLIC_TEXT`, más un test que fija el resumen contra la migración → `22 passed`. RED no observable: el contenido ya cumplía la denylist (medido en T6); no se fabricó.
- README: «Hoy son seis» → «Hoy son nueve» (las seeds publicaban 8 filas; la lista omitía dependency-cruiser y React Essentials) y la guía sumada a «Artículos del Blog».
- Wiki: `docs/wiki/nextjs.md` (`tecnologia`, fuente `blog/guia-nextjs-app-router.md`), línea en `index.md`, entrada `ingest` en `log.md`. `wiki-structure` + `wiki-public-copy` → `25 passed` (re-ejecutado por el padre); `wiki-corpus.test.ts` → `23 passed`.
- **`test:db` no ejecutado**: el daemon de Docker no está corriendo; el pgTAP nuevo queda sin correr.
- **Seed no aplicada al remoto**: el cuerpo viaja en la imagen de la API; la fila se aplica recién después del despliegue (precedente React Essentials L13).
- Risk: none — contenido nuevo, una fila nueva en `blog_post`, refactor de tests sin cambiar sus aserciones.

### L8 — T8: verificación (2026-11-27)

- `pnpm run verify` → **exit 0** (lint, typecheck, test, build, boundaries; `test:boundaries` 191 passed), corrido por el padre.
- Pendiente: `pnpm run test:db` / pgTAP de la seed (Docker apagado); merge y despliegue de la API; aplicar la seed al remoto después del despliegue y verificar `GET /blog/guia-nextjs-app-router`.
- Slices: `2f7aabd` (borradores), `89e8331` (artículo + índice), commit de publicación (seed, pgTAP, gates, README, wiki).

### L9 — Seed probada en el stack local (2026-11-27)

- Owner levantó Docker; el stack de Supabase estaba `exited` y se levantó con `pnpm run env:docker:up` (autorizado en AGENTS.md para probar migraciones), que también reconstruyó la imagen local de la API con esta rama.
- `npx supabase migration up --local` aplicó `20261127120000_seed_blog_post_nextjs_guide.sql`.
- `npx supabase test db --local supabase/tests/blog_post_nextjs_guide_seed.sql` → **PASS, 6/6**. (Solo el test de esta unidad; la suite completa tiene fallas previas por datos acumulados, ver React Essentials L12.)
- API local: `GET /blog` → 9 posts, `guia-nextjs-app-router` primero; `GET /blog/guia-nextjs-app-router` → **200**, 262.623 B, título desde la fila, `tags` desde el archivo, `## Índice` y `## Autoría` presentes.
- Pendiente: push/PR y merge (owner), despliegue de la API, seed al remoto después del despliegue y verificación de `GET /blog/guia-nextjs-app-router` en el entorno desplegado.

### L10 — Ampliación pedida por el owner (verbatim, 2026-11-27)

> no te parece que le esta faltando contenido extra al material sobre algunos puntos importantes de Next como:
> SSR (Server-Side Rendering): renderizado HTML en el servidor.
> CSR (Client-Side Rendering): renderizado en el navegador.
> React Server Components (RSC): componentes que se ejecutan en el servidor.
> Client Components: componentes que utilizan "use client".
> Hydration: cómo React incorpora interactividad al HTML.
> Streaming: entrega progresiva de contenido.
> SSG e ISR: generación estática y regeneración incremental.
> Hybrid Rendering: combinación de diferentes estrategias de renderizado.

Medición previa en el artículo (grep, case-insensitive): CSR 0 menciones, hidratación 2, SSG/`generateStaticParams` 2, `revalidate` 18 sin explicar ISR como estrategia, `"use client"` 13 repartidas, streaming/Suspense 58 (capítulo 9). Decisiones: **repartido en los capítulos**, **solo App Router**. Se agrega S11 y T9–T11; T9–T11 corren en secuencia (mismo archivo).

### L11 — T9–T11 completos: estrategias de renderizado repartidas (2026-11-27)

- Tres writers en secuencia sobre el mismo archivo, cada uno agregando `####` dentro de `N.2 Conceptos`, preguntas en `N.4` y notas en `N.5` (sin tocar `##`/`###`, así el índice no cambia):
  - **Cap. 7 (T9):** RSC, Client Components (frontera, props serializables, composición con `children`) e hidratación (mismatch y causas). Medido por el writer: 104 archivos con `"use client"` en `apps/web/src`.
  - **Cap. 8 (T10):** SSR, CSR, SSG (`generateStaticParams`) e ISR (`revalidate`, `revalidatePath`/`revalidateTag`, Cache Components / `use cache` + `cacheLife`). Afirmaciones documentales: no se corrió un build de Next 16.
  - **Cap. 9 (T11):** streaming ampliado, Hybrid Rendering / PPR, y tabla comparativa de las ocho estrategias con links a las secciones.
- Medido por el padre: artículo **4.022 líneas** (+549), 250 fences (par); menciones: CSR 11 (antes 0), hidratación 19 (antes 2), SSG/`generateStaticParams` 15 (antes 2), ISR 11.
- `article-index.test.ts` + `public-copy-prohibited-terms.test.ts` → **28 passed** (re-ejecutado por el padre).
- Risk: none — solo contenido del artículo.

### L12 — PR #623 y el test con fecha vencida (2026-12-09)

- PR #623 abierta con la cuenta `reyduar` (token solo para ese comando; la activa de `gh`, `aduartekopiustech`, no es colaboradora).
- CI: `Quality gates` falló por un test ajeno: `marketplace.route.test.ts:302` (`expected 'refunding' to be 'funding'`), fixture con `deadline` 2026-12-01 contra el reloj real. El `verify` local había pasado por la caché de turbo; corrido sin caché, falla igual.
- Decisión del owner: fix aparte → PR #624 (`fix/api-marketplace-test-expired-deadline`, reloj fijado con `vi.useFakeTimers`), CI verde, mergeada 2026-12-09 (`e7cfe41`). `main` se trajo a esta rama.

### L13 — Publicado y verificado en el entorno desplegado (2026-12-09)

- PR #623 mergeada (`db6f90c`, 2026-12-09T17:05:18Z). Railway no se pudo consultar (`railway status` → «You do not have access to this resource»); el despliegue se comprobó por el endpoint después de la seed.
- MCP de Supabase agregado a Gentle Shell (`~/.gentle-shell/agent/mcp.json`, mismo `project_ref` que `opencode.json`); el owner inició sesión.
- Seed aplicada al remoto con `apply_migration` y el cuerpo del archivo; el MCP registró la versión `20261209171752` y se alineó a **`20261127120000`** (precedente: el historial lleva la versión del repo). Última entrada del historial: `20261127120000 — seed_blog_post_nextjs_guide`, después de `20261023120000 — seed_blog_post_react_essentials`. Sin cambios de esquema, grants ni RLS.
- Fila remota: `guia-nextjs-app-router` → `blog/guia-nextjs-app-router.md`, título «Next.js App Router: guía de estudio con el curso oficial», `published_at` 2026-11-27T12:00:00Z; 9 posts publicados.
- API desplegada (`https://api-production-c07f.up.railway.app`): `GET /blog` → 9 posts, la guía primero; `GET /blog/guia-nextjs-app-router` → **200**, 308.330 B, `tags` desde el archivo, `## Índice`, `## Autoría` y la ampliación de los capítulos 7–9 presentes (prueba de que la imagen desplegada trae el artículo).
- Web: `https://www.vaqcrow.com/blog/guia-nextjs-app-router` → 200 (renderiza en el cliente; la fuente verificada es la API).
