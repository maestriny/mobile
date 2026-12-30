# Flutter Projects

An introduction to mobile development with Flutter, part of the advanced curriculum at [42](https://42.fr/en/homepage/).

Starting from the basics, the modules lead to two apps for iOS and Android: a weather app with live forecasts and a personal diary with login and cloud storage.

**Stack:** Flutter, Dart, Firebase, [Open-Meteo](https://open-meteo.com) API

| Project | Module | Topic | App |
|---|---|---|---|
| Warm-up | [00](#module-00-first-steps) | First steps | `ex00`, `ex01`, `ex02`, `calculator_app` |
| [Weather app](#weather-app) | [01](#module-01-structure-and-logic) | Structure and logic | `weather_app` |
| | [02](#module-02-api-and-data-management) | API and data management | `medium_weather_app` |
| | [03](#module-03-design) | Design | `advanced_weather_app` |
| [Diary app](#diary-app) | [04](#module-04-auth-and-database) | Auth and database | `diary_app` |
| | [05](#module-05-manage-data-and-display) | Manage data and display | `advanced_diary_app` |

To run an app, enter its folder and start it with

```sh
flutter run
```

## Warm-up

### Module 00: First steps

Three small exercises that lead to a calculator.

- **ex00:** a text and a button that writes to the console
- **ex01:** the same button switches the text to "Hello World!" and back
- **ex02:** the calculator interface, with its display and all its keys
- **calculator_app:** the working calculator, with decimals, negative numbers, several operations in a row and errors handled

## Weather app

<img src="docs/weather.png" alt="The weather app on a rainy day, on a sunny day and on a clear night" width="100%">

### Module 01: Structure and logic

The skeleton of the app, with no design yet.

- A top bar with a search field and a geolocation button
- A bottom bar with three tabs, Currently, Today and Weekly, to change by tapping or swiping
- Every tab shows its name and the searched text, or "Geolocation"
- A responsive layout

<br>

<img src="docs/01-screens.png" alt="The three tabs of module 01" width="100%">

### Module 02: API and data management

The same app, now with real data.

- The position of the device, asked at launch and with the button. If the permission is denied, the app says so and the search keeps working
- City suggestions while typing, each with its region and country
- **Currently:** temperature, weather and wind
- **Today:** the same data, hour by hour
- **Weekly:** minimum, maximum and weather of each day
- A clear message when the city does not exist or the connection fails

<br>

<img src="docs/02-screens.png" alt="City suggestions and the three tabs of module 02" width="100%">

### Module 03: Design

Same data, new look.

- A search bar that is easy to understand, with at most five suggestions
- One background that covers the whole screen and stays still between tabs
- **Currently:** everything readable in less than three seconds, with a weather icon
- **Today:** a temperature chart and a scrollable list of hours
- **Weekly:** a chart with the minimum and maximum curves and a scrollable list of days

<br clear="right">

<img src="docs/03-screens.png" alt="Search, current weather, today chart and weekly chart of module 03" width="100%">

<br>

The background and the character follow the weather. All the illustrations are drawn for this app.

<img src="docs/03-weather.png" alt="The nine weather illustrations, each on its background" width="100%">

<br>

<img src="docs/03-design.png" alt="Design guide: skies, colors, app icon, type and elements" width="100%">

## Diary app (not here yet)

### Module 04: Auth and database

A personal diary

### Module 05: Manage data and display

The diary grows to three pages: login, profile and agenda