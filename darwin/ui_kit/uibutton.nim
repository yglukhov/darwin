import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsattributedstring]
import ./[uikittypes, uicontrol, uicolor, uilabel, uiimage, uiimageview]

type
  UIButtonType* {.size: sizeof(NSInteger).} = enum
    UIButtonTypeCustom = 0
    UIButtonTypeSystem = 1
    UIButtonTypeDetailDisclosure = 2
    UIButtonTypeInfoLight = 3
    UIButtonTypeInfoDark = 4
    UIButtonTypeContactAdd = 5
    UIButtonTypeClose = 7

  UIButton* = ptr object of UIControl

  UIButtonConfiguration* = ptr object of NSObject

  UIButtonConfigurationCornerStyle* {.size: sizeof(NSInteger).} = enum
    UIButtonConfigurationCornerStyleFixed = -1
    UIButtonConfigurationCornerStyleDynamic = 0
    UIButtonConfigurationCornerStyleSmall = 1
    UIButtonConfigurationCornerStyleMedium = 2
    UIButtonConfigurationCornerStyleLarge = 3
    UIButtonConfigurationCornerStyleCapsule = 4

const UIButtonTypeRoundedRect* = UIButtonTypeSystem

proc plainButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc.}
proc tintedButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc.}
proc grayButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc.}
proc filledButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc.}
proc borderedButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc.}

proc title*(c: UIButtonConfiguration): NSString {.objc.}
proc setTitle*(c: UIButtonConfiguration, title: NSString) {.objc: "setTitle:".}
proc image*(c: UIButtonConfiguration): UIImage {.objc.}
proc setImage*(c: UIButtonConfiguration, image: UIImage) {.objc: "setImage:".}
proc imagePadding*(c: UIButtonConfiguration): CGFloat {.objc.}
proc setImagePadding*(c: UIButtonConfiguration, p: CGFloat) {.objc: "setImagePadding:".}
proc baseForegroundColor*(c: UIButtonConfiguration): UIColor {.objc.}
proc setBaseForegroundColor*(c: UIButtonConfiguration, color: UIColor) {.objc: "setBaseForegroundColor:".}
proc baseBackgroundColor*(c: UIButtonConfiguration): UIColor {.objc.}
proc setBaseBackgroundColor*(c: UIButtonConfiguration, color: UIColor) {.objc: "setBaseBackgroundColor:".}
proc cornerStyle*(c: UIButtonConfiguration): UIButtonConfigurationCornerStyle {.objc.}
proc setCornerStyle*(c: UIButtonConfiguration, style: UIButtonConfigurationCornerStyle) {.objc: "setCornerStyle:".}

proc configuration*(b: UIButton): UIButtonConfiguration {.objc.}
proc setConfiguration*(b: UIButton, config: UIButtonConfiguration) {.objc: "setConfiguration:".}

proc buttonWithType*(b: typedesc[UIButton], buttonType: UIButtonType): UIButton {.objc: "buttonWithType:".}
proc initWithFrame*(b: UIButton, frame: CGRect): UIButton {.objc: "initWithFrame:".}

proc buttonType*(b: UIButton): UIButtonType {.objc.}
proc setTitle*(b: UIButton, title: NSString, state: UIControlState) {.objc: "setTitle:forState:".}
proc setTitleColor*(b: UIButton, color: UIColor, state: UIControlState) {.objc: "setTitleColor:forState:".}
proc setTitleShadowColor*(b: UIButton, color: UIColor, state: UIControlState) {.objc: "setTitleShadowColor:forState:".}
proc setAttributedTitle*(b: UIButton, title: NSAttributedString, state: UIControlState) {.objc: "setAttributedTitle:forState:".}
proc setImage*(b: UIButton, image: UIImage, state: UIControlState) {.objc: "setImage:forState:".}
proc setBackgroundImage*(b: UIButton, image: UIImage, state: UIControlState) {.objc: "setBackgroundImage:forState:".}

proc titleForState*(b: UIButton, state: UIControlState): NSString {.objc: "titleForState:".}
proc titleColorForState*(b: UIButton, state: UIControlState): UIColor {.objc: "titleColorForState:".}
proc imageForState*(b: UIButton, state: UIControlState): UIImage {.objc: "imageForState:".}

proc currentTitle*(b: UIButton): NSString {.objc.}
proc currentTitleColor*(b: UIButton): UIColor {.objc.}
proc currentImage*(b: UIButton): UIImage {.objc.}
proc currentBackgroundImage*(b: UIButton): UIImage {.objc.}
proc titleLabel*(b: UIButton): UILabel {.objc.}
proc imageView*(b: UIButton): UIImageView {.objc.}

proc contentEdgeInsets*(b: UIButton): UIEdgeInsets {.objc.}
proc setContentEdgeInsets*(b: UIButton, insets: UIEdgeInsets) {.objc: "setContentEdgeInsets:".}
