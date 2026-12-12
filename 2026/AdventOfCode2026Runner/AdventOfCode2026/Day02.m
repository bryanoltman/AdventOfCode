//
//  Day02.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/11/26.
//

#import "Day02.h"

@implementation Day02

- (int)part1:(NSString *)input {
  NSString *colors = @"roygbv";

  NSMutableArray *inputCharacters = [[NSMutableArray alloc] init];
  [input
      enumerateSubstringsInRange:NSMakeRange(0, input.length)
                         options:NSStringEnumerationByComposedCharacterSequences
                      usingBlock:^(NSString *substring, NSRange substringRange,
                                   NSRange enclosingRange, BOOL *stop) {
                        [inputCharacters addObject:substring];
                      }];

  int traveled = 0;
  NSUInteger lastLocation = 0;
  for (NSString *c in inputCharacters) {
    NSRange range = [colors rangeOfString:c];
    if (range.location > lastLocation) {
      traveled += range.location - lastLocation;
    } else {
      traveled += colors.length - lastLocation + range.location;
    }
    lastLocation = range.location;
  }

  return traveled;
}

- (int)part2:(NSString *)input {
  NSMutableArray *inputCharacters = [[NSMutableArray alloc] init];
  [input
      enumerateSubstringsInRange:NSMakeRange(0, input.length)
                         options:NSStringEnumerationByComposedCharacterSequences
                      usingBlock:^(NSString *substring, NSRange substringRange,
                                   NSRange enclosingRange, BOOL *stop) {
                        [inputCharacters addObject:substring];
                      }];
  return 0;
}

@end
