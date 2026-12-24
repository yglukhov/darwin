import ../objc/runtime
import ../foundation/[nsstring, nsarray]
import ./uiimage

type UIPasteboard* = ptr object of NSObject

proc generalPasteboard*(cls: typedesc[UIPasteboard]): UIPasteboard {.objc.}
proc name*(p: UIPasteboard): NSString {.objc.}
proc string*(p: UIPasteboard): NSString {.objc.}
proc setString*(p: UIPasteboard, value: NSString) {.objc: "setString:".}
proc hasStrings*(p: UIPasteboard): BOOL {.objc.}
proc image*(p: UIPasteboard): UIImage {.objc.}
proc setImage*(p: UIPasteboard, value: UIImage) {.objc: "setImage:".}
proc hasImages*(p: UIPasteboard): BOOL {.objc.}
proc numberOfItems*(p: UIPasteboard): NSInteger {.objc.}
