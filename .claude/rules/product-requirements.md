# Product requirements

Every artboard in the design phase and every line of theme code must meet these. This file loads automatically in every session.

---

## Accessibility

Minimum requirement: WCAG 2.2 AA. Also account for the European Accessibility Act.

**Contrast**
- 4.5:1 for standard text.
- 3:1 for large text.
- 3:1 for components and informative graphics.

**Focus and keyboard**
- Focus always visible and never hidden behind a sticky header, sticky add to cart or cookie banner.
- Consistent keyboard navigation and logical reading order.

**Target size**
- 44 × 44 px as the goal, never below 24 × 24 px.
- Adequate spacing between interactive elements.

**Alternative interactions**
- A click alternative for every drag interaction (carousel, price slider, zoom).
- Alternatives to hover-only or gesture-only interactions.
- Alternatives to animation; nothing that flashes.

**Color and content**
- Information never conveyed by color alone.
- Explicit labels.
- Text alternatives for informative images.

**Errors and forms**
- Clear, contextual error messages.
- No re-entering data the user has already provided.
- Authentication without cognitive tests.

**Zoom and navigation**
- Readable at 200% zoom and reflow at 320 px.
- Help and contact always in the same place.

**Complex components**
- Accessible handling of modals, drawers, dropdowns, mega menus, tabs, accordions and carousels.

---

## Responsive

- Mobile First, fluid layouts.
- Content-driven breakpoints.
- Consistent hierarchy across devices.
- Optimized touch interactions.
- Adapted navigation, filters, search, galleries and product grids.
- Handling of very long content.
- Support from smartphone to ultrawide.

---

## E-commerce UX

- Product imagery at the center.
- Clear hierarchy of commercial information; prices and promotions stand out.
- Recognizable primary and secondary CTAs.
- Intuitive variant selection, including unavailable combinations.
- Clear availability.
- Transparent shipping, returns, taxes and costs before checkout.
- Immediate feedback on add to cart.
- Understandable search, filters and sorting.
- Handling of sold-out products, discounted products and products with many variants.
- Unit prices where the product is sold by weight or volume.
- Where EU price rules apply (dev/BRIEF.md): every discount shows the lowest price of the previous 30 days.
- Variants or products that can't ship to the visitor's market are flagged before add to cart.
- Empty states that offer a next step.
- Contextual, non-intrusive cross-sell and up-sell.
- Balance between brand storytelling and selling.
- **No dark patterns:**
  - no fake countdowns or fake scarcity;
  - nothing added to the cart without consent;
  - no confirmshaming;
  - in the cookie banner, "Reject" gets the same prominence as "Accept".
