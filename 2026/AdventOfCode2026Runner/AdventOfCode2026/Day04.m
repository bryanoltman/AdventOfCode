//
//  Day04.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/13/26.
//

#import "Day04.h"

#import "NSArray+Util.h"
#import "NSString+Util.h"

@implementation Day04

- (int)countForLine:(NSString *)line {
  NSArray *inputCharacters = [line characters];

  int length = 1;
  for (; length < inputCharacters.count; length++) {
    NSArray *slices = [inputCharacters chunkedBySize:length];

    BOOL foundBlocker = NO;
    NSMutableArray *sliceToMatch = [[NSMutableArray alloc] init];
    for (int i = 0; i < length; i++) {
      [sliceToMatch addObject:@"?"];
    }

    for (NSArray *slice in slices) {
      if (foundBlocker) {
        break;
      }

      for (int i = 0; i < MIN(slice.count, sliceToMatch.count); i++) {
        NSString *charToMatch = sliceToMatch[i];
        NSString *currentChar = slice[i];
        if ([currentChar isEqualToString:@"?"]) {
          continue;
        }

        if ([charToMatch isEqualToString:@"?"]) {
          sliceToMatch[i] = currentChar;
          continue;
        }

        if (![currentChar isEqualToString:charToMatch]) {
          foundBlocker = YES;
          break;
        }
      }
    }

    if (!foundBlocker) {
      break;
    }
  }

  return length;
}

- (int)part1:(NSString *)input {
  NSArray *lines = [input lines];
  int sum = 0;
  for (NSString *line in lines) {
    sum += [self countForLine:line];
  }

  return sum;
}

- (int)part2:(NSString *)input {
  NSString *barcodeString = [input stringByReplacingOccurrencesOfString:@"\n"
                                                             withString:@""];
  return [self countForLine:barcodeString];
}

@end
