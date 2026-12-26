# Web design workflow

Notes distilled from a personal PDF guide ("Claude Code Website Mastery Blueprint"). The guide's marketing claims (build times, agency income) are not verified here; the workflow itself is a reasonable checklist.

1. **Skills first.** Install a design skill layer (`ui-ux-pro-max`, `impeccable`, `hallmark`) so output has hierarchy and a design system, not defaults.
2. **Components.** Use 21st.dev (via the `21st` plugin) for hero, nav, pricing and testimonial sections instead of hand-rolling them.
3. **Motion.** Add Framer Motion (`npm i framer-motion`) or GSAP (`gsap-*` skills) deliberately: fade-in hero, staggered features, card hover, micro-interactions on CTAs.
4. **Prompt with a brief**, not "build me a website":
   - audience, goal, style references, requirements (theme, responsiveness, motion), components to use
5. **Page structure.** Hero → social proof → problem → solution → features → testimonials → CTA → footer.
6. **Per-section test.** Does it answer: why trust you, why care, why act now?
7. **Verify.** Run the site, check mobile widths, and use the testing skills (`playwright-best-practices`, `webapp-testing`) before shipping.
