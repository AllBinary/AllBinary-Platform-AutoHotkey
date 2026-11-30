; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActionsJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_genericProfileActions := JNull
    f_genericProfileActionJPanel := JNull
    f_blankGenericProfileActionJPanel := JNull
    f_deleteActionJButton := JNull
    f_genericProfileActionsJList := JNull
    f_genericProfileActionsJPanel := JNull
    f_genericProfileActionsJScrollPane := JNull
    f_newActionJButton := JNull
    f_newProfileActionJDialog := JNull
    f_newProfileActionJLabel := JNull
    f_newProfileActionJTextField := JNull
    f_okNewProfileActionJButton := JNull
    f_saveJButton := JNull

    initFields_GenericProfileActionsJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_GenericProfileActionsJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_GenericProfileActionsJPanel()
        this.initComponents_0()
        return this
    }
    initComponents_0() {
        this.f_newProfileActionJDialog := JDialog().jinit_JDialog_0()
        this.f_newProfileActionJLabel := JLabel().jinit_JLabel_0()
        this.f_okNewProfileActionJButton := JButton().jinit_JButton_0()
        this.f_newProfileActionJTextField := JTextField().jinit_JTextField_0()
        this.f_genericProfileActionsJPanel := JPanel().jinit_JPanel_0()
        this.f_genericProfileActionsJScrollPane := JScrollPane().jinit_JScrollPane_0()
        this.f_genericProfileActionsJList := JList().jinit_JList_0()
        this.f_newActionJButton := JButton().jinit_JButton_0()
        this.f_deleteActionJButton := JButton().jinit_JButton_0()
        this.f_saveJButton := JButton().jinit_JButton_0()
        this.f_blankGenericProfileActionJPanel := JPanel().jinit_JPanel_0()
        this.f_newProfileActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(250, 150))
        this.f_newProfileActionJDialog.setResizable_1(false)
        this.f_newProfileActionJLabel.setText_1("New Action Name")
        this.f_okNewProfileActionJButton.setText_1("Ok")
        this.f_okNewProfileActionJButton.addActionListener_1(GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1(this))
        l_newProfileActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_newProfileActionJDialog.getContentPane_0())
        this.f_newProfileActionJDialog.getContentPane_0().setLayout_1(l_newProfileActionJDialogLayout)
        l_newProfileActionJDialogLayout.setHorizontalGroup_1(l_newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_newProfileActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(93, 93, 93).addComponent_1(this.f_okNewProfileActionJButton)).addGroup_1(l_newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(75, 75, 75).addComponent_1(this.f_newProfileActionJLabel)).addGroup_1(l_newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(29, 29, 29).addComponent_4(this.f_newProfileActionJTextField, GroupLayout.f_PREFERRED_SIZE, 178, GroupLayout.f_PREFERRED_SIZE))).addContainerGap_2(34, Short.f_MAX_VALUE)))
        l_newProfileActionJDialogLayout.setVerticalGroup_1(l_newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_newProfileActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_newProfileActionJLabel).addGap_3(21, 21, 21).addComponent_4(this.f_newProfileActionJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 20, Short.f_MAX_VALUE).addComponent_1(this.f_okNewProfileActionJButton).addContainerGap_0()))
        this.f_genericProfileActionsJPanel.setPreferredSize_1(Dimension().jinit_Dimension_2(10000, 10000))
        this.f_genericProfileActionsJList.addListSelectionListener_1(GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1(this))
        this.f_genericProfileActionsJScrollPane.setViewportView_1(this.f_genericProfileActionsJList)
        this.f_newActionJButton.setText_1("New")
        this.f_newActionJButton.addActionListener_1(GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1(this))
        this.f_deleteActionJButton.setText_1("Delete")
        this.f_deleteActionJButton.addActionListener_1(GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1(this))
        this.f_saveJButton.setText_1("Save")
        this.f_saveJButton.addActionListener_1(GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1(this))
        this.f_blankGenericProfileActionJPanel.setMinimumSize_1(Dimension().jinit_Dimension_2(500, 300))
        l_blankGenericProfileActionJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_blankGenericProfileActionJPanel)
        this.f_blankGenericProfileActionJPanel.setLayout_1(l_blankGenericProfileActionJPanelLayout)
        l_blankGenericProfileActionJPanelLayout.setHorizontalGroup_1(l_blankGenericProfileActionJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 500, Short.f_MAX_VALUE))
        l_blankGenericProfileActionJPanelLayout.setVerticalGroup_1(l_blankGenericProfileActionJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 296, Short.f_MAX_VALUE))
        l_genericProfileActionsJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_genericProfileActionsJPanel)
        this.f_genericProfileActionsJPanel.setLayout_1(l_genericProfileActionsJPanelLayout)
        l_genericProfileActionsJPanelLayout.setHorizontalGroup_1(l_genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_4(this.f_genericProfileActionsJScrollPane, GroupLayout.f_PREFERRED_SIZE, 95, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_blankGenericProfileActionJPanel, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)).addGroup_1(l_genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_1(this.f_newActionJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_deleteActionJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_saveJButton).addContainerGap_0()))
        l_genericProfileActionsJPanelLayout.setVerticalGroup_1(l_genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_genericProfileActionsJPanelLayout.createSequentialGroup_0().addGroup_1(l_genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_newActionJButton).addComponent_1(this.f_deleteActionJButton).addComponent_1(this.f_saveJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_genericProfileActionsJPanelLayout.createParallelGroup_2(GroupLayout.f_Alignment.f_LEADING, false).addComponent_4(this.f_blankGenericProfileActionJPanel, 0, 296, Short.f_MAX_VALUE).addComponent_4(this.f_genericProfileActionsJScrollPane, GroupLayout.f_DEFAULT_SIZE, 296, Short.f_MAX_VALUE)).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_4(this.f_genericProfileActionsJPanel, GroupLayout.f_PREFERRED_SIZE, 596, GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_genericProfileActionsJPanel, GroupLayout.f_PREFERRED_SIZE, 336, GroupLayout.f_PREFERRED_SIZE))
    }
    setModel_0() {
        l_defaultListModelHelper := this.getGenericProfileActions_0().getDefaultListModelHelper_0()
        if ((l_defaultListModelHelper.getListModel_0().getSize_0() > 0)) {
            this.f_genericProfileActionsJList.setModel_1(l_defaultListModelHelper.getListModel_0())
        }
    }
    saveJButtonActionPerformed_1(l_evt) {
        try {
            this.getGenericProfileActions_0().save_0()
        } catch Any as jcaughtN73806e {
            jcaughtN73806 := JR.caught(jcaughtN73806e)
            if (JR.instanceOf(jcaughtN73806, "Exception")) {
                l_e := jcaughtN73806
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "saveJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN73806
            }
        }
    }
    updateProfileActionUI_1(l_profileActionNameString) {
        this.f_blankGenericProfileActionJPanel.removeAll_0()
        if ((l_profileActionNameString != JNull)) {
            l_genericProfileAction := this.getGenericProfileActions_0().getAction_1(l_profileActionNameString)
            this.setGenericProfileActionJPanel_1(GenericProfileActionJPanel().jinit_GenericProfileActionJPanel_0())
            this.getGenericProfileActionJPanel_0().setGenericProfileAction_1(l_genericProfileAction)
            this.getGenericProfileActionJPanel_0().updateProfileActionUI_0()
            l_layout := this.f_blankGenericProfileActionJPanel.getLayout_0()
            l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 395, Short.f_MAX_VALUE).addComponent_4(this.getGenericProfileActionJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
            l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 256, Short.f_MAX_VALUE).addComponent_4(this.getGenericProfileActionJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
            this.f_logUtil.putF_3("Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged")
        }
    }
    genericProfileActionsJListValueChanged_1(l_evt) {
        try {
            l_profileActionNameString := this.f_genericProfileActionsJList.getSelectedValue_0()
            this.updateProfileActionUI_1(l_profileActionNameString)
        } catch Any as jcaughtN74676e {
            jcaughtN74676 := JR.caught(jcaughtN74676e)
            if (JR.instanceOf(jcaughtN74676, "Exception")) {
                l_e := jcaughtN74676
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "genericProfileActionsJListValueChanged", l_e)
            } else {
                throw jcaughtN74676
            }
        }
    }
    okNewProfileActionJButtonActionPerformed_1(l_evt) {
        try {
            l_newActionName := this.f_newProfileActionJTextField.getText_0()
            this.getGenericProfileActions_0().add_1(l_newActionName)
            this.setModel_0()
            this.f_genericProfileActionsJList.setSelectedValue_2(l_newActionName, true)
            this.f_newProfileActionJDialog.setVisible_1(false)
            this.updateProfileActionUI_1(l_newActionName)
        } catch Any as jcaughtN74926e {
            jcaughtN74926 := JR.caught(jcaughtN74926e)
            if (JR.instanceOf(jcaughtN74926, "Exception")) {
                l_e := jcaughtN74926
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "okNewProfileActionJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN74926
            }
        }
    }
    deleteActionJButtonActionPerformed_1(l_evt) {
        try {
            l_anyType := this.f_genericProfileActionsJList.getSelectedValues_0()
            l_index := 0
            jforN75344 := true
            while ((jforN75344 ? (jforN75344 := false, true) : (l_index++, true)) && ((l_index < l_anyType.Length))) {
                l_nextSelectedValueString := l_anyType[l_index + 1]
                this.getGenericProfileActions_0().remove_1(l_nextSelectedValueString)
            }
            this.selectFirstElement_0()
        } catch Any as jcaughtN75285e {
            jcaughtN75285 := JR.caught(jcaughtN75285e)
            if (JR.instanceOf(jcaughtN75285, "Exception")) {
                l_e := jcaughtN75285
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "deleteActionJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN75285
            }
        }
    }
    selectFirstElement_0() {
        this.setModel_0()
        if ((this.f_genericProfileActionsJList.getModel_0().getSize_0() > 0)) {
            this.f_genericProfileActionsJList.setSelectedValue_2(this.f_genericProfileActionsJList.getModel_0().getElementAt_1(0), true)
            this.updateProfileActionUI_1(this.f_genericProfileActionsJList.getModel_0().getElementAt_1(0))
        } else {
            this.f_blankGenericProfileActionJPanel.removeAll_0()
            this.f_blankGenericProfileActionJPanel.repaint_0()
        }
    }
    getGenericProfileActionJPanel_0() {
        return this.f_genericProfileActionJPanel
    }
    setGenericProfileActionJPanel_1(l_genericProfileActionJPanel) {
        this.f_genericProfileActionJPanel := l_genericProfileActionJPanel
    }
    getGenericProfileActions_0() {
        return this.f_genericProfileActions
    }
    setGenericProfileActions_1(l_genericProfileActions) {
        this.f_genericProfileActions := l_genericProfileActions
    }
    newActionJButtonActionPerformed_1(l_evt) {
        this.f_newProfileActionJDialog.setVisible_1(true)
    }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1() {
    }
        jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okNewProfileActionJButtonActionPerformed_1(l_evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ListSelectionListener "
    f_jouter := JNull

    initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2() {
    }
        jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        valueChanged_1(l_evt) {
            this.f_jouter.genericProfileActionsJListValueChanged_1(l_evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3() {
    }
        jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newActionJButtonActionPerformed_1(l_evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4() {
    }
        jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.deleteActionJButtonActionPerformed_1(l_evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5() {
    }
        jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.saveJButtonActionPerformed_1(l_evt)
        }
}


