#include <android-base/logging.h>
#include <keyutils.h>

int main() {
    // Use the session keyring shared by init and the recovery process.
    if (keyctl_search(KEY_SPEC_SESSION_KEYRING, "keyring", "fscrypt", 0) != -1) {
        return 0;
    }

    if (add_key("keyring", "fscrypt", nullptr, 0, KEY_SPEC_SESSION_KEYRING) == -1) {
        PLOG(ERROR) << "Failed to create the fscrypt keyring";
        return 1;
    }

    LOG(INFO) << "Created the fscrypt keyring for recovery";
    return 0;
}
