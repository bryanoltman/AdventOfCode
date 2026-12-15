//
//  NSArray+Util.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/14/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSArray (Util)

- (NSArray<NSArray *>*)chunkedBySize:(NSUInteger)chunkSize;

@end

NS_ASSUME_NONNULL_END
