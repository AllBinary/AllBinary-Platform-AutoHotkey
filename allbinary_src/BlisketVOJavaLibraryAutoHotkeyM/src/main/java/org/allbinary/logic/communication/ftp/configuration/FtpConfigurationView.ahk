; Generated Code Do Not Modify
; package org.allbinary.logic.communication.ftp.configuration

class FtpConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_ftpConfigurationInterface := JNull

    initFields_FtpConfigurationView() {
    }
    jinit_FtpConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_FtpConfigurationView()
        this.setFtpConfigurationInterface_1(FtpConfiguration().jinit_FtpConfiguration_0())
        l_chileNodeList := l_node.getChildNodes_0()
        l_server := DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.f_SERVER, l_chileNodeList)
        this.getFtpConfigurationInterface_0().setServer_1(l_server)
        l_userName := DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.f_USERNAME, l_chileNodeList)
        this.getFtpConfigurationInterface_0().setUserName_1(l_userName)
        l_password := DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.f_PASSWORD, l_chileNodeList)
        this.getFtpConfigurationInterface_0().setPassword_1(l_password)
        l_path := DomNodeHelper.getTextNodeValue_2(FtpConfigurationData.f_PATH, l_chileNodeList)
        this.getFtpConfigurationInterface_0().setPath_1(l_path)
        return this
    }
    jinit_FtpConfigurationView_1_FtpConfigurationInterface(l_ftpConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_FtpConfigurationView()
        this.setFtpConfigurationInterface_1(l_ftpConfigurationInterface)
        return this
    }
    toXmlNode_1(l_document) {
        l_ftpConfigurationMapping := FtpConfigurationMapping().jinit_FtpConfigurationMapping_1(this.getFtpConfigurationInterface_0())
        l_hashMap := l_ftpConfigurationMapping.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, FtpConfigurationData.f_NAME, l_hashMap)
        return l_node
    }
    getFtpConfigurationInterface_0() {
        return this.f_ftpConfigurationInterface
    }
    setFtpConfigurationInterface_1(l_ftpConfigurationInterface) {
        this.f_ftpConfigurationInterface := l_ftpConfigurationInterface
    }
    jinit_FtpConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_FtpConfigurationView_1_Node(a1)
        if (JR.isA(a1, "FtpConfigurationInterface"))
            return this.jinit_FtpConfigurationView_1_FtpConfigurationInterface(a1)
        return this.jinit_FtpConfigurationView_1_Node(a1)
    }
}


