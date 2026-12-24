import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsarray]
import ./[uiview, uiscrollview, uitableviewcell]

type
  NSIndexPath* = ptr object of NSObject

  UITableViewStyle* {.size: sizeof(NSInteger).} = enum
    UITableViewStylePlain = 0
    UITableViewStyleGrouped = 1
    UITableViewStyleInsetGrouped = 2

  UITableViewRowAnimation* {.size: sizeof(NSInteger).} = enum
    UITableViewRowAnimationFade = 0
    UITableViewRowAnimationRight = 1
    UITableViewRowAnimationLeft = 2
    UITableViewRowAnimationTop = 3
    UITableViewRowAnimationBottom = 4
    UITableViewRowAnimationNone = 5
    UITableViewRowAnimationMiddle = 6
    UITableViewRowAnimationAutomatic = 100

  UITableView* = ptr object of UIScrollView

proc indexPathForRow*(cls: typedesc[NSIndexPath], row: int, section: int): NSIndexPath {.objc: "indexPathForRow:inSection:".}
proc row*(ip: NSIndexPath): int {.objc: "row".}
proc section*(ip: NSIndexPath): int {.objc: "section".}

proc initWithFrameStyle*(t: UITableView, frame: CGRect, style: UITableViewStyle): UITableView {.objc: "initWithFrame:style:".}
proc initWithFrame*(t: UITableView, frame: CGRect): UITableView {.objc: "initWithFrame:".}

proc dataSource*(t: UITableView): NSObject {.objc: "dataSource".}
proc setDataSource*(t: UITableView, d: NSObject) {.objc: "setDataSource:".}
proc delegate*(t: UITableView): NSObject {.objc: "delegate".}
proc setDelegate*(t: UITableView, d: NSObject) {.objc: "setDelegate:".}
proc reloadData*(t: UITableView) {.objc: "reloadData".}

proc rowHeight*(t: UITableView): CGFloat {.objc: "rowHeight".}
proc setRowHeight*(t: UITableView, h: CGFloat) {.objc: "setRowHeight:".}
proc separatorStyle*(t: UITableView): UITableViewCellSeparatorStyle {.objc: "separatorStyle".}
proc setSeparatorStyle*(t: UITableView, s: UITableViewCellSeparatorStyle) {.objc: "setSeparatorStyle:".}
proc tableHeaderView*(t: UITableView): UIView {.objc: "tableHeaderView".}
proc setTableHeaderView*(t: UITableView, v: UIView) {.objc: "setTableHeaderView:".}
proc tableFooterView*(t: UITableView): UIView {.objc: "tableFooterView".}
proc setTableFooterView*(t: UITableView, v: UIView) {.objc: "setTableFooterView:".}

proc registerClass*(t: UITableView, cellClass: ObjcClass, reuseIdentifier: NSString) {.objc: "registerClass:forCellReuseIdentifier:".}
proc dequeueReusableCellWithIdentifier*(t: UITableView, identifier: NSString): UITableViewCell {.objc: "dequeueReusableCellWithIdentifier:".}
proc dequeueReusableCellWithIdentifier*(t: UITableView, identifier: NSString, indexPath: NSIndexPath): UITableViewCell {.objc: "dequeueReusableCellWithIdentifier:forIndexPath:".}

proc numberOfSections*(t: UITableView): NSInteger {.objc: "numberOfSections".}
proc numberOfRowsInSection*(t: UITableView, section: NSInteger): NSInteger {.objc: "numberOfRowsInSection:".}
proc cellForRowAtIndexPath*(t: UITableView, indexPath: NSIndexPath): UITableViewCell {.objc: "cellForRowAtIndexPath:".}
proc deselectRowAtIndexPath*(t: UITableView, indexPath: NSIndexPath, animated: BOOL) {.objc: "deselectRowAtIndexPath:animated:".}
proc setEditing*(t: UITableView, editing: BOOL) {.objc: "setEditing:".}
proc setEditing*(t: UITableView, editing: BOOL, animated: BOOL) {.objc: "setEditing:animated:".}
proc isEditing*(t: UITableView): BOOL {.objc: "isEditing".}
proc beginUpdates*(t: UITableView) {.objc: "beginUpdates".}
proc endUpdates*(t: UITableView) {.objc: "endUpdates".}
proc insertRowsAtIndexPaths*(t: UITableView, indexPaths: NSArray[NSIndexPath], animation: UITableViewRowAnimation) {.objc: "insertRowsAtIndexPaths:withRowAnimation:".}
proc deleteRowsAtIndexPaths*(t: UITableView, indexPaths: NSArray[NSIndexPath], animation: UITableViewRowAnimation) {.objc: "deleteRowsAtIndexPaths:withRowAnimation:".}
proc visibleCells*(t: UITableView): NSArray[UITableViewCell] {.objc: "visibleCells".}
