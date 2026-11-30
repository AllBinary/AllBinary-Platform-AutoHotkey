; Generated Code Do Not Modify
; package org.allbinary.content

class NotificationBuilderAPI23 extends NotificationBuilder {

    initFields_NotificationBuilderAPI23() {
    }

    jinit_NotificationBuilderAPI23_0() {
        this.jinit_NotificationBuilder_0()
        this.initFields_NotificationBuilderAPI23()
        return this
    }
    build_5(l_context, l_command, l_message, l_integer, l_pendingIntent) {
        l_notification := Builder().jinit_Builder_1(l_context).setSmallIcon_1(l_integer.intValue_0()).setTicker_1(l_message).setWhen_1(System.currentTimeMillis_0()).setContentTitle_1(l_command.getLabel_0()).setContentText_1(l_message).setContentIntent_1(l_pendingIntent).build_0()
        return l_notification
    }
}


