import ../objc/runtime
import ../core_graphics/cggeometry
import ../foundation/nstexttypes

export nstexttypes

when defined(ios):
  {.passL: "-framework UIKit".}

type
  UIWindowLevel* = CGFloat

  UIEdgeInsets* {.bycopy.} = object
    top*: CGFloat
    left*: CGFloat
    bottom*: CGFloat
    right*: CGFloat

  UIInterfaceOrientation* {.size: sizeof(NSInteger).} = enum
    UIInterfaceOrientationUnknown = 0
    UIInterfaceOrientationPortrait = 1
    UIInterfaceOrientationPortraitUpsideDown = 2
    UIInterfaceOrientationLandscapeLeft = 4
    UIInterfaceOrientationLandscapeRight = 3

  UIDeviceOrientation* {.size: sizeof(NSInteger).} = enum
    UIDeviceOrientationUnknown = 0
    UIDeviceOrientationPortrait = 1
    UIDeviceOrientationPortraitUpsideDown = 2
    UIDeviceOrientationLandscapeLeft = 3
    UIDeviceOrientationLandscapeRight = 4
    UIDeviceOrientationFaceUp = 5
    UIDeviceOrientationFaceDown = 6

  UIUserInterfaceIdiom* {.size: sizeof(NSInteger).} = enum
    UIUserInterfaceIdiomUnspecified = -1
    UIUserInterfaceIdiomPhone = 0
    UIUserInterfaceIdiomPad = 1
    UIUserInterfaceIdiomTV = 2
    UIUserInterfaceIdiomCarPlay = 3
    UIUserInterfaceIdiomMac = 5
    UIUserInterfaceIdiomVision = 6

  UIDeviceBatteryState* {.size: sizeof(NSInteger).} = enum
    UIDeviceBatteryStateUnknown = 0
    UIDeviceBatteryStateUnplugged = 1
    UIDeviceBatteryStateCharging = 2
    UIDeviceBatteryStateFull = 3

  UIStatusBarStyle* {.size: sizeof(NSInteger).} = enum
    UIStatusBarStyleDefault = 0
    UIStatusBarStyleLightContent = 1
    UIStatusBarStyleDarkContent = 3

  UIUserInterfaceStyle* {.size: sizeof(NSInteger).} = enum
    UIUserInterfaceStyleUnspecified = 0
    UIUserInterfaceStyleLight = 1
    UIUserInterfaceStyleDark = 2

  UIUserInterfaceSizeClass* {.size: sizeof(NSInteger).} = enum
    UIUserInterfaceSizeClassUnspecified = 0
    UIUserInterfaceSizeClassCompact = 1
    UIUserInterfaceSizeClassRegular = 2

const
  UIWindowLevelNormal* = 0.0.CGFloat
  UIWindowLevelAlert* = 1000.0.CGFloat
  UIEdgeInsetsZero* = UIEdgeInsets(top: 0.0.CGFloat, left: 0.0.CGFloat, bottom: 0.0.CGFloat, right: 0.0.CGFloat)

proc UIEdgeInsetsMake*(top, left, bottom, right: CGFloat): UIEdgeInsets {.inline.} =
  UIEdgeInsets(top: top, left: left, bottom: bottom, right: right)
