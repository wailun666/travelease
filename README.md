# TravelEase

Travel companion platform with a Flutter mobile app, a React web app and a
Supabase backend.

- Course: RSW2 Collaborative Development (Degree, Year 3 Semester 1)
- Group project

## Tech stack

- Mobile: Flutter (maps, live location, voice input, camera, video, WebRTC)
- Web: React 19 + Vite + Leaflet maps
- Backend: Supabase (Postgres + RLS, edge functions, migrations and seeds in
  `server/supabase`)

## Project layout

```
mobile/                Flutter app
web/                   React (Vite) web app
server/supabase/       backend: functions, migrations, seed, tests
docs/                  project documentation
```

## Run the web app

```bash
cd web
cp .env.example .env   # Supabase URL + anon key
npm install
npm run dev
```

## Run the mobile app

```bash
cd mobile
flutter pub get
flutter run
```

## Live demo

- https://travelease-sepia.vercel.app
