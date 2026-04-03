import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PrototypeViewModel()

    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            DashboardScreen(viewModel: viewModel)
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(PrototypeTab.dashboard)

            ContactsScreen(stage: viewModel.currentStage)
            .tabItem {
                Label("Contacts", systemImage: "person.2.fill")
            }
            .tag(PrototypeTab.contacts)

            TimelineScreen(stage: viewModel.currentStage)
            .tabItem {
                Label("Timeline", systemImage: "clock.fill")
            }
            .tag(PrototypeTab.timeline)

            SafetyScreen(stage: viewModel.currentStage)
            .tabItem {
                Label("Safety", systemImage: "cross.case.fill")
            }
            .tag(PrototypeTab.safety)
        }
        .tint(viewModel.currentStage.key.accent)
    }
}

private struct DashboardScreen: View {
    @ObservedObject var viewModel: PrototypeViewModel

    private var stage: DemoStage { viewModel.currentStage }

    var body: some View {
        ZStack {
            AppScreenBackground(stage: stage)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    ScreenHeader(
                        title: "Neuravon",
                        accessory: {
                            HStack(spacing: 10) {
                                Menu {
                                    ForEach(DemoStage.Key.allCases) { key in
                                        Button {
                                            withAnimation(.spring(response: 0.35, dampingFraction: 0.86)) {
                                                viewModel.selectStage(key)
                                            }
                                        } label: {
                                            Label(key.title, systemImage: key.symbol)
                                        }
                                    }
                                } label: {
                                    HStack(spacing: 6) {
                                        Text(stage.key.shortTitle)
                                            .font(.subheadline.weight(.semibold))
                                            .lineLimit(1)
                                        Image(systemName: "chevron.down")
                                            .font(.caption2.weight(.bold))
                                    }
                                    .foregroundStyle(stage.key.accent)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 10)
                                    .background(
                                        Capsule()
                                            .fill(stage.key.accent.opacity(0.12))
                                    )
                                }

                                Button(action: viewModel.toggleGuidedDemo) {
                                    Image(systemName: viewModel.isGuidedDemoRunning ? "stop.fill" : "play.fill")
                                        .font(.headline.weight(.bold))
                                        .foregroundStyle(stage.key.accent)
                                        .frame(width: 46, height: 46)
                                        .background(
                                            Circle()
                                                .fill(stage.key.accent.opacity(0.12))
                                        )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    )
                    heroCard
                    signalCard
                    responseCard
                    footer
                }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 112)
            }
            .defaultScrollAnchor(.top)
            .scrollBounceBehavior(.basedOnSize)
        }
        .safeAreaPadding(.top, 4)
    }

    private var heroCard: some View {
        NativeCard {
            VStack(alignment: .leading, spacing: 16) {
                heroSummary

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Current risk")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)

                        Spacer()

                        Text("\(Int(stage.risk * 100))%")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(stage.key.accent)
                    }

                    ProgressView(value: stage.risk)
                        .tint(stage.key.accent)
                        .scaleEffect(x: 1, y: 1.5, anchor: .center)
                }

                VStack(spacing: 0) {
                    DashboardMetricLine(
                        title: "Prediction window",
                        value: stage.warningWindow,
                        systemImage: "clock.fill",
                        tint: stage.key.secondary
                    )
                    Divider()
                        .padding(.leading, 28)
                    DashboardMetricLine(
                        title: "Model confidence",
                        value: stage.confidence,
                        systemImage: "sparkles",
                        tint: stage.key.accent
                    )
                    Divider()
                        .padding(.leading, 28)
                    DashboardMetricLine(
                        title: "Care network",
                        value: stage.networkStatus,
                        systemImage: "person.2.fill",
                        tint: stage.key.accent
                    )
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 4)
                .background(
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .fill(Color(uiColor: .tertiarySystemGroupedBackground).opacity(0.78))
                )
            }
        }
    }

    private var signalCard: some View {
        NativeCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Live signal")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)
                        Text(stage.waveTitle)
                            .font(.title3.bold())
                    }

                    Spacer()

                    CapsuleInfo(text: "Live", systemImage: "waveform", tint: stage.key.accent)
                }

                SignalChartView(stage: stage)
                    .frame(height: 112)

                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 10),
                    GridItem(.flexible(), spacing: 10)
                ], spacing: 10) {
                    ForEach(stage.biomarkers) { biomarker in
                        BiomarkerTile(biomarker: biomarker, tint: stage.key.accent)
                    }
                }
            }
        }
    }

    private var responseCard: some View {
        NativeCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top, spacing: 12) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Care flow")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)
                        Text(stage.autoResponseTitle)
                            .font(.title3.weight(.bold))
                        Text(stage.autoResponseText)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: 12)

                    Text(stage.autoResponseBadge)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(stage.key.accent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(stage.key.accent.opacity(0.12))
                        )
                }

                VStack(spacing: 0) {
                    ForEach(Array(stage.highlights.prefix(2).enumerated()), id: \.element.id) { index, metric in
                        HighlightRow(metric: metric, tint: stage.key.accent)

                        if index == 0 {
                            Divider()
                                .padding(.leading, 48)
                        }
                    }
                }
                .padding(.horizontal, 2)
            }
        }
    }

    private var heroSummary: some View {
        VStack(alignment: .leading, spacing: 8) {
            ViewThatFits {
                HStack(spacing: 10) {
                    CapsuleInfo(text: "Patch online", systemImage: "dot.radiowaves.left.and.right", tint: stage.key.accent)

                    Label(stage.stageLabel, systemImage: stage.key.symbol)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(stage.key.accent)
                }

                VStack(alignment: .leading, spacing: 10) {
                    CapsuleInfo(text: "Patch online", systemImage: "dot.radiowaves.left.and.right", tint: stage.key.accent)

                    Label(stage.stageLabel, systemImage: stage.key.symbol)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(stage.key.accent)
                }
            }

            Text(stage.key.title)
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                .foregroundStyle(.primary)

            Text(stage.riskSummary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
    }

    private var footer: some View {
        Text("Presentation prototype only. This interface is a concept preview, not a clinical tool.")
            .font(.footnote)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 20)
            .padding(.top, 2)
    }
}

