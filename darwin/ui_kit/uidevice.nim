import ../objc/runtime
import ../foundation/[nsstring, nsuuid]
import ./uikittypes

type UIDevice* = ptr object of NSObject

proc currentDevice*(n: typedesc[UIDevice]): UIDevice {.objc: "currentDevice".}
proc name*(d: UIDevice): NSString {.objc: "name".}
proc model*(d: UIDevice): NSString {.objc: "model".}
proc localizedModel*(d: UIDevice): NSString {.objc: "localizedModel".}
proc systemName*(d: UIDevice): NSString {.objc: "systemName".}
proc systemVersion*(d: UIDevice): NSString {.objc: "systemVersion".}
proc identifierForVendor*(d: UIDevice): NSUUID {.objc: "identifierForVendor".}
proc userInterfaceIdiom*(d: UIDevice): UIUserInterfaceIdiom {.objc: "userInterfaceIdiom".}
proc orientation*(d: UIDevice): UIDeviceOrientation {.objc: "orientation".}
proc batteryLevel*(d: UIDevice): cfloat {.objc: "batteryLevel".}
proc batteryState*(d: UIDevice): UIDeviceBatteryState {.objc: "batteryState".}
proc isBatteryMonitoringEnabled*(d: UIDevice): BOOL {.objc: "isBatteryMonitoringEnabled".}
proc setBatteryMonitoringEnabled*(d: UIDevice, enabled: BOOL) {.objc: "setBatteryMonitoringEnabled:".}
proc beginGeneratingDeviceOrientationNotifications*(d: UIDevice) {.objc: "beginGeneratingDeviceOrientationNotifications".}
proc endGeneratingDeviceOrientationNotifications*(d: UIDevice) {.objc: "endGeneratingDeviceOrientationNotifications".}
