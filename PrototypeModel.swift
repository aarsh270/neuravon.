import Foundation
import Combine
import SwiftUI

enum PrototypeTab: String, CaseIterable, Identifiable {
    case dashboard
    case contacts
    case timeline
    case safety

    var id: String { rawValue }

    var title: String {
        switch self {
        case .dashboard: "Dashboard"
        case .contacts: "Contacts"
        case .timeline: "Timeline"
        case .safety: "Safety"
        }
    }

    var symbol: String {
        switch self {
        case .dashboard: "waveform.path.ecg"
        case .contacts: "person.2.fill"
        case .timeline: "clock.arrow.circlepath"
        case .safety: "cross.case.fill"
        }
    }
}

struct Biomarker: Identifiable {
    let id: String
    let name: String
    let value: String
    let note: String
}

struct HighlightMetric: Identifiable {
    let id: String
    let label: String
    let value: String
    let note: String
}

struct ContactState: Identifiable {
    let id: String
    let name: String
    let role: String
    let status: String
    let note: String
}

struct TimelineEvent: Identifiable {
    let id: String
    let time: String
    let title: String
    let detail: String
}

struct SafetyTip: Identifiable {
    let id: String
    let title: String
    let detail: String
}

struct DemoStage: Identifiable {
    enum Key: String, CaseIterable, Identifiable {
        case stable
        case rising
        case alert
        case recovery

        var id: String { rawValue }

        var title: String {
            switch self {
            case .stable: "Stable"
            case .rising: "Rising risk"
            case .alert: "Alert sent"
            case .recovery: "Recovery"
            }
        }

        var shortTitle: String {
            switch self {
            case .stable: "Stable"
            case .rising: "Rising"
            case .alert: "Alert"
            case .recovery: "Recover"
            }
        }

        var symbol: String {
            switch self {
            case .stable: "checkmark.circle.fill"
            case .rising: "waveform.badge.exclamationmark"
            case .alert: "bell.and.waves.left.and.right.fill"
            case .recovery: "heart.text.square.fill"
            }
        }

        var accent: Color {
            switch self {
            case .stable: Color(hex: 0x58B788)
            case .rising: Color(hex: 0xD9B45D)
            case .alert: Color(hex: 0xE6693F)
            case .recovery: Color(hex: 0x76A8A0)
            }
        }

        var secondary: Color {
            switch self {
            case .stable: Color(hex: 0xA4DDBE)
            case .rising: Color(hex: 0xF4D98A)
            case .alert: Color(hex: 0xFF9E70)
            case .recovery: Color(hex: 0xA6D2CE)
            }
        }

        var glow: Color {
            switch self {
            case .stable: Color(hex: 0x244E41)
            case .rising: Color(hex: 0x5C4821)
            case .alert: Color(hex: 0x5B2718)
            case .recovery: Color(hex: 0x294847)
            }
        }
    }

    let key: Key
    let stageLabel: String
    let description: String
    let riskSummary: String
    let risk: Double
    let warningWindow: String
    let confidence: String
    let battery: String
    let locationShare: String
    let waveTitle: String
    let networkStatus: String
    let autoResponseTitle: String
    let autoResponseBadge: String
    let autoResponseText: String
    let biomarkers: [Biomarker]
    let highlights: [HighlightMetric]
    let dashboardActions: [String]
    let contacts: [ContactState]
    let timeline: [TimelineEvent]
    let safetyTips: [SafetyTip]

    var id: Key { key }

