; Generated Code Do Not Modify
; package org.allbinary.data.resource

class ResourceUtil extends JObject {
    f_logUtil := JNull
    static f_classLoader := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ResourceUtil")
            return
        ResourceUtil.f_classLoader := NullUtil.getInstance_0().f_NULL_OBJECT
        ResourceUtil.f_instance := ResourceUtil().jinit_ResourceUtil_0()
    }

    initFields_ResourceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ResourceUtil.f_instance
    }
    jinit_ResourceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ResourceUtil()
        return this
    }
    setLoadingPaths_2(l_path, l_ext) {
        this.f_logUtil.putF_3(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED, this, "setLoadingPaths")
    }
    setClassLoader_1(l_classLoader) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Resource Loader: ").append_1(JR.getClass(l_classLoader).getName_0()).toString_0(), this, "setClassLoader")
        ResourceUtil.f_classLoader := l_classLoader
    }
    getResourceAsStream_1(l_resource) {
        l_inputStream := this.getResourceAsStreamAtStart_2(l_resource, 2)
        if ((l_inputStream == JNull)) {
            l_inputStream := this.getResourceAsStreamAtStart_2(l_resource, 1)
            if ((l_inputStream == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Unable to obtain: ").append_1(l_resource).toString_0()))
            }
        }
        return l_inputStream
    }
    getResourceAsStreamAtStart_2(l_resource, l_startIndex) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_index := l_resource.indexOf_1(l_commonSeps.f_COLON)
        l_resourcePath := l_resource.substring_1(JR.i32(l_index + l_startIndex))
        l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
        if ((l_inputStream != JNull)) {
            return l_inputStream
        }
        l_classLoader := ResourceUtil.f_classLoader
        l_inputStream := l_classLoader.getResourceAsStream_1(l_resourcePath)
        if ((l_inputStream != JNull)) {
            return l_inputStream
        }
        l_inputStream := JThread.currentThread_0().getContextClassLoader_0().getResourceAsStream_1(l_resourcePath)
        if ((l_inputStream != JNull)) {
            return l_inputStream
        }
        return l_inputStream
    }
    addResource_2(l_resource, l_value) {
    }
}


