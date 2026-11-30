; Generated Code Do Not Modify
; package org.allbinary.content

class NotificationUtil extends JObject {
    f_notificationManager := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NotificationUtil")
            return
        NotificationUtil.f_SINGLETON := NotificationUtil().jinit_NotificationUtil_0()
    }

    initFields_NotificationUtil() {
        this.f_notificationManager := ResourceUtil.getInstance_0().getContext_0().getSystemService_1(Context.f_NOTIFICATION_SERVICE)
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
        l_context := ResourceUtil.getInstance_0().getContext_0()
        l_intent := CommandUriAction.getInstance_0().getIntent_1(l_command)
        l_integer := ResourceUtil.getInstance_0().getResourceId_1(l_resource)
        l_notification := Notification().jinit_Notification_3(l_integer.intValue_0(), l_message, System.currentTimeMillis_0())
        l_pendingIntent := PendingIntent.getActivity_4(l_context, 0, l_intent, 0)
        l_notification.setLatestEventInfo_4(l_context, l_command.getLabel_0(), l_message, l_pendingIntent)
        this.f_notificationManager.notify_2(TsUtil.getInstance_0().hashCode_1(l_command), l_notification)
    }
}


