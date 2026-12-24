import ../objc/[runtime, blocks]
import ../core_graphics/cggeometry
import ../foundation/[nsstring, nsarray, nsbundle, nscoder]
import ./[uiview, uikittypes]

type
  UIPopoverPresentationController* = ptr object of NSObject

  UIViewController* = ptr object of NSObject

  UIModalTransitionStyle* {.size: sizeof(NSInteger).} = enum
    UIModalTransitionStyleCoverVertical = 0
    UIModalTransitionStyleFlipHorizontal = 1
    UIModalTransitionStyleCrossDissolve = 2
    UIModalTransitionStylePartialCurl = 3

  UIModalPresentationStyle* {.size: sizeof(NSInteger).} = enum
    UIModalPresentationFullScreen = 0
    UIModalPresentationPageSheet = 1
    UIModalPresentationFormSheet = 2
    UIModalPresentationCurrentContext = 3
    UIModalPresentationCustom = 4
    UIModalPresentationOverFullScreen = 5
    UIModalPresentationOverCurrentContext = 6
    UIModalPresentationPopover = 7
    UIModalPresentationNone = -1
    UIModalPresentationAutomatic = -2

proc initWithNibName*(vc: UIViewController, nibName: NSString, bundle: NSBundle): UIViewController {.objc: "initWithNibName:bundle:".}
proc initWithCoder*(vc: UIViewController, coder: NSCoder): UIViewController {.objc: "initWithCoder:".}

proc view*(vc: UIViewController): UIView {.objc: "view".}
proc setView*(vc: UIViewController, v: UIView) {.objc: "setView:".}
proc loadView*(vc: UIViewController) {.objc: "loadView".}
proc viewDidLoad*(vc: UIViewController) {.objc: "viewDidLoad".}
proc isViewLoaded*(vc: UIViewController): BOOL {.objc: "isViewLoaded".}
proc viewWillAppear*(vc: UIViewController, animated: BOOL) {.objc: "viewWillAppear:".}
proc viewDidAppear*(vc: UIViewController, animated: BOOL) {.objc: "viewDidAppear:".}
proc viewWillDisappear*(vc: UIViewController, animated: BOOL) {.objc: "viewWillDisappear:".}
proc viewDidDisappear*(vc: UIViewController, animated: BOOL) {.objc: "viewDidDisappear:".}
proc viewWillLayoutSubviews*(vc: UIViewController) {.objc: "viewWillLayoutSubviews".}
proc viewDidLayoutSubviews*(vc: UIViewController) {.objc: "viewDidLayoutSubviews".}

proc title*(vc: UIViewController): NSString {.objc: "title".}
proc setTitle*(vc: UIViewController, t: NSString) {.objc: "setTitle:".}

proc childViewControllers*(vc: UIViewController): NSArray[UIViewController] {.objc: "childViewControllers".}
proc addChildViewController*(vc: UIViewController, child: UIViewController) {.objc: "addChildViewController:".}
proc removeFromParentViewController*(vc: UIViewController) {.objc: "removeFromParentViewController".}
proc willMoveToParentViewController*(vc: UIViewController, parent: UIViewController) {.objc: "willMoveToParentViewController:".}
proc didMoveToParentViewController*(vc: UIViewController, parent: UIViewController) {.objc: "didMoveToParentViewController:".}

proc presentingViewController*(vc: UIViewController): UIViewController {.objc: "presentingViewController".}
proc presentedViewController*(vc: UIViewController): UIViewController {.objc: "presentedViewController".}
proc presentViewController*(vc: UIViewController, toPresent: UIViewController, animated: BOOL, completion: Block[proc()]) {.objc: "presentViewController:animated:completion:".}
proc presentViewController*(vc: UIViewController, toPresent: UIViewController, animated: BOOL) {.inline.} =
  vc.presentViewController(toPresent, animated, nil)

proc dismissViewControllerAnimated*(vc: UIViewController, animated: BOOL, completion: Block[proc()]) {.objc: "dismissViewControllerAnimated:completion:".}
proc dismissViewControllerAnimated*(vc: UIViewController, animated: BOOL) {.inline.} =
  vc.dismissViewControllerAnimated(animated, nil)

proc modalPresentationStyle*(vc: UIViewController): UIModalPresentationStyle {.objc: "modalPresentationStyle".}
proc setModalPresentationStyle*(vc: UIViewController, s: UIModalPresentationStyle) {.objc: "setModalPresentationStyle:".}
proc modalTransitionStyle*(vc: UIViewController): UIModalTransitionStyle {.objc: "modalTransitionStyle".}
proc setModalTransitionStyle*(vc: UIViewController, s: UIModalTransitionStyle) {.objc: "setModalTransitionStyle:".}

proc preferredStatusBarStyle*(vc: UIViewController): UIStatusBarStyle {.objc: "preferredStatusBarStyle".}
proc prefersStatusBarHidden*(vc: UIViewController): BOOL {.objc: "prefersStatusBarHidden".}
proc setNeedsStatusBarAppearanceUpdate*(vc: UIViewController) {.objc: "setNeedsStatusBarAppearanceUpdate".}
proc setOverrideUserInterfaceStyle*(vc: UIViewController, style: UIUserInterfaceStyle) {.objc: "setOverrideUserInterfaceStyle:".}
proc overrideUserInterfaceStyle*(vc: UIViewController): UIUserInterfaceStyle {.objc: "overrideUserInterfaceStyle".}

proc popoverPresentationController*(vc: UIViewController): UIPopoverPresentationController {.objc: "popoverPresentationController".}
proc sourceView*(p: UIPopoverPresentationController): UIView {.objc: "sourceView".}
proc setSourceView*(p: UIPopoverPresentationController, v: UIView) {.objc: "setSourceView:".}
proc sourceRect*(p: UIPopoverPresentationController): CGRect {.objc: "sourceRect".}
proc setSourceRect*(p: UIPopoverPresentationController, r: CGRect) {.objc: "setSourceRect:".}
