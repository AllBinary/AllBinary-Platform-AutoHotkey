; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.configuration

class InputAutomationModuleConfiguration extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_className := JNull
    f_name := JNull
    f_inputAutomationModuleInterface := JNull

    initFields_InputAutomationModuleConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationModuleConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfiguration()
        return this
    }
    jinit_InputAutomationModuleConfiguration_2(l_abeClientInformation, l_node) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfiguration()
        this.init_2(l_abeClientInformation, l_node)
        return this
    }
    jinit_InputAutomationModuleConfiguration_3(l_abeClientInformation, l_name, l_className) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfiguration()
        this.setName_1(l_name)
        this.setClassName_1(l_className)
        this.init_1(l_abeClientInformation)
        return this
    }
    jinit_InputAutomationModuleConfiguration_1(l_inputAutomationModuleInterface) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfiguration()
        this.setInputAutomationModuleInterface_1(l_inputAutomationModuleInterface)
        this.setClassName_1(JR.getClass(this.f_inputAutomationModuleInterface).getName_0())
        return this
    }
    init_2(l_abeClientInformation, l_node) {
        l_nodeList := l_node.getChildNodes_0()
        if ((l_nodeList != JNull)) {
            l_classNameNode := DomSearchHelper.getNode_2(DynamicObjectData.f_NAME, l_nodeList)
            if ((l_classNameNode != JNull)) {
                this.setClassName_1(DomNodeHelper.getTextNodeValue_1(l_classNameNode))
                this.init_1(l_abeClientInformation)
            } else {
                this.f_logUtil.putF_3("Class Node Null", this, this.f_commonStrings.f_INIT)
            }
        } else {
            this.f_logUtil.putF_3((InputAutomationData.f_NAME . " Node Has No Children"), this, "Contructor")
        }
    }
    init_1(l_abeClientInformation) {
        try {
            this.f_logUtil.putF_3(("Name: " . this.getName_0()), this, this.f_commonStrings.f_INIT)
            this.f_logUtil.putF_3(("ClassName: " . this.f_className), this, this.f_commonStrings.f_INIT)
            this.setInputAutomationModuleInterface_1(AbeFactory.getInstance_0().getInstance_0().getInstance_2(l_abeClientInformation, this.getClassName_0()))
        } catch Any as jcaughtN70738e {
            jcaughtN70738 := JR.caught(jcaughtN70738e)
            if (JR.instanceOf(jcaughtN70738, "Exception")) {
                l_e := jcaughtN70738
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN70738
            }
        }
    }
    toDomNode_1(l_document) {
        l_node := l_document.createElement_1(InputAutomationModuleData.f_NAME)
        l_classNameNode := ModDomHelper.createTextNode_3(l_document, DynamicObjectData.f_NAME, this.getClassName_0())
        l_node.appendChild_1(l_classNameNode)
        return l_node
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_logUtil.putF_3(("Name: " . l_name), this, "setName")
        this.f_name := l_name
    }
    getClassName_0() {
        return this.f_className
    }
    setClassName_1(l_className) {
        this.f_logUtil.putF_3(("ClassName : " . l_className), this, "setClassName")
        this.f_className := l_className
    }
    getInputAutomationModuleInterface_0() {
        return this.f_inputAutomationModuleInterface
    }
    setInputAutomationModuleInterface_1(l_inputAutomationModuleInterface) {
        this.f_logUtil.putF_3(("InputAutomationModuleFactoryInterface : " . JR.str(l_inputAutomationModuleInterface)), this, "setInputAutomationModuleInterface")
        this.f_inputAutomationModuleInterface := l_inputAutomationModuleInterface
        this.setName_1(this.f_inputAutomationModuleInterface.getName_0())
    }
}


