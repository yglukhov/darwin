import ../objc/runtime

type NSIndexPath* = ptr object of NSObject

proc indexPathForRow*(cls: typedesc[NSIndexPath], row: int, section: int): NSIndexPath {.objc: "indexPathForRow:inSection:".}
proc row*(ip: NSIndexPath): int {.objc.}
proc section*(ip: NSIndexPath): int {.objc.}
