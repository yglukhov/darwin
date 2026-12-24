import ../objc/runtime

type
  NSTextAlignment* {.size: sizeof(NSInteger).} = enum
    NSTextAlignmentLeft = 0
    NSTextAlignmentCenter = 1
    NSTextAlignmentRight = 2
    NSTextAlignmentJustified = 3
    NSTextAlignmentNatural = 4

  NSLineBreakMode* {.size: sizeof(NSUInteger).} = enum
    NSLineBreakByWordWrapping = 0
    NSLineBreakByCharWrapping = 1
    NSLineBreakByClipping = 2
    NSLineBreakByTruncatingHead = 3
    NSLineBreakByTruncatingTail = 4
    NSLineBreakByTruncatingMiddle = 5
