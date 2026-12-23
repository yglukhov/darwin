import ../objc/runtime
import ../core_graphics/cggeometry
import ./nsview
import ./nscolor

type
  NSGlassEffectView* = ptr object of NSView
  NSGlassEffectViewStyle* {.size: sizeof(uint).} = enum
    NSGlassEffectViewStyleRegular = 0
    NSGlassEffectViewStyleClear = 1

  NSGlassEffectContainerView* = ptr object of NSView

# NSGlassEffectView (macOS 26.0+)
proc contentView*(self: NSGlassEffectView): NSView {.objc.}
proc `contentView=`*(self: NSGlassEffectView, view: NSView) {.objc: "setContentView:".}

proc cornerRadius*(self: NSGlassEffectView): CGFloat {.objc.}
proc `cornerRadius=`*(self: NSGlassEffectView, radius: CGFloat) {.objc: "setCornerRadius:".}

proc tintColor*(self: NSGlassEffectView): NSColor {.objc.}
proc `tintColor=`*(self: NSGlassEffectView, color: NSColor) {.objc: "setTintColor:".}

proc style*(self: NSGlassEffectView): NSGlassEffectViewStyle {.objc.}
proc `style=`*(self: NSGlassEffectView, style: NSGlassEffectViewStyle) {.objc: "setStyle:".}

# NSGlassEffectView (macOS 27.0+)
proc effectIsInteractive*(self: NSGlassEffectView): BOOL {.objc.}
proc `effectIsInteractive=`*(self: NSGlassEffectView, flag: BOOL) {.objc: "setEffectIsInteractive:".}

# NSGlassEffectContainerView (macOS 26.0+)
proc contentView*(self: NSGlassEffectContainerView): NSView {.objc.}
proc `contentView=`*(self: NSGlassEffectContainerView, view: NSView) {.objc: "setContentView:".}

proc spacing*(self: NSGlassEffectContainerView): CGFloat {.objc.}
proc `spacing=`*(self: NSGlassEffectContainerView, spacing: CGFloat) {.objc: "setSpacing:".}
