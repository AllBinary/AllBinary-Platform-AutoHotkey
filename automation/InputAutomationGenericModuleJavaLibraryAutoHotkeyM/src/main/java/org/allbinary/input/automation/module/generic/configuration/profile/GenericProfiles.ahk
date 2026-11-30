; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfiles extends JObject {
    static jinterfaces := " DomNodeInterface DomDocumentMappingInterface "
    f_logUtil := JNull
    f_hashMap := JNull
    f_profilesDefaultListModelHelper := JNull
    f_fileName := JNull
    static f_DEFAULT_PROFILES_PATH := "./modules/configs/profiles/"
    static f_DEFAULT_PROFILE_ACTIONS_PATH := JNull
    static f_DEFAULT_FILE := JNull

    static __New() {
        if (this.Prototype.__Class != "GenericProfiles")
            return
        GenericProfiles.f_DEFAULT_PROFILE_ACTIONS_PATH := (GenericProfiles.f_DEFAULT_PROFILES_PATH . "actions/")
        GenericProfiles.f_DEFAULT_FILE := (GenericProfiles.f_DEFAULT_PROFILES_PATH . "profiles.xml")
    }

    initFields_GenericProfiles() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericProfiles_1(l_fileName) {
        this.jinit_JObject_0()
        this.initFields_GenericProfiles()
        this.f_fileName := l_fileName
        this.f_profilesDefaultListModelHelper := DefaultListModelHelper().jinit_DefaultListModelHelper_0()
        this.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        if (JFile().jinit_JFile_1(l_fileName).isFile_0()) {
            l_bytes := JR.newArray(100000, 0)
            l_idFile := FileInputStream().jinit_FileInputStream_1(l_fileName)
            l_length := l_idFile.read_1(l_bytes)
            l_data := JString.newString_1(l_bytes)
            l_endIndex := l_data.lastIndexOf_1(JR.charString(62))
            l_document := DomDocumentHelper.create_1(l_data.substring_2(0, JR.i32(l_endIndex + 1)))
            l_nodeList := l_document.getElementsByTagName_1(GenericProfilesData.f_NAME)
            this.f_logUtil.putF_3(("Number Of Profiles Specified: " . JR.str(l_nodeList.getLength_0())), this, "Contructor")
            if ((l_nodeList != JNull)) {
                this.initProfiles_1(l_nodeList.item_1(0))
            } else {
                throw JR.throwable(Exception().jinit_Exception_1((GenericProfileActionData.f_NAME . " Name Node Node Children")))
            }
            this.f_logUtil.putF_3((("Loaded: " . JR.str(this.f_hashMap.size_0())) . " Configuration Profile Actions"), this, "Contructor")
        } else {
            this.f_logUtil.putF_3(("No Generic Profile: " . l_fileName), this, "Contructor")
        }
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
        return this
    }
    initProfiles_1(l_node) {
        l_nodeList := l_node.getChildNodes_0()
        l_index := 0
        jforN71767 := true
        while ((jforN71767 ? (jforN71767 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_profileNameNode := l_nodeList.item_1(l_index)
            if ((l_profileNameNode.getNodeName_0().compareTo_1(GenericProfileData.f_NAME) == 0)) {
                l_genericProfile := GenericProfile().jinit_GenericProfile_1(l_profileNameNode)
                this.f_hashMap.put_2(l_genericProfile.getName_0(), l_genericProfile)
                this.getDefaultListModelHelper_0().add_1(l_genericProfile.getName_0())
            }
        }
    }
    getDefaultListModelHelper_0() {
        return this.f_profilesDefaultListModelHelper
    }
    get_1(l_name) {
        l_genericProfile := this.f_hashMap.get_1(l_name)
        if ((l_genericProfile == JNull)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(((("No Generic Profile Named: " . l_name) . " availability was: ") . JR.str(this.f_hashMap)), this, l_commonStrings.f_GET)
        }
        return l_genericProfile
    }
    add_1(l_name) {
        this.f_hashMap.put_2(l_name, GenericProfile().jinit_GenericProfile_1(l_name))
        this.getDefaultListModelHelper_0().add_1(l_name)
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
        this.save_0()
    }
    remove_1(l_name) {
        this.f_hashMap.remove_1(l_name)
        this.getDefaultListModelHelper_0().remove_1(l_name)
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
        this.save_0()
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfilesData.f_NAME)
        l_set := this.f_hashMap.keySet_0()
        l_nameArray := l_set.toArray_0()
        l_size := l_nameArray.Length
        l_index := 0
        jforN73076 := true
        while ((jforN73076 ? (jforN73076 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_genericProfile := this.f_hashMap.get_1(l_nameArray[l_index + 1])
            l_node.appendChild_1(l_genericProfile.toXmlNode_1(l_document))
        }
        return l_node
    }
    toXmlDoc_0() {
        l_document := DomDocumentHelper.create_0()
        l_node := this.toXmlNode_1(l_document)
        l_document.appendChild_1(l_node)
        return l_document
    }
    save_0() {
        l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
        l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
        l_documentString := XmlDocumentHelper.toString_1(this.toXmlDoc_0())
        l_idOutData.writeBytes_1(l_documentString)
    }
}


