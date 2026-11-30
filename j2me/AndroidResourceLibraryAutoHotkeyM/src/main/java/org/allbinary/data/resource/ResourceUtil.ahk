; Generated Code Do Not Modify
; package org.allbinary.data.resource

class ResourceUtil extends JObject {
    f_logUtil := JNull
    f_context := JNull
    f_resources := JNull
    f_hashMap := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ResourceUtil")
            return
        ResourceUtil.f_instance := ResourceUtil().jinit_ResourceUtil_0()
    }

    initFields_ResourceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_context := NullUtil.getInstance_0().f_NULL_OBJECT
        this.f_resources := NullUtil.getInstance_0().f_NULL_OBJECT
        this.f_hashMap := StdUtil.getInstance_0().createHashtable_0()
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
    getContext_0() {
        return this.f_context
    }
    setContextFromActivity_1(l_activity) {
        this.f_context := l_activity
    }
    setContext_1(l_aContext) {
        this.f_context := l_aContext
    }
    getResourceId_1(l_resource) {
        l_value := this.f_hashMap.get_1(l_resource)
        if ((!JR.eq(DebugFactory.getInstance_0(), NoDebug.getInstance_0()))) {
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_resource).append_1(CommonSeps.getInstance_0().f_COLON).append_1(l_value.toString_0()).toString_0(), this, "getResourceId")
        }
        return l_value
    }
    addResource_2(l_resource, l_value) {
        if ((!JR.eq(DebugFactory.getInstance_0(), NoDebug.getInstance_0()))) {
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_resource).append_1(CommonSeps.getInstance_0().f_COLON).append_1(l_value.toString_0()).toString_0(), this, "addResource")
            if (this.containsDuplicate_2(l_resource, l_value)) {
                ForcedLogUtil.log_2(StringMaker().jinit_StringMaker_0().append_1("Found Duplicate Resource: ").append_1(l_resource).toString_0(), this)
            }
        }
        this.f_hashMap.put_2(l_resource, l_value)
    }
    containsDuplicate_2(l_resource, l_value) {
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(this.f_hashMap)
        l_index := l_objectArray.Length
        while ((((--l_index) >= 0))) {
            l_integer := this.f_hashMap.get_1(l_objectArray[l_index + 1])
            if ((!JR.eq(l_resource, l_objectArray[l_index + 1]))) {
                if ((!JR.eq(l_value, l_integer))) {
                    if ((l_value.intValue_0() == l_integer.intValue_0())) {
                        return true
                    }
                }
            }
        }
        return false
    }
    setResources_1(l_resources) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Resource Loader: ").append_1(JR.getClass(l_resources).getName_0()).toString_0(), this, "setResources")
        this.f_resources := l_resources
    }
    getResourceAsStream_1(l_resource) {
        l_integer := this.f_hashMap.get_1(l_resource)
        l_id := l_integer.intValue_0()
        l_resources := (this.f_resources)
        l_inputStream := l_resources.openRawResource_1(l_id)
        if ((l_inputStream != JNull)) {
            return l_inputStream
        }
        return l_inputStream
    }
}


