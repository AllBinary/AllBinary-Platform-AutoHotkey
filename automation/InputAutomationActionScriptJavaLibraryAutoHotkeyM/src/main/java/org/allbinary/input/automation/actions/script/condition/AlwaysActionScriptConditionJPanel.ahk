; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class AlwaysActionScriptConditionJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_alwaysActionScriptConditionInterface := JNull
    f_alwaysActionJButton := JNull
    f_alwaysActionJDialog := JNull
    f_alwaysJComboBox := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_okJButton := JNull
    f_titleJLabel := JNull

    initFields_AlwaysActionScriptConditionJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AlwaysActionScriptConditionJPanel_1(l_alwaysActionScriptConditionInterface) {
        this.jinit_JPanel_0()
        this.initFields_AlwaysActionScriptConditionJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_alwaysActionScriptConditionInterface := l_alwaysActionScriptConditionInterface
        this.set_0()
        return this
    }
    set_0() {
        if (this.f_alwaysActionScriptConditionInterface.isIsOn_0()) {
            this.f_alwaysJComboBox.setSelectedIndex_1(0)
        } else {
            this.f_alwaysJComboBox.setSelectedIndex_1(1)
        }
        this.f_alwaysActionScriptConditionInterface.log_0()
    }
    update_0() {
        if ((JR.eq(this.f_alwaysJComboBox.getSelectedIndex_0(), 0))) {
            this.f_alwaysActionScriptConditionInterface.setIsOn_1(true)
        } else {
            this.f_alwaysActionScriptConditionInterface.setIsOn_1(false)
        }
        this.f_alwaysActionScriptConditionInterface.log_0()
    }
    getAlwaysActionJDialog_0() {
        return this.f_alwaysActionJDialog
    }
    setAlwaysActionJDialog_1(l_alwaysActionJDialog) {
        this.f_alwaysActionJDialog := l_alwaysActionJDialog
    }
    initComponents_0() {
        this.f_alwaysActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_alwaysJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_alwaysActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_alwaysActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(250, 150))
        this.f_titleJLabel.setText_1("Always Condition Options")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1(this))
        this.f_jLabel2.setText_1("On:")
        this.f_alwaysJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["true", "false"]))
        l_alwaysActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_alwaysActionJDialog.getContentPane_0())
        this.f_alwaysActionJDialog.getContentPane_0().setLayout_1(l_alwaysActionJDialogLayout)
        l_alwaysActionJDialogLayout.setHorizontalGroup_1(l_alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_alwaysActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(47, 47, 47).addGroup_1(l_alwaysActionJDialogLayout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_alwaysActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_jLabel2).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_4(this.f_alwaysJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addComponent_1(this.f_titleJLabel))).addGroup_1(l_alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(79, 79, 79).addComponent_1(this.f_okJButton))).addContainerGap_2(45, Short.f_MAX_VALUE)))
        l_alwaysActionJDialogLayout.setVerticalGroup_1(l_alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_alwaysActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_titleJLabel).addGap_3(20, 20, 20).addGroup_1(l_alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_4(this.f_alwaysJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel2)).addGap_3(15, 15, 15).addComponent_1(this.f_okJButton).addContainerGap_0()))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_alwaysActionJButton.setText_1("Edit")
        this.f_alwaysActionJButton.addActionListener_1(AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1(this))
        this.f_jLabel1.setText_1("Always:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 33, Short.f_MAX_VALUE).addComponent_1(this.f_alwaysActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_alwaysActionJButton)))
    }
    okJButtonActionPerformed_1(l_evt) {
        this.update_0()
        this.getAlwaysActionJDialog_0().setVisible_1(false)
    }
    alwaysActionJButtonActionPerformed_1(l_evt) {
        this.getAlwaysActionJDialog_0().setVisible_1(true)
    }
}

class AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.alwaysActionJButtonActionPerformed_1(l_evt)
        }
}


