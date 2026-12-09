import MetricKit
import UIKit

@objc(EmpoAppDelegate)
final class EmpoAppDelegate: UIResponder, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        // Under LiveContainer, the exit counts also hold the other apps.
        if !AppInfo.runsInLiveContainer {
            MXMetricManager.shared.add(BackgroundExitReports.shared)
        }
        return true
    }
}
