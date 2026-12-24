import ../objc/runtime

type UIResponder* = ptr object of NSObject

proc nextResponder*(r: UIResponder): UIResponder {.objc: "nextResponder".}
proc canBecomeFirstResponder*(r: UIResponder): BOOL {.objc: "canBecomeFirstResponder".}
proc canResignFirstResponder*(r: UIResponder): BOOL {.objc: "canResignFirstResponder".}
proc isFirstResponder*(r: UIResponder): BOOL {.objc: "isFirstResponder".}
proc becomeFirstResponder*(r: UIResponder): BOOL {.objc: "becomeFirstResponder".}
proc resignFirstResponder*(r: UIResponder): BOOL {.objc: "resignFirstResponder".}
