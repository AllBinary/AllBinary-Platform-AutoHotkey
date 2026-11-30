; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType.clazz.loader

class ClassLoaderUtil extends JObject {

    initFields_ClassLoaderUtil() {
    }
    jinit_ClassLoaderUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ClassLoaderUtil()
        return this
    }
    static getName_1(l_anyType) {
        l_classLoader := JR.getClass(l_anyType).getClassLoader_0()
        if ((l_classLoader != JNull)) {
            return ("ClassLoader: " . JR.getClass(l_classLoader).getName_0())
        }
        throw JR.throwable(Exception().jinit_Exception_1("Unable to get ClassLoader"))
    }
}


