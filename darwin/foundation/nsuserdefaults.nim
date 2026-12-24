import ../objc/runtime
import ./[nsstring, nsdictionary, nsarray]

type NSUserDefaults* = ptr object of NSObject

proc standardUserDefaults*(cls: typedesc[NSUserDefaults]): NSUserDefaults {.objc: "standardUserDefaults".}
proc standardUserDefaults*(): NSUserDefaults {.inline.} = NSUserDefaults.standardUserDefaults()

proc objectForKey*(d: NSUserDefaults, key: NSString): NSObject {.objc: "objectForKey:".}
proc setObjectForKey*(d: NSUserDefaults, value: NSObject, key: NSString) {.objc: "setObject:forKey:".}
proc stringForKey*(d: NSUserDefaults, key: NSString): NSString {.objc: "stringForKey:".}
proc setStringForKey*(d: NSUserDefaults, value: NSString, key: NSString) {.inline.} = d.setObjectForKey(value, key)
proc stringArrayForKey*(d: NSUserDefaults, key: NSString): NSArray[NSString] {.objc: "stringArrayForKey:".}
proc integerForKey*(d: NSUserDefaults, key: NSString): NSInteger {.objc: "integerForKey:".}
proc setIntegerForKey*(d: NSUserDefaults, value: NSInteger, key: NSString) {.objc: "setInteger:forKey:".}
proc floatForKey*(d: NSUserDefaults, key: NSString): cfloat {.objc: "floatForKey:".}
proc setFloatForKey*(d: NSUserDefaults, value: cfloat, key: NSString) {.objc: "setFloat:forKey:".}
proc doubleForKey*(d: NSUserDefaults, key: NSString): cdouble {.objc: "doubleForKey:".}
proc setDoubleForKey*(d: NSUserDefaults, value: cdouble, key: NSString) {.objc: "setDouble:forKey:".}
proc boolForKey*(d: NSUserDefaults, key: NSString): BOOL {.objc: "boolForKey:".}
proc setBoolForKey*(d: NSUserDefaults, value: BOOL, key: NSString) {.objc: "setBool:forKey:".}
proc removeObjectForKey*(d: NSUserDefaults, key: NSString) {.objc: "removeObjectForKey:".}
proc setVolatileDomainForName*(d: NSUserDefaults, domain: NSDictionaryAbstract, name: NSString) {.objc: "setVolatileDomain:forName:".}
proc registerDefaults*(d: NSUserDefaults, registrationDictionary: NSDictionaryAbstract) {.objc: "registerDefaults:".}
