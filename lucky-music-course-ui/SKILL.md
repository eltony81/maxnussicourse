---
name: lucky-music-course-ui
description: Scaffolding for high-quality, UI-focused music video course features using Lucky (Crystal) and Tailwind CSS v4. Includes granular progress tracking data models and premium 'Dark & Amber' UI components.
---

# lucky-music-course-ui

This skill provides specialized workflows and assets for building premium music education platforms.

## Core Workflows

### 1. Data Modeling for Progress Tracking
When the user wants to add "lessons" or track "progress":
1.  Read [references/data_modeling.md](references/data_modeling.md).
2.  Generate the migrations for `Lesson` and `LessonCompletion`.
3.  Update the models and add the `progress_percentage` logic.

### 2. Premium Dark UI Theme
When starting a new UI feature or refining the visual appeal:
1.  Read [references/ui_theme.md](references/ui_theme.md).
2.  Inject the Tailwind v4 variables into `src/css/app.css`.
3.  Apply the "Shadow Glow" and "Premium Card" patterns to Lucky components.

### 3. Lucky HTML DSL Standards
When writing or modifying Lucky components and pages:
1.  **NEVER** use closing HTML tags like `</div>`, `</span>`, `</section>`, etc.
2.  Lucky uses a Crystal DSL where blocks (`do...end`) represent nested content.
3.  Self-closing tags (like `div`, `span`, `br`) are methods. If they have content, use a block.
4.  **Error Prevention:** Using raw HTML closing tags inside a Lucky method will cause unexpected token errors. Always use `end`.

### 4. Lucky Component Blueprints
Use the following assets as templates for new components:
- `assets/progress_bar.cr.txt`: A reusable progress bar component.
- `assets/lesson_list.cr.txt`: A sidebar/list for lesson navigation with status indicators.
- `assets/course_card.cr.txt`: A premium dashboard card for course previews.

## Usage Tips
- Always check if `Shared::ProgressBar` is already mounted before adding a new one.
- Use the `brand-primary` (Amber) color for all progress-related indicators to maintain the premium music aesthetic.
- When rendering `LessonList`, ensure you pass the list of `completed_lesson_ids` for the current user to show the checkmarks.
