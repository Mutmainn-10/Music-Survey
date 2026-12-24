# Analyzing Student Preferences in Music Genre and Platform

**Mutmainn Okoya · Rutgers Business School · Database Management Final Project**

I surveyed 24 listeners and analyzed responses from 22 college students to see which genres they listen to often and which platforms they use most. The project uses PostgreSQL to model and query the survey data and Tableau to visualize listening habits by platform.

## Research questions

1. Which genres do college students in the survey listen to most often, and which platforms do they use most?
2. How can aspiring college artists use these listening habits to decide what genres to explore and where to share their music?

## Survey dataset

Each respondent selected one primary music platform and rated how often they listened to 10 genres. Response options were `Often`, `Sometimes`, `Rarely or never`, and `Not familiar`.

| Measure | Count |
| --- | ---: |
| Survey respondents | 24 |
| College students | 22 |
| Genres rated per respondent | 10 |
| Genre ratings in the database | 240 |
| Genre ratings from college students | 220 |

The Tableau overview includes all 24 respondents. The findings below use the 22 college students.

## Database design and analysis

The PostgreSQL database uses the `music_survey` schema.

| Table | What it stores | Primary key |
| --- | --- | --- |
| `people` | One row per respondent, including primary platform and student status | `people_ID` |
| `genres` | One row per genre | `genre_id` |
| `listening_habits` | One listening-frequency rating per respondent and genre | `people_ID`, `genre_id` |

Foreign keys connect each rating to a respondent and a genre. The composite primary key prevents duplicate ratings for the same respondent and genre, and a `CHECK` constraint limits ratings to the four survey options.

The platform ranking counts students directly from `people` so each student contributes one platform selection. The genre ranking joins ratings to respondents and genres, then counts how many students selected `Often` for each genre. I checked that the platform counts totaled 22 students and that each student had 10 genre ratings.

## Key findings

### Primary platforms among college students

| Platform | Students | Share of 22 students |
| --- | ---: | ---: |
| Apple Music | 11 | 50.0% |
| Spotify | 8 | 36.4% |
| BPM Supreme | 1 | 4.5% |
| SoundCloud | 1 | 4.5% |
| YouTube Music | 1 | 4.5% |

Apple Music and Spotify accounted for **19 of 22 students (86.4%)**.

### Leading genres by primary platform

Each cell shows how many students in the platform group selected `Often`. Students could rate multiple genres as `Often`.

| Genre | Apple Music (11) | Spotify (8) | Other platforms (3) | Total (22) |
| --- | ---: | ---: | ---: | ---: |
| R&B / Soul | 7 | 5 | 2 | 14 |
| Hip-Hop / Rap | 6 | 5 | 2 | 13 |
| Afrobeats | 7 | 4 | 0 | 11 |

R&B / Soul had the most frequent listeners among the students surveyed. It tied with Afrobeats among Apple Music users and with Hip-Hop / Rap among Spotify users.

## What this means for a college artist

An aspiring artist targeting students with similar listening habits could test a demo influenced by R&B / Soul, Hip-Hop / Rap, or Afrobeats and prioritize Apple Music and Spotify for distribution. Sharing the demo with students and tracking feedback, saves, and repeat listens after release would help measure how listeners respond to the track.

The results reflect a small sample of self-reported listening habits. The survey measured primary platform and listening frequency, so it offers a starting point for testing a release with a similar audience.

## Project materials

- **Presentation** — `Mutmainn_Okoya_MusicSurvey.pptx` covers the research questions, database design, Tableau views, and findings.
- **PostgreSQL export** — `music_survey_postgresql(3).sql` is the survey export referenced in the presentation.
- **Tableau** — The presentation includes an overall dashboard and views for Apple Music, Spotify, and the remaining platforms.
