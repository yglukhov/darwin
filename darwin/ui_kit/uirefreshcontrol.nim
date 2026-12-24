import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsattributedstring
import ./uicontrol

type UIRefreshControl* = ptr object of UIControl

proc initWithFrame*(r: UIRefreshControl, frame: CGRect): UIRefreshControl {.objc: "initWithFrame:".}
proc isRefreshing*(r: UIRefreshControl): BOOL {.objc.}
proc beginRefreshing*(r: UIRefreshControl) {.objc.}
proc endRefreshing*(r: UIRefreshControl) {.objc.}
proc attributedTitle*(r: UIRefreshControl): NSAttributedString {.objc.}
proc setAttributedTitle*(r: UIRefreshControl, title: NSAttributedString) {.objc: "setAttributedTitle:".}
