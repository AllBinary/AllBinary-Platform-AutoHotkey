; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class SecuredNativeLibraryHelperWrapper extends NativeLibraryHelperWrapper {
    f_securedNativeLibraryInterface := JNull

    initFields_SecuredNativeLibraryHelperWrapper() {
    }
    jinit_SecuredNativeLibraryHelperWrapper_1(l_securedNativeLibraryInterface) {
        this.jinit_NativeLibraryHelperWrapper_1(l_securedNativeLibraryInterface.getLibraryName_0())
        this.initFields_SecuredNativeLibraryHelperWrapper()
        this.f_securedNativeLibraryInterface := l_securedNativeLibraryInterface
        return this
    }
    unlock_1(l_abeClientInformation) {
        return this.f_securedNativeLibraryInterface.unlock_1(AbKeys.getInstance_0().getKey_2(l_abeClientInformation, this.f_securedNativeLibraryInterface.getName_0()))
    }
}


