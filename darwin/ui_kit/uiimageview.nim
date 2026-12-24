import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nsarray
import ./[uiview, uiimage]

type UIImageView* = ptr object of UIView

proc initWithFrame*(v: UIImageView, frame: CGRect): UIImageView {.objc: "initWithFrame:".}
proc initWithImage*(v: UIImageView, image: UIImage): UIImageView {.objc: "initWithImage:".}

proc image*(v: UIImageView): UIImage {.objc.}
proc setImage*(v: UIImageView, image: UIImage) {.objc: "setImage:".}
proc highlightedImage*(v: UIImageView): UIImage {.objc.}
proc setHighlightedImage*(v: UIImageView, image: UIImage) {.objc: "setHighlightedImage:".}
proc isHighlighted*(v: UIImageView): BOOL {.objc.}
proc setHighlighted*(v: UIImageView, highlighted: BOOL) {.objc: "setHighlighted:".}
proc animationImages*(v: UIImageView): NSArray[UIImage] {.objc.}
proc setAnimationImages*(v: UIImageView, images: NSArray[UIImage]) {.objc: "setAnimationImages:".}
proc startAnimating*(v: UIImageView) {.objc.}
proc stopAnimating*(v: UIImageView) {.objc.}
proc isAnimating*(v: UIImageView): BOOL {.objc.}
