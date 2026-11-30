; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class NativeLibraryHelperWrapper extends JObject {
    f_libraryName := JNull
    f_loader := JNull
    f_anyType := JNull

    initFields_NativeLibraryHelperWrapper() {
    }
    jinit_NativeLibraryHelperWrapper_1(l_libraryName) {
        this.jinit_JObject_0()
        this.initFields_NativeLibraryHelperWrapper()
        this.setLibraryName_1(l_libraryName)
        return this
    }
    load_0() {
        l_params := JR.newArray(1, JNull)
        l_params[1] := this.getLibraryName_0()
        l_classes := JR.newArray(1, JNull)
        l_classes[1] := JR.getClass(this.getLibraryName_0())
        this.f_loader := NativeLibraryClassLoader().jinit_NativeLibraryClassLoader_1(JR.getClass(this).getClassLoader_0())
        l_myClass := this.f_loader.loadClass_1("dynamic.NativeLibraryHelper")
        l_constructor := l_myClass.getConstructor_1(l_classes)
        this.f_anyType := l_constructor.newInstance_1(l_params)
        l_commonStrings := CommonStrings.getInstance_0()
        l_method := JR.getClass(this.f_anyType).getMethod_2(l_commonStrings.f_LOAD, JNull)
        l_method.invoke_2(this.f_anyType, JNull)
    }
    unload_0() {
        this.f_anyType := JNull
        this.f_loader := JNull
        System.gc_0()
        System.gc_0()
    }
    toString_0() {
        return ("Library: " . JR.str(this.getLibraryName_0()))
    }
    getLibraryName_0() {
        return this.f_libraryName
    }
    setLibraryName_1(l_libraryName) {
        this.f_libraryName := l_libraryName
    }
}


