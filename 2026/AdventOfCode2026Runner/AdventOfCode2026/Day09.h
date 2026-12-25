//
//  Day09.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/24/26.
//

#import <Foundation/Foundation.h>

#import <AdventOfCode2026/Grid.h>

NS_ASSUME_NONNULL_BEGIN

@interface Day09 : NSObject

- (int)timeToPrint:(Grid *)grid;

- (int)part1:(NSString *)input;
- (int)part2:(NSString *)input;

@end

NS_ASSUME_NONNULL_END
