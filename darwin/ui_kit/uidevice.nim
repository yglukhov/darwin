import ../objc/runtime
import ../foundation/[nsstring, nsuuid]
import ./uikittypes

type UIDevice* = ptr object of NSObject

proc currentDevice*(n: typedesc[UIDevice]): UIDevice {.objc.}
proc name*(d: UIDevice): NSString {.objc.}
proc model*(d: UIDevice): NSString {.objc.}
proc localizedModel*(d: UIDevice): NSString {.objc.}
proc systemName*(d: UIDevice): NSString {.objc.}
proc systemVersion*(d: UIDevice): NSString {.objc.}
proc identifierForVendor*(d: UIDevice): NSUUID {.objc.}
proc userInterfaceIdiom*(d: UIDevice): UIUserInterfaceIdiom {.objc.}
proc orientation*(d: UIDevice): UIDeviceOrientation {.objc.}
proc batteryLevel*(d: UIDevice): cfloat {.objc.}
proc batteryState*(d: UIDevice): UIDeviceBatteryState {.objc.}
proc isBatteryMonitoringEnabled*(d: UIDevice): BOOL {.objc.}
proc setBatteryMonitoringEnabled*(d: UIDevice, enabled: BOOL) {.objc: "setBatteryMonitoringEnabled:".}
proc beginGeneratingDeviceOrientationNotifications*(d: UIDevice) {.objc.}
proc endGeneratingDeviceOrientationNotifications*(d: UIDevice) {.objc.}
