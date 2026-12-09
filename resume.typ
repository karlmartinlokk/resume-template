#import "@preview/clickworthy-resume:1.1.0": *
#import "icons.typ": *

// Personal Information
#let name = "Karl-Martin Lokk"
#let role = "" //optional role under name, only use if you're actually a senior specialist
#let email = "karlmartin.lokk@gmail.com"
#let github = "karlmartinlokk"   // GitHub username
#let linkedin = "karlmartinlokk" // LinkedIn profile name
#let website = ""                // optional, leave empty to hide
#let contacts = (
  contact-line(
    contact(mail-svg, "mailto:" + email, email),
    if website != "" { contact(link-svg, "https://" + website, website) },
    contact(github-svg, "https://github.com/" + github, "github.com/" + github),
    contact(linkedin-svg, "https://linkedin.com/in/" + linkedin, "linkedin.com/in/" + linkedin),
  ),
)
#let location = "Tartu / Tallinn, Estonia"

// Professional Summary (optional)
#let summary = "" 

// Resume configuration
#let theme = rgb("#26428b")
#let font = "New Computer Modern"
#let fontSize = 11pt
#let lang = "en"
#let margin = (
  top: 1cm,
  bottom: 1cm,
  left: 1cm,
  right: 1cm,
)

// Several roles at one organization: organization and location once, then each role with its own date and bullets.
#let exp-roles(organization: "", location: "", roles: ()) = {
  let row(left-side, right-side) = pad(
    bottom: -0.3em,
    grid(columns: (auto, 1fr), left-side, align(right, emph(right-side))),
  )
  row(strong(emph(organization)), location)
  for role in roles {
    row(strong(role.title), role.date)
    role.details
  }
}

// Resume Header and configuration
#show: resume.with(
  author: name,
  role: role,
  location: location,
  contacts: contacts,
  summary: summary,
  theme-color: theme,
  font: font,
  font-size: fontSize,
  lang: lang,
  margin: margin,
)

// Education
= Education
#edu(
  institution: "University of Tartu, Institute of Computer Science",
  date: "Sep 2026 - Jun 2029 (expected)",
  location: "Tartu, Estonia",
  degrees: (
    ("B.Sc.", "Computer Science"),
  ),
  gpa: "",
)

#edu(
  institution: "Tallinna Reaalkool",
  date: "Sep 2022 - Jun 2025",
  location: "Tallinn, Estonia",
  degrees: (
    ("Upper Secondary", "Computer Programming track"),
  ),
  gpa: "",
  extra: "",
)

// Experience
= Experience
#exp-roles(
  organization: [MITS - Matemaatika-Informaatika tudengiselts (#link("https://mits.ee/")[student society])],
  location: "Tartu, Estonia",
  roles: (
    (
      title: "Software Development Team Lead",
      date: "From Feb 2027",
      details: [
        - Elected by the society to lead the 13-person development team.
      ],
    ),
    (
      title: "Software Development Team Member",
      date: "Sep 2026 - Present",
      details: [
        - Building the society's web tools with Go, SvelteKit and PostgreSQL; every change goes through code review.
        - Built the submission system for #link("https://kood.mits.ee/")[Üksinda koodis], a 24-day coding advent calendar, and wrote 6 puzzles.
        - Building a new application system from scratch in a 5-person team to replace a third-party tool.
      ],
    ),
  ),
)

#v(0.5em)
#exp-roles(
  organization: "Estonian Defence Forces (conscript)",
  location: "Estonia",
  roles: (
    (
      title: "Communications Specialist",
      date: "Oct 2025 - Jun 2026",
      details: [
        - Set up and maintained field communication links in a small team during NATO military exercises.
      ],
    ),
  ),
)

// Projects
= Projects
#exp(
  title: link("https://github.com/karlmartinlokk/SCat")[SCat: Source Control Cat (TypeScript, Node.js, Express.js, React, PostgreSQL)],
  details: [
    - Pixel-art cat that reacts to a team's GitHub activity (pushes, reviews, merges, CI failures etc).
    - Backend verifies GitHub webhooks, maps events to cat states and streams them via Server-Sent Events.
  ]
)

#exp(
  title: link("https://github.com/karlmartinlokk/Gridrush")[Gridrush (JavaScript, Python, SQLite)],
  details: [
    - Browser game about trading electricity on the Estonian spot market, using real historical prices from Elering.
    - Project lead in a 3-person university team: built the frontend and taught teammates the GitHub workflow.
  ]
)

#exp(
  title: link("https://github.com/karlmartinlokk/fashout")[Fashout (Python, Django, JavaScript, SQLite)],
  details: [
    - Outfit-sharing social network built solo in secondary school, with profiles, following, posts, likes, comments and user search.
  ]
)

// Awards
= Awards & Certifications
#exp(
  title: [Full Stack Open: Full Stack Web Development (#link("https://studies.cs.helsinki.fi/stats/api/certificate/fullstackopen/en/caba87a03ecb5fcbb61cc37ba9a1eb36")[_certificate_])],
  organization: "University of Helsinki",
  date: "Nov 2026",
)

#exp(
  title: "Cambridge Advanced English Certificate: Pass at Grade A (C2)",
  organization: "Cambridge English",
  date: "Mar 2025",
)

#exp(
  title: "Finalist, Estonian Informatics Olympiad",
  date: "Feb 2025",
)

// Skills
= Skills
#skills((
  ("Technologies", (
    [React],
    [Node.js],
    [Express],
    [SvelteKit],
    [Django],
    [PostgreSQL],
    [MongoDB],
    [SQLite],
    [Git & GitHub],
  )),
  ("Programming Languages", (
    [Python],
    [TypeScript],
    [Go],
    [Java],
    [SQL],
    [HTML/CSS],
  )),
  ("Languages", (
    [Estonian (native)],
    [English (full professional)],
    [Russian (elementary)],
  )),
))