    static let allStages: [DemoStage] = [
        DemoStage(
            key: .stable,
            stageLabel: "Stage 1",
            description: "The patch is online, the wearer is moving through a normal day, and the app is quietly learning baseline chemistry.",
            riskSummary: "Biomarkers are within Maya's normal range, so Neuravon stays calm and watches for change.",
            risk: 0.12,
            warningWindow: "Standby",
            confidence: "Calibrating",
            battery: "86%",
            locationShare: "Standby",
            waveTitle: "Steady pattern",
            networkStatus: "3 contacts armed",
            autoResponseTitle: "Ready in the background",
            autoResponseBadge: "Standby",
            autoResponseText: "Emergency actions stay armed, but nothing is sent until risk clears the alert threshold.",
            biomarkers: [
                Biomarker(id: "glutamate", name: "Glutamate", value: "41 uM", note: "Within personal baseline"),
                Biomarker(id: "cortisol", name: "Cortisol", value: "98 ng/mL", note: "No stress spike detected"),
                Biomarker(id: "lactate", name: "Lactate", value: "2.1 mmol/L", note: "Stable tissue response")
            ],
            highlights: [
                HighlightMetric(id: "patch", label: "Patch connection", value: "98%", note: "BLE link is healthy"),
                HighlightMetric(id: "window", label: "Prediction window", value: "Standby", note: "Model is gathering signal"),
                HighlightMetric(id: "network", label: "Care network", value: "Ready", note: "Contacts receive nothing yet")
            ],
            dashboardActions: [
                "Background monitoring stays on-device to protect sensitive health data.",
                "The app checks signal quality before escalating any warning.",
                "No friction for the wearer: no prompts, no alarms, no caregiver noise."
            ],
            contacts: [
                ContactState(id: "mom", name: "Anita", role: "Primary caregiver", status: "Armed", note: "Will receive a high-risk alert with Maya's live location."),
                ContactState(id: "roommate", name: "Jordan", role: "Nearby support", status: "Armed", note: "Gets a local push notification if Maya needs immediate help."),
                ContactState(id: "nurse", name: "Campus Health", role: "Clinical backup", status: "Standby", note: "Included only when Maya opts into escalation.")
            ],
            timeline: [
                TimelineEvent(id: "stable-1", time: "8:42 AM", title: "Patch synced", detail: "Bluetooth link stabilized and a new baseline window started."),
                TimelineEvent(id: "stable-2", time: "8:44 AM", title: "Signal quality verified", detail: "Microneedle readings stayed inside the acceptable confidence band."),
                TimelineEvent(id: "stable-3", time: "8:47 AM", title: "Risk score updated", detail: "The current risk remains low and no caregiver actions are needed.")
            ],
            safetyTips: [
                SafetyTip(id: "stable-tip-1", title: "Keep alerts configured", detail: "Trusted contacts remain armed so the app can move fast when the pattern changes."),
                SafetyTip(id: "stable-tip-2", title: "Check fit, not fear", detail: "The main action during normal monitoring is making sure the patch stays comfortable and connected."),
                SafetyTip(id: "stable-tip-3", title: "Protect privacy by default", detail: "Location sharing and outreach stay off until the model sees a meaningful rise in risk.")
            ]
        ),
        DemoStage(
            key: .rising,
            stageLabel: "Stage 2",
            description: "The model sees a coordinated biomarker shift that no longer matches Maya's normal morning pattern.",
            riskSummary: "Glutamate and cortisol are climbing together, which suggests a possible pre-ictal pattern with time to intervene.",
            risk: 0.54,
            warningWindow: "~6 min",
            confidence: "Moderate",
            battery: "84%",
            locationShare: "Ready",
            waveTitle: "Pattern divergence",
            networkStatus: "Contacts on watch",
            autoResponseTitle: "Preparing to escalate",
            autoResponseBadge: "Watching",
            autoResponseText: "The app arms location sharing, surfaces safety guidance, and prepares contact notifications if the pattern strengthens.",
            biomarkers: [
                Biomarker(id: "glutamate", name: "Glutamate", value: "63 uM", note: "Rising faster than Maya's baseline"),
                Biomarker(id: "cortisol", name: "Cortisol", value: "142 ng/mL", note: "Stress chemistry is trending upward"),
                Biomarker(id: "lactate", name: "Lactate", value: "2.9 mmol/L", note: "Secondary tissue response is increasing")
            ],
            highlights: [
                HighlightMetric(id: "patch", label: "Prediction confidence", value: "64%", note: "Enough signal to prompt early caution"),
                HighlightMetric(id: "window", label: "Suggested action", value: "Get seated", note: "Move toward a safe place while time remains"),
                HighlightMetric(id: "network", label: "Outreach status", value: "Primed", note: "No one has been pinged yet")
            ],
            dashboardActions: [
                "Surface a softer warning first so the wearer can make a calm, private choice.",
                "Prime the care network without sending the alert unless risk continues to climb.",
                "Offer quick actions like share location, start check-in, or open emergency plan."
            ],
            contacts: [
                ContactState(id: "mom", name: "Anita", role: "Primary caregiver", status: "Monitoring", note: "Will be first to receive an escalation alert if confidence rises again."),
                ContactState(id: "roommate", name: "Jordan", role: "Nearby support", status: "Nearby", note: "The app has identified Jordan as the closest trusted contact."),
                ContactState(id: "nurse", name: "Campus Health", role: "Clinical backup", status: "Muted", note: "Still excluded until Maya confirms or the event becomes high risk.")
            ],
            timeline: [
                TimelineEvent(id: "rising-1", time: "8:51 AM", title: "Biomarker pattern shifted", detail: "Glutamate deviated from Maya's personal baseline for two consecutive windows."),
                TimelineEvent(id: "rising-2", time: "8:52 AM", title: "Soft warning shown", detail: "The app recommended moving to a safe seat and keeping the phone nearby."),
                TimelineEvent(id: "rising-3", time: "8:53 AM", title: "Care network prepared", detail: "Location sharing was armed but not yet broadcast.")
            ],
            safetyTips: [
                SafetyTip(id: "rising-tip-1", title: "Create space before urgency", detail: "A useful early-warning app helps the patient act before the alert becomes loud or public."),
                SafetyTip(id: "rising-tip-2", title: "Default to the nearest safe place", detail: "The prototype nudges the wearer to sit down, move away from traffic, and stay visible."),
                SafetyTip(id: "rising-tip-3", title: "Keep one-tap options close", detail: "Share location, call a caregiver, or open the safety plan without digging through menus.")
            ]
        ),
        DemoStage(
            key: .alert,
            stageLabel: "Stage 3",
            description: "The pattern crosses the intervention threshold and the app starts the emergency flow automatically.",
            riskSummary: "A high-confidence pre-ictal signal is detected, so Neuravon alerts Maya and immediately notifies her trusted support network.",
            risk: 0.91,
            warningWindow: "3:42 left",
            confidence: "High",
            battery: "82%",
            locationShare: "Live",
            waveTitle: "High-risk signal",
            networkStatus: "3 people notified",
            autoResponseTitle: "Contacts notified",
            autoResponseBadge: "Triggered",
            autoResponseText: "Neuravon sent the alert, shared Maya's location, and pushed the care plan to the people most likely to help first.",
            biomarkers: [
                Biomarker(id: "glutamate", name: "Glutamate", value: "79 uM", note: "Signal is well above Maya's learned range"),
                Biomarker(id: "cortisol", name: "Cortisol", value: "181 ng/mL", note: "Sustained rise supports the alert decision"),
                Biomarker(id: "lactate", name: "Lactate", value: "3.7 mmol/L", note: "Secondary biomarker confirms the pattern")
            ],
            highlights: [
                HighlightMetric(id: "patch", label: "Warning window", value: "3-4 min", note: "Enough time to get safe before symptoms intensify"),
                HighlightMetric(id: "window", label: "Primary action", value: "Sit or lie down", note: "Reduce fall risk immediately"),
                HighlightMetric(id: "network", label: "Escalation", value: "Sent", note: "Contacts received the alert and live map")
            ],
            dashboardActions: [
                "Promote the safety plan to the top of the screen instead of burying it in settings.",
                "Broadcast a clean, human-readable alert to trusted contacts with no medical jargon.",
                "Keep the patient focused on one immediate action: get safe and stay reachable."
            ],
            contacts: [
                ContactState(id: "mom", name: "Anita", role: "Primary caregiver", status: "Acknowledged", note: "Confirmed the alert and opened Maya's live location."),
                ContactState(id: "roommate", name: "Jordan", role: "Nearby support", status: "En route", note: "Walking to Maya's pinned location now."),
                ContactState(id: "nurse", name: "Campus Health", role: "Clinical backup", status: "Watching", note: "Monitoring the event in case symptoms continue.")
            ],
            timeline: [
                TimelineEvent(id: "alert-1", time: "8:55 AM", title: "High-risk threshold crossed", detail: "The model found a coordinated pattern consistent with Maya's prior pre-ictal signatures."),
                TimelineEvent(id: "alert-2", time: "8:55 AM", title: "Patient alert fired", detail: "A loud on-device alert told Maya to sit down and keep the phone unlocked."),
                TimelineEvent(id: "alert-3", time: "8:56 AM", title: "Contacts notified", detail: "Trusted contacts received location, timestamp, and Maya's preferred response steps."),
                TimelineEvent(id: "alert-4", time: "8:57 AM", title: "Live status shared", detail: "The app started a temporary live location session until the risk began to fall.")
            ],
            safetyTips: [
                SafetyTip(id: "alert-tip-1", title: "Make the next action obvious", detail: "At high risk, the interface should reduce options and show only the most protective next step."),
                SafetyTip(id: "alert-tip-2", title: "Tell helpers what to do", detail: "The best caregiver alerts include location, status, and the patient's preferred response plan."),
                SafetyTip(id: "alert-tip-3", title: "Avoid overwhelming copy", detail: "Short sentences help both the patient and caregivers act quickly under stress.")
            ]
        ),
        DemoStage(
            key: .recovery,
            stageLabel: "Stage 4",
            description: "The immediate danger is dropping, but the app keeps contacts informed and records the episode for follow-up.",
            riskSummary: "The event appears to be easing, so Neuravon shifts from emergency response to recovery, logging, and reassurance.",
            risk: 0.27,
            warningWindow: "Cooldown",
            confidence: "Falling",
            battery: "80%",
            locationShare: "Temporary",
            waveTitle: "Returning to baseline",
            networkStatus: "Follow-up only",
            autoResponseTitle: "Monitoring recovery",
            autoResponseBadge: "Cooling down",
            autoResponseText: "The alert remains visible to caregivers while the app tracks recovery and prepares a shareable event summary.",
            biomarkers: [
                Biomarker(id: "glutamate", name: "Glutamate", value: "52 uM", note: "Trending down toward normal"),
                Biomarker(id: "cortisol", name: "Cortisol", value: "128 ng/mL", note: "Stress response is easing"),
                Biomarker(id: "lactate", name: "Lactate", value: "2.5 mmol/L", note: "Recovery trend looks stable")
            ],
            highlights: [
                HighlightMetric(id: "patch", label: "Event summary", value: "Ready", note: "Time, response, and signal window captured"),
                HighlightMetric(id: "window", label: "Care mode", value: "Recovery", note: "Contacts stay informed without further escalation"),
                HighlightMetric(id: "network", label: "Next step", value: "Check in", note: "Ask Maya how she feels and whether more help is needed")
            ],
            dashboardActions: [
                "De-escalate gently without disappearing the moment the peak risk passes.",
                "Capture enough context so Maya can review the episode later with a clinician.",
                "Let caregivers know when to stand down and when to stay close."
            ],
            contacts: [
                ContactState(id: "mom", name: "Anita", role: "Primary caregiver", status: "On call", note: "Stays available until Maya marks herself okay."),
                ContactState(id: "roommate", name: "Jordan", role: "Nearby support", status: "With Maya", note: "The app confirmed that Jordan reached Maya's location."),
                ContactState(id: "nurse", name: "Campus Health", role: "Clinical backup", status: "Summary only", note: "Receives the event report if Maya opts to share it.")
            ],
            timeline: [
                TimelineEvent(id: "recovery-1", time: "9:02 AM", title: "Risk curve falling", detail: "The model recorded a sustained drop below the emergency threshold."),
                TimelineEvent(id: "recovery-2", time: "9:03 AM", title: "Recovery check-in", detail: "The app prompted Maya to confirm whether she was safe and supported."),
                TimelineEvent(id: "recovery-3", time: "9:05 AM", title: "Event summary prepared", detail: "A clean summary is ready for Maya, her caregiver, or her clinician."),
                TimelineEvent(id: "recovery-4", time: "9:07 AM", title: "Location sharing paused", detail: "Live location will stop once Maya or her caregiver closes the event.")
            ],
            safetyTips: [
                SafetyTip(id: "recovery-tip-1", title: "Recovery is part of the product", detail: "The experience should help after the alert too, not stop at the moment of crisis."),
                SafetyTip(id: "recovery-tip-2", title: "Close the loop with caregivers", detail: "Let helpers know whether the patient is okay so they are not left guessing."),
                SafetyTip(id: "recovery-tip-3", title: "Turn data into a story", detail: "A short event summary is more useful in follow-up than a raw signal dump.")
            ]
        )
    ]
}

