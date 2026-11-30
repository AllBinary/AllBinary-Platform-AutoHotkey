; Generated Code Do Not Modify
; package org.allbinary.business.user

class UserDomNode extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_dataMappingInterface := JNull

    initFields_UserDomNode() {
    }
    jinit_UserDomNode_1(l_dataMappingInterface) {
        this.jinit_JObject_0()
        this.initFields_UserDomNode()
        this.f_dataMappingInterface := l_dataMappingInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        l_hashMap := this.f_dataMappingInterface.toHashMap_0()
        l_hashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_EMPTY_STRING)
        l_hashMap.put_2(EntryData.getInstance_0().f_ENCRYPTION, l_EMPTY_STRING)
        l_hashMap.put_2(UserData.f_PASSWORD, l_EMPTY_STRING)
        return ModDomHelper.createNameValueNodes_3(l_document, UserData.f_NAME, l_hashMap)
    }
    toXmlDoc_0() {
        return JNull
    }
    view_0() {
        return JNull
    }
}


