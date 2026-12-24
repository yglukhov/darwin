import ../objc/[runtime, blocks]
import ../foundation/[nsstring, nsarray]
import ./[uiviewcontroller, uitextfield]

type
  UIAlertActionStyle* {.size: sizeof(NSInteger).} = enum
    UIAlertActionStyleDefault = 0
    UIAlertActionStyleCancel = 1
    UIAlertActionStyleDestructive = 2

  UIAlertControllerStyle* {.size: sizeof(NSInteger).} = enum
    UIAlertControllerStyleActionSheet = 0
    UIAlertControllerStyleAlert = 1

  UIAlertAction* = ptr object of NSObject
  UIAlertController* = ptr object of UIViewController

proc actionWithTitle*(cls: typedesc[UIAlertAction], title: NSString, style: UIAlertActionStyle, handler: Block[proc(action: UIAlertAction)]): UIAlertAction {.objc: "actionWithTitle:style:handler:".}
proc actionWithTitle*(cls: typedesc[UIAlertAction], title: NSString, style: UIAlertActionStyle, handler: proc(action: UIAlertAction)): UIAlertAction {.inline.} =
  let b = toBlock(handler)
  result = cls.actionWithTitle(title, style, b)
  b.release()

proc title*(a: UIAlertAction): NSString {.objc: "title".}
proc style*(a: UIAlertAction): UIAlertActionStyle {.objc: "style".}
proc isEnabled*(a: UIAlertAction): BOOL {.objc: "isEnabled".}
proc setEnabled*(a: UIAlertAction, enabled: BOOL) {.objc: "setEnabled:".}

proc alertControllerWithTitle*(cls: typedesc[UIAlertController], title: NSString, message: NSString, preferredStyle: UIAlertControllerStyle): UIAlertController {.objc: "alertControllerWithTitle:message:preferredStyle:".}
proc message*(c: UIAlertController): NSString {.objc: "message".}
proc setMessage*(c: UIAlertController, message: NSString) {.objc: "setMessage:".}
proc preferredStyle*(c: UIAlertController): UIAlertControllerStyle {.objc: "preferredStyle".}
proc addAction*(c: UIAlertController, action: UIAlertAction) {.objc: "addAction:".}
proc actions*(c: UIAlertController): NSArray[UIAlertAction] {.objc: "actions".}
proc preferredAction*(c: UIAlertController): UIAlertAction {.objc: "preferredAction".}
proc setPreferredAction*(c: UIAlertController, action: UIAlertAction) {.objc: "setPreferredAction:".}

proc addTextFieldWithConfigurationHandler*(c: UIAlertController, handler: Block[proc(tf: UITextField)]) {.objc: "addTextFieldWithConfigurationHandler:".}
proc addTextFieldWithConfigurationHandler*(c: UIAlertController, handler: proc(tf: UITextField)) {.inline.} =
  let b = toBlock(handler)
  c.addTextFieldWithConfigurationHandler(b)
  b.release()

proc textFields*(c: UIAlertController): NSArray[UITextField] {.objc: "textFields".}
