import ../objc/runtime
import ../foundation/nsarray
import ./uiviewcontroller

type UIActivityViewController* = ptr object of UIViewController

proc initWithActivityItems*(v: UIActivityViewController, activityItems: NSArrayAbstract, applicationActivities: NSArrayAbstract): UIActivityViewController {.objc: "initWithActivityItems:applicationActivities:".}
