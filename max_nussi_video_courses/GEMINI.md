# max_nussi_video_courses Instructions

This is a [Lucky](https://luckyframework.org) framework project written in Crystal.

## Architecture & Conventions

- **Actions (`src/actions/`):** HTTP request handlers. Inherit from `BrowserAction`, `ApiAction`, or `AuthAction`. Keep actions thin.
- **Pages (`src/pages/`):** HTML templates using Lucky's DSL.
- **Components (`src/components/`):** Reusable UI components.
- **Models (`src/models/`):** Database models (Avram).
- **Operations (`src/operations/`):** Database mutations and validations. Move complex logic here.
- **Queries (`src/queries/`):** Type-safe database queries. Prefer these over raw SQL.
- **Serializers (`src/serializers/`):** JSON response formatting.

## Tailwind CSS

This project uses **Tailwind CSS v4** via a custom PostCSS plugin for the Bun-based asset pipeline.

- **Main CSS:** `src/css/app.css`
- **Configuration:** Tailwind v4 is CSS-first. Customizations should be done in `src/css/app.css` using CSS variables or Tailwind directives.
- **Scanning:** Tailwind is configured to scan all `.cr` files in `src/` for utility classes via the `@source` directive in `app.css`.
- **Pipeline:** A custom PostCSS plugin is located at `config/plugins/postcss.js` and registered in `config/bun.json`.

## Best Practices

- Follow naming conventions: `SomeAction`, `SomePage`, `SomeOperation`.
- Ensure components are modular and reusable.
- Put business logic in Operations or dedicated service classes, not in Actions or Models.

## Development Workflow

- Run `script/setup` for initial setup.
- Use `lucky dev` to start the development server.
- Use `docker compose up` if using the Docker environment.

## Testing

- Specs are located in the `spec/` directory.
- Run tests with `crystal spec`.
