; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseActionScriptInputJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_mouseActionScriptInputInterface := JNull
    f_button1JCheckBox := JNull
    f_button2JCheckBox := JNull
    f_inputAutomationTypeJComboBox := JNull
    f_inputTypeJLabel := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jLabel4 := JNull
    f_jLabel5 := JNull
    f_jLabel6 := JNull
    f_mouseActionJButton := JNull
    f_mouseActionJDialog := JNull
    f_mouseDelayJTextField := JNull
    f_mouseXJTextField := JNull
    f_mouseYJTextField := JNull
    f_okJButton := JNull
    f_titleJLabel := JNull

    initFields_MouseActionScriptInputJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_MouseActionScriptInputJPanel_1(l_mouseActionScriptInputInterface) {
        this.jinit_JPanel_0()
        this.initFields_MouseActionScriptInputJPanel()
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . JR.str(l_mouseActionScriptInputInterface)), this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_mouseActionScriptInputInterface := l_mouseActionScriptInputInterface
        l_defaultComboBoxModel := DefaultComboBoxModel().jinit_DefaultComboBoxModel_0()
        l_defaultComboBoxModel.addElement_1(TempInputRobotNames.f_LOW_NAME)
        l_defaultComboBoxModel.addElement_1(TempInputRobotNames.f_SYS_NAME)
        l_defaultComboBoxModel.addElement_1(InputRobot.f_NAME)
        this.f_inputAutomationTypeJComboBox.setModel_1(l_defaultComboBoxModel)
        this.set_0()
        return this
    }
    set_0() {
        l_inputTypeComboBoxModel := this.f_inputAutomationTypeJComboBox.getModel_0()
        l_inputTypeComboBoxModel.setSelectedItem_1(this.f_mouseActionScriptInputInterface.getInputRobotInterface_0().getName_0())
        if ((!JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON1_MASK)), 0))) {
            this.f_button1JCheckBox.setSelected_1(true)
        } else {
            this.f_button1JCheckBox.setSelected_1(false)
        }
        if ((!JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON2_MASK)), 0))) {
            this.f_button2JCheckBox.setSelected_1(true)
        } else {
            this.f_button2JCheckBox.setSelected_1(false)
        }
        this.f_mouseDelayJTextField.setText_1(JInteger.toString_1(this.f_mouseActionScriptInputInterface.getTime_0()))
        this.f_mouseXJTextField.setText_1(JInteger.toString_1(this.f_mouseActionScriptInputInterface.getPoint_0().f_x))
        this.f_mouseYJTextField.setText_1(JInteger.toString_1(this.f_mouseActionScriptInputInterface.getPoint_0().f_y))
        this.f_mouseActionScriptInputInterface.log_0()
    }
    updateInputType_0() {
        l_comboBoxModel := this.f_inputAutomationTypeJComboBox.getModel_0()
        l_selectedItem := l_comboBoxModel.getSelectedItem_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_selectedItem))) {
            this.f_mouseActionScriptInputInterface.setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(l_selectedItem))
        }
    }
    update_0() {
        this.updateInputType_0()
        this.f_mouseActionScriptInputInterface.setTime_1(JInteger.valueOf_1(this.f_mouseDelayJTextField.getText_0()))
        this.f_logUtil.putF_3(("Button State: " . JR.str(this.f_mouseActionScriptInputInterface.getButtonClicks_0())), this, "update")
        if (this.f_button1JCheckBox.isSelected_0()) {
            if ((JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON1_MASK)), 0))) {
                this.f_mouseActionScriptInputInterface.setButtonClicks_1((this.f_mouseActionScriptInputInterface.getButtonClicks_0() | InputEvent.f_BUTTON1_MASK))
                this.f_logUtil.putF_3(("Button 1 Selected: " . JR.str(this.f_mouseActionScriptInputInterface.getButtonClicks_0())), this, "update")
            }
        } else {
            if ((!JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON1_MASK)), 0))) {
                this.f_mouseActionScriptInputInterface.setButtonClicks_1((this.f_mouseActionScriptInputInterface.getButtonClicks_0() ^ InputEvent.f_BUTTON1_MASK))
                this.f_logUtil.putF_3(("Button 1 Deselected: " . JR.str(this.f_mouseActionScriptInputInterface.getButtonClicks_0())), this, "update")
            }
        }
        if (this.f_button2JCheckBox.isSelected_0()) {
            if ((JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON2_MASK)), 0))) {
                this.f_mouseActionScriptInputInterface.setButtonClicks_1((this.f_mouseActionScriptInputInterface.getButtonClicks_0() | InputEvent.f_BUTTON2_MASK))
                this.f_logUtil.putF_3(("Button 2 Selected: " . JR.str(this.f_mouseActionScriptInputInterface.getButtonClicks_0())), this, "update")
            }
        } else {
            if ((!JR.eq(((this.f_mouseActionScriptInputInterface.getButtonClicks_0() & InputEvent.f_BUTTON2_MASK)), 0))) {
                this.f_mouseActionScriptInputInterface.setButtonClicks_1((this.f_mouseActionScriptInputInterface.getButtonClicks_0() ^ InputEvent.f_BUTTON2_MASK))
                this.f_logUtil.putF_3(("Button 2 Deselected: " . JR.str(this.f_mouseActionScriptInputInterface.getButtonClicks_0())), this, "update")
            }
        }
        l_mouseXString := this.f_mouseXJTextField.getText_0()
        if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_mouseXString)) && StringValidationUtil.getInstance_0().isNumber_1(l_mouseXString))) {
            this.f_mouseActionScriptInputInterface.getPoint_0().f_x := JInteger.parseInt_1(l_mouseXString)
        }
        l_mouseYString := this.f_mouseYJTextField.getText_0()
        if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_mouseYString)) && StringValidationUtil.getInstance_0().isNumber_1(l_mouseYString))) {
            this.f_mouseActionScriptInputInterface.getPoint_0().f_y := JInteger.parseInt_1(l_mouseYString)
        }
        this.f_mouseActionScriptInputInterface.log_0()
    }
    getMouseActionJDialog_0() {
        return this.f_mouseActionJDialog
    }
    setMouseActionJDialog_1(l_mouseActionJDialog) {
        this.f_mouseActionJDialog := l_mouseActionJDialog
    }
    initComponents_0() {
        this.f_mouseActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_button1JCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_button2JCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_jLabel4 := JLabel().jinit_JLabel_0()
        this.f_mouseXJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel5 := JLabel().jinit_JLabel_0()
        this.f_mouseYJTextField := JTextField().jinit_JTextField_0()
        this.f_inputTypeJLabel := JLabel().jinit_JLabel_0()
        this.f_inputAutomationTypeJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_jLabel6 := JLabel().jinit_JLabel_0()
        this.f_mouseDelayJTextField := JTextField().jinit_JTextField_0()
        this.f_mouseActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_mouseActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(275, 185))
        this.f_titleJLabel.setText_1("Mouse Input Options")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1(this))
        this.f_jLabel2.setText_1("Buttons:")
        this.f_jLabel3.setText_1("Move To:")
        this.f_button1JCheckBox.setText_1(CommonPhoneStrings.getInstance_0().f_ONE)
        this.f_button1JCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_button1JCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_button2JCheckBox.setText_1(CommonPhoneStrings.getInstance_0().f_TWO)
        this.f_button2JCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_button2JCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_button2JCheckBox.addActionListener_1(MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1(this))
        this.f_jLabel4.setText_1("x:")
        this.f_mouseXJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_jLabel5.setText_1("y:")
        this.f_mouseYJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_inputTypeJLabel.setText_1("Input Type:")
        this.f_jLabel6.setText_1("Delay:")
        this.f_mouseDelayJTextField.setText_1("100")
        l_mouseActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_mouseActionJDialog.getContentPane_0())
        this.f_mouseActionJDialog.getContentPane_0().setLayout_1(l_mouseActionJDialogLayout)
        l_mouseActionJDialogLayout.setHorizontalGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_inputTypeJLabel).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_jLabel2).addGap_3(25, 25, 25)).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jLabel3).addComponent_1(this.f_jLabel6)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED))).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_5(this.f_mouseDelayJTextField, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 154, Short.f_MAX_VALUE).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_titleJLabel).addGap_3(45, 45, 45)).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_inputAutomationTypeJComboBox, 0, 154, Short.f_MAX_VALUE)).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_button1JCheckBox).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_button2JCheckBox)).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_okJButton)).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_jLabel4).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 5, Short.f_MAX_VALUE).addComponent_4(this.f_mouseXJTextField, GroupLayout.f_PREFERRED_SIZE, 59, GroupLayout.f_PREFERRED_SIZE))).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel5).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_mouseYJTextField, GroupLayout.f_DEFAULT_SIZE, 62, Short.f_MAX_VALUE))))).addContainerGap_0()))
        l_mouseActionJDialogLayout.setVerticalGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_titleJLabel).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_inputTypeJLabel).addComponent_4(this.f_inputAutomationTypeJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_jLabel2, GroupLayout.f_PREFERRED_SIZE, 15, GroupLayout.f_PREFERRED_SIZE).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_button1JCheckBox).addComponent_1(this.f_button2JCheckBox))).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel6).addComponent_4(this.f_mouseDelayJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel3).addComponent_1(this.f_jLabel4).addComponent_1(this.f_jLabel5).addComponent_4(this.f_mouseYJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_mouseXJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_1(this.f_okJButton).addContainerGap_0()))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_mouseActionJButton.setText_1("Edit")
        this.f_mouseActionJButton.addActionListener_1(MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1(this))
        this.f_jLabel1.setText_1("Mouse:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 36, Short.f_MAX_VALUE).addComponent_1(this.f_mouseActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_mouseActionJButton)))
    }
    button2JCheckBoxActionPerformed_1(l_evt) {
    }
    okJButtonActionPerformed_1(l_evt) {
        try {
            this.update_0()
            this.getMouseActionJDialog_0().setVisible_1(false)
        } catch Any as jcaughtN77503e {
            jcaughtN77503 := JR.caught(jcaughtN77503e)
            if (JR.instanceOf(jcaughtN77503, "Exception")) {
                l_e := jcaughtN77503
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "okButtonActionPerformed", l_e)
            } else {
                throw jcaughtN77503
            }
        }
    }
    mouseActionJButtonActionPerformed_1(l_evt) {
        this.getMouseActionJDialog_0().setVisible_1(true)
    }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1() {
    }
        jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2() {
    }
        jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.button2JCheckBoxActionPerformed_1(l_evt)
        }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3() {
    }
        jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.mouseActionJButtonActionPerformed_1(l_evt)
        }
}


