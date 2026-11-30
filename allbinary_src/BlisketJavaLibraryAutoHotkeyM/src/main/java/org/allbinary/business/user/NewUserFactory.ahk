; Generated Code Do Not Modify
; package org.allbinary.business.user

class NewUserFactory extends JObject {

    initFields_NewUserFactory() {
    }
    jinit_NewUserFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NewUserFactory()
        return this
    }
    static getInstance_0() {
        return User().jinit_User_0()
    }
    static getInstance_1(l_transformInfoInterface) {
        l_httpTransformInfoInterface := l_transformInfoInterface
        l_httpServletRequest := l_httpTransformInfoInterface.getPageContext_0().getRequest_0()
        l_hashMap := RequestParams().jinit_RequestParams_1(l_httpServletRequest).toHashMap_0()
        l_role := l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(UserRoleData.f_NAME.toString_0())
        l_hashMap.put_2(UserRoleData.f_NAME.toString_0(), l_role)
        return CreateUserFactory.getInstance_1(l_hashMap)
    }
    static getInstance_2(l_httpServletRequest, l_propertiesHashMap) {
        if ((l_propertiesHashMap != JNull)) {
            l_requestHashMap := RequestParams().jinit_RequestParams_1(l_httpServletRequest).toHashMap_0()
            l_roleString := l_propertiesHashMap.get_1(UserRoleData.f_NAME.toString_0())
            l_requestHashMap.put_2(UserRoleData.f_NAME.toString_0(), l_roleString)
            return CreateUserFactory.getInstance_1(l_requestHashMap)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Null HashMap"))
        }
    }
}