@MainActor
final class PrototypeViewModel: ObservableObject {
    @Published var currentStage: DemoStage = DemoStage.allStages[0]
    @Published var selectedTab: PrototypeTab = .dashboard
    @Published var isGuidedDemoRunning = false

    let stages = DemoStage.allStages

    private var timer: Timer?

    func selectStage(_ key: DemoStage.Key) {
        stopGuidedDemo()
        currentStage = stages.first(where: { $0.key == key }) ?? stages[0]
    }

    func toggleGuidedDemo() {
        isGuidedDemoRunning ? stopGuidedDemo() : startGuidedDemo()
    }

    private func startGuidedDemo() {
        currentStage = stages[0]
        selectedTab = .dashboard
        isGuidedDemoRunning = true

        timer = Timer.scheduledTimer(withTimeInterval: 2.4, repeats: true) { _ in
            Task { [weak self] in
                await self?.advanceStage()
            }
        }
    }

    private func stopGuidedDemo() {
        timer?.invalidate()
        timer = nil
        isGuidedDemoRunning = false
    }

    private func advanceStage() {
        guard let index = stages.firstIndex(where: { $0.key == currentStage.key }) else {
            stopGuidedDemo()
            return
        }

        if index == stages.index(before: stages.endIndex) {
            currentStage = stages[index + 1]
        } else {
            stopGuidedDemo()
        }
    }

    deinit {
        timer?.invalidate()
    }
}

extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