private struct ContactsScreen: View {
    let stage: DemoStage

    var body: some View {
        ZStack {
            AppScreenBackground(stage: stage)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    ScreenHeader(title: "Contacts")
                    NativeCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Trusted network")
                                .font(.title3.bold())
                            Text("The app keeps outreach calm, private, and specific. Only the right people are notified as risk changes.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                            CapsuleInfo(text: stage.networkStatus, systemImage: "person.2.wave.2.fill", tint: stage.key.accent)
                        }
                    }

                    ForEach(stage.contacts) { contact in
                        ContactCard(contact: contact, tint: stage.key.accent)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 28)
            }
        }
        .safeAreaPadding(.top, 4)
    }
}

private struct TimelineScreen: View {
    let stage: DemoStage

    var body: some View {
        ZStack {
            AppScreenBackground(stage: stage)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    ScreenHeader(title: "Timeline")
                    NativeCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Event timeline")
                                .font(.title3.bold())
                            Text("A clean sequence of what the patch detected, what the app did, and when caregivers were brought in.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                            HStack(spacing: 10) {
                                CapsuleInfo(text: stage.warningWindow, systemImage: "clock.fill", tint: stage.key.accent)
                                CapsuleInfo(text: "\(stage.timeline.count) updates", systemImage: "list.bullet.rectangle.portrait.fill", tint: stage.key.secondary)
                            }
                        }
                    }

                    NativeCard {
                        VStack(alignment: .leading, spacing: 18) {
                            ForEach(Array(stage.timeline.enumerated()), id: \.element.id) { index, event in
                                TimelineRow(
                                    event: event,
                                    isLast: index == stage.timeline.count - 1,
                                    tint: stage.key.accent
                                )
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 28)
            }
        }
        .safeAreaPadding(.top, 4)
    }
}

private struct SafetyScreen: View {
    let stage: DemoStage

    var body: some View {
        ZStack {
            AppScreenBackground(stage: stage)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    ScreenHeader(title: "Safety")
                    NativeCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Safety plan")
                                .font(.title3.bold())
                            Text("The app should stay calm under pressure, surface the next protective step, and help caregivers close the loop.")
                                .font(.body)
                                .foregroundStyle(.secondary)
                            CapsuleInfo(text: stage.autoResponseBadge, systemImage: "cross.case.fill", tint: stage.key.accent)
                        }
                    }

