; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea

class WorkAreaDom extends JObject {
    f_name_0 := JNull
    f_canvasNodeList := JNull
    static f_WORKAREA := "workArea"
    static f_NAME_4 := "name"
    static f_FRAMES := "frames"

    initFields_WorkAreaDom() {
    }
    jinit_WorkAreaDom_1(l_document) {
        this.jinit_JObject_0()
        this.initFields_WorkAreaDom()
        l_workAreaNodeList := l_document.getElementsByTagName_1(WorkAreaDom.f_WORKAREA)
        if ((l_workAreaNodeList != JNull)) {
            l_numberOfworkAreas := l_workAreaNodeList.getLength_0()
            if ((l_numberOfworkAreas == 1)) {
                l_numberOfNodes := l_workAreaNodeList.getLength_0()
                l_nameNode := DomHelper.getInstance_0().searchNodeList_2(WorkAreaDom.f_NAME_4, l_workAreaNodeList.item_1(0).getChildNodes_0())
                l_nameTextNode := l_nameNode.getFirstChild_0()
                this.f_name_0 := l_nameTextNode.getNodeValue_0()
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Wrong Number of WorkAreas: " . JR.str(l_numberOfworkAreas))))
            }
            this.f_canvasNodeList := DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(WorkAreaDom.f_FRAMES, l_workAreaNodeList.item_1(0).getChildNodes_0())
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("workArea Node Not Found"))
        }
        return this
    }
    getName_0() {
        return this.f_name_0
    }
    getCanvasNodes_0() {
        return this.f_canvasNodeList
    }
}


