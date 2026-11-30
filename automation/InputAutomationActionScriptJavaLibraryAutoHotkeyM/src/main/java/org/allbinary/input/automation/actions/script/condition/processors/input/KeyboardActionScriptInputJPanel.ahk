; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardActionScriptInputJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_keyActionScriptInputInterface := JNull
    f_addKeyJLabel := JNull
    f_delayBetweenJLabel := JNull
    f_delayJTextField := JNull
    f_holdTimeJLabel := JNull
    f_inputAutomationTypeJComboBox := JNull
    f_inputTypeJLabel := JNull
    f_jLabel1 := JNull
    f_jPanel1 := JNull
    f_keyActionJButton := JNull
    f_keyActionJDialog := JNull
    f_keyIntegerJComboBox := JNull
    f_keyNameJComboBox := JNull
    f_normalJRadioButton := JNull
    f_okJButton := JNull
    f_pressJRadioButton := JNull
    f_releaseJRadioButton := JNull
    f_sequenceJRadioButton := JNull
    f_simultaneousJRadioButton := JNull
    f_testJLabel := JNull
    f_textJTextField := JNull
    f_timeJTextField := JNull
    f_titleJLabel := JNull

    initFields_KeyboardActionScriptInputJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_KeyboardActionScriptInputJPanel_1(l_keyActionScriptInputInterface) {
        this.jinit_JPanel_0()
        this.initFields_KeyboardActionScriptInputJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_keyActionScriptInputInterface := l_keyActionScriptInputInterface
        l_defaultComboBoxModel := DefaultComboBoxModel().jinit_DefaultComboBoxModel_0()
        l_defaultComboBoxModel.addElement_1(TempInputRobotNames.f_DX_NAME)
        l_defaultComboBoxModel.addElement_1(InputRobot.f_NAME)
        this.f_inputAutomationTypeJComboBox.setModel_1(l_defaultComboBoxModel)
        this.f_keyNameJComboBox.setModel_1(KeyNameDefaultComboBoxModelFactory.getInstance_0())
        this.f_keyIntegerJComboBox.setModel_1(KeyCharDefaultComboBoxModelFactory.getInstance_0())
        if (this.f_keyActionScriptInputInterface.isNormal_0()) {
            this.f_normalJRadioButton.setSelected_1(true)
            this.f_pressJRadioButton.setSelected_1(false)
            this.f_releaseJRadioButton.setSelected_1(false)
        } else if (this.f_keyActionScriptInputInterface.isPress_0()) {
            this.f_normalJRadioButton.setSelected_1(false)
            this.f_pressJRadioButton.setSelected_1(true)
            this.f_releaseJRadioButton.setSelected_1(false)
        } else if (this.f_keyActionScriptInputInterface.isRelease_0()) {
            this.f_normalJRadioButton.setSelected_1(false)
            this.f_pressJRadioButton.setSelected_1(false)
            this.f_releaseJRadioButton.setSelected_1(true)
        }
        this.set_0()
        return this
    }
    set_0() {
        l_inputTypeComboBoxModel := this.f_inputAutomationTypeJComboBox.getModel_0()
        l_inputTypeComboBoxModel.setSelectedItem_1(this.f_keyActionScriptInputInterface.getInputRobotInterface_0().getName_0())
        this.f_textJTextField.setText_1(this.f_keyActionScriptInputInterface.getText_0())
        this.f_delayJTextField.setText_1(JInteger.toString_1(this.f_keyActionScriptInputInterface.getDelayBetweenKeys_0()))
        this.f_timeJTextField.setText_1(JInteger.toString_1(this.f_keyActionScriptInputInterface.getTime_0()))
        this.f_keyActionScriptInputInterface.log_0()
    }
    updateInputType_0() {
        l_comboBoxModel := this.f_inputAutomationTypeJComboBox.getModel_0()
        l_selectedItem := l_comboBoxModel.getSelectedItem_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_selectedItem))) {
            this.f_keyActionScriptInputInterface.setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(l_selectedItem))
        }
    }
    getSelectedKey_0() {
        l_comboBoxModel := this.f_keyNameJComboBox.getModel_0()
        l_selectedItem := l_comboBoxModel.getSelectedItem_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_selectedItem))) {
            return KeySingletonFactory.getHashtable_0().get_1(l_selectedItem)
        }
        return JNull
    }
    updateKeys_0() {
        l_text := this.f_textJTextField.getText_0()
        this.f_keyActionScriptInputInterface.setText_1(l_text)
    }
    update_0() {
        this.updateInputType_0()
        this.updateKeys_0()
        this.f_keyActionScriptInputInterface.setTime_1(JInteger.valueOf_1(this.f_timeJTextField.getText_0()).intValue_0())
        this.f_keyActionScriptInputInterface.log_0()
    }
    getKeyActionJDialog_0() {
        return this.f_keyActionJDialog
    }
    setKeyActionJDialog_1(l_keyActionJDialog) {
        this.f_keyActionJDialog := l_keyActionJDialog
    }
    initComponents_0() {
        this.f_keyActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_addKeyJLabel := JLabel().jinit_JLabel_0()
        this.f_keyNameJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_timeJTextField := JTextField().jinit_JTextField_0()
        this.f_holdTimeJLabel := JLabel().jinit_JLabel_0()
        this.f_inputAutomationTypeJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_inputTypeJLabel := JLabel().jinit_JLabel_0()
        this.f_delayJTextField := JTextField().jinit_JTextField_0()
        this.f_delayBetweenJLabel := JLabel().jinit_JLabel_0()
        this.f_testJLabel := JLabel().jinit_JLabel_0()
        this.f_textJTextField := JTextField().jinit_JTextField_0()
        this.f_pressJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_releaseJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_normalJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_simultaneousJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_sequenceJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_keyIntegerJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_keyActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_keyActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(255, 280))
        this.f_titleJLabel.setHorizontalAlignment_1(SwingConstants.f_CENTER)
        this.f_titleJLabel.setText_1("Keyboard Input Options")
        this.f_addKeyJLabel.setText_1("Add Key:")
        this.f_keyNameJComboBox.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1(this))
        this.f_timeJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_holdTimeJLabel.setText_1("Hold Time (ms):")
        this.f_inputTypeJLabel.setText_1("Input Type:")
        this.f_delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_delayBetweenJLabel.setText_1("Delay Between Keys (ms):")
        this.f_testJLabel.setText_1("Text:")
        this.f_textJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_pressJRadioButton.setText_1("Press")
        this.f_pressJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_pressJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_pressJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1(this))
        this.f_releaseJRadioButton.setText_1("Release")
        this.f_releaseJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_releaseJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_releaseJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1(this))
        this.f_normalJRadioButton.setSelected_1(true)
        this.f_normalJRadioButton.setText_1("Normal")
        this.f_normalJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_normalJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_normalJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1(this))
        this.f_simultaneousJRadioButton.setSelected_1(true)
        this.f_simultaneousJRadioButton.setText_1("Simultaneous")
        this.f_simultaneousJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_simultaneousJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_simultaneousJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1(this))
        this.f_sequenceJRadioButton.setText_1("Sequence")
        this.f_sequenceJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_sequenceJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_sequenceJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1(this))
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.setHorizontalTextPosition_1(SwingConstants.f_CENTER)
        this.f_okJButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1(this))
        this.f_jPanel1.add_1(this.f_okJButton)
        this.f_keyIntegerJComboBox.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1(this))
        l_keyActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_keyActionJDialog.getContentPane_0())
        this.f_keyActionJDialog.getContentPane_0().setLayout_1(l_keyActionJDialogLayout)
        l_keyActionJDialogLayout.setHorizontalGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_keyActionJDialogLayout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addComponent_4(this.f_addKeyJLabel, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_4(this.f_inputTypeJLabel, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_4(this.f_inputAutomationTypeJComboBox, 0, 148, Short.f_MAX_VALUE).addComponent_5(this.f_textJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 148, Short.f_MAX_VALUE).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_4(this.f_keyNameJComboBox, 0, 101, Short.f_MAX_VALUE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_keyIntegerJComboBox, GroupLayout.f_PREFERRED_SIZE, 41, GroupLayout.f_PREFERRED_SIZE)))).addComponent_4(this.f_testJLabel, GroupLayout.f_PREFERRED_SIZE, 60, GroupLayout.f_PREFERRED_SIZE).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_normalJRadioButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_pressJRadioButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_releaseJRadioButton).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 48, GroupLayout.f_PREFERRED_SIZE)).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_holdTimeJLabel).addGap_3(22, 22, 22).addComponent_4(this.f_timeJTextField, GroupLayout.f_DEFAULT_SIZE, 113, Short.f_MAX_VALUE)).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_delayBetweenJLabel).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 15, Short.f_MAX_VALUE).addComponent_4(this.f_delayJTextField, GroupLayout.f_PREFERRED_SIZE, 68, GroupLayout.f_PREFERRED_SIZE)).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_simultaneousJRadioButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_sequenceJRadioButton))).addContainerGap_0()).addComponent_5(this.f_titleJLabel, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 229, Short.f_MAX_VALUE).addComponent_4(this.f_jPanel1, GroupLayout.f_DEFAULT_SIZE, 229, Short.f_MAX_VALUE))
        l_keyActionJDialogLayout.setVerticalGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_titleJLabel).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_inputTypeJLabel).addComponent_4(this.f_inputAutomationTypeJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_addKeyJLabel).addComponent_4(this.f_keyIntegerJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_keyNameJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_testJLabel).addComponent_4(this.f_textJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_pressJRadioButton).addComponent_1(this.f_normalJRadioButton).addComponent_1(this.f_releaseJRadioButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_holdTimeJLabel).addComponent_4(this.f_timeJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_delayBetweenJLabel).addComponent_4(this.f_delayJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_keyActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_simultaneousJRadioButton).addComponent_1(this.f_sequenceJRadioButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_jPanel1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addContainerGap_0()))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_keyActionJButton.setText_1("Edit")
        this.f_keyActionJButton.addActionListener_1(KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1(this))
        this.f_jLabel1.setText_1("Key:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 49, Short.f_MAX_VALUE).addComponent_1(this.f_keyActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_keyActionJButton)))
    }
    prependText_1(l_integer) {
        if ((l_integer != JNull)) {
            l_newKey := (("&#" . l_integer.toString_0()) . "`;")
            this.f_textJTextField.setText_1((l_newKey . this.f_textJTextField.getText_0()))
        }
    }
    keyIntegerJComboBoxActionPerformed_1(l_evt) {
        this.f_keyIntegerJComboBox.getSelectedIndex_0()
        this.f_keyNameJComboBox.setSelectedIndex_1(this.f_keyIntegerJComboBox.getSelectedIndex_0())
    }
    sequenceJRadioButtonActionPerformed_1(l_evt) {
        if (this.f_sequenceJRadioButton.isSelected_0()) {
            this.f_delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ONE)
            this.f_simultaneousJRadioButton.setSelected_1(false)
        }
    }
    simultaneousJRadioButtonActionPerformed_1(l_evt) {
        if (this.f_simultaneousJRadioButton.isSelected_0()) {
            this.f_delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
            this.f_sequenceJRadioButton.setSelected_1(false)
        }
    }
    keyNameJComboBoxActionPerformed_1(l_evt) {
        l_integer := this.getSelectedKey_0()
        this.prependText_1(l_integer)
        this.f_keyIntegerJComboBox.setSelectedIndex_1(this.f_keyNameJComboBox.getSelectedIndex_0())
    }
    okJButtonActionPerformed_1(l_evt) {
        try {
            this.update_0()
            this.getKeyActionJDialog_0().setVisible_1(false)
        } catch Any as jcaughtN78998e {
            jcaughtN78998 := JR.caught(jcaughtN78998e)
            if (JR.instanceOf(jcaughtN78998, "Exception")) {
                l_e := jcaughtN78998
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "okButtonActionPerformed", l_e)
            } else {
                throw jcaughtN78998
            }
        }
    }
    keyActionJButtonActionPerformed_1(l_evt) {
        this.getKeyActionJDialog_0().setVisible_1(true)
    }
    normalJRadioButtonActionPerformed_1(l_evt) {
        if (this.f_normalJRadioButton.isSelected_0()) {
            this.f_keyActionScriptInputInterface.setNormal_0()
            this.f_pressJRadioButton.setSelected_1(false)
            this.f_releaseJRadioButton.setSelected_1(false)
        }
    }
    releaseJRadioButtonActionPerformed_1(l_evt) {
        if (this.f_releaseJRadioButton.isSelected_0()) {
            this.f_keyActionScriptInputInterface.setRelease_1(true)
            this.f_keyActionScriptInputInterface.setPress_1(false)
            this.f_pressJRadioButton.setSelected_1(false)
            this.f_normalJRadioButton.setSelected_1(false)
        }
    }
    pressJRadioButtonActionPerformed_1(l_evt) {
        if (this.f_pressJRadioButton.isSelected_0()) {
            this.f_keyActionScriptInputInterface.setPress_1(true)
            this.f_keyActionScriptInputInterface.setRelease_1(false)
            this.f_releaseJRadioButton.setSelected_1(false)
            this.f_normalJRadioButton.setSelected_1(false)
        }
    }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.keyNameJComboBoxActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.pressJRadioButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.releaseJRadioButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.normalJRadioButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.simultaneousJRadioButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.sequenceJRadioButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.keyIntegerJComboBoxActionPerformed_1(l_evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9() {
    }
        jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.keyActionJButtonActionPerformed_1(l_evt)
        }
}


