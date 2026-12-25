//
//  Day08.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/24/26.
//

#import "Day08.h"
#import "NSString+Util.h"

@implementation Day08

- (NSString *)part1WithSeed:(NSString *)seed
              passwordStart:(NSUInteger)passwordStart
             passwordLength:(NSUInteger)passwordLength {
  NSMutableString *generatedString = [NSMutableString stringWithString:seed];
  int n = 0;
  while (generatedString.length < passwordStart + passwordLength) {
    ++n;
    NSString *toAppend =
        [[generatedString substringWithRange:NSMakeRange(n - 1, n)] reversed];
    [generatedString appendString:toAppend];
  }
  return [generatedString
      substringWithRange:NSMakeRange(passwordStart - 1, passwordLength)];
}

@end
