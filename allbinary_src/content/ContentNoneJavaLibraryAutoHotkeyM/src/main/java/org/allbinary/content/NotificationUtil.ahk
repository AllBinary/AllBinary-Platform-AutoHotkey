; Generated Code Do Not Modify
; package org.allbinary.content

class NotificationUtil extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NotificationUtil")
            return
        NotificationUtil.f_SINGLETON := NotificationUtil().jinit_NotificationUtil_0()
    }

    initFields_NotificationUtil() {
    }

    jinit_NotificationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_NotificationUtil()
        return this
    }
    static getInstance_0() {
        return NotificationUtil.f_SINGLETON
    }
    notify_3(l_command, l_resource, l_message) {
    }
}


