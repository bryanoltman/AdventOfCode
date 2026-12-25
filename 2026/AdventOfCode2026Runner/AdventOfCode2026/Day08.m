//
//  Day08.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/24/26.
//

#import "Day08.h"
#import "NSString+Util.h"
#import <math.h>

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

// Resolves the character at an arbitrary 0-based index `idx` without building
// the generated string.
//
// Core idea:
// Every character after `seed` is just a copy of some earlier character in the
// string. Instead of generating the string forwards up to 10^14 characters, we
// repeatedly map `idx` backwards to the earlier index it was copied from until
// `idx` lands inside `seed` (idx < seed.length).
//
// How the appended chunks line up (example: seed = "abcde", seedLen = 5):
//   idx 0..4   -> seed ("abcde")
//   Step n = 1 -> appends 1 char  -> appendedIndex 0..0 (idx 5)
//   Step n = 2 -> appends 2 chars -> appendedIndex 1..2 (idx 6..7)
//   Step n = 3 -> appends 3 chars -> appendedIndex 3..5 (idx 8..10)
//   Step n = 4 -> appends 4 chars -> appendedIndex 6..9 (idx 11..14)
//
// After step n, the total number of appended characters is the n-th triangular
// number: 1 + 2 + ... + n = n * (n + 1) / 2.
// Therefore, step n's chunk occupies:
//   start (inclusive): n * (n - 1) / 2   (total appended *before* step n)
//   end   (exclusive): n * (n + 1) / 2   (total appended *after*  step n)
- (unichar)characterAtIndex:(NSUInteger)idx seed:(NSString *)seed {
  NSUInteger seedLen = seed.length;

  while (idx >= seedLen) {
    // 0-based index into the appended portion (aligned with triangular numbers)
    NSUInteger appendedIndex = idx - seedLen;

    // Step n appends n chars covering [n*(n-1)/2, n*(n+1)/2).
    // Estimate n via quadratic formula, then adjust with exact integer math
    // to guard against double rounding.
    NSUInteger n =
        (NSUInteger)((1.0 + sqrt(1.0 + 8.0 * (double)appendedIndex)) / 2.0);
    while (n * (n - 1) / 2 > appendedIndex) {
      n--;
    }
    while (n * (n + 1) / 2 <= appendedIndex) {
      n++;
    }

    // Step n appended the reverse of [n - 1 .. 2n - 2], so map back to source.
    NSUInteger offsetInChunk = appendedIndex - (n * (n - 1) / 2);
    idx = (2 * n - 2) - offsetInChunk;
  }

  return [seed characterAtIndex:idx];
}

- (NSString *)passwordWithSeed:(NSString *)seed
                 passwordStart:(NSUInteger)passwordStart
                passwordLength:(NSUInteger)passwordLength {
  NSMutableString *result = [NSMutableString stringWithCapacity:passwordLength];
  for (NSUInteger i = 0; i < passwordLength; i++) {
    // passwordStart is 1-based; trace each character independently.
    unichar c = [self characterAtIndex:(passwordStart - 1 + i) seed:seed];
    [result appendFormat:@"%C", c];
  }
  return result;
}

- (NSString *)part2WithSeed:(NSString *)seed
              passwordStart:(NSUInteger)passwordStart
             passwordLength:(NSUInteger)passwordLength {
  return [self passwordWithSeed:seed
                  passwordStart:(passwordStart + 100000000000000ULL)
                 passwordLength:passwordLength];
}

@end
