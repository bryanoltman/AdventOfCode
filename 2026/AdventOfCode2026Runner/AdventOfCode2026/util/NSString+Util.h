//
//  NSString+Util.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/14/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (Util)

- (NSArray<NSString *> *)lines;
- (NSArray<NSString *> *)characters;
- (NSString *)reversed;

@end

NS_ASSUME_NONNULL_END
