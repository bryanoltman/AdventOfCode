//
//  Day06.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/16/26.
//

#import "Day06.h"

#import "NSString+Util.h"

@implementation Day06

- (int)part1:(NSString *)input {
  NSArray *lines = [input lines];
  NSMutableDictionary *nodesToNeighbors = [[NSMutableDictionary alloc] init];
  for (NSString *line in lines) {
    NSArray *parts = [line componentsSeparatedByString:@"-"];
    NSString *node = parts[0];
    NSArray *neighbors = [parts[1] componentsSeparatedByString:@","];
    if (![nodesToNeighbors objectForKey:node]) {
      nodesToNeighbors[node] = [NSMutableSet setWithArray:neighbors];
    } else {
      [nodesToNeighbors[node] addObjectsFromArray:neighbors];
    }

    for (NSString *neighbor in neighbors) {
      if (![nodesToNeighbors objectForKey:neighbor]) {
        nodesToNeighbors[neighbor] = [[NSMutableSet alloc] init];
      }
      NSMutableSet *otherNeighbors = nodesToNeighbors[neighbor];
      [otherNeighbors addObject:node];
    }
  }

  // The center will have the same distance to each edge
  // We can strip away edge nodes iteratively; the last remaining node is the
  // center
  NSMutableDictionary *stripped =
      [[NSMutableDictionary alloc] initWithDictionary:nodesToNeighbors
                                            copyItems:YES];
  while (stripped.count > 1) {
    NSMutableDictionary *nextStripped =
        [[NSMutableDictionary alloc] initWithDictionary:stripped copyItems:YES];
    for (NSString *node in stripped) {
      // Check to see how many of `node`s neighbors are still in the grid
      NSUInteger remainingNeighborCount = 0;
      for (NSString *neigbhor in stripped[node]) {
        if (stripped[neigbhor]) {
          ++remainingNeighborCount;
        }
      }
      if (remainingNeighborCount < 4) {
        [nextStripped removeObjectForKey:node];
      }
    }
    stripped = nextStripped;
  }

  return [stripped.allKeys.firstObject intValue];
}

- (int)part2:(NSString *)input {
  return 0;
}

@end
