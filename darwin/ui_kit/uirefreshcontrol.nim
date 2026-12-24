import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsattributedstring
import ./uicontrol

type UIRefreshControl* = ptr object of UIControl

proc initWithFrame*(r: UIRefreshControl, frame: CGRect): UIRefreshControl {.objc: "initWithFrame:".}
proc isRefreshing*(r: UIRefreshControl): BOOL {.objc: "isRefreshing".}
proc beginRefreshing*(r: UIRefreshControl) {.objc: "beginRefreshing".}
proc endRefreshing*(r: UIRefreshControl) {.objc: "endRefreshing".}
proc attributedTitle*(r: UIRefreshControl): NSAttributedString {.objc: "attributedTitle".}
proc setAttributedTitle*(r: UIRefreshControl, title: NSAttributedString) {.objc: "setAttributedTitle:".}
