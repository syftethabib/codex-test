# Study Buddy Planner (Rails)

A modern UI/UX web application prototype for student study planning. It includes:

- Task list with due dates, priorities, and estimated hours.
- Weekly availability slots.
- Auto-generated study sessions using a simple scheduling algorithm.
- Dashboard metrics for completion and progress.

## Architecture

This repository provides a Rails-oriented structure with controllers, models, views, and routes tailored to the Study Buddy Planner MVP.

- `PlannerController` drives the dashboard.
- `StudyPlanBuilder` distributes one-hour task chunks into weekly availability slots.
- `app/views/planner/index.html.erb` renders the responsive dashboard.
- `app/assets/stylesheets/application.css` styles the modern interface.

## Local Setup

> Note: this environment currently blocks fetching gems from RubyGems, so bundle install may fail here.

```bash
bundle install
bundle exec rails server
```

Then open `http://localhost:3000`.

## Next Steps

- Replace in-memory sample models with ActiveRecord models/migrations.
- Add authentication (Devise or Rails built-in auth generator).
- Add Turbo/Stimulus interactions for live plan updates.
- Add persistent completion toggles and schedule regeneration.