                    NativeCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Design rules")
                                .font(.headline)

                            ForEach(Array(stage.dashboardActions.enumerated()), id: \.offset) { index, action in
                                HStack(alignment: .top, spacing: 12) {
                                    Text("\(index + 1)")
                                        .font(.footnote.weight(.bold))
                                        .foregroundStyle(stage.key.accent)
                                        .frame(width: 24, height: 24)
                                        .background(
                                            Circle()
                                                .fill(stage.key.accent.opacity(0.12))
                                        )

                                    Text(action)
                                        .font(.body)
                                        .foregroundStyle(.primary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                    }

                    NativeCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Recovery and caregiver guidance")
                                .font(.headline)

                            ForEach(stage.safetyTips) { tip in
                                SafetyRow(tip: tip, tint: stage.key.accent)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 28)
            }
        }
        .safeAreaPadding(.top, 4)
    }
}

private struct ScreenHeader<Accessory: View>: View {
    let title: String
    @ViewBuilder var accessory: Accessory

    init(title: String, @ViewBuilder accessory: () -> Accessory = { EmptyView() }) {
        self.title = title
        self.accessory = accessory()
    }

    var body: some View {
        HStack {
            Text(title)
                .font(.system(.title, design: .rounded, weight: .bold))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.82)

            Spacer()

            accessory
        }
        .padding(.top, 2)
    }
}

private struct CapsuleInfo: View {
    let text: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.footnote.weight(.semibold))
            .foregroundStyle(tint)
            .lineLimit(1)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(tint.opacity(0.12))
            )
    }
}

private struct DashboardMetricLine: View {
    let title: String
    let value: String
    let systemImage: String
    let tint: Color

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Label(title, systemImage: systemImage)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .labelStyle(.titleAndIcon)

            Spacer(minLength: 12)

            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(tint)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 10)
    }
}

private struct BiomarkerTile: View {
    let biomarker: Biomarker
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(biomarker.name)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Text(biomarker.value)
                .font(.headline.weight(.semibold))
                .foregroundStyle(.primary)

            Text(biomarker.note)
                .font(.caption)
                .foregroundStyle(tint)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: 96, alignment: .topLeading)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(uiColor: .tertiarySystemGroupedBackground).opacity(0.82))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(tint.opacity(0.08), lineWidth: 1)
        )
    }
}

private struct HighlightRow: View {
    let metric: HighlightMetric
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "sparkles")
                .font(.footnote.weight(.bold))
                .foregroundStyle(tint)
                .frame(width: 32, height: 32)
                .background(
                    Circle()
                        .fill(tint.opacity(0.12))
                )

            VStack(alignment: .leading, spacing: 3) {
                Text(metric.label)
                    .font(.subheadline.weight(.semibold))
                Text(metric.note)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 12)

            Text(metric.value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(tint)
                .multilineTextAlignment(.trailing)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 12)
    }
}

private struct ContactCard: View {
    let contact: ContactState
    let tint: Color

    var body: some View {
        NativeCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 34))
                        .foregroundStyle(tint)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(contact.name)
                            .font(.headline)
                        Text(contact.role)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text(contact.status)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(tint)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(tint.opacity(0.12))
                        )
                }

                Text(contact.note)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(spacing: 10) {
                    CapsuleInfo(text: "Call", systemImage: "phone.fill", tint: tint)
                    CapsuleInfo(text: "Message", systemImage: "message.fill", tint: tint)
                }
            }
        }
    }
}

private struct TimelineRow: View {
    let event: TimelineEvent
    let isLast: Bool
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(spacing: 0) {
                Circle()
                    .fill(tint)
                    .frame(width: 11, height: 11)

                if !isLast {
                    Rectangle()
                        .fill(tint.opacity(0.18))
                        .frame(width: 2, height: 60)
                }
            }
            .padding(.top, 6)

