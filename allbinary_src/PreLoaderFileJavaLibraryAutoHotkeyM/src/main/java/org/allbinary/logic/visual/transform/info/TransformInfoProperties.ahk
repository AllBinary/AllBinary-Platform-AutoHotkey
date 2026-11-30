; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoProperties extends JObject {
    f_name := JNull
    f_label := JNull
    f_description := JNull
    f_objectFileName := JNull
    f_objectConfigFileName := JNull
    f_templateFileName := JNull

    initFields_TransformInfoProperties() {
    }
    jinit_TransformInfoProperties_6(l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoProperties()
        this.f_name := l_name
        this.f_label := l_label
        this.f_description := l_description
        this.f_objectFileName := l_objectFileName
        this.f_templateFileName := l_templateFileName
        this.f_objectConfigFileName := l_objectConfigFileName
        return this
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setDescription_1(l_value) {
        this.f_description := l_value
    }
    setViewFile_1(l_value) {
        this.f_objectFileName := l_value
    }
    setTemplateFile_1(l_value) {
        this.f_templateFileName := l_value
    }
    setObjectConfigFile_1(l_value) {
        this.f_objectConfigFileName := l_value
    }
    getName_0() {
        return this.f_name
    }
    getLabel_0() {
        return this.f_label
    }
    getDescription_0() {
        return this.f_description
    }
    getViewFile_0() {
        return this.f_objectFileName
    }
    getTemplateFile_0() {
        return this.f_templateFileName
    }
    getObjectConfigFile_0() {
        return this.f_objectConfigFileName
    }
}


