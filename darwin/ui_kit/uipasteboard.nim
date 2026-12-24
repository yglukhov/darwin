import ../objc/runtime
import ../foundation/[nsstring, nsarray]
import ./uiimage

type UIPasteboard* = ptr object of NSObject

proc generalPasteboard*(cls: typedesc[UIPasteboard]): UIPasteboard {.objc: "generalPasteboard".}
proc name*(p: UIPasteboard): NSString {.objc: "name".}
proc string*(p: UIPasteboard): NSString {.objc: "string".}
proc setString*(p: UIPasteboard, value: NSString) {.objc: "setString:".}
proc hasStrings*(p: UIPasteboard): BOOL {.objc: "hasStrings".}
proc image*(p: UIPasteboard): UIImage {.objc: "image".}
proc setImage*(p: UIPasteboard, value: UIImage) {.objc: "setImage:".}
proc hasImages*(p: UIPasteboard): BOOL {.objc: "hasImages".}
proc numberOfItems*(p: UIPasteboard): NSInteger {.objc: "numberOfItems".}
