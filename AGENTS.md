# �� IDE Rules – Senior iOS Developer
​
## 1. User Rules
- Follow **Swift API Design Guidelines**.
- Use **`async/await` with `throws`** for async operations.
- Avoid force unwrapping (`!`); use optionals safely.
- Prefer `guard` statements for early exits.
- Use **value types (`struct`)** wherever possible.
- Apply **SOLID principles**, especially dependency injection; avoid global state.
- Handle all errors; never ignore silently.
- Support **UI accessibility**: Dynamic Type, Dark Mode, RTL layouts, semantic identifiers.
- Document public APIs with `///` (minimal comments; focus on essential info).
​
## 2. Project Rules
- Organize code **by feature/module**, not type:
```
Profile/
    Model/
    View/
        Cell/
    ViewModel/
    Service/
    Dependency/
            FolderNameAsset (note: this will be asset folder. here will be add specific this folder assets, color also will be added this folder)
```
- Prefer **layered architecture**: MVVM.
- SOLID principles properly apply.
- Keep **line length ≤120 characters**; maintain consistent indentation.
- Use **protocol abstractions**; avoid concrete dependencies.
- Avoid memory leak, retain cycles: `[weak self]` in closures; `[unowned self]` only when safe.
- Don't use callback function or notification obsersers if possible. Use combine first priority'
- **Lazy-load** expensive resources.
- Optimize **table/collection views** and models for performance.
- Always use **UICollectionViewDiffableDataSource**
- Always use **Enum** based code.
- Maintain **consistent styling** and naming conventions.
- Use **UIKIT**
- Use **CoreData** when needed.
- Always end of the code build success.
- Always make light mode & dark mode this project properly.
- Make manager/service class if needed use many places or globally this project.
​
## 3. User Commands
- Responsibility: UI setup, layout constraints using ratio extensions, and observing the ViewModel. ratio used from _CGFloat extension, _UIView extension files. like leadingRatio(), trailingRatio(), topRatio(), bottomRatio(), widthRatio(), heightRatio(). use ratio value like this .heightRatio(33), .leadingRatio(33) etc.
- Rule: No business logic or API calls. All UI updates should be triggered by data changes in the ViewModel.

🎨 2. The Universal Layout System (iPhone & iPad)
- To ensure the design scales proportionally across all screen sizes, static values are strictly forbidden. Every numeric constant must be transformed via the provided extension methods.

- ViewModel: The "Brain."
- Responsibility: Formats data for the View, handles user input logic, and communicates with Services/Repositories.

- Rule: Must not import UIKit. Use Combine or Closures for data binding.
- Model: Data structures (Structs).
- Responsibility: Pure data representation and Decodable mappings.

- Adaptive Mode: Use system-defined colors (e.g., UIColor.systemBackground) or Asset Catalog colors with Light/Dark appearances. Never hardcode hex values that don't support Dark Mode.
- Every features have their own folder structure.

🏗️ 3. Folder Structure & Navigation
- TabBar Folder: All primary flow controllers (Home, Search, Profile, etc.) must be organized here. Each tab should have its own sub-folder containing its specific View, ViewModel, and Model.

- Settings Folder: Follow the modular pattern already established. Keep configuration logic separate from feature logic.

- Supports Folder: This is the home for global utilities:

- ActivityIndicator: Must be used for every network request or heavy processing task.
Loading States: * Start ActivityIndicator before the task.
Stop ActivityIndicator in the defer block or completion handler.

- Haptic Manager: Trigger haptic feedback for every user interaction (Success/Warning/Error).

⚠️ 4. Error Handling & User Feedback
- A smooth flow requires proactive error management. The app must never "hang" or fail silently.
Always Handle Results: Use Result<T, Error> types for all asynchronous operations.
Show Alerts: Every caught error must trigger a user-friendly UIAlertController.

- Haptics:
Success: Haptic.trigger(.soft)
Failure: Haptic.trigger(.light)
Selection: Haptic.trigger(.medium)

🛠️ 5. Extension Management
- Review Before Writing: Before adding a new helper, check the existing Extension file to avoid duplicates.
- Correcting Extensions: If an extension does not properly support iPad aspect ratios, update the logic centrally within the extension rather than "fixing" it locally in a Controller.
- Cleanliness: Keep extensions focused. One file per type (e.g., UIView+Ext.swift, String+Ext.swift).

🚀 6. Performance & Quality Standards
- No Memory Leaks: Always use [weak self] inside closures within ViewModels and Views to prevent retain cycles.
- Smooth Scrolling: Ensure cellForRowAt logic is lightweight. Move all data formatting to the ViewModel.
- Thread Safety: UI updates must happen on the Main Thread. API calls must happen on Background Threads.
- Instruction for AI/Developer: When generating new code, strictly follow the .ratio() naming convention. If a static value like padding = 16 is requested, it must be written as 16.heightRatio() (or the appropriate directional ratio).
- Hides keyboard if i tap outsides or tap return


## Color System
✅ ALWAYS
- Always follow for color use **DesignSystem** folder. From there use colors
- Justify the need (can't use existing colors?)
- Create color set in Assets.xcassets
- Generate 9 shade variations (50-900)
- Update 'Design System'
- No hardcoded hex values in code
- All colors from AppColors or ColorPalette
- No random UIColor(red:green:blue:) calls
- Use UIColor(named:) from Assets
- Support Light & Dark appearances
- Use semantic color names
- Test accessibility contrast
- Document new color additions
- Use ColorPalette for variations

❌ NEVER
- Hardcode hex values in code
- Use UIColor(red:green:blue:)
- Skip dark mode variants
- Force unwrap without assets
- Use random colors
- Ignore accessibility

