; Generated Code Do Not Modify
; package org.allbinary.logic.control.contraints.display.browser

class DisplayInBrowserContraints extends JObject {
    static jinterfaces := " DisplayInBrowserContraintsInterface "
    f_frameable := false
    f_mountable := false
    f_quickFrameable := false
    f_mountedLink := JNull

    initFields_DisplayInBrowserContraints() {
    }
    jinit_DisplayInBrowserContraints_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_DisplayInBrowserContraints()
        return this
    }
    isMountable_0() {
        return this.f_mountable
    }
    setMountable_1(l_mountable) {
        this.f_mountable := l_mountable
    }
    isFrameable_0() {
        return this.f_frameable
    }
    setFrameable_1(l_frameable) {
        this.f_frameable := l_frameable
    }
    isQuickFrameable_0() {
        return this.f_quickFrameable
    }
    setQuickFrameable_1(l_quickFrameable) {
        this.f_quickFrameable := l_quickFrameable
    }
    getMountedLink_0() {
        return this.f_mountedLink
    }
    setMountedLink_1(l_mountedLink) {
        this.f_mountedLink := l_mountedLink
    }
}


