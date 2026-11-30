; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class NativeLibraryClassLoader extends ClassLoader {
    f_message := JNull

    initFields_NativeLibraryClassLoader() {
        this.f_message := "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
    }
    jinit_NativeLibraryClassLoader_1(l_parent) {
        this.jinit_ClassLoader_1(l_parent)
        this.initFields_NativeLibraryClassLoader()
        return this
    }
}


