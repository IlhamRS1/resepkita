---
name: Culinary Companion
colors:
  surface: '#fcf9f8'
  surface-dim: '#dcd9d9'
  surface-bright: '#fcf9f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f2'
  surface-container: '#f0eded'
  surface-container-high: '#eae7e7'
  surface-container-highest: '#e5e2e1'
  on-surface: '#1b1c1c'
  on-surface-variant: '#564334'
  inverse-surface: '#303030'
  inverse-on-surface: '#f3f0ef'
  outline: '#8a7362'
  outline-variant: '#ddc1ae'
  surface-tint: '#914c00'
  primary: '#914c00'
  on-primary: '#ffffff'
  primary-container: '#ff8a00'
  on-primary-container: '#613100'
  inverse-primary: '#ffb77f'
  secondary: '#006e1c'
  on-secondary: '#ffffff'
  secondary-container: '#91f78e'
  on-secondary-container: '#00731e'
  tertiary: '#006590'
  on-tertiary: '#ffffff'
  tertiary-container: '#00b3fc'
  on-tertiary-container: '#004260'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdcc4'
  primary-fixed-dim: '#ffb77f'
  on-primary-fixed: '#2f1500'
  on-primary-fixed-variant: '#6f3900'
  secondary-fixed: '#94f990'
  secondary-fixed-dim: '#78dc77'
  on-secondary-fixed: '#002204'
  on-secondary-fixed-variant: '#005313'
  tertiary-fixed: '#c8e6ff'
  tertiary-fixed-dim: '#88ceff'
  on-tertiary-fixed: '#001e2e'
  on-tertiary-fixed-variant: '#004c6d'
  background: '#fcf9f8'
  on-background: '#1b1c1c'
  surface-variant: '#e5e2e1'
typography:
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
  headline-lg-mobile:
    fontFamily: Plus Jakarta Sans
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 30px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 20px
  gutter: 16px
  stack-sm: 4px
  stack-md: 12px
  stack-lg: 24px
---

## Brand & Style
The design system is centered around a **friendly, appetizing, and helpful** persona, designed to make home cooking feel accessible and joyful. It utilizes a **Corporate / Modern** foundation mixed with **Soft Minimalism** to ensure the high-quality food photography remains the focal point. 

The visual language emphasizes warmth through a vibrant primary palette and approachability through generous corner radii. The UI avoids sharp edges and intimidating layouts, favoring a clean, breathable interface that guides the user through the culinary process with ease and clarity.

## Colors
The color strategy is "Appetite First." The primary color is a vibrant **Zesty Orange (#FF8A00)**, used for critical actions and brand moments to stimulate hunger and energy. A secondary **Fresh Green (#4CAF50)** is utilized for secondary functional tasks (like manual input) and to denote freshness.

Neutrals are kept soft; true black is avoided in favor of a deep **Charcoal (#212121)** for text to reduce eye strain, while light greys define subtle boundaries and surface separations.

## Typography
This design system employs **Plus Jakarta Sans** across all levels. This typeface was chosen for its modern, geometric structure and its friendly, open counters which maintain high legibility even at smaller sizes in ingredient lists.

- **Headlines:** Bold and impactful to establish a clear information hierarchy.
- **Body:** Set with generous line-height to ensure recipes are easy to read while cooking.
- **Labels:** Medium to Semi-Bold weights are used for UI metadata (time, difficulty, portions) to ensure they stand out against imagery.

## Layout & Spacing
The layout follows a **Fluid Grid** model with a focus on mobile-first interaction. 
- **Margins:** A standard 20px horizontal margin is applied to all main containers.
- **Gutter:** A 16px gutter is used between cards in a grid and between adjacent list elements.
- **Rhythm:** Vertical spacing relies on an 8px base unit. Sections are typically separated by 24px or 32px to provide high visual breathing room, emphasizing the "clean" aesthetic.
- **Safe Areas:** On detail screens, imagery often bleeds to the top, requiring dynamic padding for status bars and navigation icons.

## Elevation & Depth
Depth is created through **Ambient Shadows** and **Tonal Layers**. 
- **Cards:** Use a very soft, diffused shadow (Offset: 0, 4; Blur: 12; Opacity: 6% Black) to lift them slightly from the #FFFFFF or #F5F5F5 background.
- **Navigation:** Bottom navigation bars use a subtle top-border or a very light shadow to indicate they sit above the content.
- **Modals/Drawers:** Use a high-elevation shadow and a semi-transparent dark backdrop (40% opacity) to focus the user's attention.

## Shapes
The shape language is a defining characteristic of the design system. It uses a **Rounded (Level 2)** approach to reinforce the friendly brand personality.
- **Standard Elements:** Buttons and small chips use a 12px-16px radius.
- **Containers:** Large cards (Recipe cards, Category cards) use a **24px radius** (`rounded-xl` equivalent) to create a soft, modern look.
- **Images:** Always follow the container's radius for a cohesive, nested appearance.
- **Selection Indicators:** Small indicators (like pagination dots) use a fully circular (pill) shape.

## Components
- **Buttons:** Primary buttons are solid #FF8A00 with white text, featuring 16px rounded corners. Height is standardized at 48px or 56px for touch-friendly targets.
- **Chips:** Used for ingredients or categories. Outlined with a light grey border or filled with a very light version of the primary color. Corners are fully rounded (pill-shaped).
- **Cards:** White backgrounds with 24px corner radius and subtle ambient shadows. Content inside cards should have consistent 12px internal padding.
- **Input Fields:** Search and ingredient inputs use a light grey background (#F5F5F5) with a 12px radius, keeping the interface feeling "soft."
- **Icons:** A dual-style approach is used. **Outlined** icons for inactive states or secondary actions; **Filled** icons in the primary color (#FF8A00) for active navigation states.
- **Ingredient Items:** Clean list items with small, circular icon containers or thumbnails to the left, followed by label-weight text.