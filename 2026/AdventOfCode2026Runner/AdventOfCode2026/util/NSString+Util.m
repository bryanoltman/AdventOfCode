//
//  NSString+Util.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/14/26.
//

#import "NSString+Util.h"

@implementation NSString (Util)

- (NSArray<NSString *> *)lines {
  NSArray *lines = [self componentsSeparatedByString:@"\n"];
  NSMutableArray *ret = [[NSMutableArray alloc] init];
  for (NSString *line in lines) {
    if (line.length == 0) {
      continue;
    }

    [ret addObject:line];
  }

  return ret;
}

- (NSArray<NSString *> *)characters {
  NSMutableArray *inputCharacters = [[NSMutableArray alloc] init];
  [self
      enumerateSubstringsInRange:NSMakeRange(0, self.length)
                         options:NSStringEnumerationByComposedCharacterSequences
                      usingBlock:^(NSString *substring, NSRange substringRange,
                                   NSRange enclosingRange, BOOL *stop) {
                        [inputCharacters addObject:substring];
                      }];
  return inputCharacters;
}

- (NSString *)reversed {
  NSMutableString *reversed = [NSMutableString new];
  [self
      enumerateSubstringsInRange:NSMakeRange(0, [self length])
                         options:NSStringEnumerationReverse |
                                 NSStringEnumerationByComposedCharacterSequences
                      usingBlock:^(NSString *substring, NSRange substringRange,
                                   NSRange enclosingRange, BOOL *stop) {
                        [reversed appendString:substring];
                      }];

  return reversed;
}

@end
