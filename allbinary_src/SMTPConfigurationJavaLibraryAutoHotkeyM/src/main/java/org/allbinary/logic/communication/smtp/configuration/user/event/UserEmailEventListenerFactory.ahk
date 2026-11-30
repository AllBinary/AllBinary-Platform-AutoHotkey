; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventListenerFactory extends JObject {

    initFields_UserEmailEventListenerFactory() {
    }
    jinit_UserEmailEventListenerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventListenerFactory()
        return this
    }
    static getInstance_3(l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface) {
        l_params := JR.newArray(1, JNull)
        l_classes := JR.newArray(1, JNull)
        l_classes[1] := UserInterface
        l_params[1] := l_userInterface
        return AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_userEmailEventConfigurationInterface.getEventListenerClassPath_0(), l_classes, l_params)
    }
}


