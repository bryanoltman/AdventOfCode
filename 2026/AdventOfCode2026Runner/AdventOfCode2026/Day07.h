//
//  Day07.h
//  AdventOfCode2026
//
//  Created by Bryan Oltman on 12/23/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Coordinate : NSObject

@property(nonatomic, readonly) NSInteger x;
@property(nonatomic, readonly) NSInteger y;

+ (instancetype)x:(NSInteger)x y:(NSInteger)y;

- (Coordinate *)adding:(Coordinate *)other;

@end

@interface LocationDescriptor : NSObject

@property(nonatomic, readonly, copy) NSString *name;

- (instancetype)initWithName:(NSString *)name NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;

@end

@interface DirectLocationDescriptor : LocationDescriptor

@property(nonatomic, readonly) Coordinate *location;

+ (instancetype)name:(NSString *)name location:(Coordinate *)location;
- (instancetype)initWithName:(NSString *)name
                    location:(Coordinate *)location NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithName:(NSString *)name NS_UNAVAILABLE;

@end

@interface RelativeLocationDescriptor : LocationDescriptor

@property(nonatomic, readonly, copy) NSString *relativeToName;
@property(nonatomic, readonly) Coordinate *offset;

+ (instancetype)name:(NSString *)name
      relativeToName:(NSString *)relativeToName
              offset:(Coordinate *)offset;
- (instancetype)initWithName:(NSString *)name
              relativeToName:(NSString *)relativeToName
                      offset:(Coordinate *)offset NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithName:(NSString *)name NS_UNAVAILABLE;

@end

@interface BetweenLocationDescriptor : LocationDescriptor

@property(nonatomic, readonly, copy) NSString *firstRelativeToName;
@property(nonatomic, readonly, copy) NSString *secondRelativeToName;

+ (instancetype)name:(NSString *)name
     firstRelativeToName:(NSString *)firstRelativeToName
    secondRelativeToName:(NSString *)secondRelativeToName;
- (instancetype)initWithName:(NSString *)name
         firstRelativeToName:(NSString *)firstRelativeToName
        secondRelativeToName:(NSString *)secondRelativeToName
    NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithName:(NSString *)name NS_UNAVAILABLE;

@end

@interface Day07 : NSObject

- (NSArray<LocationDescriptor *> *)parseInput:(NSString *)input;
- (Coordinate *)part1:(NSArray<LocationDescriptor *> *)input;
- (Coordinate *)part2:(NSArray<LocationDescriptor *> *)input;
// Test input has "G" instead of "X"
- (Coordinate *)part2ForTest:(NSArray<LocationDescriptor *> *)input;

@end

NS_ASSUME_NONNULL_END
