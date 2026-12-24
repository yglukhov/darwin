import darwin/ui_kit
import darwin/objc/runtime

proc testCompileAndTypes() =
  static:
    doAssert UIWindow is UIView
    doAssert UILabel is UIView
    doAssert UIButton is UIControl
    doAssert UIControl is UIView
    doAssert UIView is UIResponder
    doAssert UIImageView is UIView
    doAssert UIScrollView is UIView
    doAssert UINavigationController is UIViewController
    doAssert UITextField is UIControl
    doAssert UITextView is UIScrollView
    doAssert UISwitch is UIControl
    doAssert UISlider is UIControl
    doAssert UIStepper is UIControl
    doAssert UISegmentedControl is UIControl
    doAssert UIActivityIndicatorView is UIView
    doAssert UIProgressView is UIView
    doAssert UITableView is UIScrollView
    doAssert UITableViewCell is UIView
    doAssert UITabBarController is UIViewController
    doAssert UITabBar is UIView
    doAssert UIAlertController is UIViewController
    doAssert UIRefreshControl is UIControl
    doAssert UIVisualEffectView is UIView
    doAssert UIActivityViewController is UIViewController

  doAssert ord(NSLayoutAttributeLeft) == 1
  doAssert ord(NSLayoutAttributeNotAnAttribute) == 0
  doAssert ord(NSLayoutRelationEqual) == 0
  doAssert ord(NSLayoutRelationLessThanOrEqual) == -1
  doAssert ord(UIInterfaceOrientationPortrait) == 1
  doAssert ord(UIInterfaceOrientationLandscapeLeft) == 4
  doAssert ord(UIInterfaceOrientationLandscapeRight) == 3
  doAssert ord(UIBarButtonSystemItemAdd) == 4
  doAssert ord(UIBarButtonSystemItemTrash) == 16
  doAssert ord(UITabBarSystemItemSearch) == 8
  doAssert ord(UIAlertActionStyleDestructive) == 2
  doAssert ord(UIAlertControllerStyleAlert) == 1
  doAssert ord(UITableViewRowAnimationNone) == 5
  doAssert ord(UITableViewRowAnimationAutomatic) == 100
  doAssert ord(UIBlurEffectStyleRegular) == 4
  doAssert ord(UIButtonConfigurationCornerStyleCapsule) == 4
  doAssert ord(UIReturnKeyDone) == 9
  doAssert ord(UIKeyboardTypeEmailAddress) == 7
  doAssert int(UIScrollViewKeyboardDismissModeOnDrag) == 1

  let events = UIControlEventTouchUpInside or UIControlEventValueChanged
  doAssert ord(events) == (ord(UIControlEventTouchUpInside) or ord(UIControlEventValueChanged))
  let mask = UIViewAutoresizingFlexibleWidth or UIViewAutoresizingFlexibleHeight
  doAssert uint(ord(mask)) == uint(1 shl 1 or 1 shl 4)

  let r = CGRectMake(10, 20, 100, 50)
  doAssert r.origin.x == 10 and r.origin.y == 20 and r.size.width == 100 and r.size.height == 50
  let insets = UIEdgeInsetsMake(1, 2, 3, 4)
  doAssert insets.top == 1 and insets.left == 2 and insets.bottom == 3 and insets.right == 4

