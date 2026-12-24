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

proc plainButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc: "plainButtonConfiguration".}
proc tintedButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc: "tintedButtonConfiguration".}
proc grayButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc: "grayButtonConfiguration".}
proc filledButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc: "filledButtonConfiguration".}
proc borderedButtonConfiguration*(c: typedesc[UIButtonConfiguration]): UIButtonConfiguration {.objc: "borderedButtonConfiguration".}

proc title*(c: UIButtonConfiguration): NSString {.objc: "title".}
proc setTitle*(c: UIButtonConfiguration, title: NSString) {.objc: "setTitle:".}
proc image*(c: UIButtonConfiguration): UIImage {.objc: "image".}
proc setImage*(c: UIButtonConfiguration, image: UIImage) {.objc: "setImage:".}
proc imagePadding*(c: UIButtonConfiguration): CGFloat {.objc: "imagePadding".}
proc setImagePadding*(c: UIButtonConfiguration, p: CGFloat) {.objc: "setImagePadding:".}
proc baseForegroundColor*(c: UIButtonConfiguration): UIColor {.objc: "baseForegroundColor".}
proc setBaseForegroundColor*(c: UIButtonConfiguration, color: UIColor) {.objc: "setBaseForegroundColor:".}
proc baseBackgroundColor*(c: UIButtonConfiguration): UIColor {.objc: "baseBackgroundColor".}
proc setBaseBackgroundColor*(c: UIButtonConfiguration, color: UIColor) {.objc: "setBaseBackgroundColor:".}
proc cornerStyle*(c: UIButtonConfiguration): UIButtonConfigurationCornerStyle {.objc: "cornerStyle".}
proc setCornerStyle*(c: UIButtonConfiguration, style: UIButtonConfigurationCornerStyle) {.objc: "setCornerStyle:".}

proc configuration*(b: UIButton): UIButtonConfiguration {.objc: "configuration".}
proc setConfiguration*(b: UIButton, config: UIButtonConfiguration) {.objc: "setConfiguration:".}

proc buttonWithType*(b: typedesc[UIButton], buttonType: UIButtonType): UIButton {.objc: "buttonWithType:".}
proc initWithFrame*(b: UIButton, frame: CGRect): UIButton {.objc: "initWithFrame:".}

proc buttonType*(b: UIButton): UIButtonType {.objc: "buttonType".}
proc setTitle*(b: UIButton, title: NSString, state: UIControlState) {.objc: "setTitle:forState:".}
proc setTitleColor*(b: UIButton, color: UIColor, state: UIControlState) {.objc: "setTitleColor:forState:".}
proc setTitleShadowColor*(b: UIButton, color: UIColor, state: UIControlState) {.objc: "setTitleShadowColor:forState:".}
proc setAttributedTitle*(b: UIButton, title: NSAttributedString, state: UIControlState) {.objc: "setAttributedTitle:forState:".}
proc setImage*(b: UIButton, image: UIImage, state: UIControlState) {.objc: "setImage:forState:".}
proc setBackgroundImage*(b: UIButton, image: UIImage, state: UIControlState) {.objc: "setBackgroundImage:forState:".}

proc titleForState*(b: UIButton, state: UIControlState): NSString {.objc: "titleForState:".}
proc titleColorForState*(b: UIButton, state: UIControlState): UIColor {.objc: "titleColorForState:".}
proc imageForState*(b: UIButton, state: UIControlState): UIImage {.objc: "imageForState:".}

proc currentTitle*(b: UIButton): NSString {.objc: "currentTitle".}
proc currentTitleColor*(b: UIButton): UIColor {.objc: "currentTitleColor".}
proc currentImage*(b: UIButton): UIImage {.objc: "currentImage".}
proc currentBackgroundImage*(b: UIButton): UIImage {.objc: "currentBackgroundImage".}
proc titleLabel*(b: UIButton): UILabel {.objc: "titleLabel".}
proc imageView*(b: UIButton): UIImageView {.objc: "imageView".}

proc contentEdgeInsets*(b: UIButton): UIEdgeInsets {.objc: "contentEdgeInsets".}
proc setContentEdgeInsets*(b: UIButton, insets: UIEdgeInsets) {.objc: "setContentEdgeInsets:".}
