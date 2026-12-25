//
//  Day08.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/24/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Day08 : NSObject

- (NSString *)part1WithSeed:(NSString *)seed
              passwordStart:(NSUInteger)passwordStart
             passwordLength:(NSUInteger)passwordLength;
- (NSString *)part2WithSeed:(NSString *)seed
              passwordStart:(NSUInteger)passwordStart
             passwordLength:(NSUInteger)passwordLength;

@end

NS_ASSUME_NONNULL_END
