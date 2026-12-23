import darwin/[app_kit, foundation]
import darwin/objc/runtime

block:
  discard NSApplication.sharedApplication()

  when defined(macosx):
    if lookUpClass("NSGlassEffectView") == nil:
      echo "NSGlassEffectView is unavailable (requires macOS 26+), skipping"
      quit(0)

    let content = NSView.alloc().initWithFrame(NSMakeRect(0, 0, 200, 120))
    let glass = cast[NSGlassEffectView](NSGlassEffectView.alloc().initWithFrame(NSMakeRect(0, 0, 200, 120)))
    doAssert(glass != nil)
    doAssert(glass.isKindOfClass(NSGlassEffectView))

    glass.cornerRadius = 18.0
    doAssert(glass.cornerRadius == 18.0)

    glass.style = NSGlassEffectViewStyleClear
    doAssert(glass.style == NSGlassEffectViewStyleClear)
    glass.style = NSGlassEffectViewStyleRegular
    doAssert(glass.style == NSGlassEffectViewStyleRegular)

    let tint = NSColor.colorWithDeviceRed(0.2, 0.4, 0.8, 0.25)
    glass.tintColor = tint
    doAssert(glass.tintColor != nil)

    glass.contentView = content
    doAssert(glass.contentView == content)

    if glass.respondsToSelector("effectIsInteractive"):
      glass.effectIsInteractive = true
      doAssert(glass.effectIsInteractive == true)

    let container = cast[NSGlassEffectContainerView](NSGlassEffectContainerView.alloc().initWithFrame(NSMakeRect(0, 0, 300, 200)))
    doAssert(container != nil)
    container.spacing = 12.0
    doAssert(container.spacing == 12.0)
    container.contentView = glass
    doAssert(container.contentView == glass)

    echo "NSGlassEffectView bindings OK"
