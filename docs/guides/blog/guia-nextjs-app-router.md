---
title: Next.js App Router: guía de estudio con el curso oficial
tags:
  - blog
  - nextjs
  - react
  - frontend
  - typescript
---

# Next.js App Router: guía de estudio con el curso oficial

Esta es una guía de estudio en español del App Router de Next.js, armada sobre el curso oficial Next.js Learn «dashboard-app»: los 17 capítulos que van del resumen general (capítulo 0) a los próximos pasos (capítulo 16), en el mismo orden en que el curso los presenta. El índice de abajo es el del curso; lo que cambia es el texto, que es propio, y las preguntas, que están reformuladas en lugar de copiadas.

Cada capítulo se lee con los mismos bloques. **Conceptos** explica la idea o la API en sí, con el código que hace falta para verla funcionar. **Práctica** resume los pasos del dashboard del curso y el código que produce cada uno, para que puedas ir construyendo la aplicación a medida que leés. **Preguntas de repaso** propone preguntas con su respuesta y el porqué de esa respuesta, para verificar qué quedó antes de seguir. **Así lo hace Vaqcrow** cuenta cómo este repositorio aplica —o deliberadamente no aplica— ese mismo concepto, con rutas reales de `apps/web`. El capítulo 16 no tiene práctica porque el curso ya no propone una: cierra con qué hacer después.

Sobre las versiones: cada afirmación técnica se contrastó contra la documentación vigente de Next.js y lo que se describe corresponde a Next 16 y React 19, que son las versiones de `apps/web` (`next` `^16.3.5`, `react` `^19.3.0`). Donde el curso quedó atrás respecto del framework, la diferencia se avisa en ese mismo apartado con un recuadro: un renombre como `middleware.ts` → `proxy.ts` o un cambio en la forma de `params` y `searchParams` no se corrige en silencio, porque el código del curso dejaría de compilar sin explicación.

