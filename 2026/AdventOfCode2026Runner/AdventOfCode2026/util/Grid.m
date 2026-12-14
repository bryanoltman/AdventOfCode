//
//  Grid.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/12/26.
//

#import "Grid.h"

@interface Grid ()

@property(strong, atomic) NSMutableArray *rows;

@end

@implementation Grid

- (instancetype)initWithString:(NSString *)string {
  if (self = [super init]) {
    self.rows = [[NSMutableArray alloc] init];
    NSArray *inputRows = [string componentsSeparatedByString:@"\n"];
    for (NSString *inputRow in inputRows) {
      if (inputRow.length == 0) {
        continue;
      }
      NSMutableArray *row = [[NSMutableArray alloc] init];
      [inputRow
          enumerateSubstringsInRange:NSMakeRange(0, inputRow.length)
                             options:
                                 NSStringEnumerationByComposedCharacterSequences
                          usingBlock:^(NSString *substring,
                                       NSRange substringRange,
                                       NSRange enclosingRange, BOOL *stop) {
                            [row addObject:substring];
                          }];
      [self.rows addObject:row];
    }
  }
  return self;
}

- (NSUInteger)height {
  return self.rows.count;
}

- (NSUInteger)width {
  if (self.rows.count == 0) {
    return 0;
  }

  return [self.rows.firstObject count];
}

- (BOOL)containsPoint:(CGPoint)point {
  return point.x >= 0 && point.x < self.width && point.y >= 0 &&
         point.y < self.height;
}

- (NSString *)valueAtPoint:(CGPoint)point {
  if (![self containsPoint:point]) {
    return nil;
  }
  return self.rows[(NSUInteger)point.y][(NSUInteger)point.x];
}

- (NSString *)description {
  NSMutableString *ret = [[NSMutableString alloc] init];
  for (NSArray *row in self.rows) {
    for (NSString *c in row) {
      [ret appendString:c];
    }
    [ret appendString:@"\n"];
  }

  return ret;
}

@end
