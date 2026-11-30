; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.linux

class PCComponentFactory extends JObject {
    f_logUtil := JNull
    f_componentFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PCComponentFactory")
            return
        PCComponentFactory.f_instance := PCComponentFactory().jinit_PCComponentFactory_0()
    }

    initFields_PCComponentFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_componentFactory := ComponentFactory.getInstance_0()
    }
    static getInstance_0() {
        return PCComponentFactory.f_instance
    }
    jinit_PCComponentFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PCComponentFactory()
        return this
    }
    getInstance_2(l_component, l_componentData) {
        try {
            if ((l_component != JNull)) {
                if ((l_component.compareTo_1(this.f_componentFactory.f_ETHERNET.toString_0()) == 0)) {
                    return Ethernet().jinit_Ethernet_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_BRIDGE.toString_0()) == 0)) {
                    return Bridge().jinit_Bridge_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_IDE.toString_0()) == 0)) {
                    return HardDriveController().jinit_HardDriveController_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_MULTIMEDIA.toString_0()) == 0)) {
                    return Media().jinit_Media_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_SCSI.toString_0()) == 0)) {
                    return HardDriveController().jinit_HardDriveController_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_USB.toString_0()) == 0)) {
                    return Usb().jinit_Usb_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_VGA.toString_0()) == 0)) {
                    return Video().jinit_Video_1(l_componentData)
                } else if ((l_component.compareTo_1(this.f_componentFactory.f_PCI.toString_0()) == 0)) {
                    return PCI().jinit_PCI_1(l_componentData)
                }
            }
            return Unknown().jinit_Unknown_1(l_componentData)
        } catch Any as jcaughtN71388e {
            jcaughtN71388 := JR.caught(jcaughtN71388e)
            if (JR.instanceOf(jcaughtN71388, "Exception")) {
                l_e := jcaughtN71388
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return Unknown().jinit_Unknown_1(l_commonStrings.f_EXCEPTION)
            } else {
                throw jcaughtN71388
            }
        }
    }
    getComponentType_1(l_component) {
        if ((l_component.indexOf_1(this.f_componentFactory.f_ETHERNET.toString_0()) >= 0)) {
            return this.f_componentFactory.f_ETHERNET.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_BRIDGE.toString_0()) >= 0)) {
            return this.f_componentFactory.f_BRIDGE.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_IDE.toString_0()) >= 0)) {
            return this.f_componentFactory.f_IDE.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_MULTIMEDIA.toString_0()) >= 0)) {
            return this.f_componentFactory.f_MULTIMEDIA.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_SCSI.toString_0()) >= 0)) {
            return this.f_componentFactory.f_SCSI.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_USB.toString_0()) >= 0)) {
            return this.f_componentFactory.f_USB.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_VGA.toString_0()) >= 0)) {
            return this.f_componentFactory.f_VGA.toString_0()
        } else if ((l_component.compareTo_1(this.f_componentFactory.f_PCI.toString_0()) == 0)) {
            return this.f_componentFactory.f_PCI.toString_0()
        }
        return this.f_componentFactory.f_UNKNOWN.toString_0()
    }
}


