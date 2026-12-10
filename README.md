# ApiFoodShareBook

ApiFoodShareBook is the Rails API backend for FoodShareBook, a recipe-sharing
application whose current client is a native Android app. It provides a
versioned REST API for user login and management, dishes, ingredients, measures,
and the associations used to compose recipes. It also exposes role and
permission resources. The data model includes saved-dish and list-related
records, although those records are not all exposed through API routes.

## Current functionality

- Authenticate users with email and password and return a JWT for requests
  requiring authentication.
- List, view, create, update, and delete dishes and ingredients where the
  corresponding route and controller action are available.
- Manage dish ingredients, ingredient measures, and measurement units.
- Read and manage roles, permissions, permission types, and user permissions.
- Search collection resources with Ransack and return pagination metadata.

The Android client is maintained separately in the `FoodShareBook` project.
It uses the API for login, dishes, and ingredients. The app's API base URL is
configured in its `Constants.kt` file; see that project's README for local
Android setup and connection notes.

## Tech stack

- Ruby 3.3.1 (`.ruby-version` and `Gemfile`)
- Rails 7.0.2.2, API-only mode
- PostgreSQL
- Puma
- JWT authentication, with BCrypt password hashing
- ActiveModelSerializers, Ransack, API Pagination, and WillPaginate

## Run locally

### Prerequisites

- Ruby 3.3.1 and Bundler
- PostgreSQL running locally
- A PostgreSQL role that can create databases

From the repository root, configure the local database connection. These
environment variables match the settings read by `config/database.yml`; set
the username and password to match your local PostgreSQL installation:

```sh
export POSTGRES_HOST=localhost
export POSTGRES_PORT=5432
export POSTGRES_USER="$(whoami)"
export POSTGRES_PASSWORD=
```

If PostgreSQL requires a password, set `POSTGRES_PASSWORD` to that password.
The config file is ignored by Git, so create `config/database.yml` if it is
missing:

```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: <%= ENV.fetch("RAILS_MAX_THREADS", 5) %>
  host: <%= ENV["POSTGRES_HOST"] %>
  port: <%= ENV.fetch("POSTGRES_PORT", 5432) %>
  username: <%= ENV.fetch("POSTGRES_USER", ENV.fetch("USER")) %>
  password: <%= ENV["POSTGRES_PASSWORD"] %>

development:
  <<: *default
  database: api_food_share_book_development

test:
  <<: *default
  database: api_food_share_book_test
```

The API signs JWTs with `Rails.application.secrets.secret_key_base`. Generate a
local key and keep it out of source control:

```sh
export SECRET_KEY_BASE="$(ruby -rsecurerandom -e 'puts SecureRandom.hex(64)')"
```

Create `config/secrets.yml` if it is missing. This file is also ignored by Git:

```yaml
development:
  secret_key_base: <%= ENV.fetch("SECRET_KEY_BASE") %>

test:
  secret_key_base: <%= ENV.fetch("SECRET_KEY_BASE") %>
```

Install the gems, prepare the development database, and start the API:

```sh
bundle install
bin/rails db:prepare
bin/rails server -p 5000
```

The API is then available at `http://localhost:5000/api/v1`. Keep the database
and secret environment variables set in the terminal session running Rails.
When opening a new terminal, export them again.

> **Seed data:** `db/seeds.rb` includes sample ingredients and dishes along
> with the initial roles, users, and measures. Run `bin/rails db:seed` once on a
> fresh database; the script creates records directly and is not designed to be
> rerun against an already seeded database.

## API overview

Routes are versioned under `/api/v1`. Common resource endpoints include:

- Users: `/users` and `/users/login`
- Dishes: `/dishes`
- Ingredients: `/ingredients`
- Measures: `/measures`
- Recipe associations: `/dish_ingredients` and `/ingredient_measures`
- Roles and permissions: `/roles`, `/permissions`, `/permission_types`, and
  `/user_permissions`
- Current-user data: `/users/current_user_data`

Log in with `POST /api/v1/users/login`, passing `email` and `password` in the
request body. The response contains an `auth_token`; send it on authenticated
requests as `Authorization: Bearer <auth_token>`.

Collection endpoints support Ransack search parameters, for example:

```text
GET /api/v1/users?q[email_cont]=example
```

