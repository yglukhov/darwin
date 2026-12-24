import std/json
import darwin/ui_kit
import darwin/objc/runtime

type TodoItem* = object
  title*: string
  done*: bool

var
  gActionsObj: NSObject
  gActionsClass: ObjcClass
  gTabController: UITabBarController
  gMainWindow: UIWindow
  gTodoNav: UINavigationController
  gTodoVC: UIViewController
  gSettingsNav: UINavigationController
  gSettingsVC: UIViewController
  gTodoTable: UITableView
  gPlusItem: UIBarButtonItem
  gRefreshControl: UIRefreshControl
  gDarkSwitch: UISwitch
  gSettingsStatus: UILabel
  gPasteStatus: UILabel
  todos*: seq[TodoItem]

const TodosDefaultsKey = "demo_todos_v1"

proc indexOfItem(section, row: int): int =
  var n = 0
  for i, t in todos:
    if (if section == 0: not t.done else: t.done):
      if n == row: return i
      inc n
  result = -1

proc rowCountForSection(section: int): int =
  for t in todos:
    if (if section == 0: not t.done else: t.done): inc result

proc saveTodos() =
  let jsonStr = $(%todos)
  NSUserDefaults.standardUserDefaults().setStringForKey(NSString.withUTF8String(jsonStr.cstring), TodosDefaultsKey)

proc updateTodoBadge() =
  var pending = 0
  for t in todos:
    if not t.done: inc pending
  let badgeStr = $pending
  let badge: NSString = if pending > 0: NSString.withUTF8String(badgeStr.cstring) else: nil
  gTodoVC.tabBarItem().setBadgeValue(badge)

proc reloadTodosUI() =
  gTodoTable.reloadData()
  updateTodoBadge()

proc loadTodos() =
  let defaults = NSUserDefaults.standardUserDefaults()
  let saved = defaults.stringForKey(TodosDefaultsKey)
  todos = @[]
  if saved != nil and saved.length() > 0:
    try:
      todos = parseJson($saved.UTF8String).to(seq[TodoItem])
    except:
      todos = @[]
  if todos.len == 0:
    todos = @[
      TodoItem(title: "Read the UIKit notes in mdnb", done: false),
      TodoItem(title: "Tap + in the top right to add a todo", done: false),
      TodoItem(title: "Swipe left on a row to delete it", done: false),
      TodoItem(title: "Switch to Settings below to try Dark Mode", done: true)
    ]
  reloadTodosUI()

proc presentAlert(fromVC: UIViewController, alert: UIAlertController, sourceView: UIView) =
  if alert.preferredStyle() == UIAlertControllerStyleActionSheet and sourceView != nil:
    alert.popoverPresentationController().setSourceView(sourceView)
    alert.popoverPresentationController().setSourceRect(sourceView.bounds())
  fromVC.presentViewController(alert, true)

