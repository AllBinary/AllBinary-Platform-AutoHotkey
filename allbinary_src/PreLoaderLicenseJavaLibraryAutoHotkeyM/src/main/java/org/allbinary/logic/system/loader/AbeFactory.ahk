; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class AbeFactory extends JObject {
    f_logUtil := JNull
    f_useCustomLoader := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeFactory")
            return
        AbeFactory.f_instance := AbeFactory().jinit_AbeFactory_0()
    }

    initFields_AbeFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_useCustomLoader := false
    }
    static getInstance_0() {
        return AbeFactory.f_instance
    }
    jinit_AbeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AbeFactory()
        return this
    }
    getInstance_2(l_abeClientInformation, l_className) {
        try {
            return this.getClass_2(l_abeClientInformation, l_className).newInstance_0()
        } catch Any as jcaughtN69516e {
            jcaughtN69516 := JR.caught(jcaughtN69516e)
            if (JR.instanceOf(jcaughtN69516, "LicensingException")) {
                l_e := jcaughtN69516
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(("Failure for: " . l_className), this, "getInstance(classname)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69516, "Exception")) {
                l_e := jcaughtN69516
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(("Failure for: " . l_className), this, "getInstance(classname)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69516
            }
        }
    }
    getInstance_4(l_abeClientInformation, l_className, l_classes, l_params) {
        l_constructor := JNull
        try {
            l_parent := WebappClassLoaderInfo.getLoader_0()
            if (this.f_useCustomLoader) {
                l_loader := AbeClassLoader().jinit_AbeClassLoader_2(l_parent, AbKeys.getInstance_0().getKey_2(l_abeClientInformation, l_className))
                l_myClass := l_loader.loadClass_1(l_className)
                l_constructor := l_myClass.getConstructor_1(l_classes)
                return l_constructor.newInstance_1(l_params)
            } else {
                l_myClass := l_parent.loadClass_1(l_className)
                l_constructor := l_myClass.getConstructor_1(l_classes)
                return l_constructor.newInstance_1(l_params)
            }
        } catch Any as jcaughtN70018e {
            jcaughtN70018 := JR.caught(jcaughtN70018e)
            if (JR.instanceOf(jcaughtN70018, "LicensingException")) {
                l_e := jcaughtN70018
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failure for: ")
                l_stringBuffer.append_1(l_className)
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
                l_stringBuffer.append_1(ConstructorUtil.view_2(l_constructor, CommonSeps.getInstance_0().f_NEW_LINE))
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "getInstance(className,params)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70018, "Exception")) {
                l_e := jcaughtN70018
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failure for: ")
                l_stringBuffer.append_1(l_className)
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
                l_stringBuffer.append_1(ConstructorUtil.view_2(l_constructor, CommonSeps.getInstance_0().f_NEW_LINE))
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "getInstance(className,params)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70018
            }
        }
    }
    getClass_2(l_abeClientInformation, l_className) {
        try {
            l_parent := WebappClassLoaderInfo.getLoader_0()
            if (this.f_useCustomLoader) {
                l_loader := AbeClassLoader().jinit_AbeClassLoader_2(l_parent, AbKeys.getInstance_0().getKey_2(l_abeClientInformation, l_className))
                l_c := l_loader.loadClass_1(l_className)
                return l_c
            } else {
                l_c := l_parent.loadClass_1(l_className)
                return l_c
            }
        } catch Any as jcaughtN71346e {
            jcaughtN71346 := JR.caught(jcaughtN71346e)
            if (JR.instanceOf(jcaughtN71346, "LicensingException")) {
                l_e := jcaughtN71346
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(("Failure for: " . l_className), this, "getClass(className)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71346, "Exception")) {
                l_e := jcaughtN71346
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LOADERERROR)) {
                this.f_logUtil.put_4(("Failure for: " . l_className), this, "getClass(className)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71346
            }
        }
    }
}


