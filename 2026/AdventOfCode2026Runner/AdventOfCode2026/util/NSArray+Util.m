//
//  NSArray+Util.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/14/26.
//

#import "NSArray+Util.h"

@implementation NSArray (Util)

- (NSArray<NSArray *> *)chunkedBySize:(NSUInteger)chunkSize {
  if (chunkSize == 0 || self.count == 0) {
    return @[];
  }

  NSMutableArray *ret = [[NSMutableArray alloc] init];
  for (int i = 0; i < self.count; i += chunkSize) {
    NSUInteger length = MIN(chunkSize, self.count - i);
    [ret addObject:[self subarrayWithRange:NSMakeRange(i, length)]];
  }

  return ret;
}

@end
