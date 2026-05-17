# Premium Music UI Theme (Dark & Amber)

This reference defines the CSS variables and Tailwind v4 configurations for a premium, high-contrast music education theme.

## 1. Tailwind v4 Variables
Add these to `src/css/app.css` under `@theme`:

```css
@theme {
  --color-brand-primary: #f59e0b; /* Amber 500 */
  --color-brand-secondary: #78350f; /* Amber 900 */
  --color-bg-dark: #0f172a; /* Slate 950 */
  --color-bg-card: #1e293b; /* Slate 800 */
  
  --font-display: "Montserrat", sans-serif;
  
  --shadow-glow: 0 0 15px rgba(245, 158, 11, 0.4);
}
```

## 2. Utility Patterns (Lucky DSL)

### Premium Card
```crystal
div class: "bg-bg-card border border-slate-700 rounded-xl overflow-hidden shadow-xl hover:shadow-glow transition-all duration-300" do
  # Content goes here
end
```

### Progress Glow
```crystal
div class: "h-2 w-full bg-slate-700 rounded-full overflow-hidden" do
  div class: "h-full bg-brand-primary shadow-glow transition-all duration-500", style: "width: 75%"
end
```

## 3. Interaction Design
- **Active State:** Use `text-brand-primary` and `border-brand-primary`.
- **Hover:** Slight scale and `shadow-glow`.
- **Incomplete:** Low opacity slate colors.