proc testUIKitRuntime() =
  let screen = UIScreen.mainScreen()
  doAssert screen.bounds().size.width > 0
  doAssert screen.scale() >= 1.0
  doAssert screen.scaleFactor() == screen.nativeScale()

  let dev = UIDevice.currentDevice()
  doAssert dev.name().UTF8String != nil
  doAssert dev.userInterfaceIdiom() in {UIUserInterfaceIdiomPhone, UIUserInterfaceIdiomPad, UIUserInterfaceIdiomMac, UIUserInterfaceIdiomUnspecified}

  let red = UIColor.colorWithRed(1, 0, 0, 1)
  var r, g, b, a: CGFloat
  doAssert red.getRed(addr r, addr g, addr b, addr a) == YES
  doAssert r > 0.99 and g < 0.01 and a > 0.99

  let font = UIFont.systemFontOfSize(20, UIFontWeightSemibold)
  doAssert abs(font.pointSize() - 20) < 0.01
  doAssert font.lineHeight() > 0

  let win = UIWindow.alloc()
  doAssert win != nil
  discard win
  let label = UILabel.alloc().initWithFrame(CGRectMake(0, 0, 10, 10))
  label.setText("hi")
  doAssert label.text().UTF8String == "hi"
  label.setTextAlignment(NSTextAlignmentCenter)
  doAssert label.textAlignment() == NSTextAlignmentCenter
  label.setNumberOfLines(3)
  doAssert label.numberOfLines() == 3

  let btn = UIButton.buttonWithType(UIButtonTypeSystem)
  btn.setTitle("OK", UIControlStateNormal)
  doAssert btn.titleForState(UIControlStateNormal).UTF8String == "OK"
  doAssert btn.currentTitle() == "OK"
  btn.setEnabled(false)
  doAssert not btn.isEnabled()

  let tap = UITapGestureRecognizer.alloc().initWithTarget(label, selector("setNeedsLayout"))
  tap.setNumberOfTapsRequired(2)
  doAssert tap.numberOfTapsRequired() == 2
  label.addGestureRecognizer(tap)
  doAssert label.gestureRecognizers().len == 1

  let tf = UITextField.alloc().initWithFrame(CGRectMake(0, 0, 200, 44))
  tf.setPlaceholder("placeholder")
  tf.setText("abc")
  doAssert tf.text().UTF8String == "abc"
  doAssert tf.placeholder().UTF8String == "placeholder"
  tf.setBorderStyle(UITextBorderStyleRoundedRect)
  doAssert tf.borderStyle() == UITextBorderStyleRoundedRect

  let sw = UISwitch.alloc().initWithFrame(CGRectMake(0, 0, 51, 31))
  sw.setOn(true)
  doAssert sw.isOn()
  sw.setOn(false, false)
  doAssert not sw.isOn()

  let sl = UISlider.alloc().initWithFrame(CGRectMake(0, 0, 200, 30))
  sl.setMinimumValue(0)
  sl.setMaximumValue(10)
  sl.setValue(3.5)
  doAssert abs(sl.value() - 3.5) < 0.001

  let st = UIStepper.alloc().initWithFrame(CGRectMake(0, 0, 90, 30))
  st.setMinimumValue(0)
  st.setMaximumValue(10)
  st.setValue(4)
  doAssert st.value() == 4

  let seg = UISegmentedControl.alloc().initWithItems(arrayWithObjects[NSString]("A", "B", "C"))
  doAssert seg.numberOfSegments() == 3
  seg.setSelectedSegmentIndex(2)
  doAssert seg.selectedSegmentIndex() == 2
  doAssert seg.titleForSegmentAtIndex(1).UTF8String == "B"

  let pv = UIProgressView.alloc().initWithProgressViewStyle(UIProgressViewStyleDefault)
  pv.setProgress(0.5)
  doAssert abs(pv.progress() - 0.5) < 0.001

  let spinnerView = UIActivityIndicatorView.alloc().initWithActivityIndicatorStyle(UIActivityIndicatorViewStyleMedium)
  spinnerView.startAnimating()
  doAssert spinnerView.isAnimating()
  spinnerView.stopAnimating()
  doAssert not spinnerView.isAnimating()

  let tv = UITextView.alloc().initWithFrame(CGRectMake(0, 0, 200, 100))
  tv.setText("multi\nline")
  doAssert tv.text().UTF8String == "multi\nline"

  let defaults = NSUserDefaults.standardUserDefaults()
  defaults.setBoolForKey(true, "uikit_test_flag")
  doAssert defaults.boolForKey("uikit_test_flag")
  defaults.removeObjectForKey("uikit_test_flag")

  let icon = UIImage.systemImageNamed("gearshape")
  doAssert icon != nil

  let cfg = UIButtonConfiguration.filledButtonConfiguration()
  cfg.setTitle("ConfigBtn")
  doAssert cfg.title().UTF8String == "ConfigBtn"
  cfg.setCornerStyle(UIButtonConfigurationCornerStyleCapsule)
  doAssert cfg.cornerStyle() == UIButtonConfigurationCornerStyleCapsule

  let bbi = UIBarButtonItem.alloc().initWithBarButtonSystemItem(UIBarButtonSystemItemAdd, label, selector("setNeedsLayout"))
  doAssert bbi != nil
  let bbiTitle = UIBarButtonItem.alloc().initWithTitle("Item", UIBarButtonItemStylePlain, label, selector("setNeedsLayout"))
  doAssert bbiTitle.title().UTF8String == "Item"

  let tbi = UITabBarItem.alloc().initWithTitle("Home", icon, 0)
  doAssert tbi.title().UTF8String == "Home"
  let tbc = UITabBarController.alloc().init()
  tbc.setViewControllers(arrayWithObjects[UIViewController](UIViewController.alloc().init(), UIViewController.alloc().init()))
  doAssert tbc.viewControllers().len() == 2

  var configuredTfCount = 0
  let alert = UIAlertController.alertControllerWithTitle("T", "M", UIAlertControllerStyleAlert)
  alert.addTextFieldWithConfigurationHandler(proc(tf: UITextField) = configuredTfCount.inc())
  doAssert alert.textFields().len() == 1
  var actionHandler: UIAlertAction = nil
  let okAct = UIAlertAction.actionWithTitle("OK", UIAlertActionStyleDefault, proc(a: UIAlertAction) = actionHandler = a)
  doAssert okAct.title().UTF8String == "OK"
  doAssert alert.actions().len() == 0
  alert.addAction(okAct)
  doAssert alert.actions().len() == 1

  let rc = UIRefreshControl.alloc().init()
  let sv = UIScrollView.alloc().initWithFrame(CGRectMake(0, 0, 200, 200))
  sv.setRefreshControl(rc)
  doAssert sv.refreshControl() == rc
  rc.beginRefreshing()
  rc.endRefreshing()

  let blur = UIBlurEffect.effectWithStyle(UIBlurEffectStyleRegular)
  doAssert blur != nil
  let vib = UIVisualEffectView.alloc().initWithEffect(blur)
  doAssert vib.contentView() != nil

  let pb = UIPasteboard.generalPasteboard()
  pb.setString("pasteboard_test")
  doAssert pb.string().UTF8String == "pasteboard_test"

  tf.setKeyboardType(UIKeyboardTypeEmailAddress)
  doAssert tf.keyboardType() == UIKeyboardTypeEmailAddress
  tf.setReturnKeyType(UIReturnKeyDone)
  doAssert tf.returnKeyType() == UIReturnKeyDone
  discard label.endEditing(true)

when isMainModule:
  testCompileAndTypes()
  when defined(uikitRuntime):
    testUIKitRuntime()