Pagination metadata is returned in the `Pagination-Page`,
`Pagination-Per-Page`, and `Pagination-Total` response headers.

Authentication is action-specific: public read endpoints do not necessarily
require a token, while write actions and selected user/permission actions do.
Consult the relevant controller before assuming every route has the same access
requirements. The routes are defined in `config/routes.rb`.

## Development commands

Run the test suite:

```sh
bin/rails test
```

Run RuboCop:

```sh
bundle exec rubocop
```

The CORS initializer allows `http://localhost:3000` and
`http://127.0.0.1:3000` for local frontend development.

## Frontend improvements (FoodShareBookFront)

Based on an analysis of the FoodShareBookFront `package.json`, the following
tech stack upgrades are recommended to modernize the React client:

### Node.js and npm
- **Upgrade Node.js** from `10.16.0` to `18.x` or `20.x` (LTS). Node 10 reached
  EOL in 2021, and many modern packages will not install on it.
- **Upgrade npm** from `6.9.0` to `9.x+`. The checked-in lockfile uses version 3,
  which requires a newer npm; also consider adopting `pnpm` or `bun` for faster
  installs and better dependency resolution.

### React ecosystem
- **React / react-dom**: Upgrade from `^16.14.0` to `^18.x`. This unlocks hooks,
  concurrent features, and a smaller bundle size. Update `@types/react` and
  `@types/react-dom` in parallel.
- **react-scripts (CRA)**: The current version (`^2.1.8`) is from 2019 and has
  known security/performance issues. Consider upgrading to CRA v5 or migrating to
  [Vite](https://vitejs.dev/) for faster builds and dev server.
- **react-router-dom**: Upgrade from `^5.3.4` to `^6.x`. This is a breaking change
  that requires refactoring route definitions (e.g., `<Route component>` →
  `<Route element>`) and replacing `useHistory()` with `useNavigate()`.
- **@material-ui/core**: Migrate from MUI v4 (`@material-ui/*`) to the rebranded
  `@mui/material` v5, which has improved TypeScript support and active maintenance.
- **react-query → @tanstack/react-query**: The package was renamed; upgrade to v4+
  (requires React 18) and update import paths accordingly.

### State management
- **redux / react-redux**: Consider migrating from raw Redux + Redux Thunk to
  [Redux Toolkit](https://redux-toolkit.js.org/) (`@reduxjs/toolkit`), which is the
  official recommended approach. Upgrade `react-redux` to v9+ for React 18 support.
- **zustand**: Upgrade from `^3.7.2` to `^4.x` or `^5.x` for better TypeScript
  support and modern APIs.

### UI libraries
- **bootstrap / react-bootstrap**: Upgrade Bootstrap from `^4.6.2` to `^5.x`, which
  removes the jQuery dependency (see below). Update `react-bootstrap` in parallel.
- **typescript**: Upgrade from `^4.9.3` to `^5.x` for better performance and type
  inference.
- **axios**: Upgrade from `^0.21.4` to `^1.x` or `^2.x`; older versions have known
  vulnerabilities, and newer ones offer better tree-shaking.

### Cleanup
- **Remove jQuery** (`jquery ^3.6.1`) — it is unnecessary with React and adds ~80KB
  to the bundle size.
- **Remove popper.js** (`popper.js ^1.16.1`) — already replaced by `@popperjs/core`
  in devDependencies.
- **Remove prop-types** — TypeScript handles type checking; this package is no longer
  needed with React 18+.
- **Review react-app-polyfill** — if IE 11 support is dropped, this polyfill can be
  removed. The current `browserslist` includes IE 11, which may conflict with modern
  tooling (React 18 + Vite do not support it).

### Suggested upgrade order

| Priority | Action |
|----------|--------|
| P0       | Upgrade Node.js to 18/20 LTS |
| P1       | Upgrade React to v18 and related types |
| P2       | Migrate react-router-dom to v6 |
| P3       | Migrate Material-UI from v4 to v5 |
| P4       | Replace react-query with @tanstack/react-query |
| P5       | Consider migrating CRA → Vite |
| P6       | Clean up unused dependencies (jQuery, popper.js, prop-types) |

See the [Wiki.md](./Wiki.md) for architecture details and implementation notes.
