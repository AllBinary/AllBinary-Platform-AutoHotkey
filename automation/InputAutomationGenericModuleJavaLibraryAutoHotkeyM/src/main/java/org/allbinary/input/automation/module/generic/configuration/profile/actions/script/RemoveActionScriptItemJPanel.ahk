; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class RemoveActionScriptItemJPanel extends Panel {
    f_logUtil := JNull
    f_genericProfileActionJPanel := JNull
    f_profileActionScriptConditionInterface := JNull
    f_removeJButton := JNull

    initFields_RemoveActionScriptItemJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_RemoveActionScriptItemJPanel_2(l_genericProfileActionJPanel, l_profileActionScriptConditionInterface) {
        this.jinit_Panel_0()
        this.initFields_RemoveActionScriptItemJPanel()
        this.initComponents_0()
        this.f_genericProfileActionJPanel := l_genericProfileActionJPanel
        this.f_profileActionScriptConditionInterface := l_profileActionScriptConditionInterface
        return this
    }
    initComponents_0() {
        this.f_removeJButton := JButton().jinit_JButton_0()
        this.setLayout_1(GridLayout().jinit_GridLayout_0())
        this.f_removeJButton.setText_1("Remove")
        this.f_removeJButton.addActionListener_1(RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1().jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(this))
        this.add_1(this.f_removeJButton)
    }
    removeJButtonActionPerformed_1(l_evt) {
        l_genericProfileAction := this.f_genericProfileActionJPanel.getGenericProfileAction_0()
        if ((l_genericProfileAction == JNull)) {
            this.f_logUtil.putF_3("GenericProfileAction was null", this, "removeJButtonActionPerformed")
            return
        }
        l_genericProfileAction.getGenericProfileActionScript_0().removeCondition_1(this.f_profileActionScriptConditionInterface)
        this.f_genericProfileActionJPanel.updateProfileActionUI_0()
    }
}

class RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1() {
    }
        jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.removeJButtonActionPerformed_1(l_evt)
        }
}


