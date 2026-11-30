; Generated Code Do Not Modify
; package dynamic

class NativeLibraryHelper extends JObject {
    f_library := JNull

    initFields_NativeLibraryHelper() {
    }
    jinit_NativeLibraryHelper_1(l_library) {
        this.jinit_JObject_0()
        this.initFields_NativeLibraryHelper()
        this.f_library := l_library
        return this
    }
    load_0() {
        System.loadLibrary_1(this.f_library)
    }
}


