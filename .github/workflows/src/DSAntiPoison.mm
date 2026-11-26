#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <os/log.h>
#include <unistd.h>

// Minimal probe dylib.
// Replace this with the real DSAntiPoison / vision / trust-layer code.
__attribute__((constructor))
static void ds_anti_poison_init(void) {
    os_log(OS_LOG_DEFAULT, "[DSAntiPoison] loaded pid=%d", getpid());
}
