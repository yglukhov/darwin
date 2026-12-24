import ../objc/runtime
import ../foundation/nsstring
import ./[uicolor, uiimage]

type
  UIBarButtonItemStyle* {.size: sizeof(NSInteger).} = enum
    UIBarButtonItemStylePlain = 0
    UIBarButtonItemStyleBordered = 1
    UIBarButtonItemStyleProminent = 2

  UIBarButtonSystemItem* {.size: sizeof(NSInteger).} = enum
    UIBarButtonSystemItemDone = 0
    UIBarButtonSystemItemCancel = 1
    UIBarButtonSystemItemEdit = 2
    UIBarButtonSystemItemSave = 3
    UIBarButtonSystemItemAdd = 4
    UIBarButtonSystemItemFlexibleSpace = 5
    UIBarButtonSystemItemFixedSpace = 6
    UIBarButtonSystemItemCompose = 7
    UIBarButtonSystemItemReply = 8
    UIBarButtonSystemItemAction = 9
    UIBarButtonSystemItemOrganize = 10
    UIBarButtonSystemItemBookmarks = 11
    UIBarButtonSystemItemSearch = 12
    UIBarButtonSystemItemRefresh = 13
    UIBarButtonSystemItemStop = 14
    UIBarButtonSystemItemCamera = 15
    UIBarButtonSystemItemTrash = 16
    UIBarButtonSystemItemPlay = 17
    UIBarButtonSystemItemPause = 18
    UIBarButtonSystemItemRewind = 19
    UIBarButtonSystemItemFastForward = 20
    UIBarButtonSystemItemUndo = 21
    UIBarButtonSystemItemRedo = 22
    UIBarButtonSystemItemClose = 24

  UIBarButtonItem* = ptr object of NSObject

const UIBarButtonItemStyleDone* = UIBarButtonItemStyleProminent

proc initWithTitle*(item: UIBarButtonItem, title: NSString, style: UIBarButtonItemStyle, target: NSObject, action: SEL): UIBarButtonItem {.objc: "initWithTitle:style:target:action:".}
proc initWithImage*(item: UIBarButtonItem, image: UIImage, style: UIBarButtonItemStyle, target: NSObject, action: SEL): UIBarButtonItem {.objc: "initWithImage:style:target:action:".}
proc initWithBarButtonSystemItem*(item: UIBarButtonItem, systemItem: UIBarButtonSystemItem, target: NSObject, action: SEL): UIBarButtonItem {.objc: "initWithBarButtonSystemItem:target:action:".}

proc title*(item: UIBarButtonItem): NSString {.objc: "title".}
proc setTitle*(item: UIBarButtonItem, title: NSString) {.objc: "setTitle:".}
proc image*(item: UIBarButtonItem): UIImage {.objc: "image".}
proc setImage*(item: UIBarButtonItem, image: UIImage) {.objc: "setImage:".}
proc style*(item: UIBarButtonItem): UIBarButtonItemStyle {.objc: "style".}
proc setStyle*(item: UIBarButtonItem, style: UIBarButtonItemStyle) {.objc: "setStyle:".}
proc isEnabled*(item: UIBarButtonItem): BOOL {.objc: "isEnabled".}
proc setEnabled*(item: UIBarButtonItem, enabled: BOOL) {.objc: "setEnabled:".}
proc tintColor*(item: UIBarButtonItem): UIColor {.objc: "tintColor".}
proc setTintColor*(item: UIBarButtonItem, color: UIColor) {.objc: "setTintColor:".}
proc tag*(item: UIBarButtonItem): NSInteger {.objc: "tag".}
proc setTag*(item: UIBarButtonItem, tag: NSInteger) {.objc: "setTag:".}
