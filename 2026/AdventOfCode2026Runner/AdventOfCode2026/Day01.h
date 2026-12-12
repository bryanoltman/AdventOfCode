//
//  Day01.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/11/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Day01 : NSObject

- (NSArray<NSNumber *>*)parseInput:(NSString *)input;
- (int)part1:(NSArray<NSNumber *>*)input;
- (int)part2:(NSArray<NSNumber *>*)input;

@end

NS_ASSUME_NONNULL_END
