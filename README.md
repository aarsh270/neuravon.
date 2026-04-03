# neuravon

Neuravon is our seizure-focused neurotechnology project.

We're building toward a system that combines a wearable sensing device, modeling, and a companion app experience to understand better and eventually anticipate seizure activity. This repository contains an early SwiftUI prototype of the app side of that system.

## What this project is about

Our long-term goal with Neuravon is to explore how wearable seizure-focused hardware (like a patch-style device) and intelligent software could work together to provide people with clearer, earlier, and more actionable information about seizures.

This app prototype is where I experiment with how that data might be structured, visualized, and surfaced to a user in a way that feels understandable and actually useful.

## Repository contents

Right now, the codebase is intentionally small:

- `NeuroSensePrototypeApp.swift` – Swift app entry point and high-level setup
- `ContentView.swift` – current SwiftUI interface used to explore layouts and flows
- `PrototypeModel.swift` – early model logic to simulate and organize seizure-related data
- `Neuravon.xcodeproj.zip` – archived Xcode project for the prototype
- `README.md` – this document

The repo is pure Swift at this stage and still in an early prototype phase with only a few commits [page:4].

## Architecture (prototype)

This prototype is structured around a simple layered approach:

- **Presentation (SwiftUI)** – screens, navigation, and UI components for interacting with seizure-related data and states.
- **Prototype model layer** – `PrototypeModel` acts as a stand-in for future models, handling simulated data and basic state.
- **Future device layer** – planned connection to a seizure-focused wearable/patch that would stream or sync data into the app for visualization and analysis.

Right now, the “device layer” is not wired up yet; the app uses simulated data while I design the experience that real data will eventually feed into.

## What we're testing with this prototype

With this version of Neuravon, I’m exploring:

- How a seizure-focused companion app could be structured in SwiftUI
- Ways to represent seizure and risk-related signals in a clean UI
- How prototype model logic could evolve into predictive or assistive features
- How the app might eventually connect to wearable/patch-based sensing hardware

This is not a finished medical product—it’s a learning and prototyping space as I iterate on the broader system.

## Tech stack

- Swift  
- SwiftUI  
- Xcode  

## Roadmap

**Near term**

- Unpack and commit the full Xcode project instead of only a `.zip`
- Flesh out the SwiftUI views around seizure timelines, states, and insights
- Improve the prototype model structure for seizure-related data
- Start building out the device side (patch/wearable hardware) and design the communication layer between the device and the app
- Add screenshots and more detailed docs on the intended system architecture

**Long term**

- Implement a real connection between the app and the seizure-focused device (data streaming or sync)
- Integrate more realistic data flows that resemble what the patch would measure
- Explore seizure risk estimation, notifications, and assistive features based on device data
- Build and iterate on physical prototypes of the device and begin testing them (starting with non-clinical, experimental testing)
- Move from a prototype UI into a more complete demo of the end-to-end Neuravon system

## About us

We are high school students interested in medical device engineering, AI/ML, and product design. Neuravon is our main seizure-focused project, and combining those interests into something that could eventually become a real tool is our goal.

## Contributing

This is currently our personal R&D project. I may open it up more as the codebase and hardware side mature.

## License

No license has been added yet.
