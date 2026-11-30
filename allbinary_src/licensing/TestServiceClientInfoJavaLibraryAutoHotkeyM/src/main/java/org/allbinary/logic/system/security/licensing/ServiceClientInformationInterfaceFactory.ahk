; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class ServiceClientInformationInterfaceFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ServiceClientInformationInterfaceFactory")
            return
        ServiceClientInformationInterfaceFactory.f_instance := TestClientInformation().jinit_TestClientInformation_0()
    }

    initFields_ServiceClientInformationInterfaceFactory() {
    }

    jinit_ServiceClientInformationInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ServiceClientInformationInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return ServiceClientInformationInterfaceFactory.f_instance
    }
}


