//
//  Day06.m
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/16/26.
//

#import "Day06.h"

#import "NSString+Util.h"

@implementation Day06

- (NSDictionary *)nodesToNeighbors:(NSString *)input {
  NSArray *lines = [input lines];
  NSMutableDictionary *ret = [[NSMutableDictionary alloc] init];
  for (NSString *line in lines) {
    NSArray *parts = [line componentsSeparatedByString:@"-"];
    NSString *node = parts[0];
    NSArray *neighbors = [parts[1] componentsSeparatedByString:@","];
    if (![ret objectForKey:node]) {
      ret[node] = [NSMutableSet setWithArray:neighbors];
    } else {
      [ret[node] addObjectsFromArray:neighbors];
    }

    for (NSString *neighbor in neighbors) {
      if (![ret objectForKey:neighbor]) {
        ret[neighbor] = [[NSMutableSet alloc] init];
      }
      NSMutableSet *otherNeighbors = ret[neighbor];
      [otherNeighbors addObject:node];
    }
  }

  return ret;
}

- (int)part1:(NSString *)input {
  // The center will have the same distance to each edge
  // We can strip away edge nodes iteratively; the last remaining node is the
  // center
  NSMutableDictionary *stripped = [[NSMutableDictionary alloc]
      initWithDictionary:[self nodesToNeighbors:input]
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
  // In test input:
  //  The light with ID 1 goes at coordinate 11,20.
  //  The light with ID 2 goes at coordinate 10,22.
  //  The light with ID 3 goes at coordinate 12,20.
  //  The light with ID 7 goes at coordinate 12,22.
  // Visually:
  //  4--9--2
  //  |  |  |
  //  1--6--5
  //  |  |  |
  //  3--8--7
  // So it looks like top left is 10,20 and bottom right is 12,22?

  // In real input:
  //  The light with ID 1 goes at coordinates 47,30.
  //  The light with ID 2 goes at coordinates 29,59.
  //  The light with ID 3 goes at coordinates 56,35.
  // ...but we don't have a visual
  // We can find corners (we don't know which corners are which though, or where
  // they are relative to each other).

  NSDictionary *graph = [self nodesToNeighbors:input];
  NSMutableArray *corners = [[NSMutableArray alloc] init];
  for (NSString *node in graph) {
    if ([graph[node] count] == 2) {
      [corners addObject:node];
    }
  }

  NSLog(@"corners: %@", corners);

  return 0;
}

@end
