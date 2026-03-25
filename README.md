# NachoBuddy Prototype

NachoBuddy is a Ruby on Rails interactive prototype for a social app built around low-stakes nacho meetups. This repo is a storytelling prototype, not a production application.

The experience is centered on two research-backed journeys:
- Carrie K., a traveler who wants to host a public, safe meetup.
- Leo R., a newcomer to a city looking for an affordable social connection.

## Stack

- Ruby on Rails
- Hotwire (Turbo + Stimulus)
- Tailwind CSS

## Running Locally

```bash
bundle install
bin/rails db:prepare
bin/dev
```

Then open `http://localhost:3000`.

## Tests

```bash
bin/rails test
bin/rails zeitwerk:check
bin/rails tailwindcss:build
```

## Deployment

The app includes a `Procfile` and is structured to be deployable on Dokku or a similar Rails-friendly host.

## Notes

- Persona research PDFs and wireframe reference images are intentionally not included in version control.
- Persona illustrations in `app/assets/images/personas/` are part of the prototype presentation.
