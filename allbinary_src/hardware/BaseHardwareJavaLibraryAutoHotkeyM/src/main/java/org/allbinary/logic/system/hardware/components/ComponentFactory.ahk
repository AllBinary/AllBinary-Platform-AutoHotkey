; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components

class ComponentFactory extends JObject {
    f_VGA := JNull
    f_IDE := JNull
    f_SCSI := JNull
    f_BRIDGE := JNull
    f_ETHERNET := JNull
    f_USB := JNull
    f_MULTIMEDIA := JNull
    f_PCI := JNull
    f_RAID := JNull
    f_SMBUS := JNull
    f_PIC := JNull
    f_Class := JNull
    f_UNKNOWN := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ComponentFactory")
            return
        ComponentFactory.f_instance := ComponentFactory().jinit_ComponentFactory_0()
    }

    initFields_ComponentFactory() {
        this.f_VGA := Component().jinit_Component_1("VGA")
        this.f_IDE := Component().jinit_Component_1("IDE")
        this.f_SCSI := Component().jinit_Component_1("SCSI")
        this.f_BRIDGE := Component().jinit_Component_1("bridge")
        this.f_ETHERNET := Component().jinit_Component_1("Ethernet")
        this.f_USB := Component().jinit_Component_1("USB")
        this.f_MULTIMEDIA := Component().jinit_Component_1("Multimedia")
        this.f_PCI := Component().jinit_Component_1("PCI")
        this.f_RAID := Component().jinit_Component_1("RAID")
        this.f_SMBUS := Component().jinit_Component_1("SMBus")
        this.f_PIC := Component().jinit_Component_1("PIC")
        this.f_Class := Component().jinit_Component_1("Class")
        this.f_UNKNOWN := Component().jinit_Component_1(CommonStrings.getInstance_0().f_UNKNOWN)
    }

    jinit_ComponentFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ComponentFactory()
        return this
    }
    static getInstance_0() {
        return ComponentFactory.f_instance
    }
}


