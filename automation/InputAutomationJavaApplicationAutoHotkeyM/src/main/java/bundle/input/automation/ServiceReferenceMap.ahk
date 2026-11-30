; Generated Code Do Not Modify
; package bundle.input.automation

class ServiceReferenceMap extends JObject {
    static jinterfaces := " JMap "
    f_serviceReference := JNull

    initFields_ServiceReferenceMap() {
    }
    jinit_ServiceReferenceMap_1(l_serviceReference) {
        this.jinit_JObject_0()
        this.initFields_ServiceReferenceMap()
        this.f_serviceReference := l_serviceReference
        return this
    }
    size_0() {
        return JR.i32(-(1))
    }
    isEmpty_0() {
        return false
    }
    containsKey_1(l_key) {
        return false
    }
    containsValue_1(l_value) {
        return false
    }
    get_1(l_key) {
        return this.f_serviceReference.getProperty_1(l_key)
    }
    put_2(l_key, l_value) {
        return JNull
    }
    remove_1(l_key) {
        return JNull
    }
    putAll_1(l_m) {
    }
    clear_0() {
    }
    keySet_0() {
        l_keyStringArray := this.f_serviceReference.getPropertyKeys_0()
        return JNull
    }
    values_0() {
        return JNull
    }
    entrySet_0() {
        return JNull
    }
    static toString_1(l_map) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        return l_stringBuffer.toString_0()
    }
}


