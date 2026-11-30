; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class AbeClassLoader extends ClassLoader {
    f_logUtil := JNull
    f_abCryptUtil := JNull
    f_LOAD_CLASS := JNull
    f_ENCRYPTED_EXTENSION := JNull
    f_key := JNull
    static f_classes := JNull
    static f_PATH := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeClassLoader")
            return
        AbeClassLoader.f_classes := StdUtil.getInstance_0().createHashMap_0()
    }

    initFields_AbeClassLoader() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abCryptUtil := AbCryptUtil.getInstance_0()
        this.f_LOAD_CLASS := "loadClass"
        this.f_ENCRYPTED_EXTENSION := (AbPathData.getInstance_0().f_EXTENSION_SEP . "abc")
    }
    jinit_AbeClassLoader_2(l_parent, l_key) {
        this.jinit_ClassLoader_1(l_parent)
        this.initFields_AbeClassLoader()
        this.f_key := l_key
        AbeClassLoader.f_PATH := (URLGLOBALS.getWebappPath_0() . "WEB-INF/classes/")
        return this
    }
    findLoadedClass1_1(l_name) {
        return AbeClassLoader.f_classes.get_1(l_name)
    }
    loadClass_1(l_name) {
        return this.loadClass_2(l_name, false)
    }
    loadClass_2(l_name, l_resolve) {
        l_loadedWith := "findLoadedClass1"
        l_logBuffer := LogBuffer().jinit_LogBuffer_0()
        try {
            l_myClass := this.findLoadedClass1_1(l_name)
            if ((l_myClass == JNull)) {
                try {
                    l_loadedWith := "super.loadClass"
                    l_normalClass := super.loadClass_2(l_name, l_resolve)
                    if ((l_normalClass != JNull)) {
                        return l_normalClass
                    }
                } catch Any as jcaughtN71329e {
                    jcaughtN71329 := JR.caught(jcaughtN71329e)
                    if (JR.instanceOf(jcaughtN71329, "ClassNotFoundException")) {
                        l_e := jcaughtN71329
                    l_logBuffer.add_1(LogFactory.getInstance_4(((("Failed to Load Class: " . l_name) . "`nwith: ") . l_loadedWith), this, this.f_LOAD_CLASS, l_e))
                    } else if (JR.instanceOf(jcaughtN71329, "Exception")) {
                        l_e := jcaughtN71329
                    l_logBuffer.add_1(LogFactory.getInstance_4(((("Failed to Load Class: " . l_name) . "`nwith: ") . l_loadedWith), this, this.f_LOAD_CLASS, l_e))
                    } else if (JR.instanceOf(jcaughtN71329, "NoClassDefFoundError")) {
                        l_e := jcaughtN71329
                    l_logBuffer.add_1(LogFactory.getInstanceF_3(((("NoClassDefFoundError Failed Loaded Class: " . l_name) . "`nwith: ") . l_loadedWith), this, this.f_LOAD_CLASS))
                    } else {
                        throw jcaughtN71329
                    }
                }
                l_classBytes := this.loadClassBytesFromFile_1(l_name)
                if ((l_classBytes == JNull)) {
                    throw JR.throwable(ClassNotFoundException().jinit_ClassNotFoundException_1(((("My Bytes not loaded for: " . l_name) . "`nwith: ") . "loadClassBytes")))
                }
                l_myClass := this.defineClass_4(l_name, l_classBytes, 0, l_classBytes.Length)
                if ((l_myClass == JNull)) {
                    throw JR.throwable(ClassNotFoundException().jinit_ClassNotFoundException_1(((("My Class Not Defineable for: " . l_name) . "`nwith: ") . "loadClassBytes")))
                }
                AbeClassLoader.f_classes.put_2(l_name, l_myClass)
            } else {
                l_logBuffer.add_1(LogFactory.getInstanceF_3(((("Already Loaded: " . l_name) . "`nwith: ") . l_loadedWith), this, this.f_LOAD_CLASS))
            }
            this.resolveClass_1(l_myClass)
            return l_myClass
        } catch Any as jcaughtN71142e {
            jcaughtN71142 := JR.caught(jcaughtN71142e)
            if (JR.instanceOf(jcaughtN71142, "Exception")) {
                l_e := jcaughtN71142
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                l_logBuffer.logAll_0()
                this.f_logUtil.put_4(((("Failure loading: " . l_name) . "`nwith: ") . l_loadedWith), this, this.f_LOAD_CLASS, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71142
            }
        }
    }
    loadClassBytesFromFile_1(l_name) {
        l_in := JNull
        l_cname := StringUtil.getInstance_0().f_EMPTY_STRING
        try {
            l_cname := ((AbeClassLoader.f_PATH . l_name.replace_2(46, AbPathData.getInstance_0().f_SEPARATORCHAR)) . this.f_ENCRYPTED_EXTENSION)
            l_in := FileInputStream().jinit_FileInputStream_1(l_cname)
            l_decrypted := this.f_abCryptUtil.decrypt_2(l_in, this.f_key)
            return l_decrypted
        } catch Any as jcaughtN72596e {
            jcaughtN72596 := JR.caught(jcaughtN72596e)
            if (JR.instanceOf(jcaughtN72596, "IOException")) {
                l_e := jcaughtN72596
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(((("(Before LogBuffer Output) Failure loading Encrypted: " . l_name) . " File: ") . l_cname), "AbeClassLoader", "loadClassBytes", l_e)
            }
            StreamUtil.getInstance_0().close_1(l_in)
            } else if (JR.instanceOf(jcaughtN72596, "Exception")) {
                l_e := jcaughtN72596
            l_loadedWith := "loadClassBytes"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(((((("(Before LogBuffer Output) Failed to Loaded Class: " . l_name) . " File: ") . l_cname) . "`nwith: ") . l_loadedWith), this, "loadClassBytes", l_e)
            }
            } else if (JR.instanceOf(jcaughtN72596, "NoClassDefFoundError")) {
                l_e := jcaughtN72596
            l_loadedWith := "loadClassBytes"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.putF_3(((((("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " . l_name) . " File: ") . l_cname) . "`nwith: ") . l_loadedWith), this, "loadClassBytes")
            }
            } else {
                throw jcaughtN72596
            }
        }
        return JNull
    }
    oldLoadClass_2(l_name, l_resolve) {
        l_loadedWith := "findLoadedClass1"
        try {
            l_myClass := this.findLoadedClass1_1(l_name)
            if ((l_myClass == JNull)) {
                try {
                    l_loadedWith := "super.loadClass"
                    l_normalClass := super.loadClass_2(l_name, l_resolve)
                    if ((l_normalClass != JNull)) {
                        return l_normalClass
                    }
                } catch Any as jcaughtN73832e {
                    jcaughtN73832 := JR.caught(jcaughtN73832e)
                    if (JR.instanceOf(jcaughtN73832, "ClassNotFoundException")) {
                        l_e := jcaughtN73832
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADER)) {
                        this.f_logUtil.putF_3(((("Failed Loaded Class: " . l_name) . " with: ") . l_loadedWith), this, this.f_LOAD_CLASS)
                    }
                    } else if (JR.instanceOf(jcaughtN73832, "Exception")) {
                        l_e := jcaughtN73832
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADER)) {
                        this.f_logUtil.putF_3(((("Failed Loaded Class: " . l_name) . " with: ") . l_loadedWith), this, this.f_LOAD_CLASS)
                    }
                    } else if (JR.instanceOf(jcaughtN73832, "NoClassDefFoundError")) {
                        l_e := jcaughtN73832
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADER)) {
                        this.f_logUtil.putF_3(((("Failed Loaded Class: " . l_name) . " with: ") . l_loadedWith), this, this.f_LOAD_CLASS)
                    }
                    } else {
                        throw jcaughtN73832
                    }
                }
                l_loadedWith := "loadClassBytes"
                l_classBytes := this.loadClassBytesFromFile_1(l_name)
                if ((l_classBytes == JNull)) {
                    throw JR.throwable(ClassNotFoundException().jinit_ClassNotFoundException_1(("Bytes not loaded for: " . l_name)))
                }
                l_myClass := this.defineClass_4(l_name, l_classBytes, 0, l_classBytes.Length)
                if ((l_myClass == JNull)) {
                    throw JR.throwable(ClassNotFoundException().jinit_ClassNotFoundException_1(("Class Not Defineable for: " . l_name)))
                }
                AbeClassLoader.f_classes.put_2(l_name, l_myClass)
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADER)) {
                    this.f_logUtil.putF_3(((("Already Loaded: " . l_name) . " with: ") . l_loadedWith), this, this.f_LOAD_CLASS)
                }
            }
            this.resolveClass_1(l_myClass)
            return l_myClass
        } catch Any as jcaughtN73599e {
            jcaughtN73599 := JR.caught(jcaughtN73599e)
            if (JR.instanceOf(jcaughtN73599, "Exception")) {
                l_e := jcaughtN73599
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(("Failure loading: " . l_name), "AbeClassLoader", this.f_LOAD_CLASS, l_e)
            }
            return JNull
            } else {
                throw jcaughtN73599
            }
        }
    }
}


