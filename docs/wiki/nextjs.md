---
title: Next.js App Router
type: tecnologia
sources:
  - blog/guia-nextjs-app-router.md
updated: 2026-11-27
---

## Qué es

Next.js es el framework de React sobre el que está hecho el sitio de Vaqcrow (`apps/web`). El **App Router** es su forma de organizar una aplicación desde la estructura de carpetas: cada carpeta bajo `app/` es un segmento de la URL, y unos pocos nombres de archivo reservados definen qué pasa en ese segmento —`page.tsx` publica la página, `layout.tsx` envuelve a sus hijos, `loading.tsx` y `error.tsx` cubren la espera y el fallo, `route.ts` publica una ruta de API—.

La idea de fondo es que **el servidor arme el HTML**: el navegador recibe la página ya construida y descarga JavaScript sólo para las partes que necesitan interacción. El curso oficial de Next.js Learn construye un panel de facturación para enseñarlo, capítulo por capítulo.

## Las piezas del App Router

- **Layout raíz.** Un único `layout.tsx` en la raíz declara el `<html>` y el `<body>`, las tipografías y lo global; no crece con cada pantalla.
- **Grupos de rutas.** Una carpeta entre paréntesis —`(app)`, `(auth)`— agrupa pantallas para compartir un layout o una guardia **sin agregar un segmento a la dirección**: el paréntesis nunca aparece en la URL.
- **Segmentos dinámicos.** `[id]` o `[slug]` toman el valor de la URL; en Next 15 y posteriores `params` y `searchParams` llegan como `Promise` y se esperan con `await`.
- **Columnas de datos.** `layout`, `page` y `loading` se combinan para que la parte lenta de una pantalla no bloquee el resto (streaming con `<Suspense>`).
- **Navegación de cliente.** `next/link` evita la recarga completa al cambiar de página y `usePathname()` dice en qué ruta está el visitante. El fragmento de la URL (lo que sigue a `#`) no viaja en ese hook.
- **Mutaciones.** Las Server Actions (`'use server'`) ejecutan escrituras en el servidor; como alternativa, el cliente puede llamar a una API por HTTP y refrescar sus datos.
- **Errores.** `error.tsx` y `not-found.tsx` reemplazan la pantalla de un segmento cuando el render falla o una ruta no existe.
- **Metadatos.** La Metadata API (`export const metadata`, `generateMetadata`) fija el título de la pestaña y la tarjeta que se ve al compartir un enlace; `icon.png`, `robots.ts` y `sitemap.ts` siguen la vía de archivos.
- **Proxy.** En Next 16, `middleware.ts` pasó a llamarse `proxy.ts` y la función exportada, `proxy`. Es el punto donde se protege una ruta antes de que se renderice.

## Estilos y fuentes

El curso enseña dos vías de estilos, CSS Modules y Tailwind, y dos formas de cargar tipografías. `next/font` autoaloja las fuentes en el build, sin pedirlas a un servidor externo en cada visita, y `next/image` optimiza las imágenes cuando se le declaran los hosts permitidos.

## Cómo lo usa Vaqcrow

`apps/web` corre Next `^16.3.5` con React `^19.3.0`, y aplica el App Router por partes, no completo:

- **Estructura con `--src-dir`.** El árbol vive en `apps/web/src/app/` y el alias `@/*` resuelve desde `src`. No hay `app/lib` ni `app/ui`: los componentes están en `presentation/components/` y la lógica pura en `application/`, porque las reglas de dependencias del monorepo prohíben que `application/` importe React.
- **Grupos de rutas para separar marcos.** `(app)` envuelve `/portfolio`, `/reports` y `/company` con el shell de la app y una guardia de cliente; `(auth)` agrupa ingreso, alta y confirmación; `admin/(console)` hace lo propio en la consola.
- **Un solo layout raíz.** `apps/web/src/app/layout.tsx` fija `lang="es"`, carga Geist y Geist Mono con `next/font/google`, aplica el tema antes del primer pintado con un script propio y comparte la sesión entre navegaciones.
- **Tailwind 4 configurado en CSS.** `globals.css` importa `tailwindcss` y `@heroui/styles`, declara los tokens del proyecto y se importa una sola vez desde el layout raíz. No hay `tailwind.config.js`, ni archivos `*.module.css`, ni `clsx`: las clases condicionales se arman con plantillas.
- **Navegación con `next/link` y `usePathname()`.** La comparación de la ruta actual es una función pura de `application/`, y el fragmento de la URL se observa con un hook propio porque `usePathname()` no lo transporta.
- **Los datos llegan por HTTP, no de la base.** `apps/web` no habla con Postgres ni con Supabase y no publica `route.ts`: pide todo a la API Fastify. Las páginas del App Router resuelven `params` y delegan el contenido a contenedores de cliente que leen con SWR.
- **La sesión se resuelve en el cliente.** `proxy.ts` protege las rutas con sesión y comparte la regla con una guardia de cliente; el rol sale del perfil verificado, no del formulario.
- **Errores como estado.** No hay `error.tsx` ni `not-found.tsx`: el 404 y la caída se distinguen en los hooks de estado y la pantalla los dibuja.
- **Accesibilidad en los formularios.** El linter de Next con sus reglas de accesibilidad está activo, cada campo enlaza su error con `aria-describedby` y anuncia con `role="alert"`, y el foco visible es un contorno de 2 px.
- **Metadatos: todavía no.** El repo no declara `metadata` ni `generateMetadata`; sólo el favicon por convención de archivos.

## Lo que no usa, y por qué

- **Server Actions y `revalidatePath`.** El backend es un servicio aparte, así que una acción de servidor tendría que hablar por HTTP igual que el resto del front. Las mutaciones van por un cliente HTTP tipado y se refrescan con `mutate()` de SWR.
- **Consultas a la base desde componentes de servidor.** La clave de servicio de la base vive sólo en la API, y las reglas de dependencias impiden que la web importe el dominio.
- **`loading.tsx` y `<Suspense>`.** El armazón es estático y el estado de espera es explícito en el cliente, con un esqueleto accesible.
- **`next/image`.** Los orígenes son endpoints autorizados y hosts que escribe quien redacta un artículo, así que no hay lista de hosts permitidos.
- **Streaming, caché y prerenderizado parcial.** La app corre con los valores por defecto de Next 16 y no declara `dynamic`, `revalidate` ni Cache Components.

Más detalle, capítulo por capítulo, en la guía de estudio publicada en el Blog. Para React en sí, ver [[react|React]].
