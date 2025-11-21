A simple iOS app built using Swift, UIKit, and MVVM architecture.
The app displays popular movies from TMDb, supports search, infinite scrolling, a favorites system, and movie detail pages with trailers.

Features
1. Home Screen – Popular Movies
> Displays movies fetched from TMDb “Popular Movies” API.
Pagination Support (loads more when user reaches bottom).
Search bar integrated in the navigation bar.
Favorite button inside movie cells.

2. Movie Search
> Real-time debounced search (0.5s delay).
Uses TMDb search API.
Automatically switches back to Popular Movies when search bar is cleared.

3. Favorites
> Mark/unmark favorite movies from the main screen.
Favorites stored using UserDefaults.
State persists across app launches.

4. Movie Detail Page

> Fetches full movie details
Displays:

> Title,
Genres,
Plot,
Runtime,
Rating,
Play Trailer video using TMDb video key.


Setup Instructions:- 
1) Clone the Repository.
2) Navigate inside the project directory and open the xcode project. This project uses system frameworks only — no external dependencies.
3) The API key is already included in the Endpoints File.

Assumptions:- 
1) The app supports iOS 15+.
2) Users only mark favorites from the main page, not detail page.
3) Trailer is loaded using a TMDb web URL, not embedded YouTube player.
4) Infinite scrolling is enabled only on the main “Popular Movies” list.
5) If TMDb returns missing fields, app shows default placeholders.

Known Limitations:- 
1) No offline caching (movies reload entirely on each app launch).
2) Trailers play via WebView, not AVPlayer with YouTube SDK.
3) Search does not highlight matching text.
4) No unit tests included.
