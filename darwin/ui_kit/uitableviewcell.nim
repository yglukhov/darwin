import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsstring
import ./[uiview, uilabel, uiimageview]

type
  UITableViewCellStyle* {.size: sizeof(NSInteger).} = enum
    UITableViewCellStyleDefault = 0
    UITableViewCellStyleValue1 = 1
    UITableViewCellStyleValue2 = 2
    UITableViewCellStyleSubtitle = 3

  UITableViewCellSelectionStyle* {.size: sizeof(NSInteger).} = enum
    UITableViewCellSelectionStyleNone = 0
    UITableViewCellSelectionStyleBlue = 1
    UITableViewCellSelectionStyleGray = 2
    UITableViewCellSelectionStyleDefault = 3

  UITableViewCellAccessoryType* {.size: sizeof(NSInteger).} = enum
    UITableViewCellAccessoryNone = 0
    UITableViewCellAccessoryDisclosureIndicator = 1
    UITableViewCellAccessoryDetailDisclosureButton = 2
    UITableViewCellAccessoryCheckmark = 3
    UITableViewCellAccessoryDetailButton = 4

  UITableViewCellSeparatorStyle* {.size: sizeof(NSInteger).} = enum
    UITableViewCellSeparatorStyleNone = 0
    UITableViewCellSeparatorStyleSingleLine = 1
    UITableViewCellSeparatorStyleSingleLineEtched = 2

  UITableViewCellEditingStyle* {.size: sizeof(NSInteger).} = enum
    UITableViewCellEditingStyleNone = 0
    UITableViewCellEditingStyleDelete = 1
    UITableViewCellEditingStyleInsert = 2

  UITableViewCell* = ptr object of UIView

proc initWithStyle*(c: UITableViewCell, style: UITableViewCellStyle, reuseIdentifier: NSString): UITableViewCell {.objc: "initWithStyle:reuseIdentifier:".}
proc initWithFrameReuseIdentifier*(c: UITableViewCell, frame: CGRect, reuseIdentifier: NSString): UITableViewCell {.objc: "initWithFrame:reuseIdentifier:".}

proc contentView*(c: UITableViewCell): UIView {.objc.}
proc textLabel*(c: UITableViewCell): UILabel {.objc.}
proc detailTextLabel*(c: UITableViewCell): UILabel {.objc.}
proc imageView*(c: UITableViewCell): UIImageView {.objc.}
proc reuseIdentifier*(c: UITableViewCell): NSString {.objc.}
proc accessoryType*(c: UITableViewCell): UITableViewCellAccessoryType {.objc.}
proc setAccessoryType*(c: UITableViewCell, t: UITableViewCellAccessoryType) {.objc: "setAccessoryType:".}
proc accessoryView*(c: UITableViewCell): UIView {.objc.}
proc setAccessoryView*(c: UITableViewCell, v: UIView) {.objc: "setAccessoryView:".}
proc selectionStyle*(c: UITableViewCell): UITableViewCellSelectionStyle {.objc.}
proc setSelectionStyle*(c: UITableViewCell, s: UITableViewCellSelectionStyle) {.objc: "setSelectionStyle:".}
proc isSelected*(c: UITableViewCell): BOOL {.objc.}
proc setSelected*(c: UITableViewCell, selected: BOOL) {.objc: "setSelected:".}
proc isHighlighted*(c: UITableViewCell): BOOL {.objc.}
proc setHighlighted*(c: UITableViewCell, highlighted: BOOL) {.objc: "setHighlighted:".}
proc isEditing*(c: UITableViewCell): BOOL {.objc.}
proc setEditing*(c: UITableViewCell, editing: BOOL) {.objc: "setEditing:".}
proc setEditingAnimated*(c: UITableViewCell, editing: BOOL, animated: BOOL) {.objc: "setEditing:animated:".}