            VStack(alignment: .leading, spacing: 6) {
                Text(event.time)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(tint)

                Text(event.title)
                    .font(.headline)

                Text(event.detail)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct SafetyRow: View {
    let tip: SafetyTip
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(tint.opacity(0.14))
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: "cross.case.fill")
                        .font(.footnote.weight(.bold))
                        .foregroundStyle(tint)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(tip.title)
                    .font(.subheadline.weight(.semibold))
                Text(tip.detail)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct RiskDialView: View {
    let stage: DemoStage

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            stage.key.accent.opacity(0.12),
                            stage.key.secondary.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Circle()
                .stroke(Color(uiColor: .separator).opacity(0.18), lineWidth: 16)

            Circle()
                .trim(from: 0, to: stage.risk)
                .stroke(
                    AngularGradient(
                        colors: [stage.key.secondary, stage.key.accent],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 16, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            VStack(spacing: 6) {
                Text("Risk")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text("\(Int(stage.risk * 100))%")
                    .font(.system(size: 42, weight: .bold))
                Text(stage.key.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(stage.key.accent)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(8)
    }
}

private struct SignalChartView: View {
    let stage: DemoStage

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                VStack(spacing: geometry.size.height / 4) {
                    ForEach(0..<4, id: \.self) { _ in
                        Rectangle()
                            .fill(Color(uiColor: .separator).opacity(0.12))
                            .frame(height: 1)
                    }
                }

                waveform(
                    in: geometry.size,
                    amplitude: stage.key == .alert ? 28 : stage.key == .rising ? 21 : stage.key == .recovery ? 14 : 9,
                    baseline: geometry.size.height * 0.42,
                    phase: stage.key == .stable ? 0.5 : stage.key == .rising ? 1.2 : stage.key == .alert ? 1.9 : 0.9,
                    frequency: stage.key == .alert ? 5.6 : stage.key == .rising ? 4.8 : 3.6
                )
                .stroke(
                    LinearGradient(
                        colors: [stage.key.secondary, stage.key.accent],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round)
                )

                waveform(
                    in: geometry.size,
                    amplitude: stage.key == .alert ? 16 : stage.key == .rising ? 12 : 8,
                    baseline: geometry.size.height * 0.68,
                    phase: stage.key == .stable ? 1.4 : stage.key == .rising ? 2.2 : stage.key == .alert ? 3.1 : 1.9,
                    frequency: stage.key == .alert ? 7.0 : stage.key == .rising ? 6.0 : 4.4
                )
                .stroke(
                    stage.key.secondary.opacity(0.7),
                    style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round, dash: [6, 8])
                )
            }
        }
    }

    private func waveform(in size: CGSize, amplitude: CGFloat, baseline: CGFloat, phase: CGFloat, frequency: CGFloat) -> Path {
        var path = Path()
        let steps = 90

        for step in 0...steps {
            let progress = CGFloat(step) / CGFloat(steps)
            let x = size.width * progress
            let envelope = 0.74 + (0.26 * sin(progress * .pi))
            let y = baseline + sin(progress * frequency * .pi + phase) * amplitude * envelope

            if step == 0 {
                path.move(to: CGPoint(x: x, y: y))
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
        }

        return path
    }
}

private struct NativeCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(.ultraThinMaterial)

                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(Color.white.opacity(0.34))
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .stroke(Color.white.opacity(0.5), lineWidth: 0.9)
            )
            .shadow(color: .black.opacity(0.05), radius: 22, x: 0, y: 10)
    }
}

private struct AppScreenBackground: View {
    let stage: DemoStage

    var body: some View {
        ZStack {
            Color(uiColor: .systemGroupedBackground)
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    stage.key.secondary.opacity(0.14),
                    Color.white.opacity(0.55),
                    stage.key.accent.opacity(0.05)
                ],
                startPoint: .topTrailing,
                endPoint: .bottomLeading
            )
            .ignoresSafeArea()

            Circle()
                .fill(stage.key.secondary.opacity(0.22))
                .frame(width: 260, height: 260)
                .blur(radius: 82)
                .offset(x: 156, y: -250)

            Circle()
                .fill(stage.key.accent.opacity(0.12))
                .frame(width: 300, height: 300)
                .blur(radius: 96)
                .offset(x: -150, y: 360)
        }
        .animation(.easeInOut(duration: 0.35), value: stage.key)
    }
}

#Preview {
    ContentView()
}
