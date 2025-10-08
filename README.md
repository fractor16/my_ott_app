# Flutter OTT Prototype App

This project is a Flutter-based OTT (Over-The-Top) video streaming prototype.  
It combines a **Netflix-style home screen** with a **Reels-style video player** to demonstrate UI design, state management, and video playback handling.

---

## Project Overview

- The **Home Page** shows multiple horizontal carousels of video thumbnails (like Netflix).  
- Data is loaded from a local `mock_data.json` file inside the `assets/` folder.  
- When a thumbnail is tapped, it opens a **full-screen video player** built using the `video_player+ chewie` package.  
- The player allows vertical swiping to switch between videos (similar to Instagram Reels or TikTok).  
- The app follows the **Clean Architecture** pattern and uses **BLoC** for state management.

---

## Tech Used

- **Flutter** (latest stable)
- **flutter_bloc** for state management  
- **equatable** for state comparison  
-  **video_player** + **chewie**. for video playback  
- **Local JSON** for mock data

---

## Folder Structure

lib/
core/
data/
domain/
presentation/
assets/
mock_data.json



---

## How to Run the Project

1. **Clone or copy the project**
   ```bash
   git clone <your_repo_url>
   cd my_ott_app
   flutter pub get
   flutter run
