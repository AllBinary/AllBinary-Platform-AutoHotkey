; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class TimeIntervalActionScriptConditionJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_timeIntervalActionScriptConditionInterface := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_okJButton := JNull
    f_timeIntervalActionJButton := JNull
    f_timeIntervalActionJDialog := JNull
    f_timeIntervalJTextField := JNull
    f_titleJLabel := JNull

    initFields_TimeIntervalActionScriptConditionJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TimeIntervalActionScriptConditionJPanel_1(l_timeIntervalActionScriptConditionInterface) {
        this.jinit_JPanel_0()
        this.initFields_TimeIntervalActionScriptConditionJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_timeIntervalActionScriptConditionInterface := l_timeIntervalActionScriptConditionInterface
        this.set_0()
        return this
    }
    set_0() {
        this.getTimeIntervalJTextField_0().setText_1(JInteger.toString_1(this.f_timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().f_delay))
        this.f_timeIntervalActionScriptConditionInterface.log_0()
    }
    update_0() {
        this.f_timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().f_delay := JInteger.valueOf_1(this.getTimeIntervalJTextField_0().getText_0())
        this.f_timeIntervalActionScriptConditionInterface.log_0()
    }
    getTimeIntervalJTextField_0() {
        return this.f_timeIntervalJTextField
    }
    setTimeIntervalJTextField_1(l_timeIntervalJTextField) {
        this.f_timeIntervalJTextField := l_timeIntervalJTextField
    }
    getTimeIntervalActionJDialog_0() {
        return this.f_timeIntervalActionJDialog
    }
    setTimeIntervalActionJDialog_1(l_timeIntervalActionJDialog) {
        this.f_timeIntervalActionJDialog := l_timeIntervalActionJDialog
    }
    initComponents_0() {
        this.f_timeIntervalActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_timeIntervalJTextField := JTextField().jinit_JTextField_0()
        this.f_timeIntervalActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_timeIntervalActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(250, 150))
        this.f_titleJLabel.setText_1("Time Interval Condition Options")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1(this))
        this.f_jLabel2.setText_1("Time (ms):")
        l_timeIntervalActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_timeIntervalActionJDialog.getContentPane_0())
        this.f_timeIntervalActionJDialog.getContentPane_0().setLayout_1(l_timeIntervalActionJDialogLayout)
        l_timeIntervalActionJDialogLayout.setHorizontalGroup_1(l_timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_timeIntervalActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(82, 82, 82).addComponent_1(this.f_okJButton)).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(32, 32, 32).addGroup_1(l_timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_timeIntervalActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_jLabel2).addGap_3(16, 16, 16).addComponent_4(this.f_timeIntervalJTextField, GroupLayout.f_DEFAULT_SIZE, 85, Short.f_MAX_VALUE)).addComponent_1(this.f_titleJLabel)))).addContainerGap_2(36, Short.f_MAX_VALUE)))
        l_timeIntervalActionJDialogLayout.setVerticalGroup_1(l_timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_timeIntervalActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_titleJLabel).addGap_3(20, 20, 20).addGroup_1(l_timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel2).addComponent_4(this.f_timeIntervalJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addGap_3(15, 15, 15).addComponent_1(this.f_okJButton).addContainerGap_0()))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_timeIntervalActionJButton.setText_1("Edit")
        this.f_timeIntervalActionJButton.addActionListener_1(TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1(this))
        this.f_jLabel1.setText_1("Time Interval:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_1(this.f_timeIntervalActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_timeIntervalActionJButton)))
    }
    okJButtonActionPerformed_1(l_evt) {
        this.update_0()
        this.getTimeIntervalActionJDialog_0().setVisible_1(false)
    }
    timeIntervalActionJButtonActionPerformed_1(l_evt) {
        this.getTimeIntervalActionJDialog_0().setVisible_1(true)
    }
}

class TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.timeIntervalActionJButtonActionPerformed_1(l_evt)
        }
}


