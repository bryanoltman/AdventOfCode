//
//  Day01.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/11/26.
//

#import "Day01.h"

@implementation Day01

- (NSArray<NSNumber *> *)parseInput:(NSString *)string {
  NSArray *lines = [string componentsSeparatedByString:@"\n"];
  NSMutableArray *ret = [[NSMutableArray alloc] init];
  for (NSString *line in lines) {
    if (line.length == 0) {
      continue;
    }

    [ret addObject:@([line integerValue])];
  }

  return ret;
}

- (int)part1:(NSArray<NSNumber *> *)input {
  NSMutableDictionary *numbersToOccurences = [[NSMutableDictionary alloc] init];
  for (NSNumber *value in input) {
    if (![numbersToOccurences objectForKey:value]) {
      numbersToOccurences[value] = @0;
    }

    numbersToOccurences[value] = @([numbersToOccurences[value] intValue] + 1);
  }

  NSArray *counts = [[[[numbersToOccurences allValues]
      sortedArrayUsingSelector:@selector(compare:)] reverseObjectEnumerator]
      allObjects];
  NSMutableArray *mostFrequent = [[NSMutableArray alloc] init];
  [numbersToOccurences enumerateKeysAndObjectsUsingBlock:^(
                           NSNumber *key, NSNumber *obj, BOOL *stop) {
    if (counts[0] == obj || counts[1] == obj || counts[2] == obj) {
      [mostFrequent addObject:key];
    }

    if ([mostFrequent count] == 3) {
      *stop = YES;
    }
  }];

  int product = 1;
  for (NSNumber *val in mostFrequent) {
    product *= [val intValue];
  }

  return product;
}

- (int)part2:(NSArray<NSNumber *> *)input {
  NSMutableDictionary *numbersToOccurences = [[NSMutableDictionary alloc] init];
  for (NSNumber *value in input) {
    if (![numbersToOccurences objectForKey:value]) {
      numbersToOccurences[value] = @0;
    }

    numbersToOccurences[value] = @([numbersToOccurences[value] intValue] + 1);
  }

  NSArray *counts = [[numbersToOccurences allValues]
      sortedArrayUsingSelector:@selector(compare:)];
  NSMutableArray *leastFrequent = [[NSMutableArray alloc] init];
  [numbersToOccurences enumerateKeysAndObjectsUsingBlock:^(
                           NSNumber *key, NSNumber *obj, BOOL *stop) {
    if (counts[0] == obj || counts[1] == obj || counts[2] == obj) {
      [leastFrequent addObject:key];
    }

    if ([leastFrequent count] == 3) {
      *stop = YES;
    }
  }];

  int product = 1;
  for (NSNumber *val in leastFrequent) {
    product *= [val intValue];
  }

  return product;
}

@end
