---
name: motion-stack
description: Build animated, scroll-driven React sites with GSAP, Lenis smooth scroll and React Bits wired into one animation loop. Use for any animated landing page, hero or section in React.
---
- Setup: `npm i gsap @gsap/react lenis`. New app: Vite react-ts + Tailwind v4 (@tailwindcss/vite) and an `@/*` alias in vite.config, tsconfig.json and tsconfig.app.json (shadcn reads the root one).
- `src/lib/gsap.ts` runs `gsap.registerPlugin(useGSAP, ScrollTrigger, SplitText)` once and re-exports them; import GSAP only from there. Every GSAP plugin is free in the `gsap` package.
- One Lenis per page: `<ReactLenis root ref={lenisRef} options={{ autoRaf: false, anchors: true }}>` from `lenis/react`, plus `import 'lenis/dist/lenis.css'`. Never add a second one.
- There, a useEffect adds `(t) => lenisRef.current?.lenis?.raf(t * 1000)` to `gsap.ticker`, calls `gsap.ticker.lagSmoothing(0)` and removes it on cleanup; add `useLenis(ScrollTrigger.update)`.
- Reduced motion: use `{ autoRaf: false, smoothWheel: false, anchors: { immediate: true } }` instead, and turn pins and large motion off with `gsap.matchMedia()`.
- Animate in `useGSAP(fn, { scope: ref })` (see gsap-react, gsap-scrolltrigger). Scroll from code: `useLenis()?.scrollTo('#id')`. Inner scrollers: `data-lenis-prevent`.
- Tailwind v4 `scale-*`/`translate-*`/`rotate-*` stack with GSAP transforms: never both on one element. Arabic text in SplitText: split words or lines, never chars.
- React Bits catalog with CLI names: https://raw.githubusercontent.com/DavidHDev/react-bits/main/public/llms.txt. Pick the variant that matches the project, e.g. `-TS-TW`.
- Add one: put `"registries": {"@react-bits": "https://reactbits.dev/r/{name}.json"}` in components.json, run `npx shadcn@latest add @react-bits/<Name>-TS-TW`.
- If blocked (reactbits.dev, ui.shadcn.com): baseColor "" in components.json, add `https://raw.githubusercontent.com/DavidHDev/react-bits/main/public/r/<Name>-TS-TW.json`, then restore it.
