# UX Best Practices Checklist

Follow these guidelines to ensure a high-quality user experience.

## 1. Interaction Design
- **Buttons:** Size should be at least 44x44px for mobile. Labels should be action-oriented (e.g., "Create Account" not "Submit").
- **Inputs:** Use appropriate input types (`email`, `tel`, `url`). Provide real-time validation feedback.
- **Loading States:** Show skeletons or spinners for async actions to prevent "frozen" UI feeling.

## 2. Accessibility (A11y)
- **Contrast:** Text should meet WCAG AA standards (4.5:1 ratio).
- **Semantics:** Use `h1`-`h6` in order. Never skip levels.
- **ARIA:** Use `aria-label` for icon-only buttons. Ensure form fields are linked to labels via `id` and `for`.

## 3. Typography & Copy
- **Readability:** Aim for 45-75 characters per line (line length).
- **Hierarchy:** Use no more than 3 distinct font sizes/weights per page.
- **Tone:** Keep instructions concise and encouraging. Avoid technical jargon unless targeting developers.

## 4. Navigation
- **Breadcrumbs:** Helpful for deep hierarchies (e.g., Course > Module > Lesson).
- **Active State:** Clearly highlight the current page in the menu.
- **Search:** Provide a search bar if content exceeds 20 items.

## 5. Performance
- **Image Optimization:** Use responsive images (`srcset`) and modern formats (WebP).
- **Critical Path:** Load essential styles first; defer non-critical JS.
