; Generated Code Do Not Modify
; package org.allbinary.data.resource

class ResourceUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ResourceUtil")
            return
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
    getResourceAsStream_1(l_resource) {
        l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resource)
        if ((l_inputStream == JNull)) {
            l_inputStream := this.getResourceAsStreamAtStart_2(l_resource, 2)
            if ((l_inputStream == JNull)) {
                l_inputStream := this.getResourceAsStreamAtStart_2(l_resource, 1)
                if ((l_inputStream == JNull)) {
                    l_stringMaker := StringMaker().jinit_StringMaker_0()
                    l_index := l_resource.lastIndexOf_1(JR.charString(47))
                    l_resourcePath := l_resource.substring_1(JR.i32(l_index + 1))
                    l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                    if ((l_inputStream == JNull)) {
                        l_resourcePath := l_resource.substring_1(l_index)
                        l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                        if ((l_inputStream == JNull)) {
                            l_RES := "res"
                            l_resourcePath := l_stringMaker.append_1(l_RES).append_1(l_resource.substring_1(l_index)).toString_0()
                            l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                            if ((l_inputStream == JNull)) {
                                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                l_resourcePath := l_stringMaker.append_1("/").append_1(l_RES).append_1(l_resource.substring_1(l_index)).toString_0()
                                l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                                l_COLON := CommonSeps.getInstance_0().f_COLON
                                if ((l_inputStream == JNull)) {
                                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                    l_resourcePath := l_stringMaker.append_1(l_RES).append_1(l_COLON).append_1(l_resource.substring_1(l_index)).toString_0()
                                    l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                                    if ((l_inputStream == JNull)) {
                                        l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                        l_resourcePath := l_stringMaker.append_1(l_RES).append_1(l_COLON).append_1(l_resource.substring_1(JR.i32(l_index + 1))).toString_0()
                                        l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                                        if ((l_inputStream == JNull)) {
                                            l_RESOURCE_STRING := "resource"
                                            l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                            l_resourcePath := l_stringMaker.append_1(l_RESOURCE_STRING).append_1(l_COLON).append_1(l_resource.substring_1(l_index)).toString_0()
                                            l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                                            if ((l_inputStream == JNull)) {
                                                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                                l_resourcePath := l_stringMaker.append_1(l_RESOURCE_STRING).append_1(l_COLON).append_1(l_resource.substring_1(JR.i32(l_index + 1))).toString_0()
                                                l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
                                                if ((l_inputStream == JNull)) {
                                                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                                                    throw JR.throwable(Exception().jinit_Exception_1(l_stringMaker.append_1("Unable to obtain: ").append_1(l_resource).toString_0()))
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return l_inputStream
    }
    getResourceAsStreamAtStart_2(l_resource, l_startIndex) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_index := l_resource.indexOf_1(CommonSeps.getInstance_0().f_COLON)
        l_resourcePath := l_resource.substring_1(JR.i32(l_index + l_startIndex))
        l_inputStream := JR.getClass(l_resource).getResourceAsStream_1(l_resourcePath)
        if ((l_inputStream != JNull)) {
            return l_inputStream
        }
        return l_inputStream
    }
    addResource_2(l_resource, l_value) {
    }
}


