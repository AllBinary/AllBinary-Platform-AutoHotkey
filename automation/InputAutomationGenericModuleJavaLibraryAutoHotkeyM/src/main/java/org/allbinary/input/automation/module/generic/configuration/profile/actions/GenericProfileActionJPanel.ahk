; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActionJPanel extends JPanel {
    f_logUtil := JNull
    f_genericProfileAction := JNull
    f_genericProfileActionScriptJPanel := JNull
    f_blankProfileActionScriptJPanel := JNull
    f_genericProfileActionScriptJScrollPane := JNull
    f_ifJLabel := JNull
    f_newAlwaysJButton := JNull
    f_newColorAtJButton := JNull
    f_newTimeIntervalJButton := JNull

    initFields_GenericProfileActionJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericProfileActionJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_GenericProfileActionJPanel()
        this.initComponents_0()
        return this
    }
    updateProfileActionUI_0() {
        this.f_blankProfileActionScriptJPanel.removeAll_0()
        l_genericProfileActionScriptJPanel := GenericProfileActionScriptJPanel().jinit_GenericProfileActionScriptJPanel_0()
        JTreeInterfaceFactory.getInstance_0().set_1(l_genericProfileActionScriptJPanel)
        this.setGenericProfileActionScriptJPanel_1(l_genericProfileActionScriptJPanel)
        this.getGenericProfileActionScriptJPanel_0().setGenericProfileActionScript_1(this.getGenericProfileAction_0().getGenericProfileActionScript_0())
        this.getGenericProfileActionScriptJPanel_0().updateJTree_0()
        l_layout := this.f_blankProfileActionScriptJPanel.getLayout_0()
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 395, Short.f_MAX_VALUE).addComponent_4(this.getGenericProfileActionScriptJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 256, Short.f_MAX_VALUE).addComponent_4(this.getGenericProfileActionScriptJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
        this.f_logUtil.putF_3("Updated UI", this, "updateUI")
    }
    getGenericProfileAction_0() {
        return this.f_genericProfileAction
    }
    setGenericProfileAction_1(l_genericProfileAction) {
        this.f_genericProfileAction := l_genericProfileAction
    }
    getGenericProfileActionScriptJPanel_0() {
        return this.f_genericProfileActionScriptJPanel
    }
    setGenericProfileActionScriptJPanel_1(l_genericProfileActionScriptJPanel) {
        this.f_genericProfileActionScriptJPanel := l_genericProfileActionScriptJPanel
    }
    initComponents_0() {
        this.f_genericProfileActionScriptJScrollPane := JScrollPane().jinit_JScrollPane_0()
        this.f_blankProfileActionScriptJPanel := JPanel().jinit_JPanel_0()
        this.f_ifJLabel := JLabel().jinit_JLabel_0()
        this.f_newColorAtJButton := JButton().jinit_JButton_0()
        this.f_newTimeIntervalJButton := JButton().jinit_JButton_0()
        this.f_newAlwaysJButton := JButton().jinit_JButton_0()
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(440, 275))
        this.setPreferredSize_1(Dimension().jinit_Dimension_2(440, 275))
        this.f_genericProfileActionScriptJScrollPane.setPreferredSize_1(Dimension().jinit_Dimension_2(474, 270))
        this.f_blankProfileActionScriptJPanel.setMinimumSize_1(Dimension().jinit_Dimension_2(400, 200))
        l_blankProfileActionScriptJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_blankProfileActionScriptJPanel)
        this.f_blankProfileActionScriptJPanel.setLayout_1(l_blankProfileActionScriptJPanelLayout)
        l_blankProfileActionScriptJPanelLayout.setHorizontalGroup_1(l_blankProfileActionScriptJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 9996, Short.f_MAX_VALUE))
        l_blankProfileActionScriptJPanelLayout.setVerticalGroup_1(l_blankProfileActionScriptJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 9967, Short.f_MAX_VALUE))
        this.f_genericProfileActionScriptJScrollPane.setViewportView_1(this.f_blankProfileActionScriptJPanel)
        this.f_ifJLabel.setText_1("Conditions:")
        this.f_newColorAtJButton.setText_1("Color Range At")
        this.f_newColorAtJButton.addActionListener_1(GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1(this))
        this.f_newTimeIntervalJButton.setText_1("Time Interval")
        this.f_newTimeIntervalJButton.addActionListener_1(GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1(this))
        this.f_newAlwaysJButton.setText_1("Always On/Off")
        this.f_newAlwaysJButton.addActionListener_1(GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1(this))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_ifJLabel).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_newColorAtJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_newTimeIntervalJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_newAlwaysJButton).addContainerGap_2(61, Short.f_MAX_VALUE)).addComponent_4(this.f_genericProfileActionScriptJScrollPane, GroupLayout.f_DEFAULT_SIZE, 440, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_ifJLabel, GroupLayout.f_PREFERRED_SIZE, 14, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_newColorAtJButton).addComponent_1(this.f_newTimeIntervalJButton).addComponent_1(this.f_newAlwaysJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_genericProfileActionScriptJScrollPane, GroupLayout.f_DEFAULT_SIZE, 246, Short.f_MAX_VALUE)))
    }
    newTimeIntervalJButtonActionPerformed_1(l_evt) {
        this.f_logUtil.putF_3("New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed")
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_0())
        this.updateProfileActionUI_0()
    }
    newAlwaysJButtonActionPerformed_1(l_evt) {
        this.f_logUtil.putF_3("New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed")
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_0())
        this.updateProfileActionUI_0()
    }
    newColorAtJButtonActionPerformed_1(l_evt) {
        this.f_logUtil.putF_3("New Color At Action Condition", this, "newColorAtJButtonActionPerformed")
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_0())
        this.updateProfileActionUI_0()
    }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1() {
    }
        jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newColorAtJButtonActionPerformed_1(l_evt)
        }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2() {
    }
        jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newTimeIntervalJButtonActionPerformed_1(l_evt)
        }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3() {
    }
        jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newAlwaysJButtonActionPerformed_1(l_evt)
        }
}


