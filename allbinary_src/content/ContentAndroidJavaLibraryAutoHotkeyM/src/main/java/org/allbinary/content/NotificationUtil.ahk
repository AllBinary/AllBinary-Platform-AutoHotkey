; Generated Code Do Not Modify
; package org.allbinary.content

class NotificationUtil extends JObject {
    f_logUtil := JNull
    f_notificationManager := JNull
    f_notificationBuilder := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NotificationUtil")
            return
        NotificationUtil.f_SINGLETON := NotificationUtil().jinit_NotificationUtil_0()
    }

    initFields_NotificationUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_notificationManager := ResourceUtil.getInstance_0().getContext_0().getSystemService_1(Context.f_NOTIFICATION_SERVICE)
    }
    static getInstance_0() {
        return NotificationUtil.f_SINGLETON
    }
    jinit_NotificationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_NotificationUtil()
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION > 22)) {
            this.f_notificationBuilder := NotificationBuilderAPI23().jinit_NotificationBuilderAPI23_0()
        } else {
            this.f_notificationBuilder := NotificationBuilder.f_NULL_NOTIFICATION_BUILDER
        }
        return this
    }
    notify_3(l_command, l_resource, l_message) {
        l_context := ResourceUtil.getInstance_0().getContext_0()
        l_intent := CommandUriAction.getInstance_0().getIntent_1(l_command)
        l_integer := ResourceUtil.getInstance_0().getResourceId_1(l_resource)
        l_FLAG_IMMUTABLE := JR.i32(1 << ((26) & 31))
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        l_pendingIntent := PendingIntent.getActivity_4(l_context, 0, l_intent, ((l_SDK_VERSION > 22) ? l_FLAG_IMMUTABLE : 0))
        if ((this.f_notificationBuilder == JNull)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_NOT_IMPLEMENTED)
            return
        }
        this.f_notificationBuilder.build_5(l_context, l_command, l_message, l_integer, l_pendingIntent)
    }
}


