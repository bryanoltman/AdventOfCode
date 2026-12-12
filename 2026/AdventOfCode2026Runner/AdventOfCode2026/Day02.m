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
  char *colors = "roygbv";

  NSMutableDictionary *inputCharCounts = [[NSMutableDictionary alloc] init];
  for (int i = 0; i < strlen(colors); i++) {
    char c[2] = {colors[i], '\0'};
    NSString *nsChar = [NSString stringWithUTF8String:c];
    inputCharCounts[nsChar] = @0;
  }

  [input
      enumerateSubstringsInRange:NSMakeRange(0, input.length)
                         options:NSStringEnumerationByComposedCharacterSequences
                      usingBlock:^(NSString *substring, NSRange substringRange,
                                   NSRange enclosingRange, BOOL *stop) {
                        inputCharCounts[substring] =
                            @([inputCharCounts[substring] intValue] + 1);
                      }];
  NSUInteger charsProcessed = 0;
  int lastLocation = 0;
  int totalTraveled = 0;
  while (charsProcessed < input.length) {
    int candidateLocation = lastLocation;
    unsigned long interCharDistance = strlen(colors);
    while (true) {
      if (candidateLocation < 0) {
        candidateLocation += strlen(colors);
      }

      char candChar[2] = {colors[candidateLocation], '\0'};
      NSString *nsCandChar = [NSString stringWithUTF8String:candChar];
      NSNumber *count = inputCharCounts[nsCandChar];
      if (count.intValue > 0) {
        inputCharCounts[nsCandChar] = @(count.intValue - 1);
        lastLocation = candidateLocation;
        break;
      } else {
        --interCharDistance;
        --candidateLocation;
      }
    }

    totalTraveled += interCharDistance;
    ++charsProcessed;
  }

  return totalTraveled;
}

@end