proc onAddTapped(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  let alert = UIAlertController.alertControllerWithTitle("New Todo", "What needs to be done?", UIAlertControllerStyleAlert)
  alert.addTextFieldWithConfigurationHandler(
    proc(tf: UITextField) =
      tf.setPlaceholder("e.g. Review UIKit bindings")
      tf.setReturnKeyType(UIReturnKeyDone)
      tf.setKeyboardType(UIKeyboardTypeDefault)
  )
  let cancelAction = UIAlertAction.actionWithTitle("Cancel", UIAlertActionStyleCancel, proc(a: UIAlertAction) = discard)
  let okAction = UIAlertAction.actionWithTitle("Add", UIAlertActionStyleDefault,
    proc(a: UIAlertAction) =
      let fields = alert.textFields()
      if fields != nil and fields.len() > 0:
        let txt = fields[0].text()
        if txt != nil and txt.length() > 0:
          todos.insert(TodoItem(title: $txt.UTF8String, done: false), 0)
          saveTodos()
          reloadTodosUI()
  )
  alert.addAction(cancelAction)
  alert.addAction(okAction)
  alert.setPreferredAction(okAction)
  presentAlert(gTodoVC, alert, gTodoTable)

proc onEditToggled(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  let editing = not gTodoTable.isEditing()
  gTodoTable.setEditing(editing, true)
  if editing:
    let doneItem = UIBarButtonItem.alloc().initWithBarButtonSystemItem(UIBarButtonSystemItemDone, gActionsObj, selector("onEditToggled:"))
    gTodoVC.navigationItem().setRightBarButtonItem(doneItem)
  else:
    gTodoVC.navigationItem().setRightBarButtonItem(gPlusItem)

proc onRefreshTriggered(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  loadTodos()
  gRefreshControl.endRefreshing()

proc numberOfSectionsInTable(self: NSObject, cmd: SEL, tableView: NSObject): NSInteger {.cdecl.} =
  result = 2

proc demoRowsInSection(self: NSObject, cmd: SEL, tableView: NSObject, section: NSInteger): NSInteger {.cdecl.} =
  result = rowCountForSection(int(section))

proc titleForHeader(self: NSObject, cmd: SEL, tableView: NSObject, section: NSInteger): NSString {.cdecl.} =
  if section == 0: result = "Pending" else: result = "Completed"

proc cellForRow(self: NSObject, cmd: SEL, tableView: UITableView, indexPath: NSIndexPath): UITableViewCell {.cdecl.} =
  let cell = tableView.dequeueReusableCellWithIdentifier("TodoCell", indexPath)
  let idx = indexOfItem(indexPath.section(), indexPath.row())
  if idx >= 0 and idx < todos.len:
    let item = todos[idx]
    cell.textLabel().setText(item.title)
    if item.done:
      cell.textLabel().setTextColor(UIColor.secondaryLabelColor())
      cell.imageView().setImage(UIImage.systemImageNamed("checkmark.circle.fill"))
      cell.imageView().setTintColor(UIColor.systemGreenColor())
      cell.setAccessoryType(UITableViewCellAccessoryNone)
    else:
      cell.textLabel().setTextColor(UIColor.labelColor())
      cell.imageView().setImage(UIImage.systemImageNamed("circle"))
      cell.imageView().setTintColor(UIColor.systemGrayColor())
      cell.setAccessoryType(UITableViewCellAccessoryDisclosureIndicator)
  result = cell

proc commitEditingStyle(self: NSObject, cmd: SEL, tableView: UITableView, editingStyle: NSInteger, indexPath: NSIndexPath) {.cdecl.} =
  if int(editingStyle) == int(UITableViewCellEditingStyleDelete):
    let idx = indexOfItem(indexPath.section(), indexPath.row())
    if idx >= 0 and idx < todos.len:
      todos.delete(idx)
      saveTodos()
      tableView.deleteRowsAtIndexPaths(arrayWithObjects[NSIndexPath](indexPath), UITableViewRowAnimationAutomatic)
      updateTodoBadge()

proc toggleTodoDone(index: int) =
  if index >= 0 and index < todos.len:
    todos[index].done = not todos[index].done
    saveTodos()
    reloadTodosUI()

proc didSelectRow(self: NSObject, cmd: SEL, tableView: UITableView, indexPath: NSIndexPath) {.cdecl.} =
  let idx = indexOfItem(indexPath.section(), indexPath.row())
  if idx < 0 or idx >= todos.len: return
  let currentTitle = todos[idx].title
  let isDone = todos[idx].done
  tableView.deselectRowAtIndexPath(indexPath, true)

  let sheet = UIAlertController.alertControllerWithTitle(currentTitle, nil, UIAlertControllerStyleActionSheet)
  let toggleAction = UIAlertAction.actionWithTitle(
    (if isDone: "Mark as Incomplete" else: "Mark as Complete"), UIAlertActionStyleDefault,
    proc(a: UIAlertAction) =
      toggleTodoDone(idx)
  )
  let titleToShare = NSString.withUTF8String(currentTitle.cstring)
  let shareAction = UIAlertAction.actionWithTitle("Share Item", UIAlertActionStyleDefault,
    proc(a: UIAlertAction) =
      let shareVC = UIActivityViewController.alloc().initWithActivityItems(
        arrayWithObjects[NSObject](titleToShare), nil)
      shareVC.popoverPresentationController().setSourceView(gTodoTable)
      shareVC.popoverPresentationController().setSourceRect(gTodoTable.bounds())
      gTodoVC.presentViewController(shareVC, true)
  )
  let cancelAction = UIAlertAction.actionWithTitle("Cancel", UIAlertActionStyleCancel, proc(a: UIAlertAction) = discard)
  sheet.addAction(toggleAction)
  sheet.addAction(shareAction)
  sheet.addAction(cancelAction)
  presentAlert(gTodoVC, sheet, gTodoTable)

proc darkSwitchToggled(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  let style = if gDarkSwitch.isOn(): UIUserInterfaceStyleDark else: UIUserInterfaceStyleLight
  gTabController.setOverrideUserInterfaceStyle(style)
  gSettingsStatus.setText(if gDarkSwitch.isOn(): "Switched to Dark Mode" else: "Switched to Light Mode")

proc copyTapped(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  UIPasteboard.generalPasteboard().setString("Clipboard text from the Nim UIKit Demo")
  gPasteStatus.setText("Copied to UIPasteboard: " & $UIPasteboard.generalPasteboard().string().UTF8String)

proc shareTapped(self: NSObject, cmd: SEL, sender: NSObject) {.cdecl.} =
  let shareVC = UIActivityViewController.alloc().initWithActivityItems(
    arrayWithObjects[NSObject](NSString.withUTF8String("Built a native UIKit app with Nim and darwin/ui_kit!")), nil)
  shareVC.popoverPresentationController().setSourceView(gSettingsVC.view())
  shareVC.popoverPresentationController().setSourceRect(gSettingsVC.view().bounds())
  gSettingsVC.presentViewController(shareVC, true)

proc textFieldShouldReturn(self: NSObject, cmd: SEL, tf: UITextField): BOOL {.cdecl.} =
  discard tf.resignFirstResponder()
  result = YES

proc styleRowLabel(text: string): UILabel =
  result = UILabel.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  result.setText(text)
  result.setFont(UIFont.systemFontOfSize(16))
  result.setTextColor(UIColor.labelColor())

proc rowContainer(lbl: UILabel, control: UIView, height: CGFloat): UIView =
  result = UIView.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  result.setTranslatesAutoresizingMaskIntoConstraints(false)
  result.heightAnchor().constraintEqualToConstant(height).setActive(true)
  result.addSubview(lbl)
  result.addSubview(control)
  lbl.setTranslatesAutoresizingMaskIntoConstraints(false)
  control.setTranslatesAutoresizingMaskIntoConstraints(false)
  lbl.leadingAnchor().constraintEqualToAnchor(result.leadingAnchor()).setActive(true)
  lbl.centerYAnchor().constraintEqualToAnchor(result.centerYAnchor()).setActive(true)
  lbl.trailingAnchor().constraintLessThanOrEqualToAnchor(control.leadingAnchor(), -8).setActive(true)
  control.trailingAnchor().constraintEqualToAnchor(result.trailingAnchor()).setActive(true)
  control.centerYAnchor().constraintEqualToAnchor(result.centerYAnchor()).setActive(true)

proc buildSettingsPage(rootView: UIView) =
  let scroll = UIScrollView.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  scroll.setKeyboardDismissMode(UIScrollViewKeyboardDismissModeOnDrag)
  scroll.setAlwaysBounceVertical(true)
  rootView.addSubview(scroll)
  scroll.setTranslatesAutoresizingMaskIntoConstraints(false)

  let safe = rootView.safeAreaLayoutGuide()
  scroll.topAnchor().constraintEqualToAnchor(safe.topAnchor()).setActive(true)
  scroll.leadingAnchor().constraintEqualToAnchor(rootView.leadingAnchor(), 20).setActive(true)
  scroll.trailingAnchor().constraintEqualToAnchor(rootView.trailingAnchor(), -20).setActive(true)
  scroll.bottomAnchor().constraintEqualToAnchor(safe.bottomAnchor()).setActive(true)

  let content = scroll.contentLayoutGuide()
  content.widthAnchor().constraintEqualToAnchor(scroll.frameLayoutGuide().widthAnchor()).setActive(true)

  gSettingsStatus = styleRowLabel("Use the switch below to change appearance")
  gSettingsStatus.setNumberOfLines(0)
  gSettingsStatus.setFont(UIFont.systemFontOfSize(14))
  gSettingsStatus.setTextColor(UIColor.secondaryLabelColor())

  gDarkSwitch = UISwitch.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  gDarkSwitch.setOn(false)
  gDarkSwitch.addTarget(gActionsObj, selector("darkSwitchToggled:"), UIControlEventValueChanged)
  let darkRow = rowContainer(styleRowLabel("Dark Mode"), gDarkSwitch, 44)
  discard darkRow

  let copyButton = UIButton.buttonWithType(UIButtonTypeSystem)
  let copyCfg = UIButtonConfiguration.tintedButtonConfiguration()
  copyCfg.setTitle("Copy Sample Text")
  copyCfg.setImage(UIImage.systemImageNamed("doc.on.doc"))
  copyCfg.setImagePadding(8)
  copyCfg.setBaseForegroundColor(UIColor.systemBlueColor())
  copyButton.setConfiguration(copyCfg)
  copyButton.addTarget(gActionsObj, selector("copyTapped:"), UIControlEventTouchUpInside)

  gPasteStatus = styleRowLabel("Clipboard unchanged")
  gPasteStatus.setNumberOfLines(0)
  gPasteStatus.setFont(UIFont.systemFontOfSize(12))
  gPasteStatus.setTextColor(UIColor.secondaryLabelColor())

  let shareButton = UIButton.buttonWithType(UIButtonTypeSystem)
  let shareCfg = UIButtonConfiguration.filledButtonConfiguration()
  shareCfg.setTitle("Share via System Sheet")
  shareCfg.setImage(UIImage.systemImageNamed("square.and.arrow.up"))
  shareCfg.setImagePadding(8)
  shareCfg.setBaseBackgroundColor(UIColor.systemBlueColor())
  shareCfg.setBaseForegroundColor(UIColor.whiteColor())
  shareButton.setConfiguration(shareCfg)
  shareButton.addTarget(gActionsObj, selector("shareTapped:"), UIControlEventTouchUpInside)

  let keyTestField = UITextField.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  keyTestField.setBorderStyle(UITextBorderStyleRoundedRect)
  keyTestField.setPlaceholder("Type here and press Done to dismiss")
  keyTestField.setReturnKeyType(UIReturnKeyDone)
  keyTestField.setFont(UIFont.systemFontOfSize(15))
  keyTestField.setDelegate(gActionsObj)

  let blurContainer = UIView.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
  blurContainer.setBackgroundColor(UIColor.systemBackgroundColor())
  blurContainer.layer().cornerRadius = 18
  blurContainer.setClipsToBounds(true)

  let stripeColors = [
    UIColor.systemBlueColor(), UIColor.systemPinkColor(), UIColor.systemPurpleColor(),
    UIColor.systemOrangeColor(), UIColor.systemGreenColor()
  ]
  var prevStripe: UIView = nil
  for i in 0 ..< 5:
    let stripe = UIView.alloc().initWithFrame(CGRectMake(0, 0, 0, 0))
    stripe.setBackgroundColor(stripeColors[i])
    blurContainer.addSubview(stripe)
    stripe.setTranslatesAutoresizingMaskIntoConstraints(false)
    stripe.topAnchor().constraintEqualToAnchor(blurContainer.topAnchor()).setActive(true)
    stripe.bottomAnchor().constraintEqualToAnchor(blurContainer.bottomAnchor()).setActive(true)
    if prevStripe == nil:
      stripe.leadingAnchor().constraintEqualToAnchor(blurContainer.leadingAnchor()).setActive(true)
    else:
      stripe.leadingAnchor().constraintEqualToAnchor(prevStripe.trailingAnchor()).setActive(true)
      stripe.widthAnchor().constraintEqualToAnchor(prevStripe.widthAnchor()).setActive(true)
    if i == 4:
      stripe.trailingAnchor().constraintEqualToAnchor(blurContainer.trailingAnchor()).setActive(true)
    prevStripe = stripe

  let blurView = UIVisualEffectView.alloc().initWithEffect(UIBlurEffect.effectWithStyle(UIBlurEffectStyleSystemUltraThinMaterial))
  blurContainer.addSubview(blurView)
  blurView.setTranslatesAutoresizingMaskIntoConstraints(false)
  blurView.layer().cornerRadius = 12
  blurView.setClipsToBounds(true)
  blurView.leadingAnchor().constraintEqualToAnchor(blurContainer.leadingAnchor(), 12).setActive(true)
  blurView.trailingAnchor().constraintEqualToAnchor(blurContainer.trailingAnchor(), -12).setActive(true)
  blurView.topAnchor().constraintEqualToAnchor(blurContainer.topAnchor(), 10).setActive(true)
  blurView.bottomAnchor().constraintEqualToAnchor(blurContainer.bottomAnchor(), -10).setActive(true)

  let blurLabel = styleRowLabel("Ultra-Thin Frosted Glass")
  blurLabel.setFont(UIFont.systemFontOfSize(15, UIFontWeightSemibold))
  blurLabel.setTextColor(UIColor.labelColor())
  blurView.contentView().addSubview(blurLabel)
  blurLabel.setTranslatesAutoresizingMaskIntoConstraints(false)
  blurLabel.centerXAnchor().constraintEqualToAnchor(blurView.contentView().centerXAnchor()).setActive(true)
  blurLabel.centerYAnchor().constraintEqualToAnchor(blurView.contentView().centerYAnchor()).setActive(true)

  let items: seq[tuple[v: UIView, h: CGFloat]] = @[
    (gSettingsStatus, 0.0),
    (darkRow, 44.0),
    (copyButton, 46.0),
    (gPasteStatus, 0.0),
    (shareButton, 48.0),
    (keyTestField, 44.0),
    (blurContainer, 132.0)
  ]
  var prev: UIView = nil
  for entry in items:
    let item = entry.v
    scroll.addSubview(item)
    item.setTranslatesAutoresizingMaskIntoConstraints(false)
    item.leadingAnchor().constraintEqualToAnchor(content.leadingAnchor()).setActive(true)
    item.trailingAnchor().constraintEqualToAnchor(content.trailingAnchor()).setActive(true)
    if entry.h > 0: item.heightAnchor().constraintEqualToConstant(entry.h).setActive(true)
    if prev != nil:
      item.topAnchor().constraintEqualToAnchor(prev.bottomAnchor(), 16).setActive(true)
    else:
      item.topAnchor().constraintEqualToAnchor(content.topAnchor(), 12).setActive(true)
    prev = item
  prev.bottomAnchor().constraintEqualToAnchor(content.bottomAnchor(), -24).setActive(true)

proc sceneWillConnect(self: NSObject, cmd: SEL, scene: UIWindowScene, session: UISceneSession, connectionOptions: NSObject) {.cdecl.} =
  gMainWindow = UIWindow.alloc().initWithWindowScene(scene)

  gTodoVC = UIViewController.alloc().init()
  let todoRoot = UIView.alloc().initWithFrame(gMainWindow.bounds())
  todoRoot.setBackgroundColor(UIColor.systemGroupedBackgroundColor())
  gTodoVC.setView(todoRoot)
  gTodoVC.setTitle("Todos")
  gTodoVC.tabBarItem().setTitle("Todos")
  gTodoVC.tabBarItem().setImage(UIImage.systemImageNamed("list.bullet"))

  gTodoNav = UINavigationController.alloc().initWithRootViewController(gTodoVC)
  gTodoNav.navigationBar().setPrefersLargeTitles(true)
  gTodoVC.tabBarItem().setTitle("Todos")

  gPlusItem = UIBarButtonItem.alloc().initWithBarButtonSystemItem(UIBarButtonSystemItemAdd, gActionsObj, selector("onAddTapped:"))
  let editItem = UIBarButtonItem.alloc().initWithBarButtonSystemItem(UIBarButtonSystemItemEdit, gActionsObj, selector("onEditToggled:"))
  gTodoVC.navigationItem().setRightBarButtonItem(gPlusItem)
  gTodoVC.navigationItem().setLeftBarButtonItem(editItem)

  gTodoTable = UITableView.alloc().initWithFrameStyle(CGRectMake(0, 0, 0, 0), UITableViewStyleInsetGrouped)
  gTodoTable.registerClass(getClass("UITableViewCell"), "TodoCell")
  gTodoTable.setDataSource(gActionsObj)
  gTodoTable.setDelegate(gActionsObj)
  gTodoTable.setKeyboardDismissMode(UIScrollViewKeyboardDismissModeOnDrag)
  todoRoot.addSubview(gTodoTable)
  gTodoTable.setTranslatesAutoresizingMaskIntoConstraints(false)
  NSLayoutConstraint.activateConstraints(arrayWithObjects(
    gTodoTable.topAnchor().constraintEqualToAnchor(todoRoot.topAnchor()),
    gTodoTable.leadingAnchor().constraintEqualToAnchor(todoRoot.leadingAnchor()),
    gTodoTable.trailingAnchor().constraintEqualToAnchor(todoRoot.trailingAnchor()),
    gTodoTable.bottomAnchor().constraintEqualToAnchor(todoRoot.bottomAnchor())
  ))

  gRefreshControl = UIRefreshControl.alloc().init()
  gRefreshControl.addTarget(gActionsObj, selector("onRefreshTriggered:"), UIControlEventValueChanged)
  gTodoTable.setRefreshControl(gRefreshControl)

  gSettingsVC = UIViewController.alloc().init()
  let settingsRoot = UIView.alloc().initWithFrame(gMainWindow.bounds())
  settingsRoot.setBackgroundColor(UIColor.systemBackgroundColor())
  gSettingsVC.setView(settingsRoot)
  gSettingsVC.setTitle("Settings")
  gSettingsVC.tabBarItem().setTitle("Settings")
  gSettingsVC.tabBarItem().setImage(UIImage.systemImageNamed("gearshape"))
  gSettingsNav = UINavigationController.alloc().initWithRootViewController(gSettingsVC)
  buildSettingsPage(settingsRoot)

  gTabController = UITabBarController.alloc().init()
  gTabController.setViewControllers(arrayWithObjects[UIViewController](gTodoNav, gSettingsNav))
  gTabController.setSelectedIndex(0)

  gMainWindow.setRootViewController(gTabController)
  gMainWindow.makeKeyAndVisible()
  loadTodos()

proc applicationDidFinishLaunching(self: NSObject, cmd: SEL, application: UIApplication, launchOptions: NSObject): BOOL {.cdecl.} =
  result = YES

proc registerDemoObjcClasses() =
  gActionsClass = allocateClassPair(getClass("NSObject"), "DemoActions", 0)
  discard addMethod(gActionsClass, selector("onAddTapped:"), cast[IMP](onAddTapped), "v@:@")
  discard addMethod(gActionsClass, selector("onEditToggled:"), cast[IMP](onEditToggled), "v@:@")
  discard addMethod(gActionsClass, selector("onRefreshTriggered:"), cast[IMP](onRefreshTriggered), "v@:@")
  discard addMethod(gActionsClass, selector("numberOfSectionsInTableView:"), cast[IMP](numberOfSectionsInTable), "q@:@")
  discard addMethod(gActionsClass, selector("tableView:numberOfRowsInSection:"), cast[IMP](demoRowsInSection), "q@:@q")
  discard addMethod(gActionsClass, selector("tableView:titleForHeaderInSection:"), cast[IMP](titleForHeader), "@@:@q")
  discard addMethod(gActionsClass, selector("tableView:cellForRowAtIndexPath:"), cast[IMP](cellForRow), "@@:@@@")
  discard addMethod(gActionsClass, selector("tableView:commitEditingStyle:forRowAtIndexPath:"), cast[IMP](commitEditingStyle), "v@:@q@")
  discard addMethod(gActionsClass, selector("tableView:didSelectRowAtIndexPath:"), cast[IMP](didSelectRow), "v@:@@")
  discard addMethod(gActionsClass, selector("darkSwitchToggled:"), cast[IMP](darkSwitchToggled), "v@:@")
  discard addMethod(gActionsClass, selector("copyTapped:"), cast[IMP](copyTapped), "v@:@")
  discard addMethod(gActionsClass, selector("shareTapped:"), cast[IMP](shareTapped), "v@:@")
  discard addMethod(gActionsClass, selector("textFieldShouldReturn:"), cast[IMP](textFieldShouldReturn), "B@:@")
  discard addProtocol(gActionsClass, getProtocol("UITableViewDataSource"))
  discard addProtocol(gActionsClass, getProtocol("UITableViewDelegate"))
  discard addProtocol(gActionsClass, getProtocol("UITextFieldDelegate"))
  registerClassPair(gActionsClass)
  gActionsObj = cast[NSObject](createInstance(gActionsClass, 0))

  let sceneDelegateClass = allocateClassPair(getClass("NSObject"), "DemoSceneDelegate", 0)
  discard addMethod(sceneDelegateClass, selector("scene:willConnectToSession:options:"), cast[IMP](sceneWillConnect), "v@:@@@")
  discard addProtocol(sceneDelegateClass, getProtocol("UISceneDelegate"))
  registerClassPair(sceneDelegateClass)

  let appDelegateClass = allocateClassPair(getClass("NSObject"), "DemoAppDelegate", 0)
  discard addMethod(appDelegateClass, selector("application:didFinishLaunchingWithOptions:"), cast[IMP](applicationDidFinishLaunching), "B@:@@")
  discard addProtocol(appDelegateClass, getProtocol("UIApplicationDelegate"))
  registerClassPair(appDelegateClass)

proc main() =
  NSUserDefaults.standardUserDefaults().setBoolForKey(true, "ApplePersistenceIgnoreState")
  registerDemoObjcClasses()
  quit(int(UIApplicationMain(0, nil, nil, "DemoAppDelegate")))

main()
