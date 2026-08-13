import Foundation

/// Timer-driven stand-in for the realtime order feed. In production these
/// transitions arrived over a socket + push notifications; here each stage
/// advances on a fixed schedule so the tracking screen can be demoed
/// end-to-end in under half a minute.
final class OrderTrackingService {

    private let onStatusChange: (OrderStatus) -> Void
    private var timer: Timer?
    private var status: OrderStatus = .placed

    /// Seconds each stage lasts before moving to the next.
    private let stageDurations: [OrderStatus: TimeInterval] = [
        .placed: 5,
        .preparing: 9,
        .riderOnTheWay: 11,
    ]

    init(onStatusChange: @escaping (OrderStatus) -> Void) {
        self.onStatusChange = onStatusChange
    }

    func start() {
        scheduleNextTransition()
    }

    func cancel() {
        timer?.invalidate()
        timer = nil
    }

    private func scheduleNextTransition() {
        guard let duration = stageDurations[status],
              let next = OrderStatus(rawValue: status.rawValue + 1) else { return }

        timer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            guard let self else { return }
            self.status = next
            self.onStatusChange(next)
            self.scheduleNextTransition()
        }
    }
}
