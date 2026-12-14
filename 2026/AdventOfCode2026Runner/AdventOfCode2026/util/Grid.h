//
//  Grid.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/12/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Grid : NSObject

- (instancetype)initWithString:(NSString *)string;

- (NSUInteger)height;
- (NSUInteger)width;

- (BOOL)containsPoint:(CGPoint)point;
- (NSString *)valueAtPoint:(CGPoint)point;

@end

NS_ASSUME_NONNULL_END
