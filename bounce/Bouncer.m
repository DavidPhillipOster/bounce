//  AppDelegate.m
//  bounce
//
//  Created by david on 6/11/26.
//

#import <Cocoa/Cocoa.h>

@interface AppDelegate : NSObject <NSApplicationDelegate>
@end

@interface Bouncer : NSObject
@end

@implementation Bouncer
- (BOOL)bounce:(NSURL *)url {
  if ([url.host containsString:@"apnews.com"]) {
    [self openURL:url in:@"org.mozilla.firefox"];
  } else {
    [self openURL:url in:@"com.apple.Safari"];
  }
  return NO;
}

- (void)openURL:(NSURL *)url in:(NSString *)bundleID {
  NSWorkspace *ws = NSWorkspace.sharedWorkspace;
  NSURL *appURL = [ws URLForApplicationWithBundleIdentifier:bundleID];
  [ws openURLs:@[url] withApplicationAtURL:appURL
                              configuration:NSWorkspaceOpenConfiguration.configuration
                          completionHandler:^(NSRunningApplication * _Nullable app, NSError * _Nullable error) {
    if (error) {
      NSLog(@"%@", error);
    }
  }];
}
@end


@implementation AppDelegate

- (BOOL)applicationSupportsSecureRestorableState:(NSApplication *)app {
  return YES;
}

- (void)application:(NSApplication *)application openURLs:(NSArray<NSURL *> *)urls {
  Bouncer *bouncer = [[Bouncer alloc] init];
  for (NSURL *url in urls) {
    [bouncer bounce:url];
  }
}

@end

int main(int argc, const char * argv[]) {
  return NSApplicationMain(argc, argv);
}
