import ../objc/runtime
import ../core_graphics/[cggeometry, cgimage]
import ../foundation/[nsstring, nsdata]

type
  UIImage* = ptr object of NSObject

  UIImageOrientation* {.size: sizeof(NSInteger).} = enum
    UIImageOrientationUp = 0
    UIImageOrientationDown = 1
    UIImageOrientationLeft = 2
    UIImageOrientationRight = 3
    UIImageOrientationUpMirrored = 4
    UIImageOrientationDownMirrored = 5
    UIImageOrientationLeftMirrored = 6
    UIImageOrientationRightMirrored = 7

proc imageNamed*(cls: typedesc[UIImage], name: NSString): UIImage {.objc: "imageNamed:".}
proc systemImageNamed*(cls: typedesc[UIImage], name: NSString): UIImage {.objc: "systemImageNamed:".}
proc imageWithContentsOfFile*(cls: typedesc[UIImage], path: NSString): UIImage {.objc: "imageWithContentsOfFile:".}
proc imageWithData*(cls: typedesc[UIImage], data: NSData): UIImage {.objc: "imageWithData:".}
proc imageWithDataScale*(cls: typedesc[UIImage], data: NSData, scale: CGFloat): UIImage {.objc: "imageWithData:scale:".}
proc imageWithCGImage*(cls: typedesc[UIImage], cgImage: CGImage): UIImage {.objc: "imageWithCGImage:".}
proc imageWithCGImageScaleOrientation*(cls: typedesc[UIImage], cgImage: CGImage, scale: CGFloat, orientation: UIImageOrientation): UIImage {.objc: "imageWithCGImage:scale:orientation:".}

proc initWithContentsOfFile*(img: UIImage, path: NSString): UIImage {.objc: "initWithContentsOfFile:".}
proc initWithData*(img: UIImage, data: NSData): UIImage {.objc: "initWithData:".}
proc initWithCGImage*(img: UIImage, cgImage: CGImage): UIImage {.objc: "initWithCGImage:".}

proc size*(img: UIImage): CGSize {.objc: "size".}
proc scale*(img: UIImage): CGFloat {.objc: "scale".}
proc cgImage*(img: UIImage): CGImage {.objc: "CGImage".}
proc imageOrientation*(img: UIImage): UIImageOrientation {.objc: "imageOrientation".}

proc drawAtPoint*(img: UIImage, point: CGPoint) {.objc: "drawAtPoint:".}
proc drawInRect*(img: UIImage, rect: CGRect) {.objc: "drawInRect:".}
