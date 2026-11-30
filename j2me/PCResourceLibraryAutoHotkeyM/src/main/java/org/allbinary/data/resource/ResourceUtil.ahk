; Generated Code Do Not Modify
; package org.allbinary.data.resource

class ResourceUtil extends JObject {
    f_logUtil := JNull
    f_path := JNull
    f_ext := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ResourceUtil")
            return
        ResourceUtil.f_instance := ResourceUtil().jinit_ResourceUtil_0()
    }

    initFields_ResourceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_path := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_ext := StringUtil.getInstance_0().f_EMPTY_STRING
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
        this.f_path := l_path
        this.f_ext := l_ext
    }
    setClassLoader_1(l_classLoader) {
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
        l_inputStream := FileInputStream().jinit_FileInputStream_1(StringMaker().jinit_StringMaker_0().append_1(this.f_path).append_1(l_resource).append_1(this.f_ext).toString_0())
        if ((l_inputStream != JNull)) {
            l_byteArray := JR.newArray(l_inputStream.available_0(), 0)
            StreamUtil.getInstance_0().getByteArray_3(l_inputStream, ByteArrayOutputStream().jinit_ByteArrayOutputStream_0(), l_byteArray)
            return ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray)
        }
        return l_inputStream
    }
    addResource_2(l_resource, l_value) {
    }
}


