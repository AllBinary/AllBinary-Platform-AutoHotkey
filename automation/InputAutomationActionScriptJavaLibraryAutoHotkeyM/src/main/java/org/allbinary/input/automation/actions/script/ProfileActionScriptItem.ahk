; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script

class ProfileActionScriptItem extends DefaultMutableTreeNode {
    static jinterfaces := " ProfileActionScriptItemInterface ActionListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_jPopupMenu := JNull
    static f_EDIT := "Edit"
    static f_DELETE := "Delete"
    static f_NEW_CONDITION := "New Condition"
    static f_NEW_INPUT := "New Input"
    static f_NEW_OUTPUT := "New Output"
    static f_NEW_COLOR_AT := "Color At"
    static f_NEW_TIME_INTERVAL := "Time Interval"
    static f_NEW_ALWAYS := "Always On/Off"
    static f_NEW_KEY_INPUT := "Key"
    static f_NEW_MOUSE_INPUT := "Mouse"
    static f_NEW_JOYSTICK_INPUT := "Joystick"
    static f_NEW_IMAGE_OUTPUT := "Image"

    initFields_ProfileActionScriptItem() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ProfileActionScriptItem_2(l_label, l_node) {
        this.jinit_DefaultMutableTreeNode_1(l_label)
        this.initFields_ProfileActionScriptItem()
        this.init_0()
        this.f_logUtil.putF_3(("Label: " . l_label), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    jinit_ProfileActionScriptItem_1(l_label) {
        this.jinit_DefaultMutableTreeNode_1(l_label)
        this.initFields_ProfileActionScriptItem()
        this.init_0()
        this.f_logUtil.putF_3(("Label: " . l_label), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    init_0() {
        this.setJPopupMenu_1(JPopupMenu().jinit_JPopupMenu_0())
        l_jMenuItemEdit := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_EDIT)
        l_jMenuItemDelete := JMenuItem().jinit_JMenuItem_1(ProfileActionScriptItem.f_DELETE)
        l_jMenuItemEdit.addActionListener_1(this)
        l_jMenuItemDelete.addActionListener_1(this)
        this.getJPopupMenu_0().add_1(l_jMenuItemEdit)
        this.getJPopupMenu_0().add_1(l_jMenuItemDelete)
    }
    process_1(l_frame) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getJPopupMenu_0() {
        return this.f_jPopupMenu
    }
    showDialog_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    actionPerformed_1(l_actionEvent) {
        if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_EDIT) == 0)) {
            this.showDialog_0()
        }
    }
    setJPopupMenu_1(l_jPopupMenu) {
        this.f_jPopupMenu := l_jPopupMenu
    }
}