Una aclaración sobre el material ajeno: el índice, los ejercicios y los quizzes del curso pertenecen a Vercel y a Next.js Learn, y esta guía no los reemplaza. El código de la práctica del dashboard viene de [vercel/next-learn](https://github.com/vercel/next-learn), publicado bajo licencia MIT, y en cada apartado se enlaza el capítulo original del curso.

## Índice

- [Capítulo 0 — Resumen general del curso](#capítulo-0--resumen-general-del-curso)
  - [0.1 Qué vas a aprender](#01-qué-vas-a-aprender)
  - [0.2 Conceptos](#02-conceptos)
  - [0.3 Práctica: el dashboard](#03-práctica-el-dashboard)
  - [0.4 Preguntas de repaso](#04-preguntas-de-repaso)
  - [0.5 Así lo hace Vaqcrow](#05-así-lo-hace-vaqcrow)
- [Capítulo 1 — Primeros pasos](#capítulo-1--primeros-pasos)
  - [1.1 Qué vas a aprender](#11-qué-vas-a-aprender)
  - [1.2 Conceptos](#12-conceptos)
  - [1.3 Práctica: el dashboard](#13-práctica-el-dashboard)
  - [1.4 Preguntas de repaso](#14-preguntas-de-repaso)
  - [1.5 Así lo hace Vaqcrow](#15-así-lo-hace-vaqcrow)
- [Capítulo 2 — Estilos con CSS](#capítulo-2--estilos-con-css)
  - [2.1 Qué vas a aprender](#21-qué-vas-a-aprender)
  - [2.2 Conceptos](#22-conceptos)
  - [2.3 Práctica: el dashboard](#23-práctica-el-dashboard)
  - [2.4 Preguntas de repaso](#24-preguntas-de-repaso)
  - [2.5 Así lo hace Vaqcrow](#25-así-lo-hace-vaqcrow)
- [Capítulo 3 — Optimizar fuentes e imágenes](#capítulo-3--optimizar-fuentes-e-imágenes)
  - [3.1 Qué vas a aprender](#31-qué-vas-a-aprender)
  - [3.2 Conceptos](#32-conceptos)
  - [3.3 Práctica: el dashboard](#33-práctica-el-dashboard)
  - [3.4 Preguntas de repaso](#34-preguntas-de-repaso)
  - [3.5 Así lo hace Vaqcrow](#35-así-lo-hace-vaqcrow)
- [Capítulo 4 — Crear layouts y páginas](#capítulo-4--crear-layouts-y-páginas)
  - [4.1 Qué vas a aprender](#41-qué-vas-a-aprender)
  - [4.2 Conceptos](#42-conceptos)
  - [4.3 Práctica: el dashboard](#43-práctica-el-dashboard)
  - [4.4 Preguntas de repaso](#44-preguntas-de-repaso)
  - [4.5 Así lo hace Vaqcrow](#45-así-lo-hace-vaqcrow)
- [Capítulo 5 — Navegar entre páginas](#capítulo-5--navegar-entre-páginas)
  - [5.1 Qué vas a aprender](#51-qué-vas-a-aprender)
  - [5.2 Conceptos](#52-conceptos)
  - [5.3 Práctica: el dashboard](#53-práctica-el-dashboard)
  - [5.4 Preguntas de repaso](#54-preguntas-de-repaso)
  - [5.5 Así lo hace Vaqcrow](#55-así-lo-hace-vaqcrow)
- [Capítulo 6 — Preparar la base de datos](#capítulo-6--preparar-la-base-de-datos)
  - [6.1 Qué vas a aprender](#61-qué-vas-a-aprender)
  - [6.2 Conceptos](#62-conceptos)
  - [6.3 Práctica: el dashboard](#63-práctica-el-dashboard)
  - [6.4 Preguntas de repaso](#64-preguntas-de-repaso)
  - [6.5 Así lo hace Vaqcrow](#65-así-lo-hace-vaqcrow)
- [Capítulo 7 — Traer datos](#capítulo-7--traer-datos)
  - [7.1 Qué vas a aprender](#71-qué-vas-a-aprender)
  - [7.2 Conceptos](#72-conceptos)
  - [7.3 Práctica: el dashboard](#73-práctica-el-dashboard)
  - [7.4 Preguntas de repaso](#74-preguntas-de-repaso)
  - [7.5 Así lo hace Vaqcrow](#75-así-lo-hace-vaqcrow)
- [Capítulo 8 — Renderizado estático y dinámico](#capítulo-8--renderizado-estático-y-dinámico)
  - [8.1 Qué vas a aprender](#81-qué-vas-a-aprender)
  - [8.2 Conceptos](#82-conceptos)
  - [8.3 Práctica: el dashboard](#83-práctica-el-dashboard)
  - [8.4 Preguntas de repaso](#84-preguntas-de-repaso)
  - [8.5 Así lo hace Vaqcrow](#85-así-lo-hace-vaqcrow)
- [Capítulo 9 — Streaming: armar la página por partes](#capítulo-9--streaming-armar-la-página-por-partes)
  - [9.1 Qué vas a aprender](#91-qué-vas-a-aprender)
  - [9.2 Conceptos](#92-conceptos)
  - [9.3 Práctica: el dashboard](#93-práctica-el-dashboard)
  - [9.4 Preguntas de repaso](#94-preguntas-de-repaso)
  - [9.5 Así lo hace Vaqcrow](#95-así-lo-hace-vaqcrow)
- [Capítulo 10 — Búsqueda y paginación](#capítulo-10--búsqueda-y-paginación)
  - [10.1 Qué vas a aprender](#101-qué-vas-a-aprender)
  - [10.2 Conceptos](#102-conceptos)
  - [10.3 Práctica: el dashboard](#103-práctica-el-dashboard)
  - [10.4 Preguntas de repaso](#104-preguntas-de-repaso)
  - [10.5 Así lo hace Vaqcrow](#105-así-lo-hace-vaqcrow)
- [Capítulo 11 — Mutar datos](#capítulo-11--mutar-datos)
  - [11.1 Qué vas a aprender](#111-qué-vas-a-aprender)
  - [11.2 Conceptos](#112-conceptos)
  - [11.3 Práctica: el dashboard](#113-práctica-el-dashboard)
  - [11.4 Preguntas de repaso](#114-preguntas-de-repaso)
  - [11.5 Así lo hace Vaqcrow](#115-así-lo-hace-vaqcrow)
- [Capítulo 12 — Manejo de errores](#capítulo-12--manejo-de-errores)
  - [12.1 Qué vas a aprender](#121-qué-vas-a-aprender)
  - [12.2 Conceptos](#122-conceptos)
  - [12.3 Práctica: el dashboard](#123-práctica-el-dashboard)
  - [12.4 Preguntas de repaso](#124-preguntas-de-repaso)
  - [12.5 Así lo hace Vaqcrow](#125-así-lo-hace-vaqcrow)
- [Capítulo 13 — Mejorar la accesibilidad](#capítulo-13--mejorar-la-accesibilidad)
  - [13.1 Qué vas a aprender](#131-qué-vas-a-aprender)
  - [13.2 Conceptos](#132-conceptos)
  - [13.3 Práctica: el dashboard](#133-práctica-el-dashboard)
  - [13.4 Preguntas de repaso](#134-preguntas-de-repaso)
  - [13.5 Así lo hace Vaqcrow](#135-así-lo-hace-vaqcrow)
- [Capítulo 14 — Autenticación: quién sos y qué podés abrir](#capítulo-14--autenticación-quién-sos-y-qué-podés-abrir)
  - [14.1 Qué vas a aprender](#141-qué-vas-a-aprender)
  - [14.2 Conceptos](#142-conceptos)
  - [14.3 Práctica: el dashboard](#143-práctica-el-dashboard)
  - [14.4 Preguntas de repaso](#144-preguntas-de-repaso)
  - [14.5 Así lo hace Vaqcrow](#145-así-lo-hace-vaqcrow)
- [Capítulo 15 — Metadatos: el título de la pestaña y la tarjeta al compartir](#capítulo-15--metadatos-el-título-de-la-pestaña-y-la-tarjeta-al-compartir)
  - [15.1 Qué vas a aprender](#151-qué-vas-a-aprender)
  - [15.2 Conceptos](#152-conceptos)
  - [15.3 Práctica: el dashboard](#153-práctica-el-dashboard)
  - [15.4 Preguntas de repaso](#154-preguntas-de-repaso)
  - [15.5 Así lo hace Vaqcrow](#155-así-lo-hace-vaqcrow)
- [Capítulo 16 — Próximos pasos](#capítulo-16--próximos-pasos)
  - [16.1 Qué vas a aprender](#161-qué-vas-a-aprender)
  - [16.2 Conceptos](#162-conceptos)
  - [16.3 Preguntas de repaso](#163-preguntas-de-repaso)
  - [16.4 Así lo hace Vaqcrow](#164-así-lo-hace-vaqcrow)

## Capítulo 0 — Resumen general del curso

> [!info] Fuente
> Basado en [Course overview (intro)](https://nextjs.org/learn/dashboard-app) de Next.js Learn. Texto propio en español.

### 0.1 Qué vas a aprender

Este capítulo es la puerta de entrada: no enseña todavía ninguna API. Sirve para saber qué vas a construir durante los 16 capítulos siguientes, qué necesitás tener instalado antes de empezar y cómo está armada esta guía para que la uses como material de estudio y no solo como lectura.

En concreto, al terminarlo vas a poder responder:

1. Qué aplicación completa construye el curso y qué cinco capacidades tiene.
2. Qué conocimiento previo se da por sentado (React y JavaScript) y qué pasa si te falta.
3. Qué requisitos de sistema y qué cuentas externas hacen falta.
4. Cómo se lee cada capítulo de esta guía: conceptos, práctica, preguntas y el recuadro de Vaqcrow.

### 0.2 Conceptos

#### El proyecto del curso: un dashboard financiero

Next.js Learn no enseña con fragmentos sueltos: todo el curso gira alrededor de una única aplicación, un panel de facturación para una empresa ficticia. Esa decisión pedagógica importa, porque cada capítulo agrega una pieza a algo que sigue funcionando en el navegador, en lugar de mostrar APIs aisladas que se olvidan a la semana.

La aplicación final tiene cinco capacidades concretas:

1. Una página de inicio pública, sin sesión.
2. Una pantalla de login.
3. Páginas de dashboard que solo se ven con sesión iniciada.
4. Alta, edición y borrado de facturas por parte de quien tiene la sesión.
5. Una base de datos Postgres detrás de todo lo anterior, que se conecta recién en un capítulo posterior.

> [!note] Por qué el orden del curso es el que es
> El curso prefiere que veas primero la interfaz funcionando con datos de relleno y recién después conectes la base de datos. Así cada concepto de renderizado, navegación y estilos se puede estudiar sin la variable adicional de la persistencia, y cuando la base de datos aparece ya tenés dónde mirar el efecto de cada consulta.

Ese recorrido cubre lo mínimo que necesita cualquier aplicación de negocio real: mostrar datos, proteger rutas, escribir datos y equivocarse de forma controlada. Es la misma forma que tienen las aplicaciones de este repositorio, y por eso al final de cada capítulo hay una sección que compara el concepto con `apps/web`.

#### Requisitos previos: React, JavaScript y dos cuentas

El curso asume una base de React y de JavaScript moderno. No hace falta ser experto, pero sí reconocer componentes, props, estado y hooks, y sentirse cómodo con `async`/`await` y desestructuración. El material de React Foundations del propio sitio cubre justo eso, incluidos los temas nuevos que el App Router usa todo el tiempo: componentes de servidor y `Suspense`.

En el plano de la máquina y de las cuentas, la lista es corta:

| Requisito | Detalle | Por qué hace falta |
| --- | --- | --- |
| Node.js | 20.9 o superior | `create-next-app`, el servidor de desarrollo y los scripts del curso corren sobre Node |
| Sistema operativo | macOS, Windows (con WSL) o Linux | Es donde se ejecuta el proyecto local |
| Cuenta de GitHub | gratuita | El código de partida se obtiene desde un repositorio |
| Cuenta de Vercel | gratuita | El curso despliega la app y provisiona la base de datos desde ahí |

> [!tip] Si tu versión de Node es más nueva, no hay problema
> El requisito del curso es un mínimo, no un rango cerrado. Este repositorio, por ejemplo, fija Node `>=24.0.0 <25.0.0` en su `package.json`, muy por encima del mínimo del curso, y el material del curso se sigue igual.

> [!warning] Un matiz frente a Next 16
> El curso está escrito y mantenido para la versión actual del framework, y su vocabulario ya refleja el cambio de Next 16: donde antes se decía *Middleware* hoy se dice **Proxy** (`proxy.ts` en la raíz del proyecto o dentro de `src/`, con una función exportada llamada `proxy`). Si leés material viejo del curso o de un blog que hable de `middleware.ts`, es el mismo concepto con otro nombre. Este repositorio ya usa `apps/web/src/proxy.ts` y Next `^16.3.5` con React `^19.3.0`, así que el código del curso encaja sin traducciones.

#### El mapa de temas del curso

El resumen del curso enumera once áreas, y conviene leerlas como un índice mental de lo que viene, no como una lista para memorizar. Agrupadas por el problema que resuelven:

- **Presentación**: estilos (varias estrategias, desde CSS global hasta clases utilitarias) y optimización de imágenes, enlaces y tipografías.
- **Estructura**: rutas armadas por el sistema de archivos, con layouts y páginas anidados, y navegación entre ellas.
- **Datos**: una base Postgres, las buenas prácticas de consulta y el renderizado por streaming para no bloquear la pantalla.
- **Interacción**: búsqueda y paginación sobre parámetros de la URL, y mutaciones con Server Actions más revalidación de la caché.
- **Robustez**: errores generales y `404`, validación del lado del servidor y accesibilidad de formularios.
- **Cierre**: autenticación con sesión persistida, metadatos para compartir, y un capítulo final de próximos pasos.

> [!note] Cómo se relaciona con el resto de esta guía
> Cada una de esas áreas es un capítulo de esta serie, en el mismo orden que el curso. El capítulo 0 no avanza sobre ninguna: describe el contrato completo para que sepas dónde estás parado cuando llegues al capítulo 6 y el proyecto todavía no tenga base de datos.

#### Cómo está organizada esta guía

Cada capítulo de esta serie tiene siempre las mismas cinco partes, y el nombre de cada una se repite a lo largo de todo el artículo:

- **Qué vas a aprender**: el objetivo del capítulo en cuatro o cinco puntos, antes de cualquier código.
- **Conceptos**: el modelo mental, con las APIs nombradas de forma explícita y los fragmentos de código cortos.
- **Práctica: el dashboard**: los pasos del curso, numerados, con la ruta del archivo que se toca y solo el código necesario.
- **Preguntas de repaso**: las preguntas del cuestionario del curso reformuladas, con respuesta y la razón, más algunas propias cuando el capítulo deja algo afuera.
- **Así lo hace Vaqcrow**: cómo el repositorio de esta aplicación web aplica el concepto, con rutas reales; si no lo aplica, se dice.

El código de la práctica proviene de [vercel/next-learn](https://github.com/vercel/next-learn) (licencia MIT), recortado a lo mínimo para que se entienda cada paso. La prosa y las preguntas son propias: la guía original es material de estudio, no un texto a traducir.

### 0.3 Práctica: el dashboard

El capítulo introductorio no trae pasos de código: termina invitando a empezar el capítulo 1. Lo que sí se puede hacer acá es dejar el entorno listo, para que el primer capítulo sea solo crear el proyecto y no pelearse con versiones.

1. **Verificar Node.** El mínimo del curso es 20.9.

   ```shell
   node --version
   ```

2. **Verificar el gestor de paquetes.** El curso usa `pnpm`, igual que la guía; cualquier gestor sirve, pero los comandos de los capítulos siguientes están escritos con `pnpm`.

   ```shell
   pnpm --version
   ```

3. **Ubicar el código de origen del curso.** No hace falta clonarlo todavía: el capítulo 1 crea el proyecto a partir de la rama con el código de partida, así que alcanza con tener el enlace a mano.

   ```text
   https://github.com/vercel/next-learn  →  carpeta dashboard-app
   ```

4. **Confirmar las cuentas.** GitHub para traer el código y Vercel para el despliegue y la base de datos del capítulo 6. Sin la segunda, la práctica se puede seguir hasta el capítulo 5 y después se corta.

5. **Anotar la versión de Next que vas a usar.** El curso sigue la versión actual; este repositorio usa `^16.3.5`. Si tu proyecto arranca en una versión mayor, revisá el `proxy.ts` del capítulo de autenticación antes de copiar código de un tutorial viejo.

> [!tip] Nada de esto bloquea la lectura
> Si todavía no querés instalar nada, los capítulos 0 a 3 se entienden igual: describen el proyecto y sus convenciones. La práctica recién se vuelve imprescindible cuando aparece el servidor de desarrollo.

### 0.4 Preguntas de repaso

> [!note] Este capítulo no tiene cuestionario
> La página de introducción del curso no incluye preguntas. Las de abajo son propias y cubren lo que el resumen sí afirma: el alcance del proyecto, los requisitos y el lugar de la base de datos en el recorrido.

**1. ¿Qué se construye a lo largo del curso y qué cinco cosas hace al terminar?**
- Respuesta: un panel de facturación con una página pública de inicio, una pantalla de login, páginas de dashboard protegidas por sesión, alta/edición/borrado de facturas y una base Postgres que respalda todo.
- Por qué: el curso elige una sola aplicación de punta a punta en lugar de ejemplos sueltos, y las cinco capacidades son las que el resumen enumera; reconocerlas sirve para ubicar cada capítulo en la app.

**2. ¿En qué momento del recorrido entra la base de datos y por qué tan tarde?**
- Respuesta: entra alrededor del capítulo 6, cuando la interfaz, el enrutado y los estilos ya están resueltos con datos de relleno.
- Por qué: separar la interfaz de la persistencia permite estudiar renderizado y navegación sin esa variable; el propio resumen dice que la base de datos se configura «en un capítulo posterior».

**3. ¿Qué conocimiento previo se presupone y qué material lo cubre?**
- Respuesta: React y JavaScript modernos a nivel de componentes, props, estado y hooks, más componentes de servidor y `Suspense`. El curso de React Foundations del mismo sitio cubre esa base.
- Por qué: sin eso, términos como Server Component, caché o Server Action quedan sin anclaje; el prerequisito es explícito en la página.

**4. ¿Qué requisitos de sistema y de cuentas hay que cumplir antes de empezar?**
- Respuesta: Node.js 20.9 o superior, macOS, Windows con WSL o Linux, una cuenta de GitHub y una de Vercel.
- Por qué: el resumen los separa a propósito de los requisitos de conocimiento: son verificables en un minuto, y quedarse sin la cuenta de Vercel corta la práctica en el capítulo de la base de datos.

**5. ¿Por qué el nombre de un archivo de Next 16 puede confundir a quien lee tutoriales anteriores?**
- Respuesta: porque `middleware.ts` pasó a llamarse `proxy.ts` en Next 16, y la función exportada se llama `proxy`.
- Por qué: es el mismo mecanismo y el mismo lugar, y el curso ya usa el nombre nuevo, así que conviene reconocer ambos para no seguir instrucciones de una convención retirada.

### 0.5 Así lo hace Vaqcrow

El curso construye un panel de facturación; Vaqcrow construye una aplicación de financiamiento con tres roles (PYME, INVERSOR, ADMIN). La forma general —página pública, login, área privada por rol, base Postgres— es la misma, y se puede ver en el repositorio:

- **Página pública de inicio**: `apps/web/src/app/page.tsx` es la landing, y `apps/web/src/app/layout.tsx` es el layout raíz de toda la app: carga las tipografías con `next/font/google` (Geist y Geist Mono, self-hosteadas en el build) y aplica el tema antes del primer pintado con un script propio.
- **Login**: `apps/web/src/app/(auth)/login` — el grupo de rutas `(auth)` agrupa las pantallas de sesión (también `signup` y `account-confirmed`) sin agregar un segmento a la URL.
- **Área privada por rol**: `apps/web/src/app/(app)/layout.tsx` monta el shell y un `RouteGate` cliente para `portfolio`, `reports` y `company`; el propio archivo aclara que la redirección de visitantes anónimos o con el rol equivocado ya ocurrió antes, en el servidor.
- **Protección en el servidor**: `apps/web/src/proxy.ts` es el equivalente del «Proxy» que el curso usa en el capítulo de autenticación. La consola `/admin` vive en su propio grupo, `apps/web/src/app/admin/(console)`.
- **Base de datos**: a diferencia del curso, que aprovisiona Postgres desde Vercel, acá la base es Postgres en Supabase, con migraciones versionadas en `supabase/migrations/` y RLS por rol. La persistencia es real, igual que en el curso; el proveedor y la forma de administrarla son distintos.

Lo que **no** aplica: el curso enseña un CRUD de facturas como ejemplo de mutación, y Vaqcrow no tiene facturas — su equivalente es el ciclo de campaña y aportes en `/company`. Tampoco usa la plantilla de datos de relleno del curso: los datos vienen de la API.

## Capítulo 1 — Primeros pasos

> [!info] Fuente
> Basado en [Getting Started](https://nextjs.org/learn/dashboard-app/getting-started) de Next.js Learn. Texto propio en español.

### 1.1 Qué vas a aprender

Este capítulo no enseña todavía ninguna característica del framework: prepara el terreno. Al terminarlo tenés un proyecto Next.js funcionando en tu máquina, entendés qué carpetas vas a tocar durante el resto del curso y sabés por qué el curso arranca con código ya escrito en lugar de un `index.html` vacío.

Los cuatro temas concretos son:

1. Crear una aplicación con `create-next-app` a partir de un ejemplo publicado.
2. Reconocer la estructura de carpetas del proyecto del curso.
3. Entender el rol de los datos de relleno (*placeholder data*) y de los tipos de TypeScript mientras no hay base de datos.
4. Levantar el servidor de desarrollo y confirmar que la app responde.

> [!note] Código de origen
> Los fragmentos que aparecen en la práctica provienen de [vercel/next-learn](https://github.com/vercel/next-learn) (licencia MIT), el repositorio oficial del curso. Están recortados a lo mínimo necesario para que se entienda cada paso.

### 1.2 Conceptos

#### El andamiaje: create-next-app

`create-next-app` es la CLI oficial para arrancar un proyecto. Instala dependencias, genera la configuración de TypeScript, ESLint y Tailwind, y deja un App Router ya configurado. En lugar de crear archivos a mano, el curso lo invoca con `--example`, que clona una plantilla de un repositorio público:

```bash
npx create-next-app@latest nextjs-dashboard \
  --example "https://github.com/vercel/next-learn/tree/main/dashboard/starter-example" \
  --use-pnpm
```

El primer argumento es el nombre de la carpeta. `--example` acepta un nombre del catálogo de plantillas o una URL de GitHub; acá se usa la URL porque apunta a una rama del repositorio del curso. `--use-pnpm` fija el gestor de paquetes para que el resto de las instrucciones (y el `pnpm-lock.yaml`) coincidan.

> [!tip] Por qué pnpm
> El curso lo recomienda por velocidad y por el uso de disco: pnpm guarda una sola copia de cada versión en un almacén y enlaza el resto. Si no lo tenés, se instala una vez de forma global con `npm install -g pnpm` y después se usa siempre igual.

#### Por qué el curso arranca con código ya escrito

La mayoría de los tutoriales te hacen tipear cada archivo desde cero. Este no: el proyecto base ya trae la interfaz del dashboard y vos escribís las piezas que enseñan el framework. La razón es de calco con el trabajo real: casi nunca empezás un repositorio vacío, sino uno con decisiones tomadas por otras personas. La contrapartida es que al principio no vas a entender todo lo que ves, y está previsto que así sea.

Una vez creado el proyecto, se entra a la carpeta y se abre en el editor:

```bash
cd nextjs-dashboard
```

#### La estructura de carpetas del proyecto

```text
nextjs-dashboard/
├── app/
│   ├── lib/          # utilidades y funciones de acceso a datos
│   ├── ui/           # componentes visuales (tarjetas, tablas, formularios)
│   └── ...           # páginas y layouts de las rutas
├── public/           # assets estáticos (imágenes, íconos)
└── next.config.ts    # configuración del framework
```

Cuatro ideas para retener:

- **`app/`** es el corazón: cada carpeta con un `page.tsx` es una ruta, y ahí vive también la lógica de la aplicación.
- **`app/lib/`** concentra funciones reutilizables, incluidas las consultas a datos que aparecen más adelante en el curso.
- **`app/ui/`** tiene los componentes ya estilizados. No hay que diseñarlos: el curso los entrega para no gastar el tiempo en CSS de tarjetas.
- **`public/`** es lo único que se sirve tal cual, sin pasar por el compilador.

Los archivos de configuración (`next.config.ts`, `tsconfig.json`, `postcss.config.mjs`) los genera la CLI y el curso no los modifica.

#### Datos de relleno antes de tener base de datos

Una interfaz no se puede probar sin datos. Mientras no existe una base real, hay dos caminos habituales: objetos o JSON escritos a mano, o un servicio externo que devuelva respuestas falsas (mockAPI y similares). El curso toma el primero y entrega `app/lib/placeholder-data.ts`, donde **cada colección representa una tabla** que después se va a crear en la base:

```ts
// app/lib/placeholder-data.ts
const invoices = [
  {
    customer_id: customers[0].id,
    amount: 15795,
    status: 'pending',
    date: '2022-12-06',
  },
  {
    customer_id: customers[1].id,
    amount: 20348,
    status: 'pending',
    date: '2022-11-14',
  },
  // ...
];
```

Más adelante ese mismo archivo se usa para sembrar la base: los datos de relleno no son descartables, son la semilla.

#### TypeScript como contrato con los datos

Casi todos los archivos del proyecto terminan en `.ts` o `.tsx`. No hace falta saber TypeScript para seguir el curso —los fragmentos vienen resueltos— pero sí conviene entender qué aporta: describir la forma de los datos que llegan de la base, para que el editor y el compilador detecten un error antes de que lo haga el usuario.

En `app/lib/definitions.ts` están esos tipos escritos a mano:

```ts
// app/lib/definitions.ts
export type Invoice = {
  id: string;
  customer_id: string;
  amount: number;
  date: string;
  // Unión de strings: `status` solo puede valer uno de estos dos valores.
  status: 'pending' | 'paid';
};
```

Ese `'pending' | 'paid'` es lo más útil del ejemplo: si un componente compara contra `'pagado'` o asigna `'cancelled'`, el error aparece al compilar. Lo mismo pasa con `amount`: pasarle un string donde va un número se detecta sin ejecutar la app.

> [!tip] Cuando el esquema crece
> Declarar los tipos a mano escala mal. Con una base de datos real conviene generar los tipos desde el esquema (Prisma o Drizzle lo hacen automáticamente). Next.js detecta TypeScript solo, instala lo necesario y trae un plugin para el editor con autocompletado.

#### Levantar el servidor de desarrollo

Primero se instalan las dependencias del proyecto descargado y después se levanta el servidor:

```bash
pnpm i
pnpm dev
```

`pnpm dev` levanta Next.js en el puerto **3000**. Abrir `http://localhost:3000` tiene que mostrar la home del dashboard, deliberadamente sin estilos: el capítulo siguiente se ocupa de eso. Ese contraste es intencional y sirve como punto de partida visual.

#### Lo que cambió en Next 16

> [!warning] El capítulo quedó atrás en algunos detalles de la CLI
> La versión documentada hoy es Next.js 16. Al correr `create-next-app` con un Next 16 las diferencias que notás son de andamiaje, no de concepto:
>
> - **Turbopack es el bundler por defecto** de `next dev` y `next build`. Ya no hay que activarlo con una bandera; para volver al compilador anterior existe `--rspack`, pero no es lo que el curso asume.
> - **Cache Components viene activado por defecto** en proyectos con App Router. El curso no lo menciona porque se escribió antes; cuando llegues a los capítulos de datos y caché, tenelo presente.
> - **La CLI crea un `AGENTS.md`** para asistentes de código por defecto (`--agents-md`), algo que no existía cuando se grabó el curso.
> - **`--src-dir`** mueve todo el árbol de `app/` a `src/app/`. El curso usa la raíz; muchos proyectos reales usan `src/`.
>
> La bandera `--use-pnpm` sigue vigente y el comando del capítulo funciona igual.

### 1.3 Práctica: el dashboard

Esta es la puesta en marcha del proyecto que se va a extender durante los 16 capítulos restantes. Todo el código propio del capítulo son cuatro comandos y dos archivos para leer.

1. **Instalar pnpm si no lo tenés.** Una sola vez por máquina:

   ```bash
   npm install -g pnpm
   ```

2. **Ubicate en la carpeta donde quieras el proyecto** y crealo desde el ejemplo del curso:

   ```bash
   cd ~/proyectos
   npx create-next-app@latest nextjs-dashboard \
     --example "https://github.com/vercel/next-learn/tree/main/dashboard/starter-example" \
     --use-pnpm
   ```

   La descarga tarda un poco: clona la plantilla, instala dependencias y genera la configuración.

3. **Entrá al proyecto y abrí `app/` en el editor.** Recorré `app/lib/ui` solo para ubicarte; no hace falta entender cada componente todavía.

4. **Leé los datos de relleno.** Abrí `app/lib/placeholder-data.ts` y buscá `invoices`. Fijate que cada objeto tiene la forma exacta de una fila de la tabla que se va a crear en el capítulo 6.

5. **Leé los tipos.** Abrí `app/lib/definitions.ts` y localizá el tipo `Invoice`. Es el contrato que van a respetar tanto los datos de relleno como las consultas reales.

6. **Instalá dependencias y levantá el servidor:**

   ```bash
   pnpm i
   pnpm dev
   ```

   Si el puerto 3000 está ocupado, Next.js avisa y ofrece otro; el propio mensaje de la consola dice en qué URL quedó escuchando.

7. **Verificá la home** en `http://localhost:3000`. Debería verse un dashboard sin estilos. Si ves esa pantalla, el capítulo está cumplido: la app compila, el App Router resuelve la ruta raíz y el entorno de desarrollo funciona.

> [!example] Estado al cerrar el capítulo
> Un proyecto `nextjs-dashboard` con la plantilla del curso en marcha, `app/` explorado, los datos de relleno y los tipos identificados, y la home respondiendo en el puerto 3000. No hay código propio escrito todavía: el primer archivo que se modifica aparece en el capítulo 2, cuando se estiliza la home.

### 1.4 Preguntas de repaso

El capítulo original no trae cuestionario, así que estas preguntas son propias y cubren lo que conviene retener antes de seguir.

**1. ¿Por qué el curso te entrega el dashboard ya construido en lugar de hacerte escribir cada componente?**

- Respuesta: para que el tiempo de estudio se concentre en las características de Next.js y no en escribir CSS de tarjetas y tablas; además se parece más al trabajo real, donde se entra a un repositorio con código ajeno.
- Por qué: importa el criterio, no la comodidad. Saber leer código que no escribiste es una habilidad distinta de escribir código nuevo, y el curso la entrena desde el primer minuto.

**2. ¿Qué hace exactamente `--example` en el comando de `create-next-app` y por qué conviene fijar `--use-pnpm`?**

- Respuesta: `--example` hace que la CLI clone una plantilla publicada en lugar de generar un proyecto vacío con el andamiaje por defecto; `--use-pnpm` fuerza el gestor de paquetes para que el lockfile y los comandos coincidan con los del curso.
- Por qué: el gestor de paquetes es una decisión de proyecto, no un detalle: mezclar `npm`, `yarn` y `pnpm` en el mismo repositorio produce lockfiles contradictorios y árboles de dependencias distintos entre personas.

**3. ¿Para qué están los datos de relleno y qué pasa con ellos más adelante?**

- Respuesta: `app/lib/placeholder-data.ts` contiene objetos con la forma de cada tabla para poder armar y probar la interfaz antes de tener base de datos; en el capítulo de base de datos ese mismo archivo se usa como semilla.
- Por qué: es un dato descartable que se vuelve permanente. Si lo tratás como basura temporal, te sorprende que la base del curso se popule con él.

**4. ¿Qué problema resuelve el tipo `Invoice` de `definitions.ts` y en qué caso dejaría de alcanzar?**

- Respuesta: describe la forma de una fila y restringe `status` a `'pending' | 'paid'`, de modo que un valor inventado o un `amount` como string fallan al compilar; deja de alcanzar cuando el esquema cambia seguido, porque un tipo escrito a mano se desincroniza en silencio.
- Por qué: ahí entra la recomendación del curso de generar los tipos desde el esquema con Prisma o Drizzle: el tipo deja de ser una declaración de intenciones y pasa a derivarse de la fuente de verdad.

**5. Según la estructura que viste, ¿dónde pondrías una función que consulta datos y dónde un componente de tabla?**

- Respuesta: la función en `app/lib/`, el componente en `app/ui/`.
- Por qué: ese recorte separa acceso a datos de presentación y es el mismo criterio que reaparece más adelante, cuando esas funciones de `app/lib/` pasan a ejecutarse en el servidor.

### 1.5 Así lo hace Vaqcrow

Vaqcrow usa Next.js `^16.3.5` con React `^19.3.0` en `apps/web`. El andamiaje coincide en lo grueso con el del curso, pero la estructura no:

- **Se creó con `--src-dir`.** El árbol está en `apps/web/src/app/`, y el alias del `tsconfig` es `"@/*": ["./src/*"]`, de ahí las importaciones `@/presentation/...`.
- **No hay `app/lib` ni `app/ui`.** Los reemplazan `apps/web/src/presentation/components/` (el equivalente a `app/ui/`) y `apps/web/src/application/`, que agrupa lógica pura y selectores por feature: `about/`, `blog/`, `help/`, `landing/`, `navigation/`, `portfolio/`, `ports/`. La separación no es estética: `.dependency-cruiser.cjs` prohíbe que `application/` importe React y que `presentation/` importe `@vaqcrow/contracts` salvo como tipo, y esas reglas se vuelven inauditables si los componentes viven dentro de `app/`.
- **Las rutas usan route groups.** `apps/web/src/app/(app)/` agrupa `company/` (área PyME), `portfolio/` y `reports/` con un layout común; `(auth)/` agrupa el ingreso; `admin/`, `blog/`, `campaigns/`, `explore/` y `help/` cuelgan directo de `app/`. El paréntesis no aparece en la URL. Ese es el tema del capítulo 4.
- **`next.config.ts` está vacío a propósito**, igual que en el curso: la configuración por defecto alcanza.
- **Los datos de relleno y los tipos no viven en `apps/web`.** Donde el curso simula tablas en `app/lib/placeholder-data.ts` y declara tipos en `definitions.ts`, acá los contratos viajan en `packages/contracts` y el dominio en `packages/domain`. `apps/web` tiene prohibido importar `packages/domain` —la autoridad de esos datos es la API— y tampoco lee datos de negocio directo de Supabase.
- **La home no está cruda.** Hay Tailwind 4 vía `@tailwindcss/postcss`, importado una sola vez desde `apps/web/src/app/layout.tsx`, que además carga Geist y Geist Mono con `next/font/google` y las autoaloja en el build.

Lo idéntico al curso es el arranque: `pnpm dev` en `apps/web` —o `pnpm run dev:web:docker` / `pnpm run dev:web:cloud` para usar un perfil de entorno— con la app en el puerto que informe la consola.

## Capítulo 2 — Estilos con CSS

> [!info] Fuente
> Basado en [CSS Styling](https://nextjs.org/learn/dashboard-app/css-styling) de Next.js Learn. Texto propio en español.

### 2.1 Qué vas a aprender

En el capítulo anterior el dashboard arrancó sin una sola regla de estilo: las páginas se veían como HTML crudo y el `<h1>` heredaba la tipografía del navegador. Este capítulo resuelve ese punto y, sobre todo, instala un criterio: Next.js no tiene un sistema de estilos propio, admite varios y no son excluyentes entre sí.

Al terminar deberías poder:

- poner una hoja de estilos global y explicar por qué el lugar natural para importarla es el `layout` raíz;
- escribir estilos con clases utilitarias de Tailwind y entender qué problema de mantenimiento resuelven;
- escribir estilos con CSS Modules y entender qué problema distinto resuelven;
- alternar clases según el estado de un componente sin convertir el atributo `className` en una concatenación ilegible;
- nombrar las alternativas (Sass, CSS-in-JS) y saber cuándo el curso las deja de lado.

La idea que conviene llevarse: **Tailwind y CSS Modules responden a preguntas diferentes**. Tailwind evita que el estilo viva lejos del marcado; CSS Modules evita que un nombre de clase signifique dos cosas en dos archivos distintos. Un proyecto puede usar los dos, y el codebase real de este repositorio lo hace en pequeña escala.

### 2.2 Conceptos

#### Estilos globales: una hoja y un único punto de importación (css styling)

El proyecto del curso trae `/app/ui/global.css` con reglas que aplican a todas las rutas: un reset, la tipografía base, el color de los enlaces. CSS global en el App Router se importa como un módulo más, y el lugar recomendado es el `layout` raíz, porque ese archivo envuelve a todas las rutas de la aplicación y se evalúa una sola vez.

```tsx
// app/layout.tsx  (vercel/next-learn, MIT)
import '@/app/ui/global.css';

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
```

Dos consecuencias que no son obvias cuando venís de una app con `<link rel="stylesheet">` en el HTML:

1. **El import es un import de JavaScript, no un `<link>`.** No hay que declarar la hoja en el HTML ni en un array de assets: se importa y el bundler se encarga.
2. **Se puede importar CSS global en muchos lugares, pero conviene en uno.** Next.js lo permite; el problema es el orden: si dos puntos de entrada importan la misma hoja global, el resultado depende del orden de evaluación. Un solo import en el `layout` raíz elimina esa pregunta.

Con la hoja importada, la página deja de verse sin estilos. Y acá aparece la primera sorpresa del capítulo: la hoja no tenía reglas propias de diseño, solo tres directivas de Tailwind. Es decir, los estilos vinieron de una dependencia, no de CSS escrito a mano.

#### Tailwind: el estilo dentro del marcado (css styling)

Tailwind es un framework de clases utilitarias: en vez de inventar `.card-titulo` en un archivo aparte, se compone el estilo con clases atómicas en el `className` del elemento.

```tsx
<h1 className="text-blue-500">Ahora soy azul</h1>
```

La ventaja no es escribir menos, es **no tener que mantener la correspondencia** entre un nombre de clase inventado y el elemento que lo usa: si el elemento desaparece, sus clases desaparecen con él. El costo también es real y conviene decirlo: el marcado queda cargado de decisiones visuales y hay que aprender el vocabulario.

El curso usa Tailwind en el dashboard y propone un ejercicio con un triángulo hecho de bordes:

```tsx
// app/page.tsx — el bloque que el curso pide pegar (vercel/next-learn, MIT)
<div className="relative w-0 h-0 border-l-[15px] border-r-[15px] border-b-[26px] border-l-transparent border-r-transparent border-b-black" />
```

Un `<div>` sin contenido, ancho y alto cero, y tres bordes: el inferior negro y los laterales transparentes. El resultado es un triángulo negro apuntando hacia arriba. Los corchetes (`border-b-[26px]`) son la sintaxis de Tailwind para un valor arbitrario que no está en su escala.

> [!warning] El curso está escrito para Tailwind v3; Next 16 documenta v4
> El capítulo muestra `@tailwind base; @tailwind components; @tailwind utilities;` en `global.css`. Eso es Tailwind v3. Con **Tailwind v4** — la versión que instala `create-next-app` hoy — la hoja arranca con una sola línea, `@import "tailwindcss";`, la configuración dejó de vivir en `tailwind.config.js` y pasó al CSS con `@theme`, y la detección de archivos a escanear es automática. Además, la documentación vigente de Next (v16.5) instala el paquete `tailwindcss` con el loader `@tailwindcss/turbopack` declarado en `turbopack.rules` de `next.config.ts`, y reserva el plugin `@tailwindcss/postcss` para cuando se compila con `--webpack` o Rspack. Las clases utilitarias en el JSX — que es lo que el capítulo enseña de verdad — son idénticas en ambas versiones.

#### CSS Modules: el mismo triángulo, con CSS de verdad (css styling)

Si preferís escribir reglas CSS tradicionales y dejar el estilo fuera del JSX, el App Router soporta CSS Modules: un archivo `*.module.css` cuyas clases se renombran de forma única en el build.

```css
/* app/ui/home.module.css  (vercel/next-learn, MIT) */
.shape {
  height: 0;
  width: 0;
  border-bottom: 30px solid black;
  border-left: 20px solid transparent;
  border-right: 20px solid transparent;
}
```

```tsx
// app/page.tsx
import styles from '@/app/ui/home.module.css';

<main className="flex min-h-screen flex-col p-6">
  <div className={styles.shape} />
</main>
```

La clave está en lo que ocurre en el build: `.shape` no llega al navegador como `.shape`, sino como algo del estilo `home_shape__a1b2c`. Por eso dos archivos distintos pueden declarar `.shape` sin pisarse. El `styles` importado es un objeto cuyas propiedades son los nombres de clase — no hay magia en tiempo de ejecución, es un mapa de strings.

Dos detalles prácticos:

- Los nombres con guiones se acceden con corchetes: `styles['shape-grande']`. Es la razón por la que muchos equipos usan camelCase en CSS Modules.
- Un CSS Module **no** es global: no sirve para estilos del `<html>`, resets ni tokens compartidos. Para eso está la hoja global del apartado anterior, y las variables CSS son el puente entre las dos.

Tailwind y CSS Modules no compiten: se elige uno como base y el otro queda disponible. El propio curso sigue con Tailwind, pero deja el módulo creado para mostrar el equivalente exacto.

#### Clases condicionales con clsx (css styling)

El caso que rompe la comodidad de Tailwind: un elemento cuyo color depende del estado. La solución ingenua es un template string con un ternario, y con dos condiciones ya se vuelve ilegible.

```tsx
// app/ui/invoices/status.tsx  (vercel/next-learn, MIT)
import clsx from 'clsx';

export default function InvoiceStatus({ status }: { status: string }) {
  return (
    <span
      className={clsx('inline-flex items-center rounded-full px-2 py-1 text-sm', {
        'bg-gray-100 text-gray-500': status === 'pending',
        'bg-green-500 text-white': status === 'paid',
      })}
    >
      {/* … */}
    </span>
  );
}
```

`clsx` recibe cualquier mezcla de strings, objetos y arreglos, descarta lo que evalúa a `false`, `null` y `undefined`, y devuelve un único string. No genera CSS ni conoce Tailwind: es un formateador de `className`. Esa modestia explica por qué aparece también en proyectos con CSS Modules o con utilidades propias.

La alternativa sin dependencia es un template string con ternarios (`\`base ${activo ? 'a' : 'b'}\``). Funciona para un caso; con tres o cuatro condiciones el orden y los espacios se vuelven frágiles, y un `undefined` intercalado termina en el atributo. Para condiciones **estáticas** el objeto de `clsx` es más legible que la concatenación.

#### Otras formas de aplicar estilos (css styling)

El capítulo cierra nombrando el resto del mapa, sin practicarlo:

- **Sass**: se pueden importar `.scss` y `.sass` además de `.css`; la sintaxis extendida la resuelve el compilador, no Next.
- **CSS-in-JS**: `styled-jsx` viene incluido en Next; `styled-components` y `emotion` se pueden sumar, con la advertencia de que el estilo se resuelve en el cliente y eso pesa en el render del servidor.

Ninguna de estas opciones se excluye con las anteriores: el App Router permite combinar hoja global, Tailwind, módulos y CSS-in-JS en el mismo proyecto. La decisión sensata no es "cuál es mejor" sino **cuántos sistemas distintos tolera el equipo**, porque cada uno tiene su propia forma de nombrar, ordenar y depurar.

### 2.3 Práctica: el dashboard

Sobre el proyecto que quedó del capítulo anterior, con `pnpm dev` corriendo.

1. **Importar la hoja global en el layout raíz.** Abrí `app/layout.tsx` y agregá el import antes del componente. Es el único cambio necesario para que toda la aplicación herede el estilo base.

   ```tsx
   import '@/app/ui/global.css';
   ```

2. **Comprobar de dónde vienen los estilos.** Guardá y mirá la home: ahora tiene tipografía, espaciados y colores. Abrí `app/ui/global.css` y verificá que lo que hay son directivas de Tailwind, no reglas escritas a mano. Este paso es el que responde "¿quién aplicó esto?".

3. **Ejercicio de utilidades.** En `app/page.tsx`, arriba del `<p>` del bloque de bienvenida, pegá el `<div>` del triángulo que viste en los conceptos. Recargá: aparece un triángulo negro. Cambiá `border-b-black` por `border-b-blue-500` y luego alterá un solo valor de borde para ver cómo se deforma la figura — es la forma más rápida de entender el truco.

4. **Crear el módulo.** En `app/ui/`, creá `home.module.css` con la clase `.shape` del apartado de CSS Modules.

5. **Reemplazar las utilidades por el módulo.** En `app/page.tsx` importá `styles` desde `@/app/ui/home.module.css` y dejá el `<div>` así:

   ```tsx
   <div className={styles.shape} />
   ```

   Guardá y compará con el paso 3: el dibujo es el mismo, el mecanismo es otro. Revisá el HTML en el inspector del navegador y anotá el nombre que terminó teniendo la clase.

6. **Aplicar clases condicionales con `clsx`.** En `app/ui/invoices/status.tsx` el badge de estado usa `clsx` con un objeto: `pending` en gris, `paid` en verde. Abrí el archivo, seguí el flujo del `status` que llega por props y después buscá `clsx` en el proyecto para ver qué otros componentes lo usan. En el proyecto del curso son dos: `status.tsx` y `pagination.tsx`.

   ```tsx
   className={clsx('base', { 'bg-green-500': status === 'paid' })}
   ```

> [!tip] Qué mirar cuando algo no se estiliza
> Tres causas cubren casi todos los casos: la hoja global no está importada en el `layout` raíz; la clase está escrita con un valor que Tailwind no conoce y falta la sintaxis de corchetes; o el nombre del módulo no coincide con el que exporta el objeto `styles`.

### 2.4 Preguntas de repaso

**1. Pegás en la página el `<div>` con `w-0 h-0`, dos bordes laterales transparentes y un borde inferior negro. ¿Qué se ve?**

- Respuesta: un triángulo negro.
- Por qué: el elemento no tiene contenido ni superficie; lo único con área son los bordes. Con el lateral izquierdo y el derecho transparentes, los tres bordes dibujan las tres aristas de un triángulo apoyado en su base inferior.

**2. ¿Qué problema resuelve CSS Modules que Tailwind no resuelve por sí solo?**

- Respuesta: que dos archivos puedan usar el mismo nombre de clase sin chocar, porque el build le agrega un sufijo único a cada uno.
- Por qué: las utilidades de Tailwind evitan colisiones porque son atómicas y no se nombran por componente; un CSS escrito a mano sí necesita ese aislamiento, y eso es lo que aporta el módulo. No hace falta que el CSS Modules sirva para todo: reset y tokens siguen en la hoja global.

**3. Buscás `clsx` en el proyecto del curso, ¿en qué componentes aparece?**

- Respuesta: en `status.tsx` y `pagination.tsx`.
- Por qué: los dos tienen el mismo patrón — un valor de estado que decide el conjunto de clases — y ninguno de los dos resuelve eso con un ternario dentro del `className`. `table.tsx` no lo usa.

**4. ¿Por qué la hoja global se importa en el `layout` raíz y no en la página que la necesita?**

- Respuesta: porque el `layout` raíz envuelve todas las rutas, así que la hoja se carga una vez y aplica a toda la aplicación, sin depender del orden en que cada página la importe.
- Por qué: importar CSS global desde varios puntos de entrada es legal, pero deja el resultado a merced del orden de evaluación. Un único punto de importación vuelve determinista el cascarón.

**5. En un CSS Module, la clase se llama `shape-grande`. ¿Cómo la aplicás en el JSX?**

- Respuesta: `className={styles['shape-grande']}`.
- Por qué: `styles` es un objeto plano; un guion no es un identificador válido para la sintaxis de punto, así que hay que usar corchetes. Escribir `styles.shape-grande` es una resta, no un acceso.

**6. ¿Qué devuelve `clsx('base', { activo: true, error: false }, undefined)`?**

- Respuesta: `'base activo'`.
- Por qué: `clsx` descarta las claves cuyo valor no es verdadero y también los argumentos que no son ni string ni objeto, y une lo que queda con un espacio. No agrega clases, no genera CSS: solo formatea el string del `className`.

### 2.5 Así lo hace Vaqcrow

El repo usa **solo una de las dos vías** de este capítulo: Tailwind, y en su versión 4 con configuración en CSS. No hay ningún `*.module.css` en `apps/web/src` (verificado con `find`), y `clsx` no está entre las dependencias de `apps/web`.

**La hoja global y el punto único de importación.** `apps/web/src/app/globals.css` empieza con dos imports — `@import "tailwindcss";` y `@import "@heroui/styles";` — y sigue con bloques `@theme static` que declaran los tokens del proyecto (`--color-trust-neutral`, `--color-trust-info`, `--color-trust-caution`, `--color-trust-critical`, más las superficies de cada tono). Es exactamente lo que el curso no puede mostrar porque está escrito para Tailwind v3: no hay `tailwind.config.js` en ninguna parte, la configuración es CSS. El comentario del propio archivo explica por qué los tokens propios llevan prefijo `page-`: `@heroui/styles` ya declara `--color-muted`, `--color-surface` y `--color-border`, y redeclararlos pisaría a HeroUI en vez de extenderlo.

Esa hoja se importa una sola vez, en el `layout` raíz, con `import "./globals.css";` en `apps/web/src/app/layout.tsx`. En el mismo archivo, `next/font/google` expone `--font-geist-sans` y `--font-geist-mono`, y `globals.css` los mapea sobre `--font-sans` y `--font-mono` (líneas 96–97): el puente entre una variable del layout y una utilidad de Tailwind se hace con variables CSS, no con un objeto importado.

**El runner de Tailwind.** `apps/web/postcss.config.mjs` declara `{ plugins: { "@tailwindcss/postcss": {} } }` con `tailwindcss: ^4.3.3` en `apps/web/package.json`. La documentación vigente de Next presenta ese plugin como la vía para compilaciones con webpack o Rspack, y el loader `@tailwindcss/turbopack` como la que genera `create-next-app` hoy; el repo usa el plugin y no declara `turbopack.rules` en `next.config.ts`.

**Clases condicionales sin `clsx`.** Donde el curso usa `clsx`, el repo usa template strings con ternarios y constantes compartidas. Un caso representativo, `apps/web/src/presentation/components/account-confirmed-screen.tsx`:

```tsx
className={`text-5xl ${failed ? "text-trust-critical" : "text-trust-success"}`}
```

Y el patrón que evita repetir cadenas largas de accesibilidad: `FOCUS_RING`, una constante con las utilidades de foco declarada en cada archivo que la necesita (por ejemplo `apps/web/src/presentation/components/assistant/assistant-chat.tsx:29` y `apps/web/src/presentation/components/landing/featured-campaign.tsx:39`) y compuesta dentro del mismo template string. Con una o dos condiciones el ternario se lee bien; la deuda queda registrada: si un componente necesita tres o más variantes, `clsx` sería la incorporación natural, y hoy no se justifica por dos casos.

## Capítulo 3 — Optimizar fuentes e imágenes

> [!info] Fuente
> Basado en [Optimizing Fonts and Images](https://nextjs.org/learn/dashboard-app/optimizing-fonts-images) de Next.js Learn. Texto propio en español.

### 3.1 Qué vas a aprender

El capítulo anterior dejó la página de inicio con estilos; ahora le toca el turno a dos recursos que suelen arruinar la experiencia sin que nadie lo note: las tipografías y las imágenes. Al terminar vas a poder:

- Cargar una tipografía propia con `next/font`, sin que el navegador vaya a buscarla a un servidor de terceros.
- Aplicar una fuente a todo el árbol desde el layout raíz y otra solo a un fragmento de la página.
- Reemplazar `<img>` por `next/image` y entender qué hace por vos (y qué sigue siendo responsabilidad tuya).
- Explicar por qué `width` y `height` en una imagen no son "el tamaño con el que se ve", sino la proporción que evita saltos de layout.

Los dos conceptos que atraviesan el capítulo son **CLS** (*Cumulative Layout Shift*) y **trabajo en tiempo de build**. Casi todas las decisiones que vas a tomar acá son una consecuencia de ellos.

### 3.2 Conceptos

#### El costo real de una tipografía personalizada

Una fuente web es un archivo más: si el navegador tiene que ir a buscarlo, aparece tarde. Mientras llega, el texto se pinta con una fuente de sistema —y cuando la propia reemplaza a la de respaldo, cambian las métricas de los glifos—. Ese intercambio mueve el texto y todo lo que está debajo. Eso es CLS: no es que la página "cargue lenta", es que la página se reacomoda mientras la estás leyendo.

`next/font` ataca el problema en el momento del build, no en el del visitante:

1. Descarga los archivos de la fuente durante el build.
2. Los publica junto a tus assets estáticos, servidos desde tu propio dominio.
3. Genera una fuente de respaldo con métricas ajustadas para que el intercambio no mueva nada.

El resultado práctico es que la request adicional a un CDN de fuentes desaparece. Hay un detalle que suele pasarse por alto: la fuente no se pide en tiempo de ejecución a Google, así que tampoco hay una conexión a un tercero desde el navegador del visitante.

#### Declarar fuentes en un módulo aparte

La convención del curso es agrupar las fuentes en un solo archivo (`/app/ui/fonts.ts`) y exportar cada una como constante. No es obligatorio, pero tiene dos ventajas concretas: el layout y las páginas importan de un mismo lugar, y el archivo se evalúa una sola vez por proceso, no por componente.

```ts
// /app/ui/fonts.ts — vercel/next-learn (MIT)
import { Inter, Lusitana } from 'next/font/google';

export const inter = Inter({ subsets: ['latin'] });

export const lusitana = Lusitana({
  weight: ['400', '700'],
  subsets: ['latin'],
});
```

Dos reglas que el ejemplo deja ver:

- `subsets` no es decorativo. Si pedís `latin`, solo se descarga ese rango de glifos; pedir todos engorda el archivo sin que nadie use esos caracteres.
- `weight` solo hace falta cuando la familia no es variable. Las familias variables (Inter, Geist) cubren los pesos con un único archivo; las estáticas (Lusitana) exigen enumerar los pesos que vas a usar, y el editor te lo marca como error de tipos si ponés uno que esa familia no tiene.

#### Del módulo al árbol de componentes

Una fuente declarada no hace nada hasta que su clase (o su variable CSS) llega al DOM. El curso la aplica en el `<body>` del layout raíz, que es el único punto desde el que un componente de cliente o de servidor hereda la misma tipografía:

```tsx
// /app/layout.tsx — vercel/next-learn (MIT)
import '@/app/ui/global.css';
import { inter } from '@/app/ui/fonts';

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className={`${inter.className} antialiased`}>{children}</body>
    </html>
  );
}
```

`inter.className` genera un nombre de clase único y estable; si en cambio usás `inter.variable`, obtenés una custom property (`--font-inter`) que después mapeás en CSS o en el tema de Tailwind. Las dos formas son válidas: la primera es directa, la segunda permite tener dos familias conviviendo y elegir por token. Lo que **no** conviene es escribir a mano un `@font-face` en paralelo: perderías el autoalojado y el ajuste de métricas.

`antialiased` es una clase de Tailwind que suaviza el render; es cosmético, no parte de la optimización.

#### Lo que `next/image` resuelve y lo que no

`<Image>` es una extensión de `<img>`: acepta los atributos de siempre y agrega un pipeline de optimización. Con una imagen local en `/public`, te da cuatro cosas sin configuración:

1. Reserva el espacio antes de que la imagen llegue, así el contenido no salta.
2. Genera variantes de tamaño y sirve la adecuada según el viewport y la densidad de píxeles (con `srcset`/`sizes` por detrás).
3. Carga diferida por defecto: las imágenes fuera de pantalla se piden cuando se acercan al viewport.
4. Entrega WebP o AVIF cuando el navegador los acepta.

Lo que **no** hace: elegir la imagen correcta para cada breakpoint. Eso sigue siendo diseño. En el curso se resuelve con dos archivos distintos (`hero-desktop.png`, `hero-mobile.png`) y clases que muestran uno u otro —`hidden md:block` y `block md:hidden`—, no con una sola imagen escalada.

> [!note] `width` y `height` son la proporción, no el tamaño renderizado
> Los valores declarados (`1000 × 760`) reflejan la relación de aspecto del archivo original. El navegador los usa para reservar el espacio correcto antes de descargar nada; cuánto mide realmente en pantalla lo decide el CSS. Si la proporción declarada no coincide con la del archivo, el hueco reservado es el equivocado y el salto vuelve.

#### Cuándo una imagen local no necesita `next/image`

La optimización ocurre en el servidor de Next: la imagen tiene que poder leerse en build (o en la request, si es dinámica). Hay dos casos legítimos en los que `<img>` sigue siendo la respuesta correcta:

- **Hosts arbitrarios.** Una imagen remota exige declararla en `images.remotePatterns`; si la URL la escribe un usuario o llega en un Markdown, no existe un patrón razonable que la cubra.
- **Bytes servidos por tu propia API.** Si el `src` es un endpoint que hace de proxy de contenido privado, `next/image` tendría que tratar esa ruta como remota, con su allowlist, y además el cacheado y la autorización quedan mezclados.

En ambos casos se paga el costo de no tener `srcset` ni el formato moderno, y se gana no abrir una superficie de optimización sobre contenido que no controlás.

#### Next 16: lo que cambió respecto del curso

> [!warning] El capítulo quedó atrás en un punto
> Desde Next.js 16 el conjunto de calidades que `next/image` acepta está restringido a `images.qualities` en `next.config.ts`, y la documentación oficial marca ese campo como **requerido** a partir de Next 16: la razón es que el endpoint de optimización, abierto, deja que cualquiera pida tantas calidades como quiera. El ejemplo de la doc declara `images: { qualities: [75] }` y cualquier `quality` fuera de la lista se rechaza. El curso no menciona `quality` en absoluto, así que si tu proyecto lo usa, tenés que declararlo.
>
> Dos aclaraciones para el resto del capítulo: `next/font` conserva su API (`next/font/google` y `next/font/local` siguen siendo los dos loaders, con `subsets`, `weight`, `variable` y `display` como opciones principales), y `next lint` ya no forma parte de la CLI de Next 16 — su página de referencia responde 404, así que un script que lo invoque tiene que llamar a ESLint directamente (Vaqcrow lo hace así: `eslint.config.mjs` en `apps/web`).

### 3.3 Práctica: el dashboard

Sobre el proyecto `dashboard-app` de `vercel/next-learn` (MIT), después del capítulo de CSS.

1. **Creá el módulo de fuentes.** Archivo nuevo `app/ui/fonts.ts` con Inter como fuente primaria:

   ```ts
   import { Inter } from 'next/font/google';

   export const inter = Inter({ subsets: ['latin'] });
   ```

2. **Aplicá la primaria al documento.** En `app/layout.tsx`, importá `inter` desde `@/app/ui/fonts` y usalo en el `<body>`:

   ```tsx
   <body className={`${inter.className} antialiased`}>{children}</body>
   ```

3. **Verificá en el navegador.** DevTools → pestaña *Elements* → seleccioná `<body>` → panel *Styles*: tienen que aparecer `Inter` y `Inter_Fallback`. La segunda es la de respaldo con métricas ajustadas; su existencia es la prueba de que el ajuste se aplicó.

4. **Sumá una secundaria.** En el mismo `app/ui/fonts.ts` agregá `Lusitana` con `weight: ['400', '700']` y `subsets: ['latin']`, y exportala como `lusitana`.

5. **Usala en un fragmento, no en el árbol.** En `app/page.tsx` aplicá `lusitana.className` al `<p>` del encabezado. Ahí se ve la diferencia con la primaria: la clase va al elemento, no al `<body>`.

6. **Descomentá el logo.** El `<AcmeLogo />` de `app/page.tsx` ya usaba Lusitana y estaba comentado para no romper el build, porque la fuente todavía no existía. Ahora podés descomentarlo:

   ```tsx
   <div className="flex h-20 shrink-0 items-end rounded-lg bg-blue-500 p-4 md:h-52">
     <AcmeLogo />
   </div>
   ```

7. **Traé la imagen de escritorio.** En `app/page.tsx`, importá `Image` desde `next/image` y agregá el hero dentro del `div` de la columna derecha:

   ```tsx
   <Image
     src="/hero-desktop.png"
     width={1000}
     height={760}
     className="hidden md:block"
     alt="Screenshots of the dashboard project showing desktop version"
   />
   ```

8. **Traé la de móvil.** Debajo de la anterior, otra `<Image>` con `src="/hero-mobile.png"`, `width={560}`, `height={620}` y `className="block md:hidden"`. Probá con el modo responsive de DevTools: las dos deben intercambiarse sin que el contenido salte.

   ```tsx
   <Image
     src="/hero-mobile.png"
     width={560}
     height={620}
     className="block md:hidden"
     alt="Screenshots of the dashboard project showing mobile version"
   />
   ```

9. **Cerrá con la verificación que importa.** En la pestaña *Network*, filtrá por `img`: con las dos imágenes declaradas por `next/image` no debería viajar el archivo de 1000 px al viewport móvil. Ese es el cambio observable del capítulo, no la apariencia.

### 3.4 Preguntas de repaso

**1. ¿Qué hace Next.js con los archivos de una fuente declarada por `next/font`?**
- Respuesta: los descarga en build y los sirve como un asset estático más del sitio.
- Por qué: al publicarse junto al resto de los estáticos, el visitante no abre una conexión extra a un servidor de fuentes; ese request evitado es la optimización. Las otras opciones del quiz original (pedirlas en runtime, precargar todo, desactivar las fuentes personalizadas) describen lo contrario de lo que pasa.

**2. Verdadero o falso: una imagen sin dimensiones y una fuente web son causas habituales de layout shift.**
- Respuesta: verdadero.
- Por qué: en los dos casos el navegador pinta primero una versión provisoria —un hueco de tamaño equivocado, un texto con la fuente de respaldo— y la corrige cuando el recurso llega. `next/image` reserva el hueco y `next/font` ajusta las métricas de la fuente de respaldo para que la corrección no mueva nada.

**3. ¿`width` y `height` de `<Image>` son el tamaño con el que se dibuja la imagen?**
- Respuesta: no, son la proporción del archivo original.
- Por qué: el tamaño en pantalla lo define el CSS. Lo que Next necesita es la relación de aspecto para calcular el espacio a reservar antes de descargar; si no coincide con el archivo, el hueco reservado es incorrecto y el salto vuelve.

**4. ¿Por qué el hero usa dos archivos distintos en lugar de uno solo escalado?**
- Respuesta: porque las dos piezas son recortes de diseño diferentes, no la misma imagen en dos tamaños.
- Por qué: `next/image` optimiza tamaño, formato y carga, pero no decide el encuadre. Mostrar u ocultar cada archivo según el breakpoint es una decisión de diseño que el componente no puede tomar por vos.

**5. ¿Cuándo conviene quedarse con `<img>`?**
- Respuesta: cuando el `src` no se puede describir con una allowlist de configuración —un host arbitrario escrito por un usuario, o bytes que sirve tu propia API como proxy de contenido privado—.
- Por qué: `next/image` necesita saber de antemano qué orígenes puede optimizar. Declarar un patrón demasiado amplio para que "cualquier" URL entre abre el endpoint de optimización a contenido que no controlás, que es exactamente el riesgo que la allowlist evita.

### 3.5 Así lo hace Vaqcrow

Vaqcrow usa Next 16 y aplica el capítulo por partes, no completo.

**Fuentes: sí, y con la variante por custom property en vez de `className`.** `apps/web/src/app/layout.tsx` declara `Geist` y `Geist_Mono` desde `next/font/google`, cada una con `subsets: ["latin"]`, `display: "swap"` y una variable (`--font-geist-sans`, `--font-geist-mono`). Las variables se aplican al `<html>` —no al `<body>`, como en el curso— porque `apps/web/src/app/globals.css` las mapea a los tokens de Tailwind:

```css
--font-sans: var(--font-geist-sans), ui-sans-serif, system-ui, sans-serif;
--font-mono: var(--font-geist-mono), ui-monospace, SFMono-Regular, Menlo, monospace;
```

El comentario del propio `layout.tsx` explica el porqué: la plantilla de diseño (fuente de verdad visual) usa Geist, y `next/font/google` la autoaloja en build sin agregar una dependencia. Hay un dato que vale la pena retener: Vaqcrow **no** usa un archivo `fonts.ts` equivalente al del curso; las constantes viven en el layout raíz, que es el único consumidor. La separación del curso es una convención útil cuando hay varios consumidores, no un requisito.

**Imágenes: `next/image` no se usa en ningún componente de `apps/web/src`, y hay dos motivos declarados en el código.** `apps/web/src/presentation/components/campaign-card.tsx` lleva un `eslint-disable` de `@next/next/no-img-element` que lo dice: el `src` es un endpoint que hace de proxy de los bytes de la API, así que `next/image` necesitaría configurar un patrón remoto para un contenido que además requiere autorización. `apps/web/src/presentation/components/blog/markdown-body.tsx` repite la lógica para las imágenes de un artículo: el Markdown apunta a hosts que escribe quien redacta, y sin allowlist `next/image` no es utilizable. `apps/web/next.config.ts` no declara ninguna opción de `images`, lo que es coherente con esa decisión.

**Lo que sí está en `/public`.** `apps/web/public/` tiene los assets estáticos de marca y de demo (`vaqcrow-isotipo.png`, `avatar-inversor.png`, `pyme-panaderia.jpg`, `blog-assets/`). El isotipo ni siquiera se dibuja como imagen: `brand-isotipo.tsx` lo usa como máscara CSS, el mismo truco que la plantilla. Son los candidatos naturales a `next/image` el día que se decida abrir esa puerta — y hoy es una decisión pendiente, no un descuido: mezclar `next/image` con el proxy de bytes exige resolver antes la allowlist y el cacheado, exactamente el límite que este capítulo describe.

## Capítulo 4 — Crear layouts y páginas

> [!info] Fuente
> Basado en [Creating Layouts and Pages](https://nextjs.org/learn/dashboard-app/creating-layouts-and-pages) de Next.js Learn. Texto propio en español.

### 4.1 Qué vas a aprender

Hasta acá la aplicación de ejemplo tiene una sola página. Este capítulo explica cómo el App Router convierte carpetas en rutas y cómo dos archivos con nombre reservado reparten el trabajo: `page.tsx` define qué se ve en una URL concreta y `layout.tsx` define el marco que comparten varias. Al terminar vas a poder crear `/dashboard`, `/dashboard/customers` y `/dashboard/invoices`, envolver las tres en una navegación lateral común y entender por qué ese marco no se vuelve a montar cuando pasás de una a otra. También quedan claros tres conceptos que suelen confundirse entre sí: colocación de archivos, renderizado parcial y layout raíz.

### 4.2 Conceptos

#### Rutas por sistema de archivos en el App Router

En el App Router no hay un archivo de configuración donde se declaren las rutas: la estructura de carpetas dentro de `app/` **es** el mapa de URLs. Cada carpeta es un *segmento de ruta* y cada segmento aporta un trozo de la dirección. Anidar carpetas anida segmentos, y anidar segmentos anida interfaces.

```text
app/
├── page.tsx                    →  /
├── dashboard/
│   ├── page.tsx                →  /dashboard
│   ├── customers/
│   │   └── page.tsx            →  /dashboard/customers
│   └── invoices/
│       └── page.tsx            →  /dashboard/invoices
```

La consecuencia práctica es que agregar una pantalla suele ser crear una carpeta y un archivo, no tocar un registro central de rutas. Y como el nombre del archivo importa, hay nombres que Next.js trata como reservados: `page.tsx` publica una URL, `layout.tsx` envuelve un subárbol, y más adelante vas a ver `loading.tsx`, `error.tsx` y `not-found.tsx` con el mismo mecanismo.

#### `page.tsx`: la única puerta pública del segmento

Un segmento existe como URL únicamente si contiene un `page.tsx` que exporte por defecto un componente de React. Sin ese archivo la carpeta puede existir, tener componentes adentro y no ser accesible por HTTP.

```tsx
// app/dashboard/page.tsx
export default function Page() {
  return <p>Dashboard Page</p>;
}
```

Con el servidor de desarrollo corriendo, `http://localhost:3000/dashboard` responde con ese párrafo. Nada más hace falta: ni un router, ni un array de rutas, ni un `switch`. El componente es un Server Component por defecto, así que puede leer datos del servidor sin enviar JavaScript de más al navegador.

#### Colocación de archivos junto a la ruta

La carpeta de una ruta no está limitada a `page.tsx`. Podés guardar ahí mismo los componentes que esa pantalla usa, sus helpers, sus tipos y sus tests. Esa convivencia se llama *colocación* y no crea rutas: solo `page.tsx` y los demás nombres reservados participan del enrutamiento, el resto es código privado del segmento.

```text
app/
├── ui/            ← componentes compartidos, no son rutas
├── lib/           ← helpers y queries, no son rutas
└── dashboard/
    ├── page.tsx
    └── revenue-chart.tsx
```

Lo que se gana es legibilidad: cuando trabajás en una pantalla, todo lo que le pertenece está al lado. La contra es que la carpeta `app/` mezcla enrutamiento y organización de código, y por eso conviene una regla explícita de equipo sobre qué se queda pegada a la ruta y qué sube a una carpeta compartida.

#### `layout.tsx`: el marco que comparten varias páginas

Un dashboard repite navegación, cabecera y márgenes en todas sus pantallas. Copiar eso en cada `page.tsx` lo vuelve un problema de mantenimiento; el `layout.tsx` del segmento lo resuelve una sola vez. El layout recibe las páginas (o los layouts) que envuelve a través de la prop `children`:

```tsx
// app/dashboard/layout.tsx
import SideNav from '@/app/ui/dashboard/sidenav';

export default function Layout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex h-screen flex-col md:flex-row md:overflow-hidden">
      <div className="w-full flex-none md:w-64">
        <SideNav />
      </div>
      <div className="grow p-6 md:overflow-y-auto md:p-12">{children}</div>
    </div>
  );
}
```

Tres cosas para retener de ese archivo. Primero, cualquier componente que importes queda dentro del layout, así que el layout es el lugar de la navegación persistente, no de la página. Segundo, `children` no es un accesorio: es el punto donde Next.js inyecta el segmento hijo, y puede ser una página o, si existe, el layout de un subárbol. Tercero, los layouts se anidan: el layout del dashboard vive dentro del layout raíz, y podrías agregar `app/dashboard/invoices/layout.tsx` para envolver solo esa rama.

Los layouts no reciben props de la página que envuelven ni pueden leer su estado: la comunicación va en el otro sentido, del layout hacia los hijos por contexto o por composición.

#### Renderizado parcial: qué se conserva al navegar

Cuando pasás de `/dashboard` a `/dashboard/customers`, no se desmonta todo el árbol. Next.js vuelve a renderizar solo el segmento que cambió y conserva el layout tal como estaba. Eso es el *renderizado parcial*, y tiene una consecuencia visible: el estado de cliente que vive en el layout —un menú desplegado, un input de búsqueda, un acordeón abierto— sobrevive al cambio de página.

```text
layout raíz  ──  no se re-renderiza
└── layout dashboard  ──  no se re-renderiza
    ├── page dashboard   ← cambia
    └── page customers   ← cambia
```

De ahí sale una regla de diseño: si un pedazo de interfaz tiene que persistir entre pantallas, subilo al layout; si tiene que reiniciarse en cada visita, no lo pongas ahí. Y si el layout depende de la ruta actual (por ejemplo, para marcar el ítem activo del menú), eso se resuelve leyendo la ruta con un hook de cliente, no con `children`.

#### El layout raíz: obligatorio y único por aplicación

`app/layout.tsx` es el layout raíz: envuelve todo y en toda aplicación hace falta exactamente uno. Es el único lugar donde se renderizan las etiquetas `<html>` y `<body>`, y por eso es donde van el idioma del documento, las fuentes, la hoja de estilos global y los metadatos de base.

```tsx
// app/layout.tsx
import '@/app/ui/global.css';
import { inter } from '@/app/ui/fonts';

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className={`${inter.className} antialiased`}>{children}</body>
    </html>
  );
}
```

Este archivo no tiene que crecer con cada pantalla nueva. La navegación del dashboard está en `app/dashboard/layout.tsx`, no acá: el layout raíz solo define lo que comparten *todas* las rutas del sitio.

> [!warning] Lo que cambió respecto de Next 16
> El curso no pasa `params` a ningún layout en este capítulo, así que sus ejemplos siguen siendo válidos tal cual. Pero si tu layout vive bajo un segmento dinámico (`app/dashboard/[team]/layout.tsx`), desde Next.js 15 `params` es una `Promise` y hay que esperarla: `const { team } = await params`, con el layout declarado `async`. La documentación vigente también expone el helper global `LayoutProps` para tipar `params` y los slots nombrados a partir de la estructura de carpetas, sin escribir la interfaz a mano. Un layout que todavía lee `params.id` de forma sincrónica funciona por compatibilidad, pero es la forma vieja.

### 4.3 Práctica: el dashboard

Los pasos siguen el ejercicio del curso y el código de práctica sale del repositorio [`vercel/next-learn`](https://github.com/vercel/next-learn) (MIT). Partimos del proyecto que ya tiene `app/page.tsx` con la página de inicio y las fuentes del capítulo anterior.

**1. Crear la página del dashboard.** Dentro de `app/`, creá la carpeta `dashboard` y ahí un `page.tsx`:

```tsx
// app/dashboard/page.tsx
export default function Page() {
  return <p>Dashboard Page</p>;
}
```

Con `next dev` corriendo, `http://localhost:3000/dashboard` ya responde. Si ves un 404, revisá que el archivo se llame exactamente `page.tsx` y que esté exportado por defecto.

**2. Agregar dos rutas anidadas.** El mismo movimiento, dos veces: una carpeta nueva dentro de `dashboard/` y su `page.tsx`.

```tsx
// app/dashboard/customers/page.tsx
export default function Page() {
  return <p>Customers Page</p>;
}
```

```tsx
// app/dashboard/invoices/page.tsx
export default function Page() {
  return <p>Invoices Page</p>;
}
```

Quedan accesibles en `/dashboard/customers` y `/dashboard/invoices`. Fijate que no hubo que registrar nada: la URL salió de la ruta de carpetas.

**3. Crear el layout del dashboard.** En `app/dashboard/layout.tsx`, el marco con la navegación lateral y el área de contenido:

```tsx
// app/dashboard/layout.tsx
import SideNav from '@/app/ui/dashboard/sidenav';

export default function Layout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex h-screen flex-col md:flex-row md:overflow-hidden">
      <div className="w-full flex-none md:w-64">
        <SideNav />
      </div>
      <div className="grow p-6 md:overflow-y-auto md:p-12">{children}</div>
    </div>
  );
}
```

Guardá y visitá las tres URLs: las tres pantallas aparecen dentro del mismo marco, cambiando solo el texto del medio. El componente `SideNav` viene del proyecto del curso (`app/ui/dashboard/sidenav.tsx`); si no lo tenés, reemplazalo por un `<nav>` con tres links y el efecto es el mismo.

**4. Comprobar el marco compartido.** Abrí `/dashboard`, desplegá algo dentro del `SideNav` (si es interactivo), navegá a `/dashboard/customers` y volvé. El contenido cambió; el menú siguió como estaba. Eso es el renderizado parcial en acción. Por último, mirá `app/layout.tsx`: no debería haber cambiado en este capítulo. La navegación del dashboard pertenece a `app/dashboard/layout.tsx`, y el layout raíz sigue ocupándose solo de `<html>`, `<body>`, fuentes y estilos globales.

### 4.4 Preguntas de repaso

**1. ¿Qué aporta un archivo `layout.tsx` que no aporta repetir el mismo JSX en cada `page.tsx`?**
- Respuesta: una única definición de la UI compartida —navegación, marco, márgenes— que envuelve a todas las páginas de ese segmento y sus hijos.
- Por qué: además de evitar duplicación, el layout no se desmonta al navegar entre sus páginas, así que el estado de cliente que vive ahí se conserva. Copiar el JSX en cada página da el mismo aspecto pero pierde esa continuidad.

**2. Si `app/dashboard/` tiene `page.tsx`, `customers/page.tsx` y un archivo `revenue-chart.tsx`, ¿cuántas rutas nuevas se publican?**
- Respuesta: dos: `/dashboard` y `/dashboard/customers`. `revenue-chart.tsx` no publica nada.
- Por qué: solo los nombres de archivo reservados participan del enrutamiento. El resto es código colocado junto a la ruta, privado para ese segmento, y no responde por HTTP.

**3. ¿Por qué el layout raíz es el único lugar donde aparecen `<html>` y `<body>`?**
- Respuesta: porque envuelve a todas las rutas y en toda aplicación hay exactamente uno.
- Por qué: el documento HTML completo se emite una sola vez. Un `<html>` en un layout interno produciría marcado inválido, y por eso todo lo demás —incluida la navegación del dashboard— va en layouts anidados.

**4. Un menú lateral guarda en estado si está colapsado. Lo ponés en `page.tsx` y al cambiar de pantalla se reinicia. ¿Dónde debería ir?**
- Respuesta: en el `layout.tsx` del segmento que comparten esas pantallas.
- Por qué: el layout se conserva entre navegaciones y la página no. La regla práctica es: lo que debe persistir sube al layout, lo que debe reiniciarse se queda en la página.

### 4.5 Así lo hace Vaqcrow

Vaqcrow no tiene dashboard, pero el mecanismo de carpetas, layouts y grupos de rutas es el mismo que el capítulo presenta, y está concentrado en tres archivos.

**Un solo layout raíz.** `apps/web/src/app/layout.tsx` es el único lugar con `<html>` y `<body>`: fija `lang="es"`, carga Geist y Geist Mono con `next/font/google` (autoalojadas en el build), inyecta un script que aplica el tema antes del primer pintado y envuelve todo con `BrowserSessionProvider`, para que el header comparta la sesión real entre navegaciones de cliente. Es un buen ejemplo de la lección del capítulo: el layout raíz define lo global y no crece con cada pantalla.

**Grupos de rutas para separar marcos.** `apps/web/src/app/` tiene carpetas entre paréntesis como `(app)` y `(auth)`. Los paréntesis significan que la carpeta agrupa sin aportar segmento de URL: `apps/web/src/app/(app)/layout.tsx` envuelve `/portfolio`, `/reports` y `/company` —las páginas viven en `(app)/portfolio/page.tsx`, etc.— con `AppShell`, la guarda de cliente `RouteGate` y el asistente flotante montado una sola vez. `apps/web/src/app/admin/(console)/layout.tsx` hace lo análogo en la consola: `AdminConsoleGate` más `AdminShell` para `/admin/pymes` y `/admin/users`, mientras `admin/page.tsx` queda fuera del grupo porque es la pantalla de entrada de la consola, sin marco.

**Colocación de código.** Los tests de una pantalla viven junto a la ruta que prueban (`src/app/(app)/app-pages.test.tsx`, `src/app/admin/admin-console.test.tsx`), y los componentes reutilizables se suben a `src/presentation/components/`, que el alias `@/` resuelve desde cualquier segmento. Ninguno de esos archivos publica una URL: solo los `page.tsx` lo hacen.

Lo que el capítulo explica y acá no aparece: `loading.tsx`, layouts por subárbol más allá de la consola y segmentos dinámicos anidados con su propio layout. La consola usa un segmento dinámico (`admin/(console)/pymes/[applicationId]`) sin layout propio, así que hereda el marco sin recibir `params` en un layout.

## Capítulo 5 — Navegar entre páginas

> [!info] Fuente
> Basado en [Navigating Between Pages](https://nextjs.org/learn/dashboard-app/navigating-between-pages) de Next.js Learn. Texto propio en español.

### 5.1 Qué vas a aprender

En el capítulo anterior quedaron armados el layout del dashboard y sus páginas. Ahora falta lo que hace que eso se sienta como una aplicación y no como un conjunto de documentos enlazados a mano: la navegación.

Al terminar este capítulo vas a poder:

- reemplazar los enlaces `<a>` por el componente `<Link>` de `next/link`, que navega en el cliente sin recargar toda la página;
- explicar por qué esa navegación se percibe instantánea: división automática del código por segmento de ruta y precarga en segundo plano;
- marcar el enlace activo con el hook `usePathname()`, lo que obliga a convertir el componente en Client Component;
- entender qué cambia entre un `<a>`, un `<Link>` y un `<Link>` de una ruta que el usuario todavía no pidió.

### 5.2 Conceptos

#### La recarga completa y por qué molesta (HTML)

En el dashboard del curso, la barra lateral (`app/ui/dashboard/nav-links.tsx`) enlaza con etiquetas `<a>`. Si navegás entre Inicio, Facturas y Clientes vas a notar lo que pasa: la página entera se recarga. El navegador descarga de nuevo el documento, el CSS y los scripts, se pierde el estado del cliente y aparece el parpadeo blanco de siempre.

En un documento con hipervínculos eso es exactamente lo esperado y está bien. En una aplicación de trabajo, no: el usuario pierde el rango de fechas que había elegido en un filtro, el scroll y el foco, y cada clic cuesta una ida y vuelta completa al servidor solo para reemplazar una región del layout que iba a quedar igual.

#### El componente Link y la navegación de cliente

`next/link` exporta un componente que se usa como un ancla —misma forma mental, `href` en lugar de `href="…"` dentro de un `<a>`— pero intercepta el clic y resuelve la navegación con JavaScript del lado del cliente. El layout no se vuelve a montar: Next.js cambia el segmento de ruta que corresponde y conserva lo que está fuera de él.

```tsx
import Link from "next/link";

<Link href="/dashboard/invoices" className="…">
  Facturas
</Link>
```

Dos consecuencias prácticas:

- La navegación es *soft* mientras el destino se puede resolver en el cliente; si el usuario abre el enlace en otra pestaña o desactiva JavaScript, sigue funcionando como un `<a>` normal porque el HTML se renderiza en el servidor.
- Un `<Link>` guarda el estado de la ruta anterior en el historial de navegación, así que el botón «Atrás» del navegador devuelve a la página anterior sin recargar.

#### División del código por segmento de ruta

Una SPA tradicional de React manda todo el bundle en la carga inicial y recién después decide qué mostrar. El App Router hace lo contrario: cada segmento de ruta es un punto de corte de código. El navegador descarga lo de la ruta que está mirando y, cuando navega, lo de la siguiente.

Eso tiene tres efectos que conviene tener presentes:

1. **Aislamiento de fallas.** Si una página rompe en tiempo de ejecución, el resto de la aplicación sigue viva; el error queda contenido en su segmento (el capítulo 12 trabaja justamente eso con `error.tsx`).
2. **Menos parseo inicial.** El navegador no interpreta código de pantallas que el usuario quizá nunca abra.
3. **Fronteras explícitas.** Lo que compartís entre segmentos tiene que vivir por encima de ellos —en un layout— o en un módulo importado; no hay un único bundle donde todo se ve.

#### La precarga: por qué la transición se siente instantánea

La división de código sola empeoraría la sensación: cada primer clic tendría que esperar la descarga del segmento. Por eso `<Link>` se adelanta. Cuando un `<Link>` entra en el viewport —al cargar o al hacer scroll— Next.js pide en segundo plano el código de la ruta de destino. Para cuando el usuario hace clic, ese código ya está en memoria y el cambio de pantalla es prácticamente inmediato.

> [!note] La precarga no ocurre en desarrollo
> En `next dev` no vas a ver tráfico de precarga: está pensada para el build compilado. Si querés comprobarla, mirá la pestaña de red con la aplicación compilada y servida, o desactivá el comportamiento por enlace con `prefetch={false}`.

> [!warning] El curso está atrás respecto de Next 16
> El capítulo cuenta la precarga como un sí/no automático. En Next 16 el prop `prefetch` acepta varios valores —`"auto"` (o `null`, el valor por defecto), `"shell"`, `"prefetch"`, `"navigation"` y `false`—, y con *Partial Prefetching* (`partialPrefetching: true`) el valor por defecto deja de traer la página completa y pasa a traer el shell de la ruta. Además, los `<Link>` aceptan `onNavigate` para bloquear una navegación (por ejemplo, con un formulario sin guardar) y `transitionTypes` para View Transitions. Para el nivel de este capítulo alcanza con saber que el comportamiento por defecto sigue siendo «precargá el destino cuando asoma en pantalla»; el detalle de cada valor está en la [referencia de `Link`](https://nextjs.org/docs/app/api-reference/components/link).

#### El enlace activo con el hook usePathname

Que el usuario sepa dónde está parado es parte de la navegación, no un detalle cosmético. Para eso hace falta la ruta actual, y el App Router la entrega con `usePathname()` desde `next/navigation` —no desde `next/router`, que era el del Pages Router y no existe acá.

Como es un hook de React, el componente que lo usa tiene que declararse como Client Component:

```tsx
"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
```

La directiva `"use client"` va en la primera línea del archivo y marca esa frontera: el módulo y todo lo que importa pasa a formar parte del árbol del cliente. No es una marca de «este archivo es especial para Next.js» —`nav-links.tsx` es un nombre cualquiera, podría llamarse de otra forma—, es una marca de dónde corre el código.

Una vez que tenés `pathname`, compararlo con el `href` de cada enlace alcanza para la versión simple:

```tsx
const pathname = usePathname();
const isActive = pathname === link.href;
```

> [!tip] Comparación exacta versus por prefijo
> `pathname === href` funciona con rutas planas. En cuanto aparecen rutas anidadas (`/dashboard/invoices/123`) conviene comparar por segmento —`pathname === href || pathname.startsWith(href + "/")`— o el enlace va a quedar apagado justo cuando el usuario está en una vista hija.

#### Clases condicionales con clsx

El curso usa `clsx`, que ya había aparecido en el capítulo de estilos, para no armar el `className` con concatenaciones a mano. Recibe strings y objetos, y descarta lo que sea falso:

```tsx
import clsx from "clsx";

className={clsx(
  "flex h-[48px] items-center gap-2 rounded-md p-3 text-sm font-medium",
  { "bg-sky-100 text-blue-600": pathname === link.href },
)}
```

> [!note] Accesibilidad: el estado no es solo color
> Marcar el enlace activo con color deja el dato únicamente en lo visual. El atributo `aria-current="page"` lo expone a un lector de pantalla y es la diferencia entre un adorno y una señal. Cualquier implementación propia del patrón debería incluir las dos cosas.

### 5.3 Práctica: el dashboard

El código de esta práctica sale de [`vercel/next-learn`](https://github.com/vercel/next-learn) (licencia MIT), el repositorio del curso; acá van solo los fragmentos que hacen falta.

**1. Importá `Link` en la barra lateral.** Archivo `app/ui/dashboard/nav-links.tsx`:

```tsx
import Link from "next/link";
```

**2. Cambiá la etiqueta.** Dentro del `map` de `links`, donde había `<a href={link.href}>` ahora va `Link`; el resto de las clases y el ícono quedan igual:

```tsx
<Link key={link.name} href={link.href} className="flex h-[48px] grow items-center justify-center gap-2 rounded-md bg-gray-50 p-3 text-sm font-medium hover:bg-sky-100 hover:text-blue-600 md:flex-none md:justify-start md:p-2 md:px-3">
  <LinkIcon className="w-6" />
  <p className="hidden md:block">{link.name}</p>
</Link>
```

**3. Probá la navegación.** Con `pnpm dev` (o `npm run dev` si seguís el curso tal cual), entrá a `/dashboard`, `/dashboard/invoices` y `/dashboard/customers`. Ya no hay recarga completa: la barra lateral no parpadea y el estado del cliente sobrevive.

**4. Convertí el componente en Client Component.** Primera línea del archivo, antes de cualquier `import`:

```tsx
'use client';
```

**5. Traé el hook y leé la ruta:**

```tsx
import { usePathname } from "next/navigation";
```

```tsx
export default function NavLinks() {
  const pathname = usePathname();
  // ...
}
```

**6. Aplicá el estado activo con `clsx`.** El `className` del `Link` pasa a ser una llamada a `clsx` con el estado como segundo argumento:

```tsx
className={clsx(
  'flex h-[48px] grow items-center justify-center gap-2 rounded-md bg-gray-50 p-3 text-sm font-medium hover:bg-sky-100 hover:text-blue-600 md:flex-none md:justify-start md:p-2 md:px-3',
  { 'bg-sky-100 text-blue-600': pathname === link.href },
)}
```

**7. Verificá.** El enlace de la sección actual queda en azul sobre fondo celeste. Si el resaltado no aparece, el sospechoso habitual es la comparación: `usePathname()` devuelve la ruta sin query string ni hash, así que un `href` con parámetros nunca va a coincidir.

### 5.4 Preguntas de repaso

**1. En la aplicación ya compilada, ¿qué pasa cuando un `<Link>` aparece en el viewport del navegador?**
- Respuesta: Next.js descarga en segundo plano el código de la ruta enlazada, antes de que el usuario haga clic.
- Por qué: la precarga es lo que convierte el primer clic en una transición casi instantánea: cuando llega el clic, el código del destino ya está cargado. No se trata de CSS ni de imágenes, y no es lazy loading —es lo contrario, adelantarse a la demanda.

**2. ¿Por qué un `<a href="/dashboard/invoices">` provoca una recarga completa y un `<Link>` no?**
- Respuesta: porque `<a>` deja que el navegador pida el documento entero, mientras que `<Link>` intercepta el clic y resuelve la navegación en el cliente cambiando el segmento de ruta.
- Por qué: el App Router ya dividió la aplicación por segmentos y puede pedir solo la parte que falta; el documento no se reemplaza, el layout se conserva y con él el estado del cliente.

**3. ¿Qué hace falta para poder usar `usePathname()` en `nav-links.tsx`?**
- Respuesta: declarar el archivo como Client Component con `"use client"` en la primera línea e importar el hook desde `next/navigation`.
- Por qué: `usePathname()` es un hook de React y depende de estado del cliente; un componente de servidor no puede usarlo. El nombre del archivo es indiferente, la directiva es lo que define la frontera.

**4. ¿Qué devuelve `usePathname()` y qué no incluye?**
- Respuesta: la ruta actual del pathname, sin query string ni fragmento; `/dashboard/invoices?page=2#top` se reporta como `/dashboard/invoices`.
- Por qué: por eso comparar contra un `href` que lleva parámetros nunca da verdadero, y por eso un enlace a una sección dentro de la misma página necesita mirar el hash aparte.

**5. Un enlace a `/dashboard/invoices` con `pathname` en `/dashboard/invoices/123`, ¿queda activo con `pathname === link.href`?**
- Respuesta: no. Hay que comparar también por prefijo de segmento para que las vistas hijas mantengan activo a su enlace padre.
- Por qué: la igualdad exacta solo cubre rutas planas; apenas hay rutas anidadas el enlace se apaga justo en la pantalla que representa.

### 5.5 Así lo hace Vaqcrow

Vaqcrow aplica este capítulo casi al pie de la letra, con dos diferencias de forma.

**`<Link>` en todas partes.** No hay `<a>` para navegación interna en `apps/web/src`: la cabecera pública, las tarjetas de campaña y del blog, los CTA del asistente y los enlaces del panel de administración usan `next/link`. Un `<a>` suelto con `href` interno se convertiría en una recarga completa, y el shell de la app se re-montaría en cada clic.

**`usePathname()` para el estado actual.** Los tres consumidores son:

- `apps/web/src/presentation/components/app-header.tsx:69` — la cabecera pública marca el ítem de navegación actual del rol verificado.
- `apps/web/src/presentation/components/admin/admin-shell.tsx:54` — el shell de `/admin` marca `PyMEs` o `Usuarios`.
- `apps/web/src/presentation/components/route-gate.tsx:29` — el guard de rutas compara la ruta con la que corresponde al rol y redirige.

**Diferencia 1: la comparación vive fuera del componente.** En lugar de comparar en el JSX, la lógica está en una función pura de la capa `application/`: `apps/web/src/application/navigation/shell-nav.ts:141` expone `isCurrentLink(href, pathname, hash)`, que resuelve el caso por prefijo y, si el `href` trae fragmento, exige además que el hash coincida. `app-header.tsx` la usa así:

```tsx
const items = view.nav.map((link) => ({
  label: link.label,
  href: link.href,
  ...(isCurrentLink(link.href, pathname, hash) ? { current: true } : {}),
}));
```

Ese `hash` viene de `apps/web/src/state/use-hash.ts`, un hook propio: `usePathname()` no transporta el fragmento, así que un ítem como `/#como-funciona` necesita ese dato aparte para saber si está activo. Es exactamente el límite del hook que anticipa la pregunta 4.

**Diferencia 2: no usa `clsx`.** Vaqcrow arma las clases con template strings y ternarios —el shell de administración, por ejemplo, decide entre dos juegos de clases según `pymesActive`/`usersActive` calculados a partir del pathname— y agrega `aria-current={condición ? "page" : undefined}` en cada enlace, de modo que el estado actual no queda solo en el color. `clsx` sí está disponible en el proyecto, pero las clases condicionales se resolvieron con plantillas desde el inicio y no se migraron.

**El caso del hash es el que más se aparta del curso.** El capítulo resuelve un resaltado plano con igualdad estricta; Vaqcrow tenía enlaces a secciones de la landing (`/#como-funciona`) y necesitó las tres piezas a la vez: comparación por prefijo, hash observado por separado y `aria-current` para el lector de pantalla.

## Capítulo 6 — Preparar la base de datos

> [!info] Fuente
> Basado en [Setting Up Your Database](https://nextjs.org/learn/dashboard-app/setting-up-your-database) de Next.js Learn. Texto propio en español.

### 6.1 Qué vas a aprender

Hasta acá el dashboard era una cáscara visual: layouts, páginas, navegación y estilos, pero sin datos. Este capítulo abre la otra mitad del curso, la que convierte la maqueta en una aplicación con estado propio. Los objetivos concretos:

- Entender qué aporta una base relacional a un panel administrativo y por qué el curso no la reemplaza por archivos JSON.
- Distinguir tres operaciones que se confunden todo el tiempo: **crear el esquema**, **sembrar datos** y **consultar**.
- Usar un Route Handler como utilidad de un solo uso, no como API pública.
- Sembrar una base Postgres desde el propio proyecto Next y leer una consulta con `JOIN` para comprobar que todo quedó conectado.
- Reconocer qué de este capítulo es específico de Vercel y qué se puede hacer con cualquier Postgres.

### 6.2 Conceptos

#### Datos de ejemplo que sobreviven a un refresco

Un panel de facturación muestra clientes, facturas, ingresos, estados. Ese material tiene dos exigencias que un arreglo de objetos en memoria no cumple: tiene que ser el mismo entre reinicios del servidor y tiene que poder consultarse por criterios (las últimas cinco facturas, el total cobrado por mes, las pendientes de un cliente). Por eso el curso elige **PostgreSQL**, un motor relacional maduro, con tipos, claves foráneas y agregaciones.

La decisión de fondo no es «Postgres o nada»: es que la aplicación de ejemplo necesita un motor real, y el resto del curso (consultas, mutaciones, filtros, paginación, streaming) se apoya en SQL que un ORM escondería. Aprender el curso con SQL explícito hace visible dónde se va el tiempo de una pantalla.

#### Vercel como facilitador, no como requisito

La ruta que propone el capítulo es la más corta: subir el repo a GitHub, importarlo en Vercel, y desde la pestaña **Storage** del proyecto crear una base Postgres con el proveedor que el catálogo ofrezca (Neon, Supabase). Vercel inyecta las variables de conexión en el proyecto y, si las copiás al archivo de entorno local, el mismo código funciona en los dos lados.

Nada de eso es obligatorio. El propio capítulo lo dice: quien ya tiene un Postgres propio puede saltearlo y conectarse a mano. Lo único que aporta la integración es comodidad de aprovisionamiento, más el hecho de que desarrollo y despliegue hablan con la misma base.

> [!warning] Si tu proyecto no está en Vercel
> El flujo de este capítulo asume un proyecto importado en Vercel. En cualquier otro hosting el paso equivalente es: crear la base Postgres donde ya la tengas, tomar su cadena de conexión por variables de entorno y correr el seed localmente apuntando a esa misma base. El código de la aplicación no cambia; cambia de dónde sale la credencial.

#### Sembrar no es migrar

Esta distinción es la que más confusión genera y el capítulo la deja implícita:

- **Esquema**: la forma de las tablas. En el curso se crea con `CREATE TABLE` desde el script de seed, con `DROP TABLE IF EXISTS` antes para poder repetirlo.
- **Migración**: el cambio de esquema versionado, aplicado una vez y con historial. Es un artefacto de equipo, no de demo.
- **Seed**: filas de ejemplo para tener algo que mostrar mientras se construye. Es idempotente por convención (se puede volver a correr) y nunca es la fuente de verdad del esquema en un proyecto real.

El seed del curso hace las dos primeras cosas en un mismo archivo porque es un ejemplo didáctico. En un proyecto en serio, esquema y datos de ejemplo viven separados, y el esquema lo gobierna una migración (o un servicio como Supabase con su carpeta de migraciones).

#### Un Route Handler de un solo uso

El seed se dispara entrando a `localhost:3000/seed` en el navegador. ¿Por qué funciona? Porque un archivo `app/seed/route.ts` con un export `GET` es un **Route Handler**: una ruta HTTP del servidor de Next, no una página. Se ejecuta en el runtime de Node, puede importar un driver de base de datos y responde JSON.

Eso lo vuelve cómodo para tareas de mantenimiento y peligroso como patrón. Un `GET` que escribe en la base es una mala idea fuera del entorno de desarrollo: cualquiera puede repetirlo. El propio curso indica borrar el archivo cuando termina de sembrar. La regla general: utilidades destructivas o que escriben van detrás de autenticación y de un método que no sea `GET`, o directamente no viven en la aplicación.

#### SQL explícito frente a capa de abstracción

El capítulo no presenta un ORM. Conecta, escribe SQL y lee el resultado. La consulta de comprobación ya tiene la forma que el resto del curso va a repetir: un `JOIN` entre facturas y clientes, filtrado por un valor puntual.

```sql
SELECT invoices.amount, customers.name
FROM invoices
JOIN customers ON invoices.customer_id = customers.id
WHERE invoices.amount = 666;
```

Leída en voz alta: traeme el monto y el nombre del cliente de cada factura cuyo monto sea exactamente 666. Sin el `JOIN`, la tabla de facturas solo tendría un identificador numérico de cliente; el `JOIN` es lo que convierte ese identificador en un nombre legible. Es la misma operación que después aparece disfrazada de «facturas con su cliente» en la pantalla del dashboard.

#### Qué cambió en Next 16

Un par de detalles del entorno que conviene tener presentes al seguir el curso con Next `^16.3.5` o superior:

- `next dev` usa **Turbopack** por defecto desde Next 16; `--webpack` queda como salida de emergencia. Si un comando del curso asume webpack, no aplica.
- Los Route Handlers siguen siendo `route.ts` con exports por método HTTP (`GET`, `POST`, …). La convención de archivo de este capítulo no cambió.
- Nada del capítulo depende de APIs de datos: el seed usa el driver SQL directamente, así que las discusiones sobre caché de `fetch` no lo tocan.

> [!note] El curso no explica la credencial
> El capítulo pide copiar la cadena de conexión y pegarla en el archivo de entorno local. Eso es todo lo que dice sobre el tema, y está bien para un ejemplo: lo que importa es que el archivo quede ignorado por git. Nunca se commitea una credencial, y una credencial que se filtró se rota, no se «arregla» en el historial.

### 6.3 Práctica: el dashboard

Los pasos siguen el orden del capítulo; el código de referencia vive en `vercel/next-learn` (MIT), dentro de `dashboard/final-example`.

1. **Subir el proyecto a un remoto.** Si todavía no está, creá el repositorio y pusheá la rama principal. El capítulo lo pide porque el paso siguiente conecta ese repositorio al hosting; con cualquier otro remoto (GitLab, Bitbucket) el equivalente es el mismo.

2. **Importar el repositorio en la plataforma de despliegue.** Nombrá el proyecto y desplegá; a partir de ahí, cada push a la rama principal redeploya, y cada pull request genera una URL de preview para revisar antes de mezclar.

3. **Crear la base.** En el panel del proyecto, sección de almacenamiento, elegí el motor Postgres y el plan gratuito. El capítulo recomienda una región cercana a los usuarios para no sumar latencia a cada consulta.

4. **Llevar la conexión al entorno local.** Copiá la cadena de conexión desde la vista de variables del proyecto y pegala en tu archivo local de variables de entorno (el que el curso deja preparado como ejemplo). Antes de seguir, confirmá que ese archivo figura en la lista de ignorados por git.

5. **Escribir el seed.** El archivo `app/seed/route.ts` del repositorio del curso tiene esta forma (código de `vercel/next-learn`, MIT, resumido):

```ts
// app/seed/route.ts — estructura del Route Handler, sin el detalle del driver
import { NextResponse } from "next/server";

export async function GET() {
  try {
    // 1. crear las tablas con DROP TABLE IF EXISTS + CREATE TABLE ...
    // 2. leer placeholder-data.ts e insertar las filas
    return NextResponse.json({ message: "Database seeded successfully" });
  } catch (error) {
    return NextResponse.json({ error }, { status: 500 });
  }
}
```

Los datos de ejemplo viven en `app/placeholder-data.ts`: usuarios, clientes, facturas, ingresos y facturas pendientes. Los usuarios llevan la contraseña hasheada con `bcrypt`; si el binario nativo no compila en tu máquina, el mismo archivo funciona con `bcryptjs`, que es JavaScript puro.

6. **Sembrar.** Con el servidor de desarrollo levantado, abrí `localhost:3000/seed`. La respuesta esperada es el mensaje de éxito. Si algo falla a mitad de camino, el capítulo propone borrar las tablas desde la consola SQL de la base y repetir; eso es aceptable con datos de ejemplo y jamás con datos reales.

7. **Comprobar con una consulta.** Abrí `app/query/route.ts`, descomentá el cuerpo y borrá el `Response.json()` de relleno, dejando la consulta del `JOIN` del apartado anterior. Entrá a `localhost:3000/query`: tiene que aparecer un monto junto al nombre de un cliente. Si el nombre no coincide con lo que esperabas, el seed y la consulta no están mirando la misma base.

8. **Borrar el seed.** Terminado el paso 6, el archivo de seed ya cumplió su función: eliminalo para no dejar una ruta que reescribe la base en cada visita.

### 6.4 Preguntas de repaso

**1. En el vocabulario de bases de datos, ¿qué significa «sembrar» (seeding)?**
- Respuesta: cargar un conjunto inicial de filas para tener con qué trabajar mientras se construye la aplicación.
- Por qué: sembrar es poblar, no estructurar. El esquema lo define el `CREATE TABLE`; el seed son las filas de `placeholder-data.ts` que hacen que una pantalla vacía se vea como una pantalla real. Las otras opciones del quiz (borrar todo, importar el esquema, crear relaciones) describen operaciones distintas que el archivo de seed del curso ejecuta de paso, pero que no son lo que la palabra nombra.

**2. Después de sembrar y consultar, el navegador devuelve un monto junto al cliente «Evil Rabbit». ¿Qué demuestra ese resultado?**
- Respuesta: que las tablas existen, que las filas se insertaron y que la clave foránea entre facturas y clientes está bien armada.
- Por qué: la consulta cruza dos tablas por `customer_id`. Si el seed no hubiera insertado al cliente, el `JOIN` no devolvería fila; si el identificador estuviera mal, devolvería otro nombre. Un nombre legible es la prueba conjunta de las tres cosas. (En el quiz original la pregunta pedía memorizar qué cliente aparecía; lo que vale la pena retener es la cadena de inferencia.)

**3. ¿Por qué el capítulo pide borrar `app/seed/route.ts` al terminar?**
- Respuesta: porque es un `GET` que reescribe la base, y una ruta así no debe quedar accesible.
- Por qué: el handler hace `DROP TABLE IF EXISTS` antes de recrear. En desarrollo eso es comodidad para repetir; en cualquier otro entorno es una ruta que cualquiera puede disparar y que destruye datos. Borrarlo cierra el problema en vez de administrarlo.

**4. Un compañero propone dejar el seed en el proyecto, pero montarlo como `POST` autenticado. ¿Es mejor?**
- Respuesta: es menos malo, pero sigue siendo la herramienta equivocada para el problema.
- Por qué: sembrar es una tarea de preparación del entorno, no una capacidad del producto. Un endpoint que crea datos de ejemplo sigue necesitando autenticación, autorización y protección contra repetición, y ninguna de las tres aporta valor al usuario. Un script de línea de comandos o una migración con datos resuelven lo mismo sin abrir superficie.

**5. Si el proyecto no se despliega en Vercel, ¿qué partes del capítulo hay que descartar?**
- Respuesta: solo el aprovisionamiento a través del panel; el código del seed y de la consulta se mantiene igual.
- Por qué: la integración del marketplace crea la base e inyecta la cadena de conexión. Un Postgres propio o un servicio como Supabase ofrecen el mismo motor por otra vía; lo único que cambia es de dónde sale la credencial.

### 6.5 Así lo hace Vaqcrow

Vaqcrow cumple la mitad del capítulo y se aparta deliberadamente de la otra mitad.

**No hay Route Handlers en el frontend.** Un `find` por `apps/web/src/app` no devuelve ningún `route.ts`: `apps/web` no habla con Postgres ni con Supabase, y no ofrece rutas propias de API. Todo lo que el navegador necesita se pide al backend por HTTP. El gateway del blog, por ejemplo, es `apps/web/src/infrastructure/blog/http-blog-gateway.ts`, y cualquier fallo del backend se resuelve con una implementación que declara el servicio no disponible (`unavailable-blog-port.ts`) en vez de inventar datos.

**El seed es un script, no una ruta.** En `apps/api/src/infrastructure/seed/` viven `seed-superadmin.ts`, `seed-sales-periods.ts` y `reset-demo-data.ts`, cada uno con su CLI y su test. Se invocan con `pnpm --filter @vaqcrow/api seed:superadmin:docker|cloud`, leen la configuración del perfil de entorno y son idempotentes. El borrado de datos de demo existe, pero está guardado detrás de una confirmación explícita (`reset:demo-data:*`) y no se expone por HTTP. Es exactamente la respuesta a la pregunta 4: la utilidad de preparación vive fuera de la aplicación.

**El esquema lo gobiernan las migraciones.** `supabase/migrations/` contiene una migración por cambio de esquema, con nombre fechado; cada una crea la tabla, habilita RLS y fija los grants en la misma transacción. Nada de `DROP TABLE` desde una ruta de la aplicación. Y la escritura de estado, cuando importa, se hace con un `UPDATE` condicionado por el estado de origen, para que una repetición no duplique el efecto.

**Un seed puede servir a la base sin vivir en ella.** El caso más parecido al capítulo es el blog: la tabla guarda la ruta del artículo, y el cuerpo Markdown se lee de `docs/guides/blog/` en tiempo de ejecución mediante `apps/api/src/infrastructure/adapters/filesystem-blog-content-source.ts`. Ese adaptador trata la ruta como dato hostil —la rechaza si es absoluta, si trae `..` o si se sale del directorio permitido— porque viene de la base. La lección del capítulo se ve al revés: los datos iniciales no son filas de contenido, son referencias validadas a contenido versionado.

## Capítulo 7 — Traer datos

> [!info] Fuente
> Basado en [Fetching Data](https://nextjs.org/learn/dashboard-app/fetching-data) de Next.js Learn. Texto propio en español.

### 7.1 Qué vas a aprender

Con la base de datos ya creada y sembrada en el capítulo anterior, toca llenar la pantalla de resumen del dashboard con datos de verdad. Este capítulo responde tres preguntas que aparecen en cualquier aplicación full-stack:

- Por dónde conviene llegar a los datos: una capa de API, un ORM o SQL directo.
- Qué aporta un componente de servidor cuando consulta la base sin exponer credenciales al navegador.
- Qué es una cascada de peticiones (*waterfall*) y cómo iniciar varias consultas a la vez con `Promise.all`.

Queda un cuarto tema anunciado y no resuelto: si una de las consultas es mucho más lenta que las demás, esperar a todas castiga al usuario. Eso se responde en el próximo capítulo, con streaming y `Suspense`.

### 7.2 Conceptos

#### Capa de API, consulta directa o SQL: el camino hasta el dato

Una capa de API es un intermediario entre el código de la aplicación y la base: el navegador (o un tercero) habla con endpoints, y esos endpoints hablan con la base. En Next.js esa capa se escribe con **Route Handlers** (`app/api/…/route.ts`).

Una capa de API resulta necesaria en dos situaciones concretas:

1. Se consumen servicios de terceros que ya exponen una API propia.
2. Los datos se piden **desde el cliente**: hace falta un intermediario en el servidor para que las credenciales de la base nunca viajen al navegador.

Fuera de esos dos casos hay una tercera vía: si el dato se resuelve en el servidor, se puede consultar la base **sin capa de API intermedia**. Es lo que permiten los React Server Components.

#### Server Components: `async` sin `useEffect`

En el App Router los componentes son, por defecto, componentes de servidor. Eso habilita tres cosas que el modelo clásico de cliente no daba:

- Un componente de servidor puede declararse `async` y usar `await` directamente, sin `useEffect`, sin `useState` y sin una biblioteca de fetching.
- Cómputo y consultas caras quedan en el servidor: al cliente sólo viaja el resultado ya renderizado.
- La base se consulta desde el servidor sin capa extra, con lo cual se escribe y se mantiene menos código.

La contrapartida, que el curso no subraya: un componente de servidor no tiene estado ni interactividad. Cuando hace falta un botón, un formulario o un efecto, ahí empieza el territorio de `"use client"`.

#### React Server Components: componentes que se ejecutan en el servidor

Un React Server Component (RSC) es un componente que se ejecuta en el servidor. Lo que lo define no es dónde se ve sino dónde corre su código y cuánto de ese código viaja: un RSC nunca llega al navegador como código, sólo viaja su resultado ya renderizado, serializado en un formato compacto que Next.js llama **RSC Payload**. Ese payload lleva además los huecos donde van los componentes de cliente y las props que se les pasan.

De ahí salen tres consecuencias prácticas:

- El peso de un RSC no se mide en kilobytes de bundle. Una librería de Markdown de 200 KB usada en un componente de servidor no se descarga nunca.
- Puede leer lo que sólo existe del lado del servidor —base de datos, sistema de archivos, variables de entorno, un servicio interno— durante su propio render, sin una capa de API que primero exponga el dato.
- Puede ser `async` y esperar una `Promise`, que es exactamente lo que aprovecha este capítulo para consultar con SQL.

En el App Router el RSC es el valor por defecto: un archivo sin directiva es un componente de servidor, no hace falta declarar nada.

```tsx
// app/dashboard/page.tsx — sin directiva: es un Server Component
import { fetchRevenue } from '@/app/lib/data';

export default async function Page() {
  const revenue = await fetchRevenue();
  return <RevenueChart revenue={revenue} />;
}
```

El costo: un RSC no tiene estado, ni efectos, ni manejadores de eventos, ni acceso a las API del navegador. Y no se re-renderiza porque el usuario haga clic: se vuelve a renderizar cuando el servidor vuelve a renderizar la ruta —una navegación, un refresco, una revalidación—.

> [!warning] RSC no es lo mismo que SSR
> Que un componente sea RSC habla de **dónde corre su código**; «renderizado en el servidor» (SSR) habla de **cómo se produjo el HTML**. Un Client Component también se renderiza en el servidor para producir el HTML inicial y después se ejecuta otra vez en el navegador al hidratarse. Son dos preguntas independientes y se mezclan todo el tiempo; la segunda abre el capítulo 8.

#### Client Components: la directiva `"use client"`

Un Client Component es un componente que utiliza `"use client"`. La directiva va en la primera línea del archivo, arriba de cualquier import (comillas simples o dobles, nunca backticks), y lo que hace no es «marcar este componente» sino cortar el grafo de módulos: todo lo que ese archivo importa y todo lo que renderiza directamente entra también al bundle del cliente. Por eso se pone una vez, en la raíz de la parte interactiva, y no en cada botón.

Se necesita cuando el componente usa:

- estado y manejadores de eventos (`useState`, `onClick`, `onChange`);
- efectos y lógica de ciclo de vida (`useEffect`);
- hooks propios, que sólo existen del lado del cliente;
- API que sólo existen en el navegador (`localStorage`, `window`, `navigator.geolocation`).

```tsx
// app/ui/counter.tsx
'use client';

import { useState } from 'react';

export default function Counter() {
  const [count, setCount] = useState(0);
  return <button onClick={() => setCount(count + 1)}>{count} clics</button>;
}
```

Un detalle que el nombre engaña: «cliente» no significa «sólo en el navegador». Un Client Component se renderiza primero en el servidor para producir su HTML y después se ejecuta otra vez en el navegador al hidratarse; por eso el mismo `console.log` aparece en la terminal y en la consola del navegador. Lo que lo distingue es que su código **sí** viaja al navegador.

> [!note] No todo lo interactivo necesita la directiva
> `<details>` abre y cierra, un `<form>` que apunta a una Server Action se envía, `<video controls>` reproduce: todo eso lo aporta el navegador. La directiva se justifica cuando el comportamiento depende de estado que cambia en el tiempo —un input controlado, un filtro en vivo, un botón que cambia de estado—.

El costo es el opuesto al del RSC: cada archivo marcado suma JavaScript que el navegador tiene que descargar y ejecutar antes de que la pantalla responda. La estrategia es empujar la frontera hacia abajo —el botón y no la página— y dejar el resto como componentes de servidor.

En la práctica del capítulo esto se ve por omisión: la página del dashboard y las tarjetas son presentacionales y no llevan directiva. La búsqueda y los formularios que el curso agrega más adelante (capítulos 10 y 11) son los que sí la necesitan.

#### La frontera: qué cruza y cómo se compone

La frontera entre servidor y cliente tiene dos reglas. El **código** cruza por imports: lo que un archivo `"use client"` importa se compila para el navegador. Los **datos** cruzan por props, y tienen que ser serializables: primitivos, arrays, objetos planos, `Promise` y elementos de React ya renderizados pasan; una función no. Pasar un `onClick` desde un componente de servidor a uno de cliente lanza una excepción, porque una función no se puede serializar. La excepción es una Server Function marcada con `'use server'`, que cruza como referencia.

> [!warning] Las props se serializan: es una salida de datos
> Todo lo que se pasa a un Client Component viaja al navegador dentro del RSC Payload. Pasar un objeto con un secreto, una fila entera con columnas internas o un cliente de base ya conectado no es un atajo: es una fuga. Se pasa lo mínimo, con la forma que la UI necesita —la lista de campos que la pantalla muestra, no el registro completo—.

La composición resuelve el caso que parece imposible: meter un componente de servidor adentro de uno de cliente. Un elemento de React renderizado sí es serializable, así que el servidor puede pasarle a un Client Component **otro componente de servidor como `children`**. El cliente no importa nada del servidor: recibe el contenido ya renderizado y lo coloca donde su implementación dice.

```tsx
// app/ui/modal.tsx — el marco es de cliente
'use client';

import type { ReactNode } from 'react';

export function Modal({ title, children }: { title: ReactNode; children: ReactNode }) {
  // estado, foco, cierre con Escape: cosas que requieren el navegador
  return (
    <div role="dialog">
      <h2>{title}</h2>
      {children}
    </div>
  );
}
```

```tsx
// app/page.tsx — Page y Cart son de servidor; Modal es de cliente
export default function Page() {
  return (
    <Modal title="Tu carrito">
      <Cart />
    </Modal>
  );
}
```

Lo que no se puede es lo inverso: importar un componente de servidor desde un archivo `"use client"`. El import arrastra su código al bundle del cliente y ahí deja de ser un componente de servidor. Si el cliente necesita mostrar ese contenido, la vía es que se lo pasen ya renderizado como `children` o como prop.

En la práctica del capítulo la frontera se ve en el dato: `fetchRevenue` devuelve filas planas y la página las pasa como `revenue={revenue}`. Eso cruza. Lo que no puede cruzar —y por eso el capítulo insiste en no consultar desde el cliente— es la función que consulta: si un componente de cliente importara `data.ts`, se llevaría al navegador `postgres.js` y la cadena de conexión.

#### Hydration: cómo React le pone interactividad al HTML

La hidratación es el proceso con el que React engancha los manejadores de eventos al HTML que ya vino del servidor, para volverlo interactivo. En la primera carga pasan tres cosas, en este orden: el HTML se muestra enseguida —una foto rápida, que todavía no responde a un clic—, el RSC Payload reconcilia el árbol de componentes, y el JavaScript de los Client Components se hidrata.

Para hidratar, React vuelve a renderizar el árbol en el navegador y lo compara con el HTML recibido: espera que sean idénticos. Cuando no lo son hay un **hydration mismatch**. En desarrollo se ve como error; en cualquier caso no es un detalle cosmético, porque React no parchea las diferencias de atributos: se trata como un bug.

Las causas frecuentes, según la guía oficial del error:

- HTML mal anidado: un `<p>` dentro de otro `<p>`, un `<div>` dentro de un `<p>`, un `<a>` dentro de otro `<a>`.
- Lógica de render basada en `typeof window !== 'undefined'`.
- API del navegador usadas en el render (`window`, `localStorage`).
- Valores que dependen del tiempo o del azar (`new Date()`, `Math.random()`).
- Extensiones del navegador que modifican el HTML, CSS-in-JS mal configurado, o una CDN que reescribe la respuesta.

El arreglo de fondo siempre es el mismo: que el render del servidor y el primero del cliente coincidan. Para lo que depende del navegador hay tres salidas: calcular el valor una vez en el servidor y pasarlo como prop; diferir ese pedazo al navegador (`dynamic(() => import('./x'), { ssr: false })` de `next/dynamic`, o el `<Suspense>` que el capítulo 9 desarrolla); o declarar con `suppressHydrationWarning` una diferencia intencional de un atributo o un texto.

```tsx
// Mal: el servidor y el navegador pueden formatear la misma fecha distinto
'use client';

export function InvoiceDate({ iso }: { iso: string }) {
  return <time>{new Date(iso).toLocaleString()}</time>;
}
```

```tsx
// Bien: el servidor formatea una vez y el valor cruza como prop serializable
// app/dashboard/page.tsx
const rows = await fetchLatestInvoices();
const invoices = rows.map((row) => ({ ...row, date: row.date.toLocaleDateString('es-AR') }));

return <LatestInvoices invoices={invoices} />;
```

En la práctica del capítulo la hidratación pasa invisible, porque el dashboard todavía no tiene nada interactivo. Aparece cuando el curso llega a la búsqueda y a los formularios, y el error típico de un dashboard es justamente ése: fechas o montos formateados en el componente de cliente producen otro texto que el que quedó en el HTML del servidor.

#### SQL con postgres.js: consultas con parámetros

El dashboard del curso consulta una base Postgres con la biblioteca `postgres.js` y SQL escrito a mano. Los motivos son didácticos y también prácticos: SQL es el estándar de las bases relacionales (cualquier ORM termina generando SQL), permite pedir exactamente las columnas y filas que se necesitan, y `postgres.js` envía los valores como parámetros en lugar de concatenarlos en la cadena, que es la defensa real contra inyección SQL.

```ts
// app/lib/data.ts
import postgres from 'postgres';

const sql = postgres(process.env.POSTGRES_URL!, { ssl: 'require' });
```

`sql` se puede invocar en cualquier punto del servidor, incluido un componente de servidor. Aun así, el curso concentra todas las consultas en un único `data.ts` y las importa desde los componentes: un solo lugar donde buscar, y funciones reutilizables.

```ts
// app/lib/data.ts — sólo las 5 facturas más recientes, ordenadas por fecha
const data = await sql<LatestInvoiceRaw[]>`
  SELECT invoices.amount, customers.name, customers.image_url, customers.email
  FROM invoices
  JOIN customers ON invoices.customer_id = customers.id
  ORDER BY invoices.date DESC
  LIMIT 5`;
```

La decisión de diseño que importa: el `LIMIT 5` y la agregación se hacen en la base, no en JavaScript. Traer todas las facturas para quedarse con cinco funciona con datos de juguete, pero escala mal en bytes transferidos y en trabajo del proceso.

#### Cascadas: cuando cada petición espera a la anterior

Una cascada es una secuencia de peticiones donde cada una sólo puede empezar cuando la anterior terminó. En el código se ve como una lista de `await` uno detrás de otro:

```ts
const revenue = await fetchRevenue();
const latestInvoices = await fetchLatestInvoices(); // espera a fetchRevenue()
const { numberOfInvoices, numberOfCustomers, totalPaidInvoices, totalPendingInvoices } =
  await fetchCardData(); // espera a fetchLatestInvoices()
```

No siempre es un error. Hay dependencias legítimas: primero se obtiene el identificador de un usuario y sólo después sus datos asociados, porque la segunda consulta necesita ese valor. El problema es la cascada **accidental**, la que aparece porque escribir `await` seguidos es lo más natural, aunque las consultas sean independientes entre sí.

#### Peticiones en paralelo con `Promise.all`

La forma habitual de romper una cascada accidental es lanzar todas las consultas al mismo tiempo y esperar el conjunto. `Promise.all()` recibe el array de objetos `Promise` y resuelve cuando todas resuelven; `Promise.allSettled()` hace lo mismo pero no rechaza si alguna falla, y devuelve el estado de cada una.

```ts
// app/lib/data.ts
export async function fetchCardData() {
  const invoiceCountPromise = sql`SELECT COUNT(*) FROM invoices`;
  const customerCountPromise = sql`SELECT COUNT(*) FROM customers`;
  const invoiceStatusPromise = sql`
    SELECT
      SUM(CASE WHEN status = 'paid' THEN amount ELSE 0 END) AS "paid",
      SUM(CASE WHEN status = 'pending' THEN amount ELSE 0 END) AS "pending"
    FROM invoices`;

  const data = await Promise.all([
    invoiceCountPromise,
    customerCountPromise,
    invoiceStatusPromise,
  ]);
  // ...
}
```

Las dos ventajas: el tiempo total se acerca al de la consulta más lenta en vez de a la suma de todas, y es JavaScript puro, así que el mismo patrón sirve con cualquier biblioteca o framework.

> [!warning] El límite del patrón
> `Promise.all` no hace mágica con la consulta lenta: la página entera espera a la más lenta de todas. Paralelizar reduce la suma, no el máximo. La respuesta del curso —devolver el HTML ya y rellenar cada bloque cuando sus datos llegan— es el tema del capítulo 8.

> [!note] Vigente en Next 16
> El capítulo describe el renderizado estático como comportamiento por defecto de las rutas, y en Next 16 eso sigue siendo cierto sin configuración extra. Dos matices de las versiones recientes: `fetch` dejó de cachearse por defecto (desde Next 15), y con la opción experimental `cacheComponents` activada el modelo se invierte —todo es dinámico salvo lo marcado con la directiva `'use cache'`—. Ninguno de los dos cambia el código de este capítulo, que consulta con SQL y no con `fetch`.

### 7.3 Práctica: el dashboard

Los fragmentos siguientes vienen del proyecto del curso ([`vercel/next-learn`](https://github.com/vercel/next-learn), licencia MIT), recortados a lo que hace falta para seguir el hilo.

**1. Punto de partida en `/app/dashboard/page.tsx`.** La página llega con los componentes escritos pero comentados, a propósito, para ir descomentando de a uno:

```tsx
export default async function Page() {
  return (
    <main>
      <h1 className={`${lusitana.className} mb-4 text-xl md:text-2xl`}>Dashboard</h1>
      <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
        {/* <Card title="Collected" value={totalPaidInvoices} type="collected" /> */}
      </div>
      <div className="mt-6 grid grid-cols-1 gap-6 md:grid-cols-4 lg:grid-cols-8">
        {/* <RevenueChart revenue={revenue} /> */}
        {/* <LatestInvoices latestInvoices={latestInvoices} /> */}
      </div>
    </main>
  );
}
```

**2. El gráfico de ingresos.** Importar `fetchRevenue` desde `@/app/lib/data`, llamarla con `await` dentro del componente `async`, descomentar `<RevenueChart />` en la página y también el código interno de `/app/ui/dashboard/revenue-chart.tsx`. `localhost:3000/dashboard` muestra el gráfico.

**3. Las últimas cinco facturas.** Mismo movimiento con `fetchLatestInvoices`, que resuelve el `LIMIT 5` con `JOIN` mostrado más arriba; después se descomenta el código interno de `/app/ui/dashboard/latest-invoices.tsx`. Se ven cinco filas, no la tabla entera.

**4. Práctica propia: los cuatro `<Card>`.** Hay que mostrar el total cobrado, el total pendiente, la cantidad de facturas y la cantidad de clientes. La tentación es traer todo y contar en JavaScript con `Array.length`; la alternativa pedida es agregar en SQL:

```ts
const invoiceCountPromise = sql`SELECT COUNT(*) FROM invoices`;
const customerCountPromise = sql`SELECT COUNT(*) FROM customers`;
```

La función a usar se llama `fetchCardData` y devuelve cuatro valores, así que se desestructura:

```tsx
const {
  numberOfInvoices,
  numberOfCustomers,
  totalPaidInvoices,
  totalPendingInvoices,
} = await fetchCardData();
```

**5. Comparar los dos órdenes.** Primero con `await` encadenados (cascada), después reemplazando por una sola espera del `Promise.all` de `fetchCardData`. El resultado visual es idéntico; lo que cambia es cuánto tarda la página en aparecer.

**6. Estado final.** El dashboard muestra las tarjetas, el gráfico y las últimas facturas. Todo funciona y, sin embargo, quedan dos problemas abiertos: la cascada entre `fetchRevenue`, `fetchLatestInvoices` y `fetchCardData`, y el renderizado estático, que no refleja cambios en los datos. El primero se trabajó acá; el segundo abre el capítulo 8.

### 7.4 Preguntas de repaso

**1. ¿Cuándo NO corresponde consultar la base directamente desde un componente?**
- Respuesta: cuando los datos se piden desde el cliente, en el navegador.
- Por qué: consultar desde el cliente obliga a que las credenciales de la base viajen al navegador. En ese caso hace falta una capa de API en el servidor que actúe de intermediaria.

**2. ¿Qué ventaja concreta aporta un componente de servidor al traer datos?**
- Respuesta: puede consultar la base desde el servidor sin una capa de API adicional.
- Por qué: el componente corre en el servidor y puede ser `async`, así que `await` sobre una consulta alcanza; la lógica y las credenciales no salen de allí. Ojo con las variantes engañosas de esta pregunta: la protección contra inyección SQL no la aporta el componente sino la forma de enviar los parámetros (`postgres.js`).

**3. ¿Qué permite SQL frente a traer todo y filtrar en JavaScript?**
- Respuesta: pedir y manipular datos específicos, con `WHERE`, `JOIN`, `ORDER BY`, `LIMIT` o funciones de agregación.
- Por qué: el filtrado ocurre en la base y por la red viaja sólo lo necesario. Es más código que un `Array.length`, y aun así el balance conviene en cuanto el volumen crece.

**4. ¿Cuándo tiene sentido una cascada de peticiones?**
- Respuesta: cuando una petición depende del resultado de la anterior.
- Por qué: por ejemplo, obtener primero el identificador de un usuario y recién después sus datos asociados. La cascada es correcta si la dependencia es real, y es un problema cuando aparece por escribir `await` seguidos sin necesidad.

**5. ¿`Promise.all` resuelve el caso de una consulta mucho más lenta que el resto?**
- Respuesta: no. Reduce el total, no el máximo.
- Por qué: la página espera al conjunto, y el conjunto termina cuando termina la más lenta. Para eso hace falta dejar de bloquear el render y transmitir por partes, que es el tema siguiente.

**6. ¿Por qué conviene concentrar las consultas en `data.ts`?**
- Respuesta: porque un componente de servidor puede invocar `sql` en cualquier punto, y centralizarlo deja un solo lugar donde buscar y reutilizar.
- Por qué: no es una restricción técnica de Next.js sino una decisión de organización del curso; la restricción real es que la consulta viva en el servidor.

**7. ¿Qué diferencia hay entre un React Server Component y una página «renderizada en el servidor»?**
- Respuesta: el RSC define dónde corre el código del componente y que ese código no viaja al navegador; «renderizado en el servidor» define cómo se produjo el HTML.
- Por qué: un Client Component también se renderiza en el servidor para generar su HTML inicial, y después se ejecuta otra vez en el navegador. Contestar «corre en el servidor» mezcla las dos preguntas, que son independientes.

**8. ¿Qué agrega exactamente `"use client"` a un archivo?**
- Respuesta: corta el grafo de módulos; ese archivo, sus imports y los componentes que renderiza directamente pasan a compilarse para el navegador.
- Por qué: la directiva no marca un componente aislado sino un subárbol, y no significa «sólo en el navegador»: el componente también se renderiza en el servidor. Ponerla en cada botón en vez de en la raíz de la parte interactiva agranda el bundle sin beneficio.

**9. ¿Se puede pasar un manejador de eventos desde un componente de servidor a uno de cliente?**
- Respuesta: no; las props cruzan serializadas y una función no lo es (sólo una Server Function con `'use server'`, que cruza como referencia).
- Por qué: para lograr el mismo efecto se compone: el componente de servidor le pasa a uno de cliente otro componente de servidor como `children`, que viaja ya renderizado. Lo inverso —importar un componente de servidor dentro de un archivo `"use client"`— sí está prohibido, porque arrastra su código al bundle del cliente.

**10. ¿Qué es un hydration mismatch y cuál es su arreglo de fondo?**
- Respuesta: que el HTML del servidor y el primer render en el navegador no coinciden; el arreglo es que coincidan.
- Por qué: React hidrata comparando, no parcheando atributos. Las causas típicas son HTML mal anidado, ramas con `typeof window`, API del navegador en el render y valores que dependen de la hora. Si el valor sólo puede existir en el navegador se lo difiere; si es calculable, se calcula en el servidor y se pasa como prop.

### 7.5 Así lo hace Vaqcrow

Vaqcrow usa el App Router, pero **no** consulta la base desde componentes de servidor: elige el primer camino del capítulo, la capa de API. La aplicación web (`apps/web`) pide datos por HTTP a la API Fastify (`apps/api`), y toda la base vive del lado de la API.

**Los componentes de servidor son sólo el armazón.** Las páginas del App Router esperan `params` y delegan el dato a un contenedor de cliente:

```tsx
// apps/web/src/app/campaigns/[id]/page.tsx
export default async function CampaignDetailPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  return (
    <AppShell>
      <CampaignDetailContainer campaignId={id} />
    </AppShell>
  );
}
```

`apps/web/src/app/blog/[slug]/page.tsx` sigue la misma forma: `await params` y un contenedor que resuelve todo lo demás. El `async` está para la API de `params` de Next 15+, no para consultar nada.

**El estado de servidor es de SWR, no de `data.ts`.** Cada lectura tiene un hook en `apps/web/src/state/` que envuelve una clave de SWR y un *port* de la capa de aplicación, p. ej. `use-marketplace.ts` sobre `application/ports/marketplace-port.ts`, y una implementación HTTP en `apps/web/src/infrastructure/` (`marketplace/http-marketplace-gateway.ts`).

**El paralelismo aparece dentro del fetcher.** Donde hacen falta dos lecturas para una sola pantalla, se lanzan juntas con `Promise.all` y las fallas se tratan por separado, en `apps/web/src/state/use-notifications.ts`: la lista y el contador de no leídas se piden a la vez, y si falla sólo el contador el hook deriva el número de los ítems en vez de descartar todo.

**Por qué no hay consulta directa a la base.** `apps/api` es la única pieza que conoce Supabase con su clave de servicio, y `.dependency-cruiser.cjs` prohíbe que `apps/web` importe `packages/domain` o código de la API. Ésa es exactamente la razón del capítulo para tener una capa de API: los secretos de la base nunca llegan al navegador.

La consecuencia honesta: Vaqcrow no ejercita la parte «componente de servidor que consulta la base», porque su separación de aplicaciones la excluye. Lo que sí toma del capítulo es la idea que sobrevive a cualquier arquitectura: no encadenar esperas que no dependen entre sí, y hacer el trabajo de filtrado del lado de quien tiene los datos.

**RSC.** Las páginas de `apps/web/src/app/**` son componentes de servidor y se nota en lo poco que hacen: `apps/web/src/app/campaigns/[id]/page.tsx` y `apps/web/src/app/blog/[slug]/page.tsx` esperan `params` y delegan todo lo demás. El beneficio del capítulo —código que nunca viaja al navegador— lo explota poco, porque casi no tienen lógica; su aporte real es que el `async` de la página no arrastra nada interactivo.

**Client Components.** `"use client"` aparece en 104 archivos de `apps/web/src`: los hooks de estado de servidor en `apps/web/src/state/` (por ejemplo `use-my-application.ts`, `use-notifications.ts`), el encabezado `presentation/components/app-header.tsx` y el contenedor de cada pantalla, como `presentation/components/campaign-detail/campaign-detail.tsx`. La frontera está puesta donde el capítulo la aconseja: en la raíz de la parte interactiva, no en cada botón.

**La frontera y las props.** Lo que cruza es un identificador, nada más: `campaignId={id}`, `slug`. Vaqcrow no usa la composición con `children` que pasa un componente de servidor a uno de cliente: `presentation/components/app-shell.tsx` no lleva la directiva —es un componente de servidor que arma el marco y compone el `AppHeader` de cliente con el contenido—, y debajo de la página todo el subárbol es un contenedor de cliente. Es una decisión de arquitectura, no una limitación: el dato lo resuelve el hook, así que no hay nada del servidor que pasar.

**Hydration.** El caso real está en `apps/web/src/app/layout.tsx`: el servidor renderiza el tema claro para que la página quede estática y un script en línea (`THEME_BOOTSTRAP`) corrige el tema desde `localStorage` antes del primer pintado; el `<html>` lleva `suppressHydrationWarning` para la diferencia que ese script introduce a propósito. Las otras defensas del capítulo también están: `theme-switcher.tsx` y `skeleton.tsx` preguntan `typeof window === "undefined"` antes de tocar `matchMedia`, y `explore-marketplace.tsx` fija la fecha con `useState(() => new Date())` para que no cambie entre renders. No hay ningún `dynamic(..., { ssr: false })` en el repo, y `apps/web/next.config.ts` está vacío: no hay atajos de configuración, todo se resuelve en el código.

## Capítulo 8 — Renderizado estático y dinámico

> [!info] Fuente
> Basado en [Static and Dynamic Rendering](https://nextjs.org/learn/dashboard-app/static-and-dynamic-rendering) de Next.js Learn. Texto propio en español.

### 8.1 Qué vas a aprender

- Qué significa que una página se **genere antes** del request (estática) y qué significa que se **genere en cada request** (dinámica).
- Por qué un panel de control con datos personales casi nunca encaja en el primer modelo.
- Cuáles son las APIs de request que vuelven dinámica una ruta, aunque nadie lo declare a mano.
- Cuál es el costo real del renderizado dinámico: la página entera queda atada a su consulta más lenta.
- Cómo simular una consulta lenta en el dashboard del curso, medirla y entender qué cambia en Next 14 → 15 → 16.
- Cómo se llaman estas estrategias fuera del curso: **SSR**, **SSG**, **ISR** y **CSR**, y qué dispara cada una.
- Cuándo cada una conviene, qué se paga al elegirla y cómo cambiarla en una página del App Router.

### 8.2 Conceptos

#### Estático: el HTML se produce antes de que llegue nadie

En el renderizado estático la lectura de datos y la generación del HTML ocurren una vez, en el build (o
cuando una revalidación vuelve a producir ese resultado); cada visita posterior recibe el mismo
artefacto ya calculado. Guardado en un CDN, la latencia deja de depender de dónde esté la base de datos,
la carga del servidor se mantiene plana aunque lleguen más personas, y el contenido ya está en el HTML
cuando un buscador lo rastrea.

La pregunta que decide es una sola: **¿este HTML sería el mismo para todos los usuarios?** Un post del
blog, una landing, una página de catálogo: sí. Un panel con las ventas del mes de una empresa: no.

```txt
¿el HTML cambia según quién entra o según cuándo entra?
  no  → estático: se produce en build o al revalidar
  sí  → dinámico: se produce en cada request
```

#### Dinámico: el HTML se produce en cada request

En el renderizado dinámico el servidor ejecuta la ruta cuando el usuario la pide. Eso habilita tres
cosas que el modelo estático no puede dar:

1. **Datos al día**: lo que se muestra es lo que hay en ese instante, no lo que había en el build.
2. **Contenido por usuario**: cada pantalla se arma para quien la pidió.
3. **Información que sólo existe en el request**: cookies, cabeceras, parámetros de búsqueda de la URL.

El precio es simétrico: no hay artefacto compartido que cachear, cada visita paga el cómputo y la
latencia de sus consultas, y el HTML no existe para rastrear hasta que se produce.

> [!note] No es una elección de la ruta entera
> Un mismo árbol mezcla partes estáticas y dinámicas; el capítulo 9 explota eso: el armazón se entrega
> listo y lo que depende del request llega después.

#### SSR: el nombre de siempre para el dinámico

El renderizado dinámico de la sección anterior es lo que la industria llama **SSR** (*Server-Side
Rendering*): el HTML se arma en el servidor, y se arma otra vez para cada request. En el App Router no
hay una función que lo active —`getServerSideProps` era del Pages Router y no existe acá—: la ruta se
vuelve SSR porque lee algo que sólo existe en el request, o porque lo pide explícitamente.

```tsx
// app/estado/page.tsx — SSR pedido a mano: no lee cookies ni cabeceras,
// pero necesita un valor distinto en cada visita
import { connection } from "next/server";

async function getSorteo() {
  await connection(); // a partir de acá, el trabajo ocurre en el request
  return Math.random();
}

export default async function Page() {
  const numero = await getSorteo();
  return <p>Número de esta visita: {numero}</p>;
}
```

`connection()` existe justo para ese caso: nada en el código delata la dependencia del request (no hay
cookie, no hay `searchParams`), pero el resultado no puede congelarse en el build. La documentación lo
presenta como la alternativa a `unstable_noStore`.

**Cuándo conviene**: el HTML tiene que reflejar este instante o este visitante —un panel, un carrito, un
listado que cambia cada minuto— y además querés que ese contenido sea indexable y visible sin
JavaScript. **Qué se paga**: TTFB atado a la consulta más lenta, un servidor siempre encendido y ningún
HTML que un CDN pueda servir sin consultar al origen. La contracara directa es CSR, más abajo.

> [!note] En el App Router, el HTML estático también lo produce el servidor
> «SSR» en sentido literal abarca las dos estrategias: React convierte componentes a HTML en el
> servidor, en el build y en el request. Lo que distingue a una ruta es **cuándo** se produce el HTML,
> no **dónde**. El capítulo 7 explica qué partes corren en el servidor y cuáles en el navegador.

#### SSG: la generación estática y `generateStaticParams`

**SSG** (*Static Site Generation*) es el nombre de manual de lo que este capítulo llama estático: el
HTML se produce una vez, en el build, y se sirve igual a todo el mundo. Lo que el curso no cuenta es qué
pasa con una ruta con parámetro, como `blog/[slug]`: el build no puede adivinar qué slugs existen, así
que se los enumerás con `generateStaticParams`, que devuelve la lista de `params` a pregenerar.

```tsx
// app/blog/[slug]/page.tsx — una página estática por cada post que exista al construir
import { listarPosts } from "@/lib/posts";

export async function generateStaticParams() {
  const posts = await listarPosts();
  return posts.map((post) => ({ slug: post.slug }));
}

export default async function Page({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  return <article>{await cargarPost(slug)}</article>;
}
```

`getStaticProps` y `getStaticPaths` también son del Pages Router. En el App Router la lista de rutas va
en `generateStaticParams` y los metadatos en `generateMetadata`; el resto es una página normal.

**Cuándo conviene**: contenido compartido y estable —un blog, una landing, un catálogo chico—, donde
cada URL se guarda en el CDN y el origen casi no recibe trabajo. **Qué se paga**: el build crece con la
cantidad de páginas y lo publicado queda congelado hasta el próximo despliegue; exactamente el problema
que resuelve ISR.

> [!note] `generateStaticParams` decide *qué* se pregenera, no *cómo*
> Las URL que no están en la lista se generan en el request (o son 404 si desactivás ese camino con
> `dynamicParams = false`, una opción del modelo de caché anterior). Y si la página lee `cookies()`, es
> dinámica igual: la lista de parámetros no la vuelve estática.

#### Qué vuelve dinámica a una ruta sin declararlo

En el App Router no se marca la ruta a mano en la mayoría de los casos: la ruta se vuelve dinámica
porque **usa algo que sólo existe en el request**. Las APIs de request son la causa, no la consecuencia.

```tsx
// app/dashboard/page.tsx — cada una de estas líneas vuelve dinámica la ruta
import { cookies, headers } from "next/headers";

type Props = { params: Promise<{ id: string }>; searchParams: Promise<{ q?: string }> };

export default async function Page({ params, searchParams }: Props) {
  const session = (await cookies()).get("session"); // cookie del visitante
  const agent = (await headers()).get("user-agent"); // cabecera del visitante
  const { q } = await searchParams; // query string de la URL
  const { id } = await params; // parámetro dinámico sin generateStaticParams
  return <p>{session?.value ?? "sin sesión"} {agent} {q} {id}</p>;
}
```

En Next 15 esas APIs pasaron a ser asíncronas, así que un ejemplo con `cookies().get(...)` sin `await`
es anterior a la 15. También existen dos formas explícitas de forzar el modo, ambas del modelo de caché
anterior (ver el aviso siguiente):

```ts
// route segment config — modelo anterior en Next 16
export const dynamic = "force-dynamic"; // siempre en cada request
export const revalidate = 60; // como mucho un HTML viejo de 60 segundos
```

#### El costo real: la ruta es tan rápida como su consulta más lenta

Con renderizado dinámico el servidor arma el HTML en el request, y para eso necesita los datos. Si la
página lanza tres lecturas en serie porque una depende de otra, se forma un **waterfall**: los tiempos
se suman en lugar de solaparse, y como el HTML no se termina hasta que todas las consultas resuelvan,
la más lenta define cuánto tiempo el visitante mira una pantalla en blanco.

```txt
waterfall:        consulta A (300 ms) → consulta B (300 ms) → consulta C (300 ms) = 900 ms
en paralelo:      las tres a la vez                                     ≈ 300 ms
peor caso real:   una de las tres tarda 3 s                             ≈ 3 s
```

Hay dos salidas y conviene tenerlas separadas: atacar el waterfall (paralelizar y cachear lo que no
cambia) y dejar de bloquear el HTML entero por una parte lenta (streaming con `<Suspense>`, capítulo 9).

#### ISR: el estático que se regenera

**ISR** (*Incremental Static Regeneration*) es estático con vencimiento: la página se produjo en el
build, pero pasada una ventana el servidor la vuelve a generar en segundo plano y, mientras eso ocurre,
sigue entregando la versión anterior. Ese «sigue entregando la anterior» es la mitad de la idea: nadie
espera la regeneración.

Hay dos disparadores. El primero es el tiempo:

```tsx
// modelo anterior: una página estática que se regenera como mucho cada 60 s
export const revalidate = 60;

// o por lectura, en el mismo modelo
const res = await fetch("https://api.ejemplo/precios", { next: { revalidate: 3600 } });
```

El segundo es un evento: sabés que algo cambió porque lo acabás de escribir, así que invalidás en ese
momento y no esperás el reloj.

```ts
"use server";
import { revalidatePath, revalidateTag } from "next/cache";

export async function publicarPost(formData: FormData) {
  await guardarPost(formData);
  revalidatePath("/blog/guia-nextjs-app-router"); // por ruta
  revalidateTag("blog-posts", "max"); // o por etiqueta
}
```

`revalidatePath` y `revalidateTag` sólo funcionan en el servidor (Server Actions y Route Handlers):
no se pueden llamar desde un Client Component, porque la caché que invalidan no vive ahí.

**Cuándo conviene**: contenido compartido que cambia sin necesidad de un despliegue —el blog, un
catálogo, una landing— y donde una ventana de desactualización acotada no molesta. **Qué se paga**: esa
ventana existe (hay que elegirla), y la caché se vuelve algo que alguien tiene que invalidar con
disciplina; si el evento no invalida, el usuario ve datos viejos.

> [!warning] En Next 16, Cache Components redefine ISR
> Con `cacheComponents: true` desaparecen `dynamic`, `dynamicParams`, `revalidate` y `fetchCache` como
> configuración de segmento. La caché se declara por función o componente con `"use cache"` más
> `cacheLife(...)`, que fija tres plazos: `stale` (cuánto puede usar el cliente lo cacheado),
> `revalidate` (cuándo el servidor refresca en segundo plano) y `expire` (cuándo la próxima visita
> espera contenido nuevo). La invalidación a pedido sigue siendo `revalidatePath` / `revalidateTag`, y
> `revalidateTag` acepta un perfil como segundo argumento. En el modelo nuevo el Partial Prerendering es
> el comportamiento por defecto: el armazón estático se sirve del CDN y lo dinámico se completa en el
> request.

```tsx
// con Cache Components: la vida útil se declara dentro de la función
import { cacheLife } from "next/cache";

export default async function BlogPage() {
  "use cache";
  cacheLife("hours"); // perfiles: seconds, minutes, hours, days, weeks, max
  const posts = await listarPosts();
  return <ul>{posts.map((post) => <li key={post.slug}>{post.title}</li>)}</ul>
}
```

> [!note] El curso no menciona ISR
> El capítulo enseña el eje estático/dinámico y deja afuera la tercera opción. En la práctica, el gráfico
> de ingresos es un candidato claro: es igual para todos y cambia lento, así que regenerarlo cada 60 s
> pagaría los tres segundos una vez por minuto en lugar de una vez por visita. La serie de tiempo se
> seguiría viendo levemente vieja, que es el precio que el curso no discute.

#### CSR: el HTML se arma en el navegador

**CSR** (*Client-Side Rendering*): el servidor entrega un armazón mínimo y el contenido lo produce el
navegador. En el App Router se escribe con un Client Component que busca sus datos después de montarse:
un `useEffect` a mano o, mejor, una librería como SWR o TanStack Query, que agrega caché, revalidación y
deduplicación de pedidos.

```tsx
// app/blog/blog-list.tsx — los datos llegan del navegador, después del montaje
"use client";
import useSWR from "swr";

type Post = { slug: string; title: string };

export function ListaDePosts() {
  const { data, error, isLoading } = useSWR<Post[]>("blog-posts", () =>
    fetch("/blog").then((res) => res.json())
  );
  if (isLoading) return <p>Cargando…</p>;
  if (error) return <p>No pudimos cargar la lista.</p>;
  return <ul>{data?.map((post) => <li key={post.slug}>{post.title}</li>)}</ul>
}
```

**Cuándo conviene**: datos privados por usuario que no hace falta indexar, pantallas detrás de una
sesión, interfaces muy interactivas donde el estado vive en el cliente, o un backend que ya expone JSON y
no querés repetir la consulta en el servidor. **Qué se paga**: el primer pintado muestra un esqueleto, el
contenido depende de JavaScript, y aparece un waterfall propio del cliente (descargar el JS, montar,
recién ahí pedir los datos) que el servidor ya no puede eliminar.

> [!note] CSR acá significa «los datos», no «el marcado»
> Un Client Component también se convierte a HTML en el servidor para el primer pintado, y React lo
> hidrata después (capítulo 7). Lo que llega del navegador es el **dato**, después del montaje. En una
> navegación posterior, en cambio, el componente se renderiza entero en el cliente, sin HTML del
> servidor.

**Cómo se relaciona con la práctica**: el dashboard del curso hace SSR, porque consulta en el servidor
antes de responder. Pasar el gráfico de ingresos a CSR sería mover `fetchRevenue()` a un `useEffect` o a
un hook: desaparecería la pantalla en blanco de tres segundos y en su lugar habría un esqueleto que se
rellena —el mismo esqueleto que introduce el capítulo 9, con otra causa.

#### Qué cambió entre Next 14, 15 y 16

El capítulo enseña el modelo mental (estático vs. dinámico) y eso no cambia. Lo que cambió es **cómo se
declara y cómo se cachea**, y ahí el curso está atrasado respecto de Next 16:

| Versión | Caché de `fetch` por defecto | Cómo se declara el modo |
| --- | --- | --- |
| 14 | cacheado (`force-cache`) | `export const dynamic` / `revalidate` |
| 15 | sin cachear (`no-store`) | idem, más APIs de request asíncronas |
| 16 | sin cachear | `cacheComponents: true` + directiva `"use cache"` |

> [!warning] El curso describe el modelo anterior de caché
> Según la documentación vigente (v16.5.1 al escribir esto), *Caching* cubre hoy **Cache Components**,
> habilitado con `cacheComponents: true` y `partialPrefetching: true`; los proyectos nuevos creados con
> `create-next-app` ya vienen así. Sin eso, la documentación te deriva a *Caching and Revalidating
> (Previous Model)*, donde siguen `export const dynamic` y `revalidate`. En el modelo nuevo se cachea por
> función o componente con `"use cache"` más `cacheLife(...)`, no por ruta, y lo que necesita datos
> frescos va en `<Suspense>` para que el armazón se entregue enseguida. Vaqcrow no tiene Cache
> Components activado, así que aquí describes el comportamiento por defecto.

### 8.3 Práctica: el dashboard

El código es el del repositorio del curso, [`vercel/next-learn`](https://github.com/vercel/next-learn)
(MIT); van sólo los fragmentos necesarios y el archivo donde viven. El objetivo no es arreglar nada
todavía: es **ver** el problema, antes de resolverlo en el capítulo siguiente.

1. Abre `app/lib/data.ts` y descomenta el `console.log` y el `setTimeout` dentro de `fetchRevenue()`.

```ts
// app/lib/data.ts — fragmento adaptado de next-learn (comentario abreviado)
export async function fetchRevenue() {
  try {
    // retraso artificial, sólo para la demo
    console.log("Fetching revenue data...");
    await new Promise((resolve) => setTimeout(resolve, 3000));

    const data = await sql<Revenue[]>`SELECT * FROM revenue`;

    console.log("Data fetch completed after 3 seconds.");
    return data;
  } catch (error) {
    console.error("Database Error:", error);
    throw new Error("Failed to fetch revenue data.");
  }
}
```

2. Con `pnpm dev` corriendo, abre `http://localhost:3000/dashboard` en otra pestaña. La página tarda
   unos segundos en aparecer **completa**, no sólo el gráfico de ingresos.
3. Mira la terminal del servidor: aparece `Fetching revenue data...` y, tres segundos después,
   `Data fetch completed after 3 seconds.`
4. Vuelve a cargar la página. Si la ruta fuese estática verías el mismo HTML instantáneo; lo que ves es
   que el servidor vuelve a hacer el trabajo en cada request, y que la espera se repite.
5. Deshaz el cambio: vuelve a comentar las dos líneas. El retraso es un recurso didáctico, no algo que
   quieras en el repositorio.

> [!tip] Mide antes de opinar
> El panel de red da el número que importa: `TTFB` (tiempo hasta el primer byte) y momento en que se
> pinta contenido. Con el retraso activo ambos empeoran aunque la base de datos no haya cambiado. Esa es
> la métrica que mueve el `<Suspense>`, y los *skeletons* de `app/ui/skeletons.tsx` llegan recién en el
> capítulo siguiente: aquí no los agregues, para que el contraste quede claro.

### 8.4 Preguntas de repaso

**1. ¿Por qué el renderizado estático suele ser una mala elección para un panel de control?**
- Respuesta: porque el HTML se produce antes del request, así que no refleja los datos que cambiaron
  después de ese momento.
- Por qué: un panel existe para mostrar el estado de hoy; si el artefacto es de ayer, la pantalla
  miente. El estático rinde cuando el contenido es el mismo para todos y no cambia seguido.

**2. ¿Qué tipo de información sólo se conoce en el momento del request?**
- Respuesta: las cookies y los parámetros de búsqueda de la URL, entre otras (también las cabeceras).
- Por qué: no existen antes de que alguien pida la página ni son iguales para dos visitantes. En
  cuanto una ruta las lee, el HTML deja de poder producirse en el build.

**3. Si una ruta es dinámica sin que nadie lo declare, ¿qué la volvió dinámica?**
- Respuesta: el uso de una API de request: `cookies()`, `headers()`, `searchParams` o un `params`
  dinámico sin `generateStaticParams`.
- Por qué: Next deduce el modo de la ruta a partir de lo que el código necesita. Leer una cookie es
  una dependencia del request, no una decisión de configuración.

**4. ¿Qué es un waterfall de datos y por qué importa más en dinámico que en estático?**
- Respuesta: es una cadena de lecturas donde cada una espera a la anterior; en dinámico sus tiempos se
  suman en cada request, en estático se pagaron una vez en el build.
- Por qué: el costo del waterfall se multiplica por la cantidad de visitas. Paralelizar o cachear la
  parte que no cambia elimina la suma; el streaming evita que esa suma bloquee toda la pantalla.

**5. Si una sola consulta de la página tarda tres segundos, ¿toda la página tiene que tardar tres
segundos?**
- Respuesta: sin `<Suspense>`, sí: el HTML no se termina hasta que resuelve la última lectura. Con
  `<Suspense>`, el armazón se entrega antes y sólo el hueco lento llega tarde.
- Por qué: separar «terminar el HTML» de «tener todos los datos» es justamente lo que el capítulo 9
  agrega al modelo; el retraso existe igual, pero deja de ser una pantalla en blanco.

**6. ¿Qué diferencia hay entre decir «renderizado dinámico» y decir «SSR»?**
- Respuesta: ninguna en la práctica: son dos nombres para lo mismo, el HTML se arma en el servidor en
  cada request.
- Por qué: «SSR» describe el lugar y el momento; el capítulo describe el comportamiento. En el App Router
  no se activa con una función —`getServerSideProps` no existe—: se deduce de lo que la ruta lee, y
  `connection()` es la forma explícita cuando nada en el código delata la dependencia del request.

**7. ¿Qué aporta `generateStaticParams` que el build no puede adivinar solo?**
- Respuesta: la lista de valores del segmento dinámico (`[slug]`) que hay que generar en el build.
- Por qué: el build no sabe qué URLs existen si no se las enumerás. Con la lista hay una página estática
  por valor; una URL que no está en la lista se genera en el request. Es el reemplazo de `getStaticPaths`
  del Pages Router.

**8. ¿Qué gana y qué pierde una página que pasa de SSG a ISR?**
- Respuesta: gana actualización sin desplegar y conserva la velocidad del estático; pierde exactitud,
  porque durante la ventana de revalidación se sigue sirviendo la versión anterior.
- Por qué: ISR regenera en segundo plano justamente para no hacer esperar a nadie. Elegir ISR es elegir
  cuánta desactualización tolera ese contenido, y quién lo invalida cuando el evento ocurre antes.

**9. ¿Cómo se nota en el navegador que una pantalla es CSR y no SSR?**
- Respuesta: el HTML inicial llega sin el contenido —un esqueleto—, el cliente pide los datos después de
  montar y recién entonces aparece la información.
- Por qué: en CSR el dato es del cliente y no existe cuando se produce el HTML, así que no hay contenido
  indexable ni pintado antes de que corra el JavaScript. Es la contrapartida de que la ruta no dependa del
  servidor.

### 8.5 Así lo hace Vaqcrow

Vaqcrow resuelve este capítulo al revés que el curso, y conviene decirlo con las rutas a la vista:

- **No hay ninguna ruta dinámica declarada.** En `apps/web/src` no aparece `export const dynamic`, ni
  `export const revalidate`, ni `force-dynamic`, ni `noStore`, ni `connection()`. `apps/web/next.config.ts`
  es un objeto vacío: tampoco tiene `cacheComponents` ni `partialPrefetching` activados, así que el
  proyecto corre con los valores por defecto de Next 16 (sin cachear `fetch`).
- **El armazón se mantiene estático a propósito.** `apps/web/src/app/layout.tsx` lo documenta: el tema
  claro se renderiza en el servidor «so the page stays statically prerendered», y un script síncrono en
  el `<head>` lo corrige antes del primer pintado. La decisión es la misma idea del capítulo: si el HTML
  no depende del visitante, no hay motivo para generarlo en cada request.
- **Los datos personales viven en islas de cliente.** `apps/web/src/app/page.tsx` compone la landing
  como componente de servidor con bandas estáticas, y le pasa elementos de cliente (`FeaturedCampaign`,
  `PymesEnCampana`, `HelpAssistant`) que leen `GET /marketplace/campaigns` con SWR y comparten una sola
  clave, para deduplicar el request.
- **Cada área trae lo suyo desde el cliente.** Los hooks de `apps/web/src/state/` (`use-marketplace.ts`,
  `use-portfolio.ts`, `use-my-application.ts`) piden los datos por usuario a la API, y el estado de
  sesión vive en `apps/web/src/state/session-store.ts`. La consecuencia directa es que **ninguna página
  se vuelve dinámica por leer una cookie en el servidor**: la sesión se resuelve después de hidratar.
- **Una ruta con `params` no es una ruta dinámica de datos.** `apps/web/src/app/blog/[slug]/page.tsx`
  es un componente de servidor que hace `await params` (la firma asíncrona de Next 15+) y delega el
  cuerpo del artículo a un contenedor de cliente. La URL se resuelve en el servidor; el contenido llega
  después, por la API.

- **CSR es la estrategia de datos de toda la web.** Ninguna página consulta datos en el servidor: los
  hooks de `apps/web/src/state/` usan SWR —`use-blog.ts` con las claves `["blog-posts"]` y
  `["blog-post", slug]`, `revalidateOnFocus: false` y `shouldRetryOnError: false`—, y `/blog` y
  `/blog/[slug]` montan contenedores de cliente (`blog-list.tsx` y `blog-article.tsx`, ambos con
  `"use client"`). Es CSR en el sentido de este capítulo: el marcado se sirve, el dato llega después.
- **SSR no aparece, ni siquiera sin declararlo.** En `apps/web/src` no hay `next/headers`, ni `cookies()`,
  ni `headers()` de servidor, ni `connection()`: ningún componente de servidor depende del request. La web
  no paga el costo de este capítulo, y a cambio no puede entregar HTML personalizado para un visitante
  con sesión.
- **SSG con `generateStaticParams` tampoco se usa.** `apps/web/src/app/blog/[slug]/page.tsx` hace
  `await params` y delega en el contenedor: no enumera slugs en el build porque en el build esa lista no
  existe —los artículos viven en la API—. El `slug` es un parámetro que se pasa al cliente, no una página
  pregenerada por artículo.
- **ISR no tiene qué invalidar.** No hay `export const revalidate`, ni `revalidatePath`, ni
  `revalidateTag`; la frescura la resuelve SWR revalidando contra la API, y cuando una mutación cambia
  algo el hook llama a `mutate()` en lugar de invalidar una etiqueta del servidor.

El intercambio es explícito: Vaqcrow evita el problema del capítulo (la pantalla bloqueada por la
consulta más lenta) porque el HTML no espera datos, y paga el precio opuesto: el primer pintado de un
área con datos muestra el esqueleto del cliente. Es una elección válida para una app que ya depende de
la API para todo; el curso necesita este capítulo porque su dashboard consulta dentro del servidor.

## Capítulo 9 — Streaming: armar la página por partes

> [!info] Fuente
> Basado en [Streaming](https://nextjs.org/learn/dashboard-app/streaming) de Next.js Learn. Texto propio en español.

### 9.1 Qué vas a aprender

- Por qué una consulta lenta no tiene que dejar en blanco toda la pantalla.
- Cómo transmitir una página entera con `loading.tsx`, y qué construye Next.js por debajo.
- Cómo transmitir un componente puntual con `<Suspense>` y un esqueleto como respaldo.
- Qué son los route groups (carpetas con paréntesis) y cómo aíslan el `loading.tsx` de una sola ruta.
- Cómo decidir dónde cortar: página completa, componente por componente o por secciones.

### 9.2 Conceptos

#### Qué resuelve el streaming en una pantalla que espera datos

Un servidor tradicional arma la respuesta completa y recién ahí la manda: si una de las consultas de la ruta tarda, el usuario mira un blanco hasta que termina la más lenta. El streaming cambia el orden de entrega: la ruta se parte en pedazos y cada pedazo viaja al navegador apenas está listo. El resultado práctico es que el armazón de la página aparece enseguida mientras el contenido pesado sigue llegando.

El modelo mental que conviene retener: **cada componente es un pedazo**. React y Next.js no transmiten HTML arbitrario, transmiten árboles de componentes; un pedazo es un subárbol que ya se pudo renderizar. Y como el armazón ya está en pantalla, el usuario puede leer, hacer clic o irse antes de que termine la carga (la navegación queda interrumpible, no bloqueada).

Next.js ofrece dos puntos de entrada:

| Nivel | Archivo o API | Para qué |
| --- | --- | --- |
| Página | `loading.tsx` | Poner un respaldo mientras se resuelve toda la ruta; Next.js crea el `<Suspense>` por vos |
| Componente | `<Suspense fallback={...}>` | Control fino: un respaldo distinto para una parte concreta |

#### Dos flujos en la primera carga: el HTML y el payload RSC

Un pedido de página en el App Router no devuelve un HTML y después, aparte, un JSON: devuelve **dos flujos que viajan juntos** y que se completan en el mismo orden en que el servidor puede resolver cada parte.

- **El flujo de HTML.** El renderizador de servidor de React produce HTML en trozos alineados con los límites de `<Suspense>`. Primero sale lo estático —layouts, navegación y los `fallback` de cada límite—; cuando el contenido de un límite está listo, sale su HTML terminado acompañado de dos etiquetas `<script>` en línea: una reemplaza el nodo del respaldo por el contenido nuevo, la otra transporta el *payload* del componente.
- **El payload RSC.** Es la representación serializada del árbol de componentes de servidor —qué componente es, qué props recibe, qué datos ya resolvió— y es lo que React usa para hidratar y para actualizar la pantalla sin volver a pedir HTML. En la primera carga viaja embebido en ese mismo HTML; en una navegación de cliente se pide solo él, con el encabezado `rsc: 1`, y no se transfiere HTML.

Esa mecánica explica la sensación que el capítulo persigue: el reemplazo del respaldo lo ejecuta el navegador apenas llega el trozo, sin esperar a que baje el bundle de JavaScript ni a que termine la hidratación. Por eso un bloque puede verse completo mientras la página todavía no es del todo interactiva.

> [!note] Qué viaja en cada flujo
> El payload no es "los datos de la página": es la descripción del árbol con los datos que el servidor ya resolvió. El código de un Client Component no viaja ahí, viaja en el bundle; y un dato que solo se pide en el cliente —los que en Vaqcrow resuelve SWR— no aparece en ninguno de los dos.

> [!warning] Los dos flujos se guardan juntos
> Una revalidación regenera el HTML y el payload RSC a la vez; si se desincronizan, una navegación de cliente puede mostrar datos distintos de los del primer HTML. La [guía de streaming](https://nextjs.org/docs/app/guides/streaming) describe los dos flujos, y el [glosario de Next.js](https://nextjs.org/docs/app/glossary) define *static shell* y *Suspense boundary* con las mismas palabras.

#### Stream de página completa con el archivo loading.tsx

En una ruta del App Router, un `loading.tsx` al lado del `page.tsx` es el respaldo que se muestra mientras la página resuelve. Como se compila junto con el armazón estático, se envía primero; el contenido dinámico se transmite después.

Con esto pasan tres cosas a la vez: el contenido estático de la ruta (por ejemplo la barra de navegación) se ve al instante, el usuario puede interactuar con esa parte mientras el resto llega, y no queda atrapado esperando para navegar a otro lado.

#### Por qué un esqueleto se siente más rápido que un texto

Un esqueleto de carga es una versión simplificada de la interfaz: bloques grises con la forma de lo que va a venir. Gana por anticipación —le dice al usuario *qué* está por aparecer y *dónde*— y porque no empuja el layout: la página no salta cuando el contenido real reemplaza al texto "Cargando…".

La mecánica importa: lo que se escriba en `loading.tsx` entra en el archivo estático y sale primero; el contenido dinámico llega después por stream. Por eso conviene que el esqueleto tenga la misma grilla y las mismas alturas que el contenido definitivo.

#### Route groups: una carpeta que no aparece en la URL

Una carpeta entre paréntesis, como `(overview)`, se llama **route group**: agrupa archivos sin agregar un segmento a la URL. `app/dashboard/(overview)/page.tsx` se sigue sirviendo en `/dashboard`.

Ese detalle resuelve un problema concreto del streaming. Un `loading.tsx` aplica a su segmento **y a todo lo que cuelga de él**, así que un `loading.tsx` en `app/dashboard/` también responde por `/dashboard/invoices` y `/dashboard/customers` — un esqueleto del resumen general apareciendo en una tabla de facturas. Con el route group, el `loading.tsx` acompaña solo al `page.tsx` del resumen.

Los route groups también sirven para separar secciones con layouts distintos —`(marketing)` con un layout público y `(shop)` con otro— o para repartir un proyecto grande por equipos. Es una herramienta de organización de archivos, no de URLs: si el nombre entre paréntesis aparece en una dirección, se escribió mal la carpeta.

#### Stream de un componente con Suspense

`<Suspense>` de React difiere el render de una parte del árbol hasta que se cumple una condición —en la práctica, hasta que los datos terminan de llegar— y muestra un `fallback` mientras tanto. Para usarlo hay que invertir el flujo de los datos: si el `page.tsx` hace `await fetchRevenue()` antes de devolver JSX, nada se puede transmitir, porque la página entera espera.

El movimiento es siempre el mismo:

1. Quitar el `await` del `page.tsx` y la prop que lo transportaba.
2. Volver `async` el componente que consume ese dato y hacer la consulta adentro.
3. Envolver ese componente en `<Suspense fallback={<SuEsqueleto />}>`.

Lo que sigue cayendo fuera del límite se renderiza ya; lo de adentro se transmite cuando está listo. Es la regla general del capítulo: **llevar la consulta al componente que la necesita** y poner el límite ahí.

Dos advertencias de React que se notan rápido: `Suspense` no reemplaza a un manejador de errores (un fallo dentro del límite no lo captura), y cada límite necesita su propio respaldo con la forma correcta, o el salto visual se nota más de lo que se gana.

#### Agrupar componentes para evitar el efecto saltón

Un límite por componente tiene un costo visual: cuatro tarjetas con `Suspense` independientes aparecen de a una y la grilla "salta" mientras se acomoda. Cuando varias piezas comparten dato y destino, conviene **agruparlas en un componente envoltorio** y darle un solo límite: se muestran todas juntas, con un único respaldo del tamaño del grupo.

Esto abre tres estrategias combinables:

- **Página entera** (`loading.tsx`): simple, pero el usuario espera la consulta más lenta de la ruta.
- **Cada componente**: máxima granularidad, a costa de saltos visuales.
- **Por secciones** (componente envoltorio + `<Suspense>`): el compromiso habitual, un bloque a la vez.

#### Dónde va el límite: no hay una única respuesta

La decisión depende de tres preguntas: qué experiencia se busca (¿se tolera el salto?), qué contenido se prioriza (¿qué tiene que leerse primero?) y qué componentes dependen de datos lentos (si nada, el límite es decorativo).

> [!tip] Criterio práctico
> Bajá la consulta al componente que la usa y poné el límite ahí. Si un bloque tiene que aparecer completo, envolvé el bloque en lugar de cada pieza. Y no dudes en experimentar: mover un límite de lugar es un cambio de tres líneas, no una refactorización.

> [!warning] El curso y Next 16
> Con Next ^16 y React ^19 el mecanismo sigue siendo el mismo —`loading.tsx` y `<Suspense>` son API vigente en la [documentación actual](https://nextjs.org/docs/app/guides/streaming)—, pero hay dos agregados que el curso no menciona. Primero, el **prerenderizado parcial** se habilita con `cacheComponents: true` en `next.config.ts`: el armazón estático se sirve al instante y cada hueco dinámico necesita su límite de `Suspense` para no forzar el render completo de la ruta. Segundo, en un componente de cliente se puede leer un promise con `use()` de React 19 dentro de un `<Suspense>`; en un componente de servidor el `await` sigue siendo lo idiomático.

#### El armazón estático y sus huecos: dónde corta el límite

Todo lo que se puede renderizar antes de que se resuelva cualquier trabajo asíncrono forma el **armazón estático** (*static shell*): los layouts, la navegación y el `fallback` de cada límite de `<Suspense>`. Ese armazón es lo que sale primero, y cada límite es un **punto de transmisión independiente**: dos límites hermanos resuelven por separado y ninguno bloquea al otro.

De ahí sale un criterio para ubicar el límite que completa el "bajá la consulta al componente" del apartado anterior:

1. **El armazón tiene que ser útil sin datos.** Si lo primero que llega es una página en blanco con un spinner, no hay streaming: hay un loading. Título, encabezado, navegación y la forma del bloque tienen que estar.
2. **El límite va debajo del dueño del dato lento, no arriba de la página.** Envolver la página entera equivale a un `loading.tsx` sin la convención del archivo; el límite se gana su lugar cuando deja afuera algo que ya se podía pintar.
3. **El respaldo ocupa el lugar del contenido.** Si el `fallback` mide 40 px y el contenido 320, la página salta justo cuando el usuario empezó a leer. La forma y la altura del esqueleto son parte del límite, no decoración.
4. **Un límite por bloque coherente, no por componente suelto.** Es la misma regla de las cuatro tarjetas: se agrupa lo que tiene que entrar junto y se le da un solo respaldo del tamaño del grupo.
5. **Sin trabajo asíncrono no hay límite.** `<Suspense>` no vuelve dinámico a un componente: si adentro todo es sincrónico, se resuelve durante el prerenderizado y el límite no hace nada.

> [!tip] Cómo verlo sin adivinar
> Pedí la página con `curl -sN <url>` y mirá cómo llegan los bytes: si el armazón y los respaldos aparecen antes que el contenido, el límite está donde querés. En el navegador, la pestaña de red muestra el mismo documento llegando en varios momentos.

> [!warning] Con Cache Components el hueco deja de ser opcional
> Cuando `cacheComponents` está activo, leer un dato del request —`cookies()`, `headers()`, `searchParams`— fuera de un límite bloquea el prerenderizado del armazón, y el overlay de desarrollo lo marca como *blocking-route* con la corrección al lado: envolver ese componente en `<Suspense>` o mudar la lectura adentro de uno que ya lo esté. Sin el flag el síntoma es distinto y también silencioso: la ruta entera se vuelve dinámica y el armazón deja de ser estático.

En la práctica de este capítulo el reparto se ve en una sola maniobra: el armazón del dashboard —barra lateral incluida— viaja con el primer HTML, y el gráfico, las tarjetas y las facturas llegan como tres huecos, cada uno con su propio esqueleto.

#### Hybrid Rendering: una estrategia por ruta y por componente

**Hybrid Rendering** es la combinación de distintas estrategias de renderizado en la misma aplicación. En el App Router ocurre en dos escalas, y conviene separarlas porque se gobiernan con herramientas distintas:

- **Por ruta.** Una landing prerenderizada en el build, un listado que se regenera cada tanto y un panel que se arma en cada request conviven en el mismo proyecto sin conflicto. Cada `page.tsx` decide lo suyo con las APIs del capítulo 8: `generateStaticParams`, `revalidate`, o datos del request que la vuelven dinámica.
- **Por componente, dentro de una misma respuesta.** Es lo que agrega el App Router: el armazón estático más los huecos que se transmiten. Un `layout.tsx` prerenderizado, un bloque con datos del request dentro de un `<Suspense>` y una función cacheada con `'use cache'` pueden convivir en la misma página, y el usuario recibe todo en una sola respuesta.

La documentación de Next lo plantea como [un espectro](https://nextjs.org/docs/app/guides/rendering-philosophy): el límite entre estático y dinámico está en el componente y no en la ruta, y eso es lo que habilitan el prerenderizado parcial, Cache Components y la revalidación por etiqueta. El precio también está escrito ahí, y es honesto: la complejidad se muda del código a la plataforma que aloja la app —soporte de streaming, coordinación de caché entre instancias y, si se quiere el armazón servido desde el CDN, integración con el edge—.

```tsx
// app/reports/page.tsx — armazón estático con dos huecos distintos
import { Suspense } from 'react';
import { cookies } from 'next/headers';

async function SalesSummary() {
  'use cache';
  const sales = await listSales(); // prerenderizada y reutilizada hasta invalidarla
  return <ul>{sales.map((sale) => <li key={sale.month}>{sale.total}</li>)}</ul>;
}

async function UserGreeting() {
  const store = await cookies(); // dato del request: tiene que ser un hueco
  return <p>Hola, {store.get('name')?.value ?? 'de nuevo'}</p>;
}

export default function ReportsPage() {
  return (
    <>
      <h1>Informes</h1>
      <Suspense fallback={<SummarySkeleton />}>
        <SalesSummary />
      </Suspense>
      <Suspense fallback={<GreetingSkeleton />}>
        <UserGreeting />
      </Suspense>
    </>
  );
}
```

> [!warning] La mezcla tiene costo de lectura
> Dos rutas del mismo proyecto pueden comportarse de maneras opuestas: una sale del CDN en milisegundos y la otra espera al request. Eso obliga a que el equipo sepa cuál es cuál antes de tocar una consulta, y a probar cada ruta en su modo. La regla que evita sorpresas es declarar la intención —qué se cachea, qué es del request— con las APIs del modelo elegido, no con lo que ocurre por omisión.

En la práctica del curso la mezcla ya está terminando el capítulo 9: el armazón del dashboard con su barra lateral sale con el primer HTML y el gráfico, las tarjetas y las facturas llegan como huecos. El capítulo 10 agrega el paso siguiente: `searchParams` vuelve el listado un hueco por request dentro del mismo armazón, y ahí las dos escalas de la mezcla conviven en una sola página.

#### Prerenderizado parcial: Cache Components en Next 16

La forma más acabada de la mezcla dentro de una ruta se llama **prerenderizado parcial** (*Partial Prerendering*, PPR): el armazón se genera en el build y se sirve al instante desde el CDN, mientras cada hueco se resuelve y se transmite durante el request. Lo que cambió en Next 16 es cómo se habilita.

Hasta Next 15 era un flag experimental —`experimental.ppr`, más una directiva por segmento—. En Next 16 ambos desaparecieron: PPR **es el comportamiento del App Router cuando se habilita Cache Components**, y eso se hace con dos opciones de `next.config.ts`:

```ts
import type { NextConfig } from 'next';

const nextConfig: NextConfig = {
  cacheComponents: true,
  partialPrefetching: true,
};

export default nextConfig;
```

Con eso, el modelo se invierte respecto de los valores por defecto: los datos son dinámicos y lo que se guarda se marca explícitamente. Las piezas nuevas son la directiva `'use cache'` para cachear una página, un componente o una función; `cacheLife` para declarar la vida útil de esa entrada; y `cacheTag` para después invalidarla por etiqueta. Cada hueco dinámico necesita su límite de `<Suspense>`, y las configuraciones de segmento con las que se gobernaba la caché anterior —`dynamic`, `revalidate`, `fetchCache`, `dynamicParams`— dejan de tener sentido, como ya contó el capítulo 8. La [guía de ISR con Cache Components](https://nextjs.org/docs/app/guides/incremental-static-regeneration-cache-components) cubre la otra mitad del modelo.

> [!note] Lo que llega junto con el flag
> `cacheComponents` exige el runtime de Node.js —no admite `runtime = 'edge'`— y cambia también la navegación: Next usa el componente `Activity` de React para conservar el estado de la ruta anterior en lugar de desmontarla, con lo que un formulario a medio llenar sigue ahí al volver. Referencia: [`cacheComponents`](https://nextjs.org/docs/app/api-reference/config/next-config-js/cacheComponents).

> [!warning] El curso corre sin el flag
> Las páginas del dashboard se vuelven dinámicas por sus propias consultas, así que el ejercicio no necesita nada de esto y no vas a ver la configuración en el código del curso. Sirve para saber qué vocabulario buscar cuando el armazón tenga que salir del CDN sin renunciar a los huecos: ahí `'use cache'` y el límite de `Suspense` son las dos herramientas que se usan.

#### Tabla comparativa: las ocho estrategias en una vista

Las columnas responden las preguntas que separan a las estrategias —dónde corre el trabajo, en qué momento se produce el HTML y para qué se usa—, más la API con la que se gobierna cada una en Next 16 y el apartado del artículo donde se explicó.

| Estrategia | Dónde corre | Cuándo se produce el HTML | Uso típico | API en Next 16 | Dónde se explica |
| --- | --- | --- | --- | --- | --- |
| SSR | Servidor | En cada request, antes de empezar a responder | Contenido que depende del visitante: sesión, cookie, `searchParams` | Datos del request en un componente de servidor, `cookies()`, `headers()`, `connection()` | [8.2](#82-conceptos) |
| CSR | Navegador | Después del primer HTML: el dato se pinta cuando llega el JS | Islas con datos por usuario, filtros, listados que se refrescan | `"use client"` más un cliente de datos como SWR | [8.2](#82-conceptos) |
| RSC | Servidor y build | En cada respuesta, como parte del HTML y del payload RSC | Acceso a datos y secretos, renderizado que no debe bajar al cliente | Componente `async` de servidor, sin directiva | [7.2](#72-conceptos) |
| Client Components | Navegador, con un pre-render de servidor para el primer HTML | El marcado inicial sí; la interactividad, al hidratar | Estado, eventos, hooks, APIs del navegador | Directiva `"use client"` | [7.2](#72-conceptos) |
| Hydration | Navegador | Al bajar el bundle: React engancha el árbol al HTML ya visible | Toda página con Client Components; es lo que da interactividad | Lo hace Next por debajo de `hydrateRoot` | [7.2](#72-conceptos) |
| Streaming | Servidor hacia la red, en trozos | Progresivamente, alineado con cada límite de `Suspense` | Pantallas con consultas lentas: armazón primero, bloques después | `loading.tsx`, `<Suspense>` | [9.2](#92-conceptos) |
| SSG e ISR | Build y CDN; ISR además regenera en el servidor | En el build; ISR lo regenera después, por tiempo o a pedido | Contenido compartido y estable: landings, guías, catálogos | `generateStaticParams`, `revalidate`, `'use cache'` con `cacheLife`, `revalidateTag` | [8.2](#82-conceptos) |
| Hybrid Rendering | Build y request, en una sola respuesta | El armazón ya está; los huecos llegan cuando resuelven | Mezclar rutas y componentes estáticos con partes por usuario | `cacheComponents` con `partialPrefetching` (PPR) y `'use cache'` | [9.2](#92-conceptos) |

Hay dos lecturas que conviene retener. La primera: las estrategias no compiten entre sí. Una página del App Router es a la vez RSC y Hydration, es Streaming si tiene límites, y es SSG o SSR según de dónde salgan sus datos; la tabla desagrega lo que en la práctica ocurre junto. La segunda: *híbrido* no es una novena estrategia sino el nombre de esa convivencia, y por eso en la práctica del curso el dashboard termina el capítulo como un caso de Hybrid Rendering sin haber escrito una sola opción de configuración.

### 9.3 Práctica: el dashboard

Proyecto `dashboard-app`, capítulo 9 del curso. Los fragmentos vienen de [vercel/next-learn](https://github.com/vercel/next-learn) (MIT); se muestran solo los tramos que cambian.

**1. Un respaldo mínimo para la ruta del dashboard.** Crear `app/dashboard/loading.tsx`:

```tsx
export default function Loading() {
  return <div>Loading...</div>;
}
```

Abrir `/dashboard`: la barra lateral ya se puede usar aunque el contenido del resumen todavía no llegó.

**2. Reemplazar el texto por un esqueleto.** El curso ya trae el componente en `app/ui/skeletons.tsx`:

```tsx
import DashboardSkeleton from '@/app/ui/skeletons';

export default function Loading() {
  return <DashboardSkeleton />;
}
```

**3. Aislarlo con un route group.** Crear `app/dashboard/(overview)/` y mover ahí `page.tsx` y `loading.tsx`. La URL sigue siendo `/dashboard`, y `/dashboard/invoices` deja de heredar el esqueleto del resumen.

**4. Sacar la consulta lenta de la página.** En `app/dashboard/(overview)/page.tsx`, borrar `fetchRevenue()` y la variable que lo esperaba: el `page.tsx` ya no espera a la consulta más costosa.

**5. Transmitir el gráfico.** Envolver el componente en `Suspense`, importando el esqueleto desde `@/app/ui/skeletons`:

```tsx
import { Suspense } from 'react';
import { RevenueChartSkeleton } from '@/app/ui/skeletons';

// ...dentro del JSX de la página
<Suspense fallback={<RevenueChartSkeleton />}>
  <RevenueChart />
</Suspense>
```

Y en `app/ui/dashboard/revenue-chart.tsx`, el componente se vuelve `async`, pierde la prop y consulta sus propios datos:

```tsx
export default async function RevenueChart() {
  const revenue = await fetchRevenue();
  // ...
}
```

**6. La misma maniobra con las facturas recientes.** Mover `fetchLatestInvoices()` de la página a `<LatestInvoices>`, volverlo `async` y envolverlo con `fallback={<LatestInvoicesSkeleton />}`. Esta es la parte que el curso deja como ejercicio; la solución vive en la rama `chapter-9` de `next-learn`.

**7. Agrupar las tarjetas.** Borrar los `<Card>` de la página, importar `CardWrapper` desde `@/app/ui/dashboard/cards` y envolverlo con `fallback={<CardsSkeleton />}`. Dentro de `cards.tsx`, `CardWrapper` pasa a ser `async` y llama a `fetchCardData()`. Resultado: el armazón primero, después las tarjetas juntas, después el gráfico y las facturas — cada bloque con una sola entrada, sin parpadeo pieza por pieza.

### 9.4 Preguntas de repaso

**1. ¿Cuál es una ventaja concreta de transmitir la respuesta en pedazos?**
- Respuesta: los pedazos se pueden renderizar en paralelo, y eso baja el tiempo total de carga de la página.
- Por qué: si la entrega espera a que todo esté listo, el tiempo total lo fija la consulta más lenta; transmitiendo, cada parte se pinta cuando llega y el usuario empieza a interactuar antes. No hay cifrado ni paralelismo nuevo en el origen: cambia el momento de entrega, no la seguridad ni el orden de las consultas.

**2. En general, ¿qué se considera buena práctica al combinar datos y Suspense?**
- Respuesta: bajar la consulta al componente que necesita el dato y poner el límite ahí.
- Por qué: un `await` en el `page.tsx` bloquea toda la ruta antes de devolver JSX, y con eso ningún límite interno puede transmitir nada. Con la consulta adentro del componente, el límite puede diferir solo esa parte y el resto sale de inmediato.

**3. ¿Qué crea Next.js cuando encuentra un `loading.tsx` en un segmento?**
- Respuesta: un límite de `<Suspense>` alrededor de la página de ese segmento, con el contenido de `loading.tsx` como respaldo.
- Por qué: no es un mecanismo aparte; es azúcar sobre Suspense. Por eso las reglas de alcance son las de Suspense: el límite cubre el segmento y sus hijos, y de ahí la necesidad del route group cuando se quiere acotarlo.

**4. Un `loading.tsx` en `app/dashboard/` aparece también en `/dashboard/invoices`. ¿Cómo se limita al resumen?**
- Respuesta: mover `page.tsx` y `loading.tsx` a `app/dashboard/(overview)/`.
- Por qué: los paréntesis crean un route group, que agrupa archivos sin agregar un segmento a la URL. El `loading.tsx` queda hermano del `page.tsx` del resumen y deja de cubrir a sus vecinos del dashboard.

**5. ¿Por qué envolver cuatro tarjetas en un solo componente antes de suspenderlas?**
- Respuesta: para que aparezcan juntas y no de a una.
- Por qué: un límite por tarjeta produce cuatro entradas escalonadas y un layout que se reacomoda varias veces. Un envoltorio con un único `Suspense` y un respaldo del tamaño del grupo da una entrada sola. Es una decisión de experiencia, no de rendimiento: la suma de esperas no cambia.

**6. ¿Qué dos flujos viajan en la primera carga de una página del App Router y qué lleva cada uno?**
- Respuesta: el HTML, que se pinta por trozos alineados con los límites de `Suspense`, y el payload RSC, que es la descripción serializada del árbol de componentes de servidor.
- Por qué: el trozo de HTML reemplaza el respaldo apenas llega, sin esperar la hidratación, y el payload va embebido en el mismo documento para que React pueda hidratar después. En una navegación de cliente solo viaja el payload, con el encabezado `rsc: 1`.

**7. ¿Qué es el armazón estático y qué delimita un límite de `<Suspense>`?**
- Respuesta: es todo lo que se puede renderizar antes de que se resuelva cualquier trabajo asíncrono —layouts, navegación y respaldos—, y cada límite marca dónde termina ese armazón y empieza un hueco que se transmite aparte.
- Por qué: los límites hermanos resuelven de forma independiente y ninguno bloquea al otro, así que ubicarlos define la experiencia: si el armazón no se sostiene solo o el respaldo no tiene la forma del contenido, el streaming se nota como salto y no como velocidad.

**8. ¿Qué significa Hybrid Rendering en el App Router?**
- Respuesta: convivir con varias estrategias a la vez, tanto por ruta —una prerenderizada, otra regenerada, otra armada por request— como por componente dentro de una misma respuesta.
- Por qué: el límite entre estático y dinámico está en el componente, no en la ruta, así que un armazón prerenderizado puede envolver un bloque con datos del request. El costo no desaparece: se muda a la plataforma, que tiene que sostener streaming y coordinación de caché.

**9. ¿Con qué se habilita el prerenderizado parcial en Next 16 y qué reemplaza?**
- Respuesta: con `cacheComponents: true` y `partialPrefetching: true` en `next.config.ts`, que reemplazan a `experimental.ppr` y a la directiva por segmento.
- Por qué: en Next 16 PPR dejó de ser un flag propio y pasó a ser el comportamiento del App Router cuando Cache Components está activo. Con el modelo invertido, los datos son dinámicos y lo que se guarda se marca con `'use cache'`, `cacheLife` y `cacheTag`.

**10. SSR y Streaming producen HTML en el servidor. ¿Qué los distingue?**
- Respuesta: el momento de la entrega. SSR arma la respuesta completa antes de mandar el primer byte; Streaming manda el armazón primero y cada hueco cuando está listo.
- Por qué: las dos estrategias pueden coexistir en la misma página —un hueco puede estar resolviendo un dato del request en el servidor— y por eso figuran por separado en la tabla: una habla de dónde se renderiza y la otra, de cuándo se entrega lo ya renderizado.

### 9.5 Así lo hace Vaqcrow

Vaqcrow usa **una de las dos mitades** del capítulo y no la otra, y conviene decirlo con precisión.

**Route groups: sí, y con el mismo propósito organizativo.** `apps/web/src/app/(app)/layout.tsx` agrupa `/portfolio`, `/reports` y `/company` con un `AppShell` más el `RouteGate` de cliente; `(auth)` hace lo propio con `/login`, `/signup` y `/account-confirmed`, y `apps/web/src/app/admin/(console)/layout.tsx` encierra `/admin/pymes` en `AdminConsoleGate` + `AdminShell`. Ninguno de los tres existe para acotar un `loading.tsx`: existen para compartir layout y guardia sin ensuciar la URL. La consecuencia práctica es la misma que en el curso —`(app)` y `(console)` no aparecen en ninguna dirección—, pero el motivo es el layout, no el esqueleto.

**Streaming con `loading.tsx` y `<Suspense>`: no, la app no lo usa.** Una búsqueda en `apps/web/src/app` no encuentra ningún `loading.tsx`, `error.tsx` ni `not-found.tsx`, y `apps/web/src` no tiene ni una referencia a `Suspense`. `apps/web/next.config.ts` tampoco habilita `cacheComponents`, así que no hay prerenderizado parcial. El motivo es el patrón elegido: las páginas son componentes de servidor que devuelven el armazón estático y delegan los datos a islas de cliente, como `apps/web/src/app/campaigns/[id]/page.tsx`, que solo resuelve `params` y renderiza `<CampaignDetailContainer campaignId={id} />`. Los datos llegan después de la hidratación con SWR, no por stream del servidor.

**El estado de espera es explícito en el cliente, con un esqueleto accesible.** `apps/web/src/presentation/components/skeleton.tsx` envuelve el `Skeleton` de HeroUI y cuida tres cosas por contrato: un único `role="status"` con el anuncio para lectores de pantalla, las formas decorativas fuera del árbol de accesibilidad y la animación apagada bajo `prefers-reduced-motion: reduce`. El consumo típico está en `apps/web/src/presentation/components/portfolio/portfolio.tsx:116`:

```tsx
{state.isLoading ? (
  <Skeleton shapes={["card", "line", "line"]} label="Cargando tu portafolio" />
) : ( /* contenido real */ )}
```

Es la misma idea de "esqueleto con la forma de lo que viene", con una diferencia de momento: ese respaldo no viaja en el primer HTML, aparece recién cuando la isla de cliente monta. Si una página de servidor pasara a esperar datos propios, el paso natural sería un `loading.tsx` en su segmento —y, si el esqueleto no debe cubrir a los hijos, un route group como el `(overview)` del curso.

Cuatro precisiones más, con archivo y número, para cerrar el capítulo:

- **El payload RSC de Vaqcrow lleva estructura, no datos.** Ninguna página de `apps/web/src/app`
  consulta datos: `campaigns/[id]/page.tsx` resuelve `await params` y compone contenedores de cliente, y
  el resto hace lo mismo con su propia isla. El payload del primer documento describe el armazón; el
  dato del campaign llega después a través de SWR. La consecuencia es que no hay nada que transmitir en
  trozos: el HTML es pequeño y la espera ocurre en el cliente.
- **El hueco existe, pero lo llena el cliente.** El respaldo de un `<Suspense>` tiene un primo en
  `apps/web/src/presentation/components/skeleton.tsx`, que se pinta mientras el hook de SWR está en
  `isLoading`. La diferencia de momento es la del apartado de los dos flujos: ese esqueleto no viaja en
  el primer HTML ni lo reemplaza un `<script>` del stream, aparece cuando la isla monta.
- **Hybrid Rendering, pero de otra clase.** `apps/web/src/app` no tiene ningún archivo con
  `"use client"`: todas las rutas son componentes de servidor y la interactividad entra desde
  `apps/web/src/presentation/`, donde 78 archivos declaran la directiva. Eso es una mezcla por ruta
  —armazón de servidor más islas de cliente— y no la mezcla por componente que describe este capítulo,
  donde un mismo documento trae armazón prerenderizado y huecos del servidor.
- **PPR y Cache Components no están activados, y el motivo es coherente.** `apps/web/next.config.ts` es
  un objeto vacío, sin `cacheComponents` ni `partialPrefetching`, y en `apps/web/src` no hay una sola
  referencia a `'use cache'`, `cacheLife`, `cacheTag`, `revalidateTag` ni `revalidatePath`. Sin caché de
  servidor no hay nada que mezclar a nivel de función: la frescura la resuelve SWR contra la API. El
  costo es el que anuncia el capítulo: ninguna área de datos puede servirse desde el CDN.

## Capítulo 10 — Búsqueda y paginación

> [!info] Fuente
> Basado en [Adding Search and Pagination](https://nextjs.org/learn/dashboard-app/adding-search-and-pagination) de Next.js Learn. Texto propio en español.

### 10.1 Qué vas a aprender

Hasta acá el dashboard carga rápido (streaming), pero la pantalla de facturas muestra siempre lo mismo: las primeras filas. Este capítulo resuelve dos necesidades que aparecen juntas en cualquier listado real: **filtrar por texto** y **moverse entre páginas** sin perder el filtro.

La idea central no es un hook nuevo ni una librería de tablas, sino una decisión de arquitectura: **el estado del listado vive en la URL**, no en `useState`. El usuario escribe, la URL cambia, el servidor vuelve a consultar y el árbol se re-renderiza en el servidor con los datos nuevos. El componente cliente que dibuja el campo de búsqueda nunca toca la base de datos.

Al terminar vas a poder:

- leer y escribir query params con `useSearchParams`, `usePathname` y `useRouter` (`next/navigation`);
- distinguir cuándo usar el hook (cliente) y cuándo el prop `searchParams` de una página (servidor);
- limitar la frecuencia de una función con *debouncing* y explicar por qué importa;
- construir enlaces de paginación que conserven el filtro activo;
- reconocer el detalle de Next 15/16 que cambia el código respecto de tutoriales viejos: `searchParams` es una **Promise**.

### 10.2 Conceptos

#### Por qué el estado del listado va en la URL

La alternativa tradicional es guardar el término de búsqueda en un `useState` del componente y filtrar en el cliente. Funciona, y para una lista de veinte elementos es incluso más simple. El problema aparece cuando el listado es la razón de ser de la pantalla:

- **Compartir y marcar.** Una URL como `/dashboard/invoices?query=lee&page=2` se puede pegar en un chat, guardar en favoritos o abrir en otra pestaña, y muestra exactamente el mismo recorte de datos. Con el filtro en memoria, ese enlace no existe.
- **Render en el servidor.** Si el parámetro viaja en la URL, el servidor lo lee antes de renderizar y devuelve el HTML ya filtrado. El usuario no ve la lista completa para que después un efecto la recorte.
- **Observabilidad.** Los filtros y la página quedan registrados en los logs y en la analítica sin instrumentar nada extra: son parte del pedido HTTP.

El costo es que cada cambio de filtro implica un viaje al servidor. De ahí la segunda mitad del capítulo: *debouncing* para no disparar una consulta por tecla.

#### Los tres hooks de `next/navigation`

Son hooks de cliente (el archivo lleva `"use client"`). Conviene tener claro qué aporta cada uno antes de mezclarlos:

| Hook | Devuelve | Para qué se usa acá |
| --- | --- | --- |
| `useSearchParams()` | un `ReadonlyURLSearchParams` con los params actuales | leer `?query=` y `?page=`, y partir de ellos para construir la URL nueva |
| `usePathname()` | el pathname actual, sin query string (`/dashboard/invoices`) | reconstruir la URL sin hardcodear la ruta |
| `useRouter()` | el router del App Router | `replace()` para actualizar la URL sin agregar una entrada al historial |

`replace` en lugar de `push` es deliberado: escribir letra por letra en un buscador no debería dejar una entrada de historial por pulsación. Si el usuario aprieta «atrás», quiere volver a la pantalla anterior, no deshacer «Delb» carácter por carácter.

Además, `useSearchParams` devuelve un objeto de solo lectura: no se muta. El patrón es crear un `URLSearchParams` nuevo a partir de él, modificarlo y serializarlo con `.toString()`.

#### El prop `searchParams` es una Promise (Next 15 y 16)

Una página del App Router recibe `params` y `searchParams` como props. Desde Next 15 —y por lo tanto en el Next 16 que usa este blog— **ambos son asíncronos**: hay que esperarlos antes de leerlos. El curso ya está actualizado a esa forma:

```tsx
// app/dashboard/invoices/page.tsx (fragmento)
export default async function Page(props: {
  searchParams?: Promise<{ query?: string; page?: string }>;
}) {
  const searchParams = await props.searchParams;
  const query = searchParams?.query || "";
  const currentPage = Number(searchParams?.page) || 1;
  // ...
}
```

> [!warning] Tutoriales anteriores a Next 15
> Si encontrás un ejemplo con `searchParams: { query?: string }` y lecturas sincrónicas, es de Next 14 o anterior: en Next 15/16 el tipo es `Promise<...>` y el acceso directo falla. La razón del cambio es que esperar la prop permite empezar a renderizar el shell de la página antes de conocer los params.

El detalle fino: `Number(searchParams?.page) || 1` convierte a número y cae en `1` tanto si el param falta como si es `""` o un valor no numérico (`NaN` es *falsy*). Para un buscador no hace falta más validación, pero conviene saber que el `|| 1` es lo que evita un `page=abc`.

#### `defaultValue` en lugar de `value`

El input del buscador toma su valor inicial de la URL:

```tsx
<input
  defaultValue={searchParams.get("query")?.toString()}
  onChange={(e) => handleSearch(e.target.value)}
/>
```

`value` sería un input **controlado**: React guardaría el texto en estado y lo reescribiría en cada tecla. Acá no hay estado de React que mantener porque la fuente de verdad es la URL, así que `defaultValue` deja que el input maneje su propio valor interno. El resultado práctico es el que buscamos: al abrir un enlace compartido, el campo aparece precargado con el término que estaba en la URL.

La contra, que el curso no menciona y vale para cualquier app real: `defaultValue` solo se aplica al montar. Si la URL cambia por fuera del input —botón «atrás», un enlace externo—, el campo no se actualiza solo; hace falta una `key` que lo remonte o aceptar que el usuario vea el valor viejo hasta navegar.

#### Debouncing: una consulta por intención, no por tecla

Si se actualiza la URL en cada `onChange`, escribir «Delba» genera cinco URLs y cinco consultas a la base. Debouncing es la técnica que retrasa la ejecución hasta que el usuario deja de tipear:

1. llega un evento y arranca un temporizador;
2. si llega otro evento antes de que venza, el temporizador se reinicia;
3. cuando vence sin eventos nuevos, la función se ejecuta una sola vez.

En el curso se resuelve con `use-debounce` (`pnpm i use-debounce`), que envuelve `handleSearch` en `useDebouncedCallback(fn, 300)`. Son 300 ms de espera a cambio de no multiplicar las consultas. Escribir el `debounce` a mano son diez líneas con `setTimeout` y `clearTimeout`; la librería aporta sobre todo el manejo del ciclo de vida del componente y el tipado de los argumentos.

#### Paginar con enlaces, no con estado

La paginación sigue la misma regla que la búsqueda: la página actual es `?page=2`, no un `useState`. Y los controles se construyen con `<Link>` a URLs completas, no con botones que llamen al router. Dos consecuencias buenas: cada página es un enlace real (se puede abrir en otra pestaña, compartir, y funciona sin JavaScript) y el componente no necesita saber nada de datos.

El cálculo de esa URL es una función pura, y ahí está el truco del capítulo: se parte del `URLSearchParams` actual y solo se pisa `page`. Así el filtro `?query=` sobrevive al cambio de página.

```tsx
const createPageURL = (pageNumber: number | string) => {
  const params = new URLSearchParams(searchParams);
  params.set("page", pageNumber.toString());
  return `${pathname}?${params.toString()}`;
};
```

El complemento es simétrico: cuando cambia el filtro, la página se resetea. Buscar «lee» estando en la página 3 no debe llevar a «lee, página 3» —probablemente vacía—, sino a la primera página del resultado.

#### Quién consulta la base de datos

El componente `<Pagination>` es de cliente, pero **no trae datos**. El total de páginas lo calcula el servidor: la página llama a `fetchInvoicesPages(query)` y le pasa `totalPages` como prop. El motivo es de seguridad: sin una capa de API separada, consultar desde el cliente significaría exponer credenciales de la base en el bundle. Regla general que deja el capítulo: el cliente lee params y navega; el servidor consulta.

> [!note] El límite de `useSearchParams` en rutas estáticas
> Un componente que usa `useSearchParams` obliga a renderizar en el cliente hasta el `Suspense` más cercano. En una página estática (o prerenderizada) Next lo exige explícitamente y sin un boundary el build falla con un error del tipo *«useSearchParams() should be wrapped in a suspense boundary»*. En este capítulo la página ya es dinámica porque espera `searchParams`, así que no aparece; en una ruta que quieras mantener estática, envolvé el componente en `<Suspense>` o leé el parámetro en el servidor.

### 10.3 Práctica: el dashboard

Los pasos siguen el capítulo del curso; el código es el de [`vercel/next-learn`](https://github.com/vercel/next-learn) (MIT), recortado a lo esencial. Se trabaja sobre `app/dashboard/invoices/page.tsx`, `app/ui/search.tsx` y `app/ui/invoices/pagination.tsx` del proyecto del curso.

**1. Pegar la página base.** `app/dashboard/invoices/page.tsx` trae el título, `<Search>`, el botón de crear factura, la tabla y la paginación comentada, con la tabla dentro de un `<Suspense>` con `key={query + currentPage}` — la `key` es lo que hace que al cambiar de filtro el *fallback* de esqueleto vuelva a mostrarse.

**2. Capturar la entrada.** En `app/ui/search.tsx` (ya es `"use client"`), agregar `onChange` al `<input>` y una función `handleSearch` que por ahora haga `console.log(term)`. Probar en el navegador: cada tecla escribe en la consola.

**3. Escribir la URL.** Importar los tres hooks y reemplazar el `console.log`:

```tsx
// app/ui/search.tsx (fragmento)
const searchParams = useSearchParams();
const pathname = usePathname();
const { replace } = useRouter();

function handleSearch(term: string) {
  const params = new URLSearchParams(searchParams);
  if (term) params.set("query", term);
  else params.delete("query");
  replace(`${pathname}?${params.toString()}`);
}
```

**4. Sincronizar el input.** Agregar `defaultValue={searchParams.get("query")?.toString()}` al `<input>` y comprobar que recargar la página conserva lo escrito.

**5. Leer los params en el servidor.** En la página, esperar la prop y pasarla a la tabla:

```tsx
// app/dashboard/invoices/page.tsx (fragmento)
const searchParams = await props.searchParams;
const query = searchParams?.query || "";
const currentPage = Number(searchParams?.page) || 1;

<Suspense key={query + currentPage} fallback={<InvoicesTableSkeleton />}>
  <Table query={query} currentPage={currentPage} />
</Suspense>
```

`<Table>` es un Server Component: pasa `query` y `currentPage` a `fetchFilteredInvoices(query, currentPage)` y renderiza lo que vuelve.

**6. Debounce.** Instalar `use-debounce` y envolver la función: `const handleSearch = useDebouncedCallback((term) => { /* lo anterior */ }, 300);`. Con `console.log` dentro, escribir «Delba» debe imprimir una sola línea.

**7. Contar páginas.** Importar `fetchInvoicesPages`, llamarla con `query` y pasar el resultado a `<Pagination totalPages={totalPages} />` (descomentando el bloque).

**8. Armar los enlaces.** En `app/ui/invoices/pagination.tsx`, leer `usePathname()` y `useSearchParams()`, derivar `const currentPage = Number(searchParams.get("page")) || 1` y crear `createPageURL` con el fragmento de arriba. El resto del componente solo elige entre `<Link>` y un span deshabilitado según si es primera/última página, y usa `clsx` para el estado activo.

**9. Resetear la página al buscar.** Dentro de `handleSearch`, antes de escribir `query`, agregar `params.set("page", "1")`. Buscar desde la página 2 debe devolver la página 1 del resultado.

### 10.4 Preguntas de repaso

**1. ¿Qué problema resuelve el debouncing en el buscador?**

- Respuesta: evita que se dispare una consulta a la base de datos por cada tecla que escribe el usuario.
- Por qué: el `onChange` del input se ejecuta en cada pulsación, y si actualiza la URL esa pulsación se traduce en un pedido al servidor. Escribir «Delba» produce cinco pedidos. Debouncing retrasa la ejecución hasta que el usuario se detiene (300 ms en el capítulo), así que la intención —«buscar Delba»— genera una sola consulta. Las otras opciones del quiz original suenan razonables pero no son lo que resuelve: la URL ya era *bookmarkeable* antes y sigue siéndolo después, la consulta no se acelera, y el SEO no depende de esto.

**2. ¿Por qué la paginación usa `<Link>` en lugar de un botón con `router.push`?**

- Respuesta: porque así cada página es una URL real, compartible, abrible en otra pestaña y navegable incluso antes de que el JavaScript cargue.
- Por qué: el estado del listado vive en la URL, y un `<Link>` expresa exactamente eso. Un botón con estado o con un handler esconde la URL y pierde las tres ventajas. Además el componente no necesita traer datos: solo calcular el `href` a partir de la página actual.

**3. ¿Cuándo se usa el hook `useSearchParams()` y cuándo el prop `searchParams`?**

- Respuesta: el hook en componentes de cliente que necesitan leer los params sin volver al servidor; el prop en páginas y componentes de servidor, esperándolo con `await`.
- Por qué: son dos contextos distintos, no dos formas de hacer lo mismo. El hook no puede leer parámetros futuros ni en el servidor, y el prop no existe en un componente de cliente. En este capítulo conviven: `<Search>` y `<Pagination>` son de cliente y usan el hook; la página y `<Table>` son de servidor y usan el prop.

**4. ¿Qué pasa si se busca estando en la página 3 y no se resetea `page`?**

- Respuesta: la URL queda con el filtro nuevo y `page=3`, y el resultado puede aparecer vacío aunque haya coincidencias.
- Por qué: el total de páginas se recalcula con el filtro, pero la página pedida sigue siendo la 3. Si «lee» tiene una sola página de resultados, no hay nada que mostrar. Por eso `handleSearch` escribe `page=1` junto con `query`. Es el mismo tipo de bug que el filtro pegado al cambiar de categoría: dos pedazos de estado en la misma URL que tienen que moverse juntos.

### 10.5 Así lo hace Vaqcrow

`apps/web` corre Next `^16.3.5` y React `^19.3.0`, así que la API de este capítulo es la que ya está en uso.

**Params leídos en el servidor, esperados como Promise.** Es el único lugar de la app donde los query params son estado de verdad, y se leen exactamente como muestra el paso 5 de la práctica: `apps/web/src/app/(auth)/login/page.tsx` declara `searchParams: Promise<Record<string, string | string[] | undefined>>`, hace `const { role, returnTo } = await searchParams` y alimenta con eso la pantalla de login. `signup/page.tsx` toma `?role=` y `account-confirmed/page.tsx` pasa `await searchParams` a `confirmationFailed(...)` para mostrar el estado de la confirmación de email. El detalle de repetidos (`?returnTo=` puede aparecer varias veces) se resuelve con un `single(...)` local: se toma el primer valor, nunca el array entero.

**Qué queda del lado del cliente.** `apps/web/src/state/use-hash.ts` documenta el límite de los hooks del capítulo: el fragmento de la URL no viaja ni en `usePathname` ni en `useSearchParams`, así que se lee como sistema externo con `useSyncExternalStore`. Es el mismo problema —estado de navegación que hay que observar— resuelto con la herramienta que corresponde. Y `apps/web/src/presentation/components/route-gate.tsx` usa `usePathname()` + `router.replace(...)` para redirigir según el rol verificado; ese `replace` es el mismo criterio del capítulo: reemplazar la entrada, no apilar una nueva.

**Dónde Vaqcrow no aplica el patrón.** El listado del marketplace (`apps/web/src/presentation/components/marketplace/explore-marketplace.tsx`) filtra y ordena en el cliente: el texto, los filtros, el orden y «solo favoritos» viven en `useState`, y `filterMarketplaceCards` / `sortMarketplaceCards` (en `apps/web/src/application/marketplace/filters.ts`) se aplican sobre la lista ya recibida. Tampoco hay paginación: se renderizan todas las tarjetas que devuelve el puerto. La consecuencia es concreta y vale como ejercicio de este capítulo: ese filtro no se puede compartir por enlace ni sobrevive a una recarga. No es un descuido silencioso —la app no consulta la base por tecla, porque no consulta la base al filtrar— pero sí es la deuda que este capítulo enseña a saldar.

## Capítulo 11 — Mutar datos

> [!info] Fuente
> Basado en [Mutating Data](https://nextjs.org/learn/dashboard-app/mutating-data) de Next.js Learn. Texto propio en español.

### 11.1 Qué vas a aprender

- Qué es una **Server Action** de React y qué trabajo te ahorra frente a escribir un endpoint.
- Cómo un `<form>` invoca una acción y por qué eso habilita *progressive enhancement*.
- Cómo leer el `FormData` nativo y convertirlo en datos tipados con Zod, incluido el detalle de que `type="number"` entrega un `string`.
- Por qué el `id` no se pasa como argumento a la acción y se pasa con `bind`.
- Cómo invalidar la caché del cliente con `revalidatePath` y redirigir con `redirect`.
- Cómo crear segmentos dinámicos (`[id]`) y leerlos desde `params`.

### 11.2 Conceptos

#### Qué resuelve una Server Action

Una Server Action es una función `async` que corre **en el servidor** y que podés invocar desde un componente de servidor o de cliente sin escribir a mano un endpoint. El curso lo plantea como el reemplazo del `fetch` a una ruta de API: declarás la mutación una vez y el framework arma el POST por vos.

Dos marcas de sintaxis:

```ts
// app/lib/actions.ts
'use server';

export async function createInvoice(formData: FormData) {
  // lógica de mutación
}
```

- `'use server'` en la primera línea del archivo marca **todas** las exportaciones como acciones.
- También se puede poner `'use server'` dentro del cuerpo de una función declarada en un componente de servidor, pero el curso recomienda un archivo aparte (`app/lib/actions.ts`) para tener las mutaciones en un solo lugar.

El detalle de seguridad que suele pasarse por alto: la acción es un POST público. Cualquiera puede llamarla, así que la validación de entrada y la autorización van **dentro de la acción**, no en el formulario. Ese es justamente el puente hacia el capítulo 12, donde el manejo de errores se vuelve explícito.

#### Formularios que invocan acciones

En HTML el atributo `action` de un `<form>` es una URL. En React es un prop especial: acepta una función y el navegador no navega a ningún lado. El `<form>` le pasa a la acción el objeto `FormData` nativo con los campos capturados.

```tsx
// Server Component
export default function Page() {
  async function create(formData: FormData) {
    'use server';
    // mutar
  }

  return <form action={create}>...</form>;
}
```

Como el formulario se renderiza en el servidor y la acción viaja en el HTML, el envío funciona **antes** de que el JavaScript del cliente cargue. Eso es *progressive enhancement*: en una conexión lenta o con JS roto, el formulario sigue enviándose.

#### Del `FormData` al objeto: leer, validar, convertir

El primer paso es extraer los valores. El método `.get(name)` devuelve un valor suelto; `Object.entries()` + `Object.fromEntries(formData)` sirve cuando el formulario tiene muchos campos.

```ts
const rawFormData = {
  customerId: formData.get('customerId'),
  amount: formData.get('amount'),
  status: formData.get('status')
};
```

El segundo paso es el que rompe en el entorno real: **un `<input type="number">` no devuelve un número**. `typeof rawFormData.amount` es `'string'`. Si confiás en el tipo que insinúa el HTML, insertás texto en una columna numérica o hacés la cuenta mal.

La solución del curso es Zod, una librería de validación TypeScript-first: primero describís la forma esperada y después validás y convertís en un solo movimiento.

```ts
const FormSchema = z.object({
  id: z.string(),
  customerId: z.string(),
  amount: z.coerce.number(), // string -> number, con validación
  status: z.enum(['pending', 'paid']),
  date: z.string()
});

const CreateInvoice = FormSchema.omit({ id: true, date: true });

const { customerId, amount, status } = CreateInvoice.parse({
  customerId: formData.get('customerId'),
  amount: formData.get('amount'),
  status: formData.get('status')
});
```

`z.coerce.number()` es la pieza clave: convierte **y** valida. `parse` lanza si la forma no coincide, que es el comportamiento que el capítulo 12 convierte en mensaje de error para la persona.

Dos decisiones de datos que el curso toma acá y que vale copiar por costumbre:

- **Guardar importes en centavos.** `amount * 100` evita los errores de coma flotante de JavaScript en cualquier cuenta posterior.
- **Fecha en `YYYY-MM-DD`.** `new Date().toISOString().split('T')[0]` produce el formato que entiende la columna `date`.

#### Revalidar la caché y redirigir

Cuando el POST termina, el servidor ya tiene datos nuevos, pero el cliente conserva el *router cache*: los segmentos de ruta que guardó al navegar y al prefetchear. Si no lo invalidás, la tabla sigue mostrando la versión vieja.

```ts
import { revalidatePath } from 'next/cache';
import { redirect } from 'next/navigation';

await sql`INSERT INTO invoices (customer_id, amount, status, date)
          VALUES (${customerId}, ${amountInCents}, ${status}, ${date})`;

revalidatePath('/dashboard/invoices');
redirect('/dashboard/invoices');
```

- `revalidatePath(path)` marca esa ruta como obsoleta y fuerza un pedido nuevo al servidor.
- `redirect(path)` manda a la persona a la ruta indicada. **Lanza** una excepción interna, así que va después de la mutación y fuera de cualquier `try/catch` que pudiera tragársela.

La pareja completa —mutar, revalidar, redirigir— es el patrón mínimo de un envío exitoso, y es también el punto donde falta el camino triste (falló la validación, falló la base): eso es el capítulo 12.

#### Pasar el `id` con `bind` en lugar de como argumento

Para editar o borrar una fila hace falta el `id`. Lo intuitivo —`<form action={updateInvoice(id)}>`— **no funciona**: así estarías *llamando* la acción durante el render y pasándole su resultado al `action`.

La forma correcta es `bind`, que fija los argumentos previos y deja que `FormData` llegue último:

```tsx
const updateInvoiceWithId = updateInvoice.bind(null, invoice.id);
return <form action={updateInvoiceWithId}>...</form>;

// y en la acción:
export async function updateInvoice(id: string, formData: FormData) { /* ... */ }
```

El primer argumento de `bind` es el `this` (no se usa), de ahí el `null`. El curso menciona la alternativa de un `<input type="hidden" name="id">`: funciona, pero deja el valor en texto plano en el HTML. En un `DELETE` no hay formulario que esconda nada, así que también se envuelve el botón en un `<form>` con la acción ya ligada — el borrado es un POST, no un link.

#### Segmentos dinámicos para rutas con identificador

`[id]` como nombre de carpeta crea un segmento dinámico. Para editar una factura la ruta queda `app/dashboard/invoices/[id]/edit/page.tsx`, y la página recibe el valor por `params`:

```tsx
export default async function Page(props: { params: Promise<{ id: string }> }) {
  const params = await props.params;
  const id = params.id;
  const [invoice, customers] = await Promise.all([fetchInvoiceById(id), fetchCustomers()]);
  // ...
}
```

Dos detalles que el curso resalta y que se mantienen en Next 16:

- `params` es una **Promise** y hay que esperarla (cambio de Next 15; el código del curso ya lo refleja).
- `Promise.all` para pedir factura y clientes en paralelo cuando no hay dependencia entre ambos.

Sobre los identificadores: el curso usa UUID en lugar de autoincrementales. La URL es más larga, pero no hay colisión, son únicos globalmente y no se puede enumerar el registro anterior y el siguiente cambiando un número.

> [!warning] Novedad en Next 16
> El capítulo sigue siendo correcto: `'use server'`, `revalidatePath`, `redirect` y `bind` funcionan igual en Next 16. Lo que cambió es el elenco de herramientas alrededor. `'use cache'` y *Cache Components* dejan la invalidación más explícita, y junto a `revalidatePath`/`revalidateTag` ahora existen `updateTag` (invalidación inmediata de una etiqueta, pensada para que quien acaba de escribir vea su propio cambio) y `refresh()` de `next/cache`, que **solo** puede llamarse desde una Server Action y limpia las páginas guardadas para el botón atrás/adelante. Si tu app no es una app Next de servidor completo —por ejemplo, porque la mutación vive en una API separada— ninguna de estas APIs entra en juego: seguís con `fetch` y con el cliente de datos.

### 11.3 Práctica: el dashboard

Los archivos son los del proyecto del curso (`dashboard-app`, código de [vercel/next-learn](https://github.com/vercel/next-learn), MIT). El objetivo: crear, editar y borrar facturas en `/dashboard/invoices`.

1. **Ruta y formulario de creación.** Nuevo segmento `app/dashboard/invoices/create/page.tsx`; la página (Server Component) pide los clientes y los pasa al formulario ya provisto.

```tsx
import Form from '@/app/ui/invoices/create-form';
import { fetchCustomers } from '@/app/lib/data';

export default async function Page() {
  const customers = await fetchCustomers();
  return <Form customers={customers} />;
}
```

2. **La acción y su conexión.** Creá `app/lib/actions.ts` con `'use server'` arriba, exportá `createInvoice(formData: FormData)` y en `create-form.tsx` usá `<form action={createInvoice}>`. Probá el envío: lo que ves en la terminal del servidor (no en el navegador) confirma que el cableado está bien.

3. **Validar y preparar.** Aplicá `CreateInvoice.parse({...})` con Zod sobre `formData.get(...)`, multiplicá por 100 el importe y generá la fecha `YYYY-MM-DD`.

4. **Insertar y cerrar el círculo.** `INSERT` parametrizado con `postgres`, luego `revalidatePath('/dashboard/invoices')` y `redirect('/dashboard/invoices')`. Al enviar deberías volver a la tabla con la factura nueva arriba.

5. **Editar.** Creá `app/dashboard/invoices/[id]/edit/page.tsx`, leé `id` de `params`, pedí factura y clientes con `Promise.all`, y pasá el `id` a la acción con `updateInvoice.bind(null, invoice.id)` desde `edit-form.tsx`. La acción hace `UPDATE ... WHERE id = ${id}`, revalida y redirige.

6. **Borrar.** Envolvé el botón de `buttons.tsx` en un `<form action={deleteInvoice.bind(null, id)}>`. La acción hace `DELETE FROM invoices WHERE id = ${id}` y solo revalida: como ya estás en `/dashboard/invoices`, redirigir no aporta nada.

### 11.4 Preguntas de repaso

**1. ¿Cuál es la ventaja concreta de invocar una Server Action desde un `<form>` renderizado en el servidor?**
- Respuesta: que el formulario funciona igual sin JavaScript cargado (progressive enhancement).
- Por qué: la acción viaja con el HTML enviado por el servidor, así que el envío no depende de que el bundle del cliente haya llegado o haya corrido. Es la respuesta que el propio capítulo destaca antes de mostrarlo con código.

**2. Un campo `amount` con `type="number"` llega a la acción como texto. ¿Dónde y cómo se corrige?**
- Respuesta: dentro de la acción, con un esquema de validación que convierta (`z.coerce.number()` en el ejemplo del curso).
- Por qué: el atributo `type` es una ayuda de interfaz, no un contrato de tipo; lo único que define el valor que recibe el servidor es lo que el navegador serializa en el `FormData`.

**3. ¿Por qué `<form action={updateInvoice(id)}>` está mal y `updateInvoice.bind(null, id)` está bien?**
- Respuesta: porque la primera forma ejecuta la acción durante el render y le pasa su resultado; `bind` pre-fija el `id` y deja que `FormData` llegue como último argumento.
- Por qué: `action` espera una función (o un resultado de `bind`), no el valor devuelto por una llamada.

**4. ¿Qué pasa si mutás la base y no llamás a `revalidatePath`?**
- Respuesta: la mutación queda guardada, pero la tabla puede seguir mostrando la versión anterior hasta que el segmento se vuelva a pedir por otro motivo.
- Por qué: el router cache del cliente conserva los segmentos ya visitados y prefetcheados; sin invalidación no hay motivo para pedirlos de nuevo.

**5. Después de borrar desde la tabla, el curso no redirige. ¿Por qué en el alta sí?**
- Respuesta: porque en el alta el formulario vive en otra ruta (`/create`) y hay que volver a la tabla; el borrado ya ocurre sobre la ruta que se revalida.
- Por qué: `revalidatePath` alcanza para que la tabla se re-renderice con los datos nuevos; `redirect` solo agrega el movimiento de navegación.

### 11.5 Así lo hace Vaqcrow

**Vaqcrow no usa Server Actions.** En `apps/web/src` no hay ni un `'use server'`, ni `revalidatePath`, ni `useActionState`: la búsqueda da cero resultados. La razón es la forma del producto: el backend es `apps/api` (Fastify + Supabase), un servicio aparte del front, y `.dependency-cruiser.cjs` mantiene a las dos apps aisladas. Una Server Action tendría que hablar con ese backend por HTTP de todos modos, así que sumaría una capa sin quitar ninguna.

Lo que sí se aplica del capítulo, con otras APIs:

- **Mutar por HTTP tipado.** `apps/web/src/infrastructure/http/axios-http-client.ts` es el único cliente: expone `send({ method, path, body })` y traduce el error del backend a `{ code, errors: [{ field, code }] }`, con timeout de 10 s y token por request. Cada mutación tiene su gateway con `POST`: por ejemplo `apps/web/src/infrastructure/distribution/http-revenue-share-distribution-gateway.ts` (`/revenue-share-distributions` y `.../submission`).
- **Validación de la respuesta, no del formulario.** Acá el equivalente a Zod vive del lado del contrato: el gateway parsea la respuesta con los esquemas de `@vaqcrow/contracts` y, si no coincide, devuelve `{ ok: false, kind: "unknown" }` en lugar de un objeto a medias.
- **Revalidar = `mutate()` de SWR.** Después de una mutación, los hooks de `apps/web/src/state/` piden datos frescos con `mutate()` (`use-report-sales.ts`, `use-favorites.ts`, `use-admin-deployment.ts`). Es el mismo instinto que `revalidatePath`, resuelto por el cliente de datos.
- **Redirigir sí, pero desde el cliente.** `next/navigation` se usa para navegar según el rol verificado (por ejemplo el ingreso que manda a `/portfolio` o `/company`); no hay `redirect` de servidor porque no hay mutación de servidor.
- **Segmentos dinámicos con `params` en Promise.** `apps/web/src/app/admin/(console)/pymes/[applicationId]/page.tsx`, `.../evidence/page.tsx`, `apps/web/src/app/blog/[slug]/page.tsx` y `apps/web/src/app/campaigns/[id]` leen `params` como `Promise` y la esperan, igual que el curso.

## Capítulo 12 — Manejo de errores

> [!info] Fuente
> Basado en [Error Handling](https://nextjs.org/learn/dashboard-app/error-handling) de Next.js Learn. Texto propio en español.

### 12.1 Qué vas a aprender

Un fallo en un servidor no es lo mismo que un recurso que no existe, y el App Router ofrece una pieza distinta para cada caso. En este capítulo vas a separar esas dos familias —errores esperados y excepciones no capturadas—, a envolver un segmento de ruta con `error.tsx` para mostrar una interfaz de reemplazo en lugar de una pantalla rota, y a responder con un 404 propio usando `notFound()` más `not-found.tsx`. También vas a ver por qué `redirect()` tiene que quedar fuera del `try/catch` y cuál es la diferencia entre `reset` y `retry` en las versiones actuales de Next.js.

### 12.2 Conceptos

#### Dos familias de error: lo esperado y lo inesperado

La documentación oficial de Next.js separa los errores en dos grupos, y esa división ordena todo el capítulo:

- **Errores esperados.** Pueden ocurrir en el funcionamiento normal: un formulario con un campo mal cargado, una API externa que responde 404, una sesión vencida. No son bugs. Se modelan como **valores devueltos** por la función (un `{ message }`, un código) y la interfaz muestra el mensaje cerca del control que falló. No se lanzan.
- **Excepciones no capturadas.** Indican un bug o una condición que nunca debería pasar. Se lanzan, suben por el árbol y las atrapa el límite de error más cercano.

La regla práctica que se deriva: no uses `try/catch` para envolver todo "por las dudas". Un `catch` que devuelve un mensaje genérico convierte un bug real en un aviso amable y lo esconde del reporte de errores. Lo esperado se devuelve; lo inesperado se lanza y se registra.

#### try/catch en una Server Action y la trampa de redirect

En la práctica del dashboard vas a escribir Server Actions que llaman a la base de datos. Ahí sí conviene un `try/catch` para traducir el fallo del motor en un mensaje útil que la acción devuelve:

```ts
// app/lib/actions.ts
export async function updateInvoice(id: string, formData: FormData) {
  const customerId = String(formData.get('customerId'));
  const amount = Number(formData.get('amount'));
  const status = String(formData.get('status'));

  try {
    const amountInCents = amount * 100;
    await sql`
      UPDATE invoices
      SET customer_id = ${customerId}, amount = ${amountInCents}, status = ${status}
      WHERE id = ${id}
    `;
    revalidatePath('/dashboard/invoices');
  } catch (error) {
    return { message: 'Database Error: Failed to Update Invoice.' };
  }

  redirect('/dashboard/invoices');
}
```

El detalle que cuesta un bug: **`redirect()` va después del `try/catch`, no adentro**. `redirect` no devuelve un valor, funciona lanzando una excepción interna que el framework intercepta. Dentro del `try`, tu propio `catch` la atraparía y la navegación nunca ocurriría. Puesto al final, solo se alcanza si todo salió bien, porque el `catch` ya retornó el mensaje.

> [!warning] Next.js 16: `unstable_rethrow`
> El mismo problema aparece con `notFound()` dentro de un `try/catch`: su excepción queda atrapada y la interfaz de 404 no se renderiza. La documentación actual ofrece `unstable_rethrow(error)` de `next/navigation` para dejar pasar primero las excepciones internas del framework y capturar solo las tuyas. Sigue marcada como `unstable`, así que no es una API que convenga fijar en el código de una app: es la válvula de escape cuando de verdad necesitás un `try/catch` alrededor de una llamada que puede redirigir o marcar 404.

#### error.tsx como límite de error del segmento

Para lo inesperado, el App Router usa límites de error (error boundaries de React) declarados por archivo. Un `error.tsx` en una carpeta de ruta envuelve ese segmento y todos sus hijos: si algo se lanza durante el render o una Server Action de esa rama, el árbol que falló se reemplaza por el componente de error, y el resto de la página —layout, cabecera, navegación— sigue en pie.

```tsx
'use client';

export default function Error({
  error,
  retry,
}: {
  error: unknown;
  retry: () => void;
}) {
  return (
    <main className="flex h-full flex-col items-center justify-center">
      <h2 className="text-center">Something went wrong!</h2>
      <button onClick={() => retry()}>Try again</button>
    </main>
  );
}
```

Tres cosas que no son obvias:

1. **Es un Client Component.** Tiene que llevar `'use client'`: un límite de error es estado de React en el cliente, no render de servidor.
2. **`error` no siempre es un `Error`.** Lo que lanza un Server Component llega como instancia de `Error`; lo que lanza un Client Component llega tal cual se lanzó y puede ser un string. En Next 16 el tipo del prop es `unknown`, así que hay que angostarlo (`error instanceof Error`) antes de leer `message` o `digest`.
3. **En el entorno desplegado el mensaje se oculta.** Next.js no manda al cliente el mensaje original de un error de servidor, para no filtrar detalles internos: manda un texto genérico más `error.digest`, un hash que sirve para encontrar la entrada correspondiente en los logs del servidor.

Un `error.tsx` por carpeta permite graduar la respuesta: uno en `/dashboard` cubre todo el panel, uno en `/dashboard/invoices` da un mensaje específico de facturas. Como los errores suben al límite más cercano, el nivel más profundo gana.

#### notFound() y not-found.tsx: el 404 como estado propio

Un `error.tsx` también atrapa el caso "el recurso no existe", pero ahí el mensaje es mentiroso: no falló nada, falta el dato. Para eso está `notFound()`, que se importa de `next/navigation` y se invoca cuando la consulta no devolvió nada:

```tsx
// app/dashboard/invoices/[id]/edit/page.tsx
import { notFound } from 'next/navigation';

export default async function Page(props: { params: Promise<{ id: string }> }) {
  const { id } = await props.params;
  const [invoice, customers] = await Promise.all([fetchInvoiceById(id), fetchCustomers()]);

  if (!invoice) {
    notFound();
  }

  return <InvoiceForm invoice={invoice} customers={customers} />;
}
```

`notFound()` lanza una excepción interna con el código `NEXT_HTTP_ERROR_FALLBACK;404` y corta el render del segmento. No hace falta `return notFound()`: la función devuelve `never`, así que TypeScript entiende que el código posterior solo corre cuando el valor existe. Además Next.js inyecta `<meta name="robots" content="noindex" />` para que esa URL no se indexe.

La interfaz se declara con `not-found.tsx`, en la carpeta donde querés que se muestre:

```tsx
// app/dashboard/invoices/[id]/edit/not-found.tsx
import Link from 'next/link';

export default function NotFound() {
  return (
    <main className="flex h-full flex-col items-center justify-center gap-2">
      <h2 className="text-xl font-semibold">404 Not Found</h2>
      <p>Could not find the requested invoice.</p>
      <Link href="/dashboard/invoices">Go Back</Link>
    </main>
  );
}
```

`not-found.tsx` no recibe props y sí puede ser Server Component. Y hay una precedencia que conviene memorizar: **`notFound` gana sobre `error.tsx`**. Si el segmento tiene las dos cosas, el 404 se dibuja con `not-found.tsx`; el límite de error queda para lo demás.

#### retry, reset y global-error: lo que cambió respecto del curso

El curso enseña la firma histórica `{ error, reset }`, donde el botón "Try again" llama a `reset()`. En la documentación vigente de Next.js (16.5) la prop recomendada es **`retry`**, y `reset` quedó como caso particular:

- `retry()` vuelve a **pedir los datos** y a renderizar los hijos del límite. Es lo que quiere un botón de reintento, porque la causa puede haber sido transitoria (una red lenta, un servicio caído un segundo).
- `reset()` solo limpia el estado de error y vuelve a renderizar **sin** volver a buscar datos. Sirve cuando sabés que el contenido ya está y lo único que querés es descartar el fallo.

> [!warning] El curso quedó atrás en este punto
> Escribir `reset` no rompe: se sigue aceptando por compatibilidad. Pero en Next 16 el ejemplo oficial usa `retry`, y el tipo de `error` es `unknown` en lugar de `Error`. Si copiás el código del capítulo tal cual, funciona; si querés la firma actual, cambiá `reset` por `retry`.

Falta una pieza: `error.tsx` **no cubre el `layout.tsx` de su propio segmento**. Un fallo en el layout raíz no lo atrapa nadie de abajo, porque el límite envuelve a sus hijos, no a su padre. Para ese caso existe `global-error.tsx`, en la raíz de `app/`, que reemplaza al layout raíz y por eso tiene que traer sus propias etiquetas `<html>` y `<body>`; al reemplazarlo, tampoco hereda los estilos globales, las fuentes ni un conmutador de tema, así que hay que resolverlos adentro. Tampoco admite `metadata` ni `generateMetadata` (es un Client Component): se usa el componente `<title>` de React.

Para errores de una parte del árbol que no es un segmento de ruta —un widget, una tarjeta, una lista— Next 16 ofrece `catchError`, que crea un límite de error alrededor de cualquier componente. Es más nuevo que el curso y no reemplaza a `error.tsx`: lo complementa cuando el fallo es local y no querés tirar abajo toda la pantalla.

### 12.3 Práctica: el dashboard

Código de partida: [`vercel/next-learn`](https://github.com/vercel/next-learn) (MIT), sobre la app del dashboard que seguís armando desde el capítulo 11.

1. **Envolver las Server Actions en `try/catch`.** En `app/lib/actions.ts`, cada acción de alta, edición y borrado pasa a tener el cuerpo dentro de un `try` y un `catch` que registra el error y devuelve un mensaje. Cuidado con dónde queda `redirect`: en el alta va **fuera** del bloque, al final, después del `catch`.

2. **Provocar un error no capturado.** En `deleteInvoice`, antes de la consulta:

```ts
// app/lib/actions.ts
export async function deleteInvoice(id: string) {
  throw new Error('Failed to Delete Invoice');
  await sql`DELETE FROM invoices WHERE id = ${id}`;
  revalidatePath('/dashboard/invoices');
}
```

Borrá una factura: en desarrollo ves la traza. Es exactamente lo que **no** querés que vea un usuario en el entorno desplegado. Quitá esa línea antes de seguir.

3. **Crear el límite de error.** Nuevo archivo `app/dashboard/invoices/error.tsx`: client component, recibe `error` y `retry`, registra el error en un `useEffect` y dibuja un mensaje con un botón que llama a `retry()`. Volvé a borrar una factura y ahora ves esa tarjeta en lugar de la traza, con el resto del panel intacto.

4. **Comprobar el 404.** Visitá `/dashboard/invoices/<uuid-inexistente>/edit`. Como esa ruta es hija de `/invoices`, salta el `error.tsx` del paso 3 — funciona, pero es un mensaje equivocado para una factura que simplemente no existe. Un `console.log` dentro de `fetchInvoiceById` (en `app/lib/data.ts`) muestra que la consulta devuelve `[]`.

5. **Convertirlo en un 404 propio.** En `app/dashboard/invoices/[id]/edit/page.tsx`, importá `notFound` de `next/navigation` y, si la factura no vino, invocalo antes de renderizar el formulario.

6. **Dibujar ese 404.** Creá `app/dashboard/invoices/[id]/edit/not-found.tsx` con un icono, el texto "404 Not Found" y un `Link` de vuelta a `/dashboard/invoices`. Recargá la ruta con el UUID falso: ahora manda `not-found.tsx`, no `error.tsx`.

### 12.4 Preguntas de repaso

**1. Un segmento de ruta revienta con un error inesperado y querés que el usuario vea una tarjeta con un botón de reintento en lugar de la traza. ¿Qué archivo declarás?**
- Respuesta: `error.tsx`, en la carpeta de ese segmento.
- Por qué: es el único de los candidatos que funciona como límite de error del segmento. `not-found.tsx` sirve para recursos que no existen, `404.tsx` no es una convención del framework, y "catch-all" describe una ruta dinámica (`[...slug]`), no el manejo de errores.

**2. ¿Por qué `redirect()` se escribe después del `try/catch` y no adentro?**
- Respuesta: porque `redirect` funciona lanzando una excepción interna, y un `catch` propio la atraparía: la navegación no ocurriría y el usuario vería tu mensaje de error genérico.
- Por qué: en el App Router varias APIs de control de flujo (`redirect`, `notFound`) son excepciones, no valores devueltos. Cualquier `try` que las envuelva necesita `unstable_rethrow` para dejarlas pasar.

**3. En un segmento con `error.tsx` y `not-found.tsx`, ¿cuál se muestra cuando `notFound()` se invoca?**
- Respuesta: `not-found.tsx`.
- Por qué: `notFound()` tiene precedencia sobre el límite de error, justamente para que un recurso ausente no se comunique con el mensaje de "algo se rompió".

**4. ¿Qué gana `retry()` sobre `reset()` en un botón de reintento?**
- Respuesta: `retry()` vuelve a buscar los datos antes de renderizar; `reset()` solo descarta el estado de error.
- Por qué: si la causa fue transitoria, reintentar sin volver a pedir los datos devuelve la misma pantalla rota.

**5. Un error se lanza en el `layout.tsx` raíz. ¿Qué `error.tsx` lo atrapa?**
- Respuesta: ninguno; hace falta `global-error.tsx` en la raíz de `app/`.
- Por qué: el límite de error envuelve los hijos del layout de su segmento, no a ese layout. `global-error.tsx` además reemplaza el documento entero, así que debe declarar `<html>` y `<body>`.

### 12.5 Así lo hace Vaqcrow

Vaqcrow resuelve el capítulo por la mitad de los valores, no por la mitad de los archivos. `apps/web` hoy **no tiene** `error.tsx`, `not-found.tsx` ni `global-error.tsx`: una búsqueda en `apps/web/src` por esos tres nombres no devuelve nada. Lo que sí existe es el modelo de errores esperados, repartido en la capa de estado:

- **El 404 es un estado, no una excepción.** `apps/web/src/state/use-blog.ts` expone `notFound: boolean` calculado como `code === "not_found"`, y `apps/web/src/presentation/components/blog/blog-article.tsx` hace `if (state.notFound) return <BlogArticleNotFound />;` con título, cuerpo y llamada a la acción traducidos. El comentario de `apps/web/src/app/blog/[slug]/page.tsx` lo dice explícito: el contenedor del cliente es dueño del estado de no encontrado, "así que un slug desconocido es un callejón sin salida renderizado en vez de un `notFound()` de Next".
- **El fallo se clasifica antes de dibujarse.** `apps/web/src/state/use-campaign-detail.ts` distingue `notFound`, `loadFailed` (`error !== undefined && code !== "not_found"`) y un `loadErrorCode` saneado donde `not_configured` no cuenta como caída del servicio (#480), con SWR en `shouldRetryOnError: false` y un `reload()` manual. Esa granularidad es justo la que un único `error.tsx` no puede expresar: adentro del límite, dos causas distintas terminan en la misma pantalla.
- **La superficie lee un puerto, no una consulta directa.** Los componentes reciben datos por `apps/web/src/application/ports/http-client-port.ts` y los códigos saneados que devuelve la API, así que el error llega como dato y se decide en el selector, antes del render.

La consecuencia honesta: si un componente de `apps/web` lanza durante el render, no hay interfaz de reemplazo propia del segmento — se ve el fallback por defecto de Next.js. Agregar un `error.tsx` en el grupo `(app)` o en `admin/(console)` sería el lugar natural para el botón de reintento de este capítulo, cuando esa decisión de producto exista. La distinción entre `reset` y `retry` importa ahí: el `reload()` de `use-campaign-detail` ya vuelve a pedir los datos, el mismo criterio que `retry()`.

## Capítulo 13 — Mejorar la accesibilidad

> [!info] Fuente
> Basado en [Improving Accessibility](https://nextjs.org/learn/dashboard-app/improving-accessibility) de Next.js Learn. Texto propio en español.

### 13.1 Qué vas a aprender

- Qué cubre la accesibilidad en una aplicación web y por qué el formulario es el punto donde más se nota.
- Cómo `eslint-plugin-jsx-a11y`, incluido en `eslint-config-next/core-web-vitals`, detecta errores de accesibilidad mientras escribís.
- Las tres bases que un formulario ya debería tener: HTML semántico, `label` asociado y foco visible.
- Cómo validar en el servidor con Zod y `safeParse` en vez de confiar en el navegador.
- Cómo `useActionState` de React 19 devuelve el estado del formulario —mensaje y errores por campo— sin `useState` a mano.
- Cómo anunciar esos errores a un lector de pantalla con `aria-describedby`, `aria-live` y un resumen al pie.

### 13.2 Conceptos

#### Accesibilidad: la base que el formulario ya trae

Accesibilidad es diseñar e implementar aplicaciones que **toda** persona pueda usar, incluidas las que tienen alguna discapacidad. Abarca navegación por teclado, HTML semántico, texto alternativo en imágenes, contraste de color, subtítulos en video. El curso no la desarrolla en profundidad: se limita a lo que Next aporta y a las prácticas que se repiten en cualquier formulario.

Antes de agregar nada, conviene nombrar las tres cosas que el formulario de facturas **ya** hace, porque todo lo demás se apoya en ellas:

- **HTML semántico.** `<input>`, `<select>`, `<option>` en lugar de `<div>` con manejadores de clic. La tecnología de asistencia (lectores de pantalla, conmutadores, dictado) reconoce el rol del control, su valor y cómo se opera.
- **Etiquetado.** Cada campo tiene su `<label>` con `htmlFor` apuntando al `id` del control. Eso le da un nombre accesible y, de paso, agranda la zona de clic: tocar el texto enfoca el campo.
- **Foco visible.** El campo enfocado muestra un contorno (`outline-2`). Sin esa señal, quien navega con `Tab` no sabe dónde está.

#### ESLint y jsx-a11y dentro del proyecto

`eslint-config-next/core-web-vitals` trae `eslint-plugin-jsx-a11y`. El plugin avisa cuando una imagen no tiene `alt`, cuando un `aria-*` no corresponde al rol declarado o cuando un `div` con `onClick` debería ser un `button`. No reemplaza una auditoría, pero atrapa lo barato antes del commit.

Instalación y configuración plana (flat config), tal como quedó el curso:

```bash
pnpm add -D eslint eslint-config-next
```

```js
// eslint.config.mjs
import { defineConfig, globalIgnores } from 'eslint/config';
import nextVitals from 'eslint-config-next/core-web-vitals';

export default defineConfig([
  ...nextVitals,
  globalIgnores(['.next/**', 'out/**', 'build/**', 'next-env.d.ts'])
]);
```

Con `"lint": "eslint ."` en los scripts de `package.json`, `pnpm lint` corre el plugin. Para comprobar que está activo, el curso propone un experimento: borrar el `alt` del `<Image>` en `app/ui/invoices/table.tsx` y volver a correrlo. Aparece un aviso de `jsx-a11y/alt-text` explicando que la imagen necesita un `alt` con texto significativo —o cadena vacía si es decorativa—. Volvé a ponerlo antes de seguir.

> [!warning] Novedad en Next 16
> Acá el curso está al día, pero conviene saber por qué: Next 16 **eliminó `next lint`** y `next build` ya no ejecuta linting. El script `"lint": "eslint ."` que el capítulo propone es la vía vigente, y `eslint-config-next@16` exige ESLint 9 o superior. Si venís de un proyecto con `next lint`, la migración es cambiar el script, no el archivo de configuración.

#### La validación del navegador y por qué no alcanza

Enviar el formulario de alta vacío produce un error del servidor: la Server Action recibe campos vacíos y falla al insertar. La tentación es atajarlo antes. La forma más simple es `required`, que activa la validación nativa del navegador:

```tsx
<input id="amount" name="amount" type="number" required />
```

Funciona y la mayoría de las tecnologías de asistencia la soportan, pero tiene dos límites: el mensaje lo redacta el navegador (no lo controlás), y cualquiera puede saltearla con las herramientas de desarrollo o llamando al endpoint de la acción. Como el curso lo dice sin vueltas, la validación del cliente es comodidad; la del servidor es la que cuenta.

Validar en el servidor da tres cosas: datos en el formato esperado antes de tocar la base, menos superficie para quien intenta saltearse la interfaz, y **una sola definición** de qué es un dato válido.

#### Validación en el servidor con Zod y safeParse

El esquema del capítulo gana mensajes amables y una regla de negocio:

```ts
// app/lib/actions.ts
const FormSchema = z.object({
  id: z.string(),
  customerId: z.string({ invalid_type_error: 'Please select a customer.' }),
  amount: z.coerce.number().gt(0, { message: 'Please enter an amount greater than $0.' }),
  status: z.enum(['pending', 'paid'], { invalid_type_error: 'Please select an invoice status.' }),
  date: z.string()
});
```

Dos detalles valen más que la sintaxis: `z.coerce.number()` convierte el `string` del `FormData` y, como un campo vacío se convierte en `0`, hace falta `gt(0)` para rechazarlo; `id` y `date` viajan en el esquema aunque no se validen desde el formulario, para que el tipo de los datos validados siga siendo el de la tabla completa.

Después, `parse` se cambia por `safeParse`, que devuelve un objeto con `success` en lugar de lanzar. Eso permite responder temprano, **fuera** del `try/catch`:

```ts
// app/lib/actions.ts
export type State = {
  errors?: { customerId?: string[]; amount?: string[]; status?: string[] };
  message?: string | null;
};

export async function createInvoice(prevState: State, formData: FormData) {
  const validatedFields = CreateInvoice.safeParse({
    customerId: formData.get('customerId'),
    amount: formData.get('amount'),
    status: formData.get('status')
  });

  if (!validatedFields.success) {
    return {
      errors: validatedFields.error.flatten().fieldErrors,
      message: 'Missing Fields. Failed to Create Invoice.'
    };
  }

  // ... insertar, revalidatePath('/dashboard/invoices') y redirect
}
```

`error.flatten().fieldErrors` entrega un objeto `{ customerId: ['...'], amount: ['...'] }`: exactamente la forma que el componente necesita para pintar un mensaje debajo de cada campo. Los errores de base quedan en el `catch` con su propio mensaje, porque son otra clase de problema.

#### useActionState: el estado del formulario sin useState

Una acción que devuelve datos necesita que alguien los reciba. `useActionState` de React hace ese trabajo: recibe `(action, initialState)` y devuelve `[state, formAction]`. El `state` es lo último que devolvió la acción; `formAction` es lo que se pasa al `action` del `<form>`.

```tsx
// app/ui/invoices/create-form.tsx
'use client';

import { useActionState } from 'react';
import { createInvoice, type State } from '@/app/lib/actions';

export default function Form({ customers }: { customers: CustomerField[] }) {
  const initialState: State = { message: null, errors: {} };
  const [state, formAction] = useActionState(createInvoice, initialState);

  return <form action={formAction}>{/* ... */}</form>;
}
```

Tres consecuencias: como es un hook, el archivo pasa a ser Client Component con `'use client'` (el formulario viaja al navegador, la acción sigue en el servidor); la firma de la acción cambia a `(prevState, formData)`, porque React le pasa el estado anterior primero; y desaparece el `useState` para los errores y el `onSubmit` que los guardaba.

> [!note] `useFormStatus` no es lo mismo
> El resumen final del capítulo menciona «React Form Status» porque son dos hooks vecinos. `useActionState` vive en `react` y maneja el **resultado** de la acción. `useFormStatus` vive en `react-dom` y expone el **estado de envío** (`pending`) para el botón; se llama desde un componente hijo del `<form>`, nunca en el mismo componente que lo renderiza, porque lee el contexto del form más cercano.

#### Anunciar errores: aria-describedby y aria-live

Mostrar el mensaje en rojo no basta: si sólo aparece en pantalla, quien usa lector de pantalla no se entera. El capítulo agrega tres atributos alrededor del campo de cliente (`aria-describedby`, `aria-live` y `aria-atomic`), más el `id` que los une:

```tsx
// app/ui/invoices/create-form.tsx (fragmento)
<select id="customer" name="customerId" defaultValue="" aria-describedby="customer-error">
  <option value="" disabled>Select a customer</option>
  {customers.map((name) => <option key={name.id} value={name.id}>{name.name}</option>)}
</select>

<div id="customer-error" aria-live="polite" aria-atomic="true">
  {state.errors?.customerId?.map((error: string) => (
    <p className="mt-2 text-sm text-red-500" key={error}>{error}</p>
  ))}
</div>
```

- `id="customer-error"` es el ancla; `aria-describedby` es la relación. Cuando el foco entra al `<select>`, el lector de pantalla lee también esa descripción, así el mensaje viaja pegado al campo aunque el usuario no lo haya visto antes.
- `aria-live="polite"` es la parte que anuncia el **cambio**: si el mensaje aparece mientras el foco está en otro lado, se lee cuando el usuario queda inactivo, sin interrumpir lo que está haciendo. `aria-atomic="true"` hace que se lea el bloque completo y no sólo el texto nuevo.
- El `<div>` vacío se renderiza siempre. Es a propósito: una región viva tiene que existir en el DOM **antes** de que aparezca el contenido; si la creás junto con el mensaje, muchos lectores no la anuncian.

### 13.3 Práctica: el dashboard

Los archivos son los del proyecto del curso (`dashboard-app`, código de [vercel/next-learn](https://github.com/vercel/next-learn), MIT). El objetivo: que `/dashboard/invoices/create` rechace un formulario vacío y explique por qué, sin depender del navegador.

1. **Linter arriba.** `pnpm add -D eslint eslint-config-next`, creá `eslint.config.mjs` con `nextVitals` y `globalIgnores`, y agregá `"lint": "eslint ."` a `package.json`. Corré `pnpm lint`: sin hallazgos, no imprime nada.
2. **Comprobá que sirve.** En `app/ui/invoices/table.tsx` borrá el `alt` del `<Image>` y volvé a correr `pnpm lint`: debe aparecer `jsx-a11y/alt-text`. Dejá el `alt` como estaba.
3. **Revisá las bases.** En `create-form.tsx`, confirmá que cada campo tiene `<label htmlFor>` con su `id` y que `Tab` recorre los campos mostrando el contorno. Si el foco no se ve, arreglalo antes de seguir: es lo más barato y lo más visible.
4. **Pasá el formulario al cliente.** En `create-form.tsx` poné `'use client'` arriba, importá `useActionState` y `State`, declará `initialState` y reemplazá `<form action={createInvoice}>` por `<form action={formAction}>`.
5. **Ajustá la acción.** En `app/lib/actions.ts` exportá el tipo `State`, cambiá la firma a `createInvoice(prevState: State, formData: FormData)` y usá `safeParse`. Si falla, devolvé `{ errors: validatedFields.error.flatten().fieldErrors, message: ... }` y salí antes del `try`.
6. **Pintá los errores.** Debajo de cada campo agregá el `<div id="...-error">` con `aria-live="polite"` y `aria-atomic="true"`, y en el control correspondiente `aria-describedby` apuntando a ese `id`. Al pie del formulario, un resumen:

```tsx
{/* al final del <form> */}
<div id="form-error" aria-live="polite" aria-atomic="true">
  {state.message ? <p className="mt-2 text-sm text-red-500">{state.message}</p> : null}
</div>
```

7. **Verificá de tres maneras.** Enviá vacío y mirá el rojo; recorré el formulario sólo con `Tab`; escuchá con un lector de pantalla (VoiceOver con `Cmd+F5`, o NVDA) cómo se leen el campo y su error. Después corré `pnpm lint` para confirmar los `aria-*`.
8. **Desafío: el formulario de edición.** Repetí lo mismo en `edit-form.tsx`: `useActionState`, `updateInvoice(prevState, formData)` con `safeParse` (ahí el `id` llega por `bind` y también se valida) y los mismos `aria-*`. Es el mejor ejercicio del capítulo: los errores conviven con valores precargados.

> [!tip] Un detalle de la acción que se olvida
> `redirect()` lanza una excepción de control de flujo: si lo movés dentro del `try/catch` sin cuidado, tu `catch` la atrapa y el envío exitoso termina devolviendo «Database Error». Llamalo después del `try`, como en el capítulo anterior.

### 13.4 Preguntas de repaso

> [!note] Sin quiz en la fuente
> Esta página no publica el bloque de preguntas que sí tienen otros capítulos; las de abajo son de elaboración propia.

**1. El formulario de facturas ya tiene `label`, `htmlFor` y foco visible. ¿Qué problema sigue abierto y por qué esos tres no lo cubren?**
- Respuesta: la validación de datos y la comunicación de sus errores.
- Por qué: HTML semántico, `label` y foco resuelven cómo se *opera* el formulario; ninguno de los tres valida lo que se envió ni le avisa a la persona qué campo está mal y por qué.

**2. ¿Por qué el capítulo prefiere la validación en el servidor si el atributo `required` es más barato?**
- Respuesta: porque la del cliente se puede saltear y no es una definición de dato válido, sólo una comodidad de interfaz.
- Por qué: el endpoint de la acción es alcanzable sin pasar por el formulario; lo único que separa un dato malo de la base es la validación que corre adentro de la acción.

**3. ¿Qué cambia en la firma de la acción al usar `useActionState`, y qué pasa si no respetás ese contrato?**
- Respuesta: pasa a recibir `(prevState, formData)`; cualquier otra forma desalinea los argumentos y la acción recibe el estado donde espera los datos.
- Por qué: es React quien invoca la acción y quien pasa el estado anterior como primer argumento; el `FormData` queda segundo.

**4. El contenedor de errores usa `aria-live="polite"`. ¿Por qué `"assertive"` no es la opción por defecto?**
- Respuesta: porque `assertive` interrumpe lo que el lector de pantalla está diciendo, y un error de validación no amerita cortar al usuario a mitad de una frase.
- Por qué: `polite` espera a que la persona quede inactiva; para un mensaje de error que ella misma provocó al enviar, esa espera es suficiente y menos hostil.

**5. El `<div>` de errores se renderiza vacío cuando no hay error. ¿Es un descuido de accesibilidad?**
- Respuesta: no, es lo que hace que el anuncio funcione.
- Por qué: una región viva debe existir en el DOM antes de que su contenido cambie; si el contenedor se crea junto con el mensaje, el cambio no se percibe como actualización y muchos lectores no lo anuncian.

### 13.5 Así lo hace Vaqcrow

**La accesibilidad de los formularios sí se aplica, con otras APIs.** Vaqcrow no tiene Server Actions (el backend es `apps/api`, un servicio Fastify separado), así que no hay `useActionState`: la búsqueda en `apps/web/src` da cero resultados para `useActionState`, `useFormStatus` y `'use server'`. Lo que sí está implementado, y verificado en el repo:

- **El linter de accesibilidad está activo.** `eslint.config.mjs` de la raíz importa `eslint-config-next/core-web-vitals` y `eslint-config-next/typescript` — de ahí sale `eslint-plugin-jsx-a11y`, sin reglas propias adicionales. `apps/web/eslint.config.mjs` extiende esa base y `apps/web/package.json` declara `"lint": "eslint ."`, igual que el script del curso; `pnpm run lint` lo corre en todo el monorepo vía Turborepo.
- **Error visible y anunciado en cada campo.** `apps/web/src/presentation/components/text-field.tsx` envuelve el `TextField` de HeroUI y documenta la regla en su cabecera: error visible enlazado por `aria-describedby`, **nunca sólo `aria-invalid`**; el mensaje se renderiza en un `<span role="alert">`. `apps/web/src/presentation/components/auth-field.tsx` es el campo de las pantallas de sesión: `aria-invalid` y `aria-describedby` apuntando al error **sólo mientras está visible**, para que un mensaje oculto no se anuncie. Ese archivo también registra una desviación deliberada del template: un `<label>` envolvente habría plegado el error al nombre accesible del input.
- **Identificadores derivados, no hardcodeados.** `auth-field.tsx` y `text-field.tsx` usan `useId()` para los `id` que unen input y descripción, en lugar del `id="customer-error"` escrito a mano del curso.
- **Foco visible de 2 px.** `FOCUS_RING` en `auth-field.tsx` es `focus-visible:outline-2 focus-visible:outline-offset-2` con el color `focus-ring`: la traducción de la regla de `docs/design/demo-ui.md` §6, contorno visible y nunca `outline` retirado sin reemplazo.
- **Regiones vivas con moderación.** `apps/web/src/presentation/components/transaction-status-list.tsx` renderiza `<ol aria-live="polite">` y explica en su propio comentario por qué no repite el anuncio en cada polling; `hash-display.tsx`, `wallet-card.tsx` y `assistant-chat.tsx` usan el mismo criterio. `error-state.tsx` y varias pantallas de `/admin` usan `role="alert"` para fallos que sí deben anunciarse de inmediato.

**Lo que no viene del capítulo.** La validación de servidor no es un esquema Zod en una Server Action: vive en `apps/api`, y `packages/contracts/src` la publica como esquemas Zod (`investor-kyc.ts`, `admin-users.ts`, `application-review.ts`). El formulario web es un Client Component con `useState` que llama a un gateway HTTP, y `apps/web/src/infrastructure/http/axios-http-client.ts` traduce el sobre documentado `{ errors: [{ field, code }] }` a un `Map` de campo → código, descartando cualquier otra forma del cuerpo. La pantalla pinta ese código a través de `TextField` o `AuthField`: la misma puerta de accesibilidad.

**La regla que este capítulo no cubre.** `docs/design/demo-ui.md` §6 pide además «resumen de errores recibe foco al enviar», estados con ícono, título y texto —nunca sólo color— y anuncio de `submitted`/`confirmed`/`failed` en una región viva moderada. Lo implementado es el patrón del capítulo, error por campo con `role="alert"`; el resumen con foco al enviar está en la especificación y no en los componentes revisados, así que la distancia queda declarada.

## Capítulo 14 — Autenticación: quién sos y qué podés abrir

> [!info] Fuente
> Basado en [Adding Authentication](https://nextjs.org/learn/dashboard-app/adding-authentication) de Next.js Learn. Texto propio en español.

### 14.1 Qué vas a aprender

- La diferencia entre **autenticación** (verificar identidad) y **autorización** (decidir qué puede hacer esa identidad).
- Cómo montar un inicio de sesión con **Auth.js** (`next-auth`) y el proveedor de *credentials* (email y contraseña).
- Por qué la configuración de auth se reparte en dos archivos, `auth.config.ts` y `auth.ts`, y qué parte puede correr en el `proxy`.
- Cómo proteger rutas antes de que se rendericen con `proxy.ts`, el archivo que en Next 16 reemplazó a `middleware.ts`.
- Cómo conectar el formulario de ingreso con una **Server Action** y `useActionState` para estados pendientes y mensajes de error.

> [!note] Estado del curso frente a Next 16
> El capítulo ya está actualizado: habla de **Proxy** y pide crear `proxy.ts` en la raíz del proyecto, no `middleware.ts`. El renombre de Next 16 está reflejado en el texto del curso y en el enlace a la referencia de `matcher`, así que no hay que traducir nada a la manera vieja.

> [!warning] La versión de Auth.js que instala el curso sigue en beta
> El capítulo pide `pnpm i next-auth@beta`. Al momento de revisar, `npm` publica la línea estable como `4.x` y la beta como `5.0.0-beta.32`. Para App Router la vía es la 5 (`@beta`), pero conviene fijar la versión exacta y leer la documentación de Auth.js correspondiente a esa versión: la API de `authorize`, `useActionState` y los errores de `AuthError` cambió respecto de la 4.

### 14.2 Conceptos

#### Autenticación y autorización son dos preguntas distintas

La autenticación responde **quién dice ser** esta persona: se apoya en algo que tiene (una contraseña, un código de un solo uso, una llave) y su resultado es una identidad verificada. La autorización viene después y responde **qué puede hacer** esa identidad ya verificada: qué rutas abre, qué datos lee, qué acciones ejecuta.

El error clásico es mezclarlas en el mismo lugar del código. Si el formulario de ingreso decide también qué pantallas ve cada rol, cualquier ruta nueva nace sin control. Separarlas permite razonar por capas: primero se establece la sesión, después se evalúa cada acceso contra esa sesión.

Dos consecuencias prácticas que el capítulo muestra sin decirlo con esas palabras: la sesión vive en una **cookie firmada** (sobrevive a la recarga y al *serverless*, pero obliga a cuidar la clave que la firma), y el segundo factor (2FA) mejora la autenticación, no la autorización: con la contraseña y el token correctos, la persona sigue siendo tratada según el rol que le toca.

#### El par `auth.config.ts` / `auth.ts` y por qué existe

El detalle menos obvio del capítulo es que la configuración de Auth.js se parte en dos archivos. No es capricho de estilo: el `proxy` corre en un entorno restringido donde no están disponibles todas las APIs de Node.

`auth.config.ts` queda **libre de Node**: declara las páginas propias, el callback `authorized` y una lista de `providers` vacía. Ese archivo lo importa el `proxy`, así que no puede arrastrar `bcrypt` ni el cliente de base de datos.

`auth.ts` es el archivo "completo": parte de `authConfig`, agrega el proveedor de credenciales con acceso a base de datos y a `bcrypt`, y exporta `auth`, `signIn` y `signOut`. Lo usan las Server Actions y los Server Components, que sí corren en Node.

```ts
// auth.ts — del curso vercel/next-learn (MIT)
import NextAuth from 'next-auth';
import { authConfig } from './auth.config';

export const { auth, signIn, signOut } = NextAuth({ ...authConfig });
```

#### El callback `authorized` y la redirección

`authorized` recibe `{ auth, request }` y decide, ruta por ruta, si la visita sigue. Tres salidas posibles:

| Situación | Resultado | Efecto |
| --- | --- | --- |
| Ruta del dashboard, con sesión | `true` | La página se renderiza |
| Ruta del dashboard, sin sesión | `false` | Auth.js redirige a la página de ingreso configurada |
| Fuera del dashboard, con sesión | `Response.redirect(...)` | Se manda a la persona a su panel |

La tabla es la misma lógica que cualquier *guard* de rutas, con una diferencia de momento: el `proxy` corre **antes** de que la página empiece a renderizarse, así que no se gasta trabajo de render en una visita que igual iba a ser rechazada.

#### Hash de contraseñas: guardar algo que no se puede leer

La base del dashboard guarda la contraseña ya hasheada (el *seed* del curso lo hace con `bcrypt`). El hash es una cadena de longitud fija, derivada de la contraseña con una función de un solo sentido: de la contraseña sale el hash, del hash no se vuelve a la contraseña.

Al ingresar no se "desencripta" nada. Se toma lo que escribió la persona, se hashea con la misma función y la misma *sal*, y se comparan los dos resultados. `bcrypt.compare` hace ese trabajo y además está pensado para ser **lento**, que es justamente la propiedad deseable: encarece el ataque por fuerza bruta sin molestar en un ingreso normal.

Por eso el `authorize` del capítulo termina en una decisión binaria: si las credenciales son válidas devuelve el usuario; si no, `null`, y Auth.js niega el ingreso sin distinguir "no existe" de "contraseña incorrecta" en la respuesta.

#### La Server Action `authenticate` y el estado del formulario

El formulario no llama a `signIn` desde el cliente. Se define una Server Action que envuelve el `signIn` de Auth.js y traduce el error a un mensaje mostrable:

```ts
'use server';
import { signIn } from '@/auth';
import { AuthError } from 'next-auth';

export async function authenticate(prevState: string | undefined, formData: FormData) {
  try {
    await signIn('credentials', formData);
  } catch (error) {
    if (error instanceof AuthError) {
      return error.type === 'CredentialsSignin' ? 'Credenciales inválidas.' : 'Algo salió mal.';
    }
    throw error;
  }
}
```

Del lado del cliente, `useActionState` devuelve tres cosas: el valor que retornó la acción (acá, el mensaje de error), la acción ya envuelta para el `<form action={...}>` y el booleano `isPending`. Ese `throw error` final no es descuido: si el error no es de credenciales, se propaga (por ejemplo, la redirección interna con la que `signIn` cierra un ingreso exitoso) en vez de convertirse en un texto en pantalla. El formulario agrega un `input` oculto con el `callbackUrl` de los *search params*, así quien llegó a `/login` desde una URL protegida vuelve ahí y no al panel por defecto; como esa lectura depende de la URL, el componente va envuelto en `<Suspense>`, con el resto del armazón visible mientras solo el formulario espera.

### 14.3 Práctica: el dashboard

Los fragmentos salen del repositorio del curso, [vercel/next-learn](https://github.com/vercel/next-learn) (MIT), recortados a lo necesario.

1. **Crear la ruta de ingreso.** Un archivo nuevo, `app/login/page.tsx`, con el logo y el formulario envuelto en `<Suspense>`:

   ```tsx
   import { Suspense } from 'react';

   export default function LoginPage() {
     return (
       <main className="flex items-center justify-center md:h-screen">
         <AcmeLogo />
         <Suspense>
           <LoginForm />
         </Suspense>
       </main>
     );
   }
   ```

   El resto del archivo es el contenedor con Tailwind; lo que importa es el `<Suspense>` alrededor de `LoginForm`.

2. **Instalar Auth.js y generar la clave de firma.** La clave firma las cookies de sesión; se genera una vez, se guarda en el archivo de variables de entorno como `AUTH_SECRET` y su valor nunca se commitea:

   ```bash
   pnpm i next-auth@beta
   openssl rand -base64 32   # macOS
   ```

3. **Crear `auth.config.ts`** con la página de ingreso propia y el callback `authorized`:

   ```ts
   import type { NextAuthConfig } from 'next-auth';

   export const authConfig = {
     pages: { signIn: '/login' },
     callbacks: {
       authorized({ auth, request: { nextUrl } }) {
         const isLoggedIn = !!auth?.user;
         const isOnDashboard = nextUrl.pathname.startsWith('/dashboard');
         if (isOnDashboard) return isLoggedIn; // false → Auth.js manda a /login
         if (isLoggedIn) return Response.redirect(new URL('/dashboard', nextUrl));
         return true;
       }
     },
     providers: [] // se completan en auth.ts
   } satisfies NextAuthConfig;
   ```

4. **Crear `proxy.ts` en la raíz**, exportando la función de Auth.js y el `matcher`:

   ```ts
   import NextAuth from 'next-auth';
   import { authConfig } from './auth.config';

   export default NextAuth(authConfig).auth;

   export const config = {
     matcher: ['/((?!api|_next/static|_next/image|.*\\.png$).*)']
   };
   ```

5. **Crear `auth.ts`** con el proveedor de credenciales, validación con `zod` y comparación con `bcrypt`:

   ```ts
   // imports como en los conceptos; `getUser(email)` se define en este mismo archivo
   export const { auth, signIn, signOut } = NextAuth({
     ...authConfig,
     providers: [
       Credentials({
         async authorize(credentials) {
           const parsed = z
             .object({ email: z.string().email(), password: z.string().min(6) })
             .safeParse(credentials);
           if (!parsed.success) return null;
           const user = await getUser(parsed.data.email);
           if (!user) return null;
           const match = await bcrypt.compare(parsed.data.password, user.password);
           return match ? user : null;
         }
       })
     ]
   });
   ```

6. **Escribir la acción `authenticate`** en `app/lib/actions.ts`, con el `try/catch` de `AuthError` que se vio en los conceptos.

7. **Conectar el formulario** en `app/ui/login-form.tsx`: `useActionState(authenticate, undefined)`, `<form action={formAction}>`, `aria-disabled={isPending}` sobre el botón, un `input` oculto con `callbackUrl` y un contenedor `aria-live="polite"` para el mensaje de error.

8. **Agregar el cierre de sesión** en `app/ui/dashboard/sidenav.tsx`, con una Server Action en línea que llama a `signOut({ redirectTo: '/' })`.

9. **Probar**: el *seed* del curso trae una cuenta de ejemplo (`user@nextmail.com` / `123456`). Deberías entrar al panel, ver el correo en la barra lateral y poder salir; sin sesión, cualquier ruta bajo `/dashboard` te devuelve al formulario.

### 14.4 Preguntas de repaso

**1. ¿Cuál de estas frases describe mejor la diferencia entre autenticación y autorización?**

- Respuesta: la autenticación verifica tu identidad; la autorización decide a qué podés acceder.
- Por qué: suenan parecidas, pero responden preguntas distintas y en ese orden. Primero se establece quién es la persona (contraseña, token, sesión) y recién después se evalúa qué partes de la aplicación le corresponden. Las otras opciones invierten los términos o directamente niegan la diferencia.

**2. ¿Por qué la configuración se parte en `auth.config.ts` y `auth.ts` en lugar de tener un solo archivo?**

- Respuesta: porque el `proxy` corre en un entorno restringido donde no están disponibles todas las APIs de Node, y `bcrypt` y el cliente de base de datos las necesitan.
- Por qué: el `proxy` importa `auth.config.ts`, que por eso queda sin dependencias de Node; el proveedor de credenciales, que consulta la base y compara hashes, vive en `auth.ts`, usado solo desde Server Actions y Server Components.

**3. ¿Qué ventaja concreta tiene proteger las rutas en `proxy.ts` en lugar de comprobar la sesión dentro de cada página?**

- Respuesta: la ruta protegida no empieza a renderizarse si la visita no está autorizada, así que se evita trabajo de render y la regla vive en un solo lugar.
- Por qué: el `proxy` corre antes del render y su `matcher` limita qué rutas evalúa (el del curso excluye `api`, los estáticos de `_next` y los `.png`). Poner el control en cada página dispersa la regla y multiplica los lugares donde olvidarla.

**4. En el `authorize`, ¿por qué se devuelve `null` en vez de lanzar un error cuando las credenciales no coinciden?**

- Respuesta: porque `null` es la forma en que Auth.js entiende "no autenticado" y responde con el tipo de error `CredentialsSignin`, que la acción puede traducir a un mensaje.
- Por qué: un error lanzado desde `authorize` no es un ingreso fallido, es una falla del servidor. Lo que sí se propaga a propósito es el `throw` de la acción cuando el error no es de credenciales: por ahí viaja el control interno con el que Auth.js completa un ingreso exitoso.

**5. ¿Por qué el formulario de ingreso va envuelto en `<Suspense>`?**

- Respuesta: porque lee los *search params* (`callbackUrl`) con `useSearchParams`, y esa lectura suspende durante el render.
- Por qué: sin el límite de `Suspense`, la página entera queda pendiente de datos de la URL; con él, el resto del armazón se muestra y solo el formulario espera. Es el mismo patrón de streaming que se usa para cualquier componente que dependa de la request.

### 14.5 Así lo hace Vaqcrow

Vaqcrow **no usa Auth.js**. La autenticación es Supabase Auth con email y contraseña, y los roles (`PYME`, `INVERSOR`, `ADMIN`) salen del perfil verificado, nunca del formulario ni de los claims del token. Lo que sí coincide con el capítulo es la arquitectura: proxy para proteger rutas y una única función pura que decide el destino.

- `apps/web/src/proxy.ts`: el archivo que en Next 16 reemplazó a `middleware.ts`. Exporta `proxy`, lee la sesión de las cookies con `readProxySession` y delega la decisión en `gateRoute`. El `matcher` es un literal (Next lo lee estáticamente) y un test lo mantiene igual a `GATED_PATHS`.
- `apps/web/src/application/auth/route-gate.ts`: la regla, sin React ni dependencias de proveedor. `gateRoute(pathname, principal)` devuelve la ruta de destino o `null`, y la comparten el proxy del servidor y el `RouteGate` del cliente para que las dos capas no puedan discrepar.
- `apps/web/src/app/(auth)/login/page.tsx`: el equivalente del `app/login/page.tsx` del curso, con `searchParams` en su forma asíncrona (`role`, `returnTo`) y el formulario en `presentation/components/auth-screen`.
- `apps/web/src/state/session-store.ts`: el estado de sesión del cliente (Zustand, creado por montaje, nunca *singleton*). Guarda el rol y el nombre visible del principal, **no** el email ni el token.
- `apps/web/src/infrastructure/auth/`: los adaptadores que conectan el puerto `AuthSessionPort` con Supabase, del lado del navegador (`browser-auth-session.ts`) y del servidor (`server-session.ts`).

Una diferencia deliberada con el curso: allá el rol se deduce de la sesión de Auth.js, acá proviene de la fila de perfil del usuario y el formulario de ingreso exige que el selector de rol coincida con el verificado. Si alguien con cuenta de PyME elige «Soy inversor», no se guarda sesión y el mensaje lo dice explícitamente: es autorización negándose a confiar en un dato del cliente.

## Capítulo 15 — Metadatos: el título de la pestaña y la tarjeta al compartir

> [!info] Fuente
> Basado en [Adding Metadata](https://nextjs.org/learn/dashboard-app/adding-metadata) de Next.js Learn. Texto propio en español.

### 15.1 Qué vas a aprender

- Qué es un metadato y por qué no se ve, pero se nota: la pestaña del navegador, el resultado en un buscador y la tarjeta que aparece al compartir un enlace.
- Las dos vías de la Metadata API: exportar un objeto desde un `layout.tsx` o `page.tsx`, o dejar archivos con nombres reservados en `app/`.
- Cómo se hereda ese objeto entre segmentos de ruta y cómo `title.template` más `title.default` evitan repetir el nombre del producto página por página.
- Para qué sirve `metadataBase` cuando la imagen de la tarjeta se declara con una ruta relativa.
- Qué conviene ajustar respecto del capítulo si trabajás con Next 16: metadatos en streaming, `params` asíncronos y `viewport` fuera de `metadata`.

### 15.2 Conceptos

#### Qué es un metadato y dónde vive

Un metadato es información *sobre* la página, no contenido *de* la página: viaja en el HTML, casi siempre dentro de `<head>`, y el visitante no lo ve en el cuerpo. Lo leen otros sistemas: el navegador (para el título de la pestaña y el ícono), el buscador (para entender de qué trata el documento), la red social (para armar la vista previa de un enlace).

De ahí sus dos efectos visibles:

- **Pestaña y resultados de búsqueda.** El `<title>` es lo que aparece arriba en el navegador y como encabezado azul en un resultado; la `description` suele ser el párrafo gris de abajo. Un título genérico en todas las páginas hace que el buscador tenga que adivinar de qué trata cada una.
- **Cómo se ve un enlace compartido.** Sin Open Graph, al pegar una URL en un chat queda un enlace pelado; con Open Graph hay título, descripción e imagen.

> [!note] Un metadato no es una técnica de posicionamiento
> Tener buenos metadatos ayuda a que una página se entienda, pero no la empuja en un ranking por sí solo. El contenido y los enlaces pesan más.

#### Los cinco tipos que conviene reconocer

| Tipo | Qué genera | Para qué sirve |
| --- | --- | --- |
| Título | `<title>…</title>` | Pestaña y encabezado en resultados de búsqueda |
| Descripción | `<meta name="description" …>` | Resumen que suele acompañar al enlace |
| Palabras clave | `<meta name="keywords" …>` | Declaración de temas; ver la advertencia más abajo |
| Open Graph | `<meta property="og:title|description|image" …>` | Vista previa al compartir |
| Ícono | `<link rel="icon" …>` | Favicon de la pestaña y de los marcadores |

> [!warning] `keywords` ya no sirve para posicionar
> Google declaró hace años que ignora la meta `keywords`, y varios buscadores hicieron lo mismo. El capítulo la muestra porque forma parte del HTML clásico, no porque mueva la aguja: no pierdas tiempo manteniéndola al día.

#### Vía 1: exportar el objeto `metadata`

En el App Router alcanza con exportar una constante llamada `metadata` desde un `layout.tsx` o un `page.tsx`. Next lee ese objeto en el servidor y arma las etiquetas del `<head>`; vos no escribís `<meta>` a mano ni un componente de cabecera.

```tsx
// app/layout.tsx — adaptado del dashboard de vercel/next-learn (MIT)
import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Panel Acme",
  description: "El panel del curso de Next.js, construido con App Router.",
  metadataBase: new URL("https://next-learn-dashboard.vercel.sh"),
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es">
      <body>{children}</body>
    </html>
  );
}
```

Dos detalles del código de arriba que el capítulo escribe de otra forma:

- Se importa el **tipo** (`import type`) y no el valor: `Metadata` es una interfaz, y con `verbatimModuleSyntax` activo un `import` común la deja en el bundle como si existiera en runtime.
- El objeto se puede exportar desde un Server Component, pero no desde uno marcado con `"use client"`: la Metadata API se resuelve en el servidor.

#### Vía 2: archivos con nombre reservado

La segunda vía no lleva código: un archivo con el nombre correcto, en el lugar correcto, *es* el metadato. Next lo detecta durante el build y emite la etiqueta correspondiente.

| Archivo en `app/` | Etiqueta que produce | Notas |
| --- | --- | --- |
| `favicon.ico` | `<link rel="icon">` | Solo en la raíz de `app/` |
| `icon.png`, `icon.svg` | `<link rel="icon">` | Sirve en cualquier segmento, no solo en la raíz |
| `apple-icon.png` | `<link rel="apple-touch-icon">` | Ícono al guardar en pantalla de inicio |
| `opengraph-image.png` | `og:image` | Imagen de la tarjeta al compartir |
| `twitter-image.png` | `twitter:image` | Vista previa en X/Twitter |
| `robots.txt` | archivo estático | Reglas de rastreo; también existe `robots.ts` |
| `sitemap.xml` | archivo estático | Mapa del sitio; también existe `sitemap.ts` |

Las dos últimas filas son la parte más útil de esta tabla: `robots.ts` y `sitemap.ts` son *route handlers* que devuelven el archivo, así que podés generarlo a partir de una lista de posts o de campañas en vez de mantener el XML a mano.

#### Herencia entre segmentos

El App Router compone los metadatos como compone los layouts: cada segmento aporta lo suyo y lo que un hijo declara **reemplaza** el campo equivalente del padre. Por eso un `metadata` en `app/dashboard/invoices/page.tsx` pisa el título del layout raíz pero no su `description`.

Sin plantilla, cada página repite el nombre del producto:

```tsx
// app/dashboard/invoices/page.tsx — antes de la plantilla
export const metadata: Metadata = { title: "Facturas | Panel Acme" };
```

Si mañana cambia el nombre, hay que tocar todas las páginas. La solución es declararlo una vez en el segmento que envuelve a las demás:

```tsx
// app/layout.tsx — adaptado del dashboard de vercel/next-learn (MIT)
export const metadata: Metadata = {
  title: {
    template: "%s | Panel Acme",
    default: "Panel Acme",
  },
  description: "El panel del curso de Next.js, construido con App Router.",
  metadataBase: new URL("https://next-learn-dashboard.vercel.sh"),
};
```

Y cada página pasa a declarar solo su parte:

```tsx
// app/dashboard/invoices/page.tsx — con la plantilla del layout raíz
export const metadata: Metadata = { title: "Facturas" };
```

El `<head>` termina con `<title>Facturas | Panel Acme</title>`. Dos reglas que suelen confundir:

- `template` **no** se aplica al segmento que lo define, solo a sus descendientes. El título de la home sale de `default`.
- Si una página necesita escapar de la plantilla, puede exportar un `title` como objeto con su propio `absolute`.

#### `metadataBase`: la base de las URLs relativas

`og:image` tiene que ser una URL absoluta: el robot que arma la tarjeta no sabe en qué dominio vive la página. Si escribís `images: ["/opengraph-image.png"]`, Next necesita algo contra qué resolverlo, y eso es `metadataBase`.

Si no la declarás, Next resuelve contra un valor por defecto derivado del despliegue y emite un aviso durante el build; en un entorno local ese valor es `localhost`, y una tarjeta social que apunta a `localhost` no se ve. Declararla explícita una vez en el layout raíz cierra el tema:

```tsx
export const metadata: Metadata = {
  metadataBase: new URL("https://panel.example.com"),
  openGraph: { images: ["/opengraph-image.png"] },
};
```

#### `generateMetadata`: cuando los datos llegan después

Si el título depende de la fila que se está leyendo, en vez de una constante se exporta una función asíncrona. Recibe las mismas props que la página y devuelve el mismo objeto:

```tsx
// app/dashboard/invoices/[id]/page.tsx
import type { Metadata } from "next";

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const { id } = await params;
  const invoice = await fetchInvoiceById(id);
  return { title: invoice ? `Factura ${invoice.number}` : "Factura no encontrada" };
}
```

Dos cosas que el capítulo no muestra porque su dashboard no tiene rutas con datos dinámicos en metadatos:

- En Next 15 y 16, `params` y `searchParams` llegan como **Promise**: hay que `await` antes de leerlos.
- `generateMetadata` corre en el servidor y puede consultar la base, pero conviene que esa consulta esté cacheada o deduplicada, porque también la ejecuta la página.

> [!warning] Lo que cambió desde que se escribió el capítulo
> - **Metadatos en streaming.** Next renderiza la interfaz sin esperar a que `generateMetadata` termine y, cuando resuelve, agrega las etiquetas al `<body>`. Los rastreadores que ejecutan JavaScript e inspeccionan el DOM completo las leen igual; para los que solo leen HTML, Next detecta el User-Agent y espera antes de responder. Si necesitás desactivarlo, existe la opción `htmlLimitedBots` en `next.config.ts`.
> - **`viewport` y `themeColor` ya no van en `metadata`.** Esos campos están deprecados ahí: se declaran con el export `viewport` o con `generateViewport`, en el mismo archivo.
> - **`<title>` a mano en un `<head>` propio.** Sigue funcionando, pero pelea con la Metadata API: elegí una de las dos vías y sostenela.

### 15.3 Práctica: el dashboard

1. **Mover los dos archivos de imagen.** El proyecto del curso trae `favicon.ico` y `opengraph-image.jpg` en `public/`. Movelos a la raíz de `app/`: el nombre es el contrato, no hace falta importarlos ni referenciarlos en ninguna parte.
2. **Comprobar el resultado sin escribir código.** Levantá el servidor, abrí DevTools → Elements y buscá en `<head>` el `<link rel="icon">` y el `og:image`. Si no aparecen, el archivo no está en la raíz de `app/`.
3. **Declarar el objeto base.** En `app/layout.tsx`, exportá el `metadata` con `title`, `description` y `metadataBase` (el bloque de la sección de conceptos). Recargá: la pestaña ya muestra el nombre del panel.
4. **Ver la herencia en acción.** Agregá `export const metadata: Metadata = { title: "Facturas" }` en `app/dashboard/invoices/page.tsx`, entrá a `/dashboard/invoices` y mirá el `<title>` de la pestaña.
5. **Reemplazar por la plantilla.** Volvé al layout raíz y convertí `title` en `{ template: "%s | Panel Acme", default: "Panel Acme" }`; dejá la página de facturas con el título corto. La pestaña queda «Facturas | Panel Acme» y el nombre del producto vive en un solo archivo.
6. **Repetir el paso 4 en el resto del panel.** Este es el ejercicio que propone el capítulo, con el título que corresponde a cada ruta:

   | Archivo | `title` sugerido |
   | --- | --- |
   | `app/login/page.tsx` | `Ingresar` |
   | `app/dashboard/page.tsx` | `Resumen` |
   | `app/dashboard/customers/page.tsx` | `Clientes` |
   | `app/dashboard/invoices/create/page.tsx` | `Nueva factura` |
   | `app/dashboard/invoices/[id]/edit/page.tsx` | `Editar factura` |

7. **Cerrar con un build.** Corré `next build` y leé la salida: si falta una base para una URL relativa de imagen, Next lo avisa ahí y no en el navegador.

### 15.4 Preguntas de repaso

No hay quiz interactivo en este capítulo del curso (la página no trae preguntas), así que las siguientes son de elaboración propia sobre lo que el capítulo explica.

**1. ¿Dónde queda el metadato y quién lo lee, si el visitante no lo ve?**

- Respuesta: viaja dentro del HTML, normalmente en `<head>`, y lo consumen el navegador, los buscadores y las plataformas que arman la vista previa de un enlace.
- Por qué: es información *sobre* la página, no visible en el cuerpo; por eso sus efectos aparecen en la pestaña, en un resultado de búsqueda o en un chat.

**2. ¿Qué diferencia hay entre declarar `metadata` en el layout raíz y declararlo en una página?**

- Respuesta: lo del layout raíz alcanza a todo el subárbol; lo de la página pisa solo los campos que declara, y el resto se hereda.
- Por qué: la composición es por segmento, como los layouts. Un hijo no borra el objeto del padre, reemplaza las claves que repite.

**3. Con `title: { template: "%s | Panel Acme", default: "Panel Acme" }`, ¿qué título recibe la página que define la plantilla?**

- Respuesta: «Panel Acme», tomado de `default`; la plantilla no se aplica sobre sí misma.
- Por qué: `template` está pensada para los descendientes. Sin `default`, el segmento que la declara se quedaría sin título propio.

**4. ¿Para qué hace falta `metadataBase` si la imagen existe en `public/`?**

- Respuesta: porque `og:image` debe ser una URL absoluta y la ruta escrita en el objeto es relativa; `metadataBase` aporta el dominio.
- Por qué: quien arma la tarjeta no conoce el sitio. Sin base, Next resuelve contra un valor por defecto y una imagen que apunta a `localhost` no se muestra.

**5. Tenés una ruta dinámica y el título depende de la fila leída. ¿Objeto o función?**

- Respuesta: `generateMetadata`, una función asíncrona que recibe las props de la página y devuelve el objeto.
- Por qué: el objeto es estático y se evalúa sin datos. En Next 16, además, `params` llega como Promise y hay que esperarla antes de consultar.

### 15.5 Así lo hace Vaqcrow

Acá el capítulo se lee justamente porque falta: `apps/web` usa Next `^16.3.5` y **no declara metadatos** — no hay `export const metadata` ni `generateMetadata` en ningún archivo de `apps/web/src/app`, y tampoco hay `opengraph-image`, `robots.ts` ni `sitemap.ts`. La única parte del capítulo que el repo aplica es la vía de archivos.

- **El favicon sí, por convención.** `apps/web/src/app/icon.png` está al lado del `layout.tsx` raíz, y `apps/web/src/app/favicon.test.ts` lo fija: comprueba que el archivo exista y que sus primeros ocho bytes sean la firma PNG, para que nadie lo reemplace por un placeholder ni por un texto renombrado. Esa prueba es de la issue #478 y es un buen ejemplo de que la convención de archivos también se puede verificar sin abrir un `<head>`.
- **El `<head>` lo ocupa otra cosa.** `apps/web/src/app/layout.tsx` arma un `<head>` propio para el script que aplica el tema antes del primer pintado (guardado en `THEME_BOOTSTRAP`, con `try/catch` por si el almacenamiento no está disponible), y carga Geist y Geist Mono con `next/font/google`. Nada de eso impide sumar un `metadata`: Next combina las etiquetas que genera con las que ya están en el árbol.
- **Consecuencia visible.** Sin título declarado, la pestaña queda con el valor por defecto del framework en todas las rutas —incluidos `/blog`, `/campaigns/[id]` y `/admin`—, aunque cada pantalla tenga su encabezado en el cuerpo. Y al compartir un enlace no hay tarjeta: no hay `og:image` que mostrar.

Si algún día se agrega, el orden que propone este capítulo es el que menos trabajo cuesta: `metadataBase` y `title.template` en el layout raíz, títulos cortos por página, y una `opengraph-image` reutilizable para todo el sitio antes de pensar en imágenes por campaña.

## Capítulo 16 — Próximos pasos

> [!info] Fuente
> Basado en [Next Steps](https://nextjs.org/learn/dashboard-app/next-steps) de Next.js Learn. Texto propio en español.

### 16.1 Qué vas a aprender

- Qué quedó construido al terminar los quince capítulos anteriores y en qué cuatro bloques se ordena lo aprendido.
- Para qué sirve cada recurso oficial que el curso recomienda al cerrar, y cuál conviene abrir primero según lo que necesites.
- Qué te da una plantilla oficial y qué decisión sigue siendo tuya aunque la clones.
- Qué cambió en Next.js 16 respecto de lo que muestra el curso, para no copiar una convención que ya fue renombrada.
- Cómo pasar del dashboard de ejemplo a un proyecto propio sin volver al principio.

### 16.2 Conceptos

El curso no termina con una API nueva: termina con un mapa. El dashboard de facturas que fuiste armando toca casi todas las decisiones que vas a volver a tomar en tu próximo proyecto, así que conviene mirarlo como un resumen ejecutivo del recorrido antes de saltar a otra cosa.

#### El mapa de lo que quedó construido

Cuatro bloques, en el orden en que se apoyan uno sobre otro:

| Bloque | Lo que ya sabés hacer | Capítulos |
| --- | --- | --- |
| Rutas y UI | Layouts anidados, páginas, segmentos dinámicos, `Link` con prefetch, CSS y fuentes optimizadas | 1–4 |
| Datos | Pedir datos en el servidor, elegir entre render estático y dinámico, hacer streaming, buscar y paginar | 5–9 |
| Mutaciones | Server Actions, validación de entrada, invalidación de caché, manejo de errores y `not-found` | 10–12 |
| Calidad | Accesibilidad, autenticación con rutas protegidas, metadata para compartir | 13–15 |

Si algo de la columna del medio no te sale de memoria, ese es el capítulo al que conviene volver: los dos últimos bloques dependen de haber entendido cómo el servidor arma el HTML y cuándo lo vuelve a armar.

#### Documentación, plantillas y repositorio: para qué sirve cada recurso

El cierre del curso recomienda cinco sitios, y no se usan igual:

- **[Documentación](https://nextjs.org/docs)**: es referencia, no novela. Se consulta por página concreta cuando ya sabés qué API buscás. Un detalle útil de la versión actual: cada página se puede pedir como Markdown agregando el encabezado `Accept: text/markdown`, y `/docs/llms.txt` es el índice pensado para que un asistente o un script recorran la documentación completa.
- **[Plantillas](https://vercel.com/templates/next.js)**: proyectos ya cableados (panel de administración, comercio, blog, chatbot, galería). Sirven para ver cómo alguien resolvió la estructura de carpetas, la autenticación y el despliegue en un caso parecido al tuyo.
- **[Repositorio de Next.js](https://github.com/vercel/next.js)**: el lugar donde mirar cuando la documentación no alcanza, sobre todo los tests y los ejemplos dentro de `examples/`.
- **[YouTube](https://www.youtube.com/@VercelHQ)** y **[Reddit](https://www.reddit.com/r/nextjs/)**: novedades y discusión. Sirven para enterarte de un cambio, nunca para confirmarlo; la confirmación está en la documentación o en el código.

> [!tip] Un orden que funciona
> Si dudás por dónde seguir: documentación para lo que ya conocés, plantilla cuando el problema es de estructura, repositorio cuando la respuesta no aparece en ninguno de los dos.

#### Qué te da una plantilla y qué sigue siendo tu decisión

Clonar una plantilla oficial resuelve la parte aburrida: la configuración de TypeScript, el Tailwind armado, el formulario de ingreso, el cliente de base de datos, los scripts de despliegue y una estructura de carpetas coherente. Eso son horas de trabajo que no vas a repetir.

Lo que no te da es el criterio. La plantilla no sabe cuál de tus pantallas puede ser estática, dónde tiene que caer el límite entre componente de servidor y de cliente, ni cada cuánto hay que invalidar una caché. Tampoco te dice si tu caso necesita streaming o si una consulta rápida ya resuelve la espera.

Una forma acotada de usar una plantilla que no te vuelve dependiente de ella: clonarla, leer el `app/` completo una vez, anotar qué decisiones tomó y por qué, y después escribir tu proyecto con tu propia estructura. Si empezás editando la plantilla a mano sin haberla leído, terminás con una app que no podés explicar.

> [!note] El consejo con el que cierra el curso
> La recomendación final es simple: seguir aprendiendo construyendo. No hay un capítulo siguiente que reemplace haber tomado una idea chica, con datos reales, y llevarla hasta una URL que puedas abrir.

#### Los renombres de Next.js 16 que invalidan tutoriales viejos

El curso y buena parte de los tutoriales que circulan son anteriores a Next.js 16, y hay al menos un cambio de nombre que rompe la copia literal:

> [!warning] `middleware.ts` pasó a llamarse `proxy.ts`
> En Next.js 16 la convención de archivo `middleware` quedó **deprecada y renombrada a `proxy`**, y la función exportada se llama `proxy(request)`. Un tutorial que te pide crear `middleware.ts` en la raíz del proyecto te está dando una convención vieja: la documentación vigente ([`proxy.js`](https://nextjs.org/docs/app/api-reference/file-conventions/proxy)) indica crear `proxy.ts` al mismo nivel que `app/`. El `matcher` y el resto de la configuración no cambian.

El archivo nuevo tiene la misma forma que el viejo, con otro nombre de exportación:

```ts
// src/proxy.ts
import { NextResponse, type NextRequest } from "next/server";

export function proxy(request: NextRequest) {
  // leer la sesión, decidir, devolver redirect o next
  return NextResponse.next({ request });
}

export const config = { matcher: ["/panel/:path*"] };
```

El otro hábito que conviene adoptar antes de seguir cualquier ejemplo: cuando una página de la documentación tiene un botón *View Markdown*, ese Markdown es la versión que podés citar, comparar y guardar. Para lo que cambió entre versiones, la guía de [Upgrading](https://nextjs.org/docs/app/guides/upgrading) es el lugar correcto, no un hilo de Reddit.

#### Del dashboard de ejemplo a tu proyecto propio

Una secuencia que evita el tutorial infinito:

1. Elegí un caso chico y real: una lista, un detalle, un formulario. Nada más.
2. Armá la ruta y el layout primero, con datos de prueba. Que se vea antes de que funcione del todo.
3. Pasá los datos al servidor y decidí por pantalla si va estática o dinámica; recién después medí si hace falta streaming.
4. Sumá una mutación con su validación y su invalidación. Si no invalidás, vas a ver el bug en vivo, y eso enseña más que el capítulo.
5. Al final, accesibilidad, autenticación y metadata, que son las tres cosas que se postergan siempre y cuestan el doble cuando la app ya creció.

### 16.3 Preguntas de repaso

Este capítulo de cierre no trae cuestionario en el curso original, así que las preguntas son propias y apuntan a lo que viene después.

**1. ¿En qué se diferencian leer la documentación como referencia y seguirla como tutorial?**
- Respuesta: como referencia se entra por una página concreta, con una API ya identificada en la cabeza. Como tutorial se lee de corrido y se copia el orden de otro.
- Por qué: el App Router tiene muchas combinaciones válidas (estático o dinámico, servidor o cliente, Server Action o Route Handler) y ninguna secuencia lineal te dice cuál corresponde a tu pantalla. La referencia te ayuda a decidir; el tutorial decide por vos.

**2. Clonás la plantilla del panel de administración. ¿Qué te llevás y qué tenés que poner vos?**
- Respuesta: te llevás la configuración, la autenticación, la estructura de carpetas y el despliegue. Ponés vos el criterio: qué se renderiza estático, dónde va el límite servidor/cliente y cuándo se invalida.
- Por qué: la plantilla resuelve el andamiaje, que es genérico, y no describe tu producto. Las decisiones de render dependen de los datos concretos de tu app.

**3. Un tutorial te pide crear `middleware.ts`. ¿Qué hacés?**
- Respuesta: uso `proxy.ts` al mismo nivel que `app/`, con la función `proxy(request)`. La convención `middleware` está deprecada y renombrada desde Next.js 16.
- Por qué: el tutorial describe una versión anterior del framework. Copiar el nombre viejo te deja con un archivo que la versión instalada trata como legado, y con un `matcher` que parece no ejecutarse.

**4. ¿Por qué el orden sugerido decide estático o dinámico antes de evaluar streaming?**
- Respuesta: porque primero hay que saber cuándo se arma el HTML; el streaming solo reparte en el tiempo una espera que ya existe.
- Por qué: si la pantalla puede ser estática, no hay espera que repartir. Sumar Suspense y skeletons a una ruta estática agrega piezas de interfaz sin resolver nada.

**5. Terminaste el curso y querés empezar tu proyecto. ¿Cuál es el primer paso que evita el tutorial infinito?**
- Respuesta: elegir un caso chico y real, armar la ruta y el layout con datos de prueba, y recién entonces mover los datos al servidor.
- Por qué: el recorrido del curso funciona porque cada capítulo agrega una capa sobre algo que ya anda. Repetir ese orden en tu app te da siempre una pantalla que se puede abrir, aunque todavía le falte la mitad.

### 16.4 Así lo hace Vaqcrow

Este capítulo no enseña una API, así que la comparación sirve para otra cosa: qué de todo lo que propone el curso **no** adoptó Vaqcrow, y por qué. Todo lo que sigue está verificado sobre `apps/web` (Next `^16.3.5`, React `^19.3.0`).

**Lo que sí se adoptó**

- **Tailwind y fuentes optimizadas**: `@tailwindcss/postcss` y `tailwindcss` `^4.3.3` en `apps/web/package.json`; `apps/web/src/app/layout.tsx` carga Geist con `next/font/google`, que self-hostea en el build.
- **Imágenes de `next/image`**: `apps/web/src/presentation/components/campaign-card.tsx`, `landing/featured-campaign.tsx`, `portfolio/portfolio-position-card.tsx` y `campaign-detail/campaign-detail-view.tsx`.
- **La convención nueva de Next 16**: `apps/web/src/proxy.ts` exporta `proxy(request)` y lleva el `matcher` de las rutas con sesión (`/portfolio`, `/company`, `/reports`, `/login`, `/signup`). Es exactamente el renombre que advierte el capítulo, aplicado en el repo.

**Lo que no se adoptó, con el motivo**

- **Server Actions y `revalidatePath`**: cero apariciones en `apps/web/src`. El backend es un servicio aparte (`apps/api`, Fastify + Supabase) y `.dependency-cruiser.cjs` mantiene las dos apps aisladas, así que una acción de servidor tendría que hablar por HTTP igual que el resto del front; suma una capa sin quitar ninguna. Las mutaciones van por `apps/web/src/infrastructure/http/axios-http-client.ts` y se refrescan con `mutate()` de SWR.
- **El cliente `postgres` y los scripts de seed del curso**: `apps/web` no tiene esa dependencia ni acceso a base de datos. La persistencia vive en `apps/api/src/infrastructure/adapters/` y en `supabase/migrations/`, con RLS y grants explícitos.
- **La autenticación del capítulo 14 (NextAuth u equivalente)**: no figura en `apps/web/package.json`. El front usa `@supabase/ssr`, lee la cookie de sesión en `proxy.ts` y comparte las reglas de `gateRoute` (`apps/web/src/application/auth/route-gate.ts`) entre servidor y cliente.
- **La Metadata API del capítulo 15**: `apps/web/src` no tiene ningún `export const metadata` ni `generateMetadata`, y tampoco hay `route.ts`. El título y los datos para compartir todavía no se resuelven con la API del framework; es una deuda conocida, no una decisión de diseño.
- **Las plantillas oficiales como punto de partida**: la interfaz sale del diseño registrado en `docs/design/demo-ui.md` y sus pantallas en `docs/design/template/`, no del panel de administración de las plantillas de Vercel.

> [!warning] Un límite que conviene decir
> El capítulo recomienda el ecosistema de plantillas y despliegue de Vercel. Acá la API se despliega con el `railway.json` de la raíz, mientras que el despliegue web en Vercel **no se verificó**. Ese tramo no es un paso que este repo tenga probado.

Seguir aprendiendo, con el criterio del cierre: la [documentación](https://nextjs.org/docs) como referencia, la guía de [Upgrading](https://nextjs.org/docs/app/guides/upgrading) cuando cambies de versión mayor, y una pantalla propia antes que un capítulo más.

## Cierre

Si algo se aprende de recorrer los 17 capítulos es que el App Router no se entiende por partes sueltas: el servidor por defecto, el caché, el streaming, los límites de error, la autenticación y los metadatos se explican entre sí, y cada uno cambia lo que hacen los otros. La recomendación práctica es la del último capítulo: en vez de un tutorial más, cambiá una pantalla de tu proyecto y volvé a la documentación de Next.js cada vez que una versión mayor mueva algo de lugar —`middleware.ts` y `proxy.ts` son el ejemplo más reciente de que eso pasa—.

## Autoría

Pensado por Ariel Duarte. Redactado y mejorado con AI.

El índice y los ejercicios provienen de [Next.js Learn](https://nextjs.org/learn), de Vercel; el código de la práctica del dashboard, de [vercel/next-learn](https://github.com/vercel/next-learn), bajo licencia MIT.
