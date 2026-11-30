; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration

class GenericModuleConfigurationJPanel extends JPanel {
    static jinterfaces := " GenericModuleConfigurationInterface "
    f_logUtil := JNull
    f_stringUtil := JNull
    f_commonStrings := JNull
    f_genericProfiles := JNull
    f_selectedGenericProfile := JNull
    f_blankGenericProfileActionsJPanel := JNull
    f_buttonGroup2 := JNull
    f_captureComparisonJCheckBox := JNull
    f_captureMotionAnalysisJCheckBox := JNull
    f_deleteProfileJButton := JNull
    f_genericJTabbedPane := JNull
    f_genericProfilesJList := JNull
    f_genericProfilesJPanel := JNull
    f_genericProfilesJScrollPane := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jPanel1 := JNull
    f_newProfileJButton := JNull
    f_newProfileJDialog := JNull
    f_newProfileNameJLabel := JNull
    f_newProfileNameJTextField := JNull
    f_okNewProfileJButton := JNull
    f_savedCaptureJRadioButton := JNull
    f_screenCaptureJRadioButton := JNull

    initFields_GenericModuleConfigurationJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_GenericModuleConfigurationJPanel_0() {
        this.jinit_JPanel_0()
        this.initFields_GenericModuleConfigurationJPanel()
        this.initComponents_0()
        this.setGenericProfiles_1(GenericProfiles().jinit_GenericProfiles_1(GenericProfiles.f_DEFAULT_FILE))
        this.selectFirstElement_0()
        return this
    }
    initComponents_0() {
        this.f_newProfileJDialog := JDialog().jinit_JDialog_0()
        this.f_okNewProfileJButton := JButton().jinit_JButton_0()
        this.f_newProfileNameJLabel := JLabel().jinit_JLabel_0()
        this.f_newProfileNameJTextField := JTextField().jinit_JTextField_0()
        this.f_buttonGroup2 := ButtonGroup().jinit_ButtonGroup_0()
        this.f_genericJTabbedPane := JTabbedPane().jinit_JTabbedPane_0()
        this.f_genericProfilesJPanel := JPanel().jinit_JPanel_0()
        this.f_genericProfilesJScrollPane := JScrollPane().jinit_JScrollPane_0()
        this.f_genericProfilesJList := JList().jinit_JList_0()
        this.f_newProfileJButton := JButton().jinit_JButton_0()
        this.f_deleteProfileJButton := JButton().jinit_JButton_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_screenCaptureJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_savedCaptureJRadioButton := JRadioButton().jinit_JRadioButton_0()
        this.f_captureMotionAnalysisJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_captureComparisonJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_blankGenericProfileActionsJPanel := JPanel().jinit_JPanel_0()
        this.f_newProfileJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(250, 150))
        this.f_newProfileJDialog.setResizable_1(false)
        this.f_okNewProfileJButton.setText_1("Ok")
        this.f_okNewProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(this))
        this.f_newProfileNameJLabel.setText_1("New Profile Name")
        l_newProfileJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_newProfileJDialog.getContentPane_0())
        this.f_newProfileJDialog.getContentPane_0().setLayout_1(l_newProfileJDialogLayout)
        l_newProfileJDialogLayout.setHorizontalGroup_1(l_newProfileJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_newProfileJDialogLayout.createSequentialGroup_0().addGroup_1(l_newProfileJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_newProfileJDialogLayout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(this.f_newProfileNameJLabel)).addGroup_1(l_newProfileJDialogLayout.createSequentialGroup_0().addGap_3(30, 30, 30).addComponent_4(this.f_newProfileNameJTextField, GroupLayout.f_PREFERRED_SIZE, 180, GroupLayout.f_PREFERRED_SIZE)).addGroup_1(l_newProfileJDialogLayout.createSequentialGroup_0().addGap_3(100, 100, 100).addComponent_1(this.f_okNewProfileJButton))).addContainerGap_2(35, Short.f_MAX_VALUE)))
        l_newProfileJDialogLayout.setVerticalGroup_1(l_newProfileJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_newProfileJDialogLayout.createSequentialGroup_0().addGap_3(10, 10, 10).addComponent_1(this.f_newProfileNameJLabel).addGap_3(16, 16, 16).addComponent_4(this.f_newProfileNameJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addGap_3(20, 20, 20).addComponent_1(this.f_okNewProfileJButton)))
        this.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(400, 300))
        this.setPreferredSize_1(Dimension().jinit_Dimension_2(700, 700))
        this.f_genericJTabbedPane.setToolTipText_1(this.f_stringUtil.f_EMPTY_STRING)
        this.f_genericJTabbedPane.setMinimumSize_1(Dimension().jinit_Dimension_2(800, 600))
        this.f_genericProfilesJPanel.setMinimumSize_1(Dimension().jinit_Dimension_2(400, 300))
        this.f_genericProfilesJPanel.setPreferredSize_1(Dimension().jinit_Dimension_2(0, 0))
        this.f_genericProfilesJList.addListSelectionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(this))
        this.f_genericProfilesJScrollPane.setViewportView_1(this.f_genericProfilesJList)
        this.f_newProfileJButton.setText_1("New")
        this.f_newProfileJButton.setToolTipText_1("Creates a new profile")
        this.f_newProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(this))
        this.f_deleteProfileJButton.setText_1("Delete")
        this.f_deleteProfileJButton.setToolTipText_1("Deletes the selected profile")
        this.f_deleteProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(this))
        this.f_jPanel1.setPreferredSize_1(Dimension().jinit_Dimension_2(1000, 100))
        this.f_screenCaptureJRadioButton.setText_1("Screen Captures")
        this.f_screenCaptureJRadioButton.setToolTipText_1("Records the screen into memory for logical processing")
        this.f_screenCaptureJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_screenCaptureJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_screenCaptureJRadioButton.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(this))
        this.f_jLabel1.setText_1("Profile Options")
        this.f_jLabel2.setText_1("Process From:")
        this.f_savedCaptureJRadioButton.setText_1("Saved Images")
        this.f_savedCaptureJRadioButton.setToolTipText_1("Loads images from files for logical processing.  Usually for debugging your profile actions")
        this.f_savedCaptureJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_savedCaptureJRadioButton.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_savedCaptureJRadioButton.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(this))
        this.f_captureMotionAnalysisJCheckBox.setText_1("Motion Analysis")
        this.f_captureMotionAnalysisJCheckBox.setToolTipText_1("Uses image comparison and contraints to locate moving objects")
        this.f_captureMotionAnalysisJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_captureMotionAnalysisJCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_captureMotionAnalysisJCheckBox.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(this))
        this.f_captureComparisonJCheckBox.setText_1("Comparison")
        this.f_captureComparisonJCheckBox.setToolTipText_1("Compares the last two input images for multi image logic")
        this.f_captureComparisonJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_captureComparisonJCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_captureComparisonJCheckBox.addActionListener_1(GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(this))
        this.f_jLabel3.setText_1("Image Processing:")
        this.f_jLabel3.setToolTipText_1("Turns on/off various extended image processing")
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_screenCaptureJRadioButton).addComponent_1(this.f_jLabel1).addComponent_1(this.f_jLabel2).addComponent_1(this.f_savedCaptureJRadioButton).addComponent_1(this.f_captureMotionAnalysisJCheckBox).addComponent_1(this.f_captureComparisonJCheckBox).addComponent_1(this.f_jLabel3)).addContainerGap_2(22, Short.f_MAX_VALUE)))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel2).addGap_3(7, 7, 7).addComponent_1(this.f_screenCaptureJRadioButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_savedCaptureJRadioButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel3).addGap_3(7, 7, 7).addComponent_1(this.f_captureComparisonJCheckBox).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_captureMotionAnalysisJCheckBox).addContainerGap_2(106, Short.f_MAX_VALUE)))
        l_genericProfilesJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_genericProfilesJPanel)
        this.f_genericProfilesJPanel.setLayout_1(l_genericProfilesJPanelLayout)
        l_genericProfilesJPanelLayout.setHorizontalGroup_1(l_genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(l_genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_1(this.f_newProfileJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_deleteProfileJButton)).addGroup_1(l_genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_4(this.f_genericProfilesJScrollPane, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_jPanel1, GroupLayout.f_DEFAULT_SIZE, 119, Short.f_MAX_VALUE))).addContainerGap_0()))
        l_genericProfilesJPanelLayout.setVerticalGroup_1(l_genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(l_genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_newProfileJButton).addComponent_1(this.f_deleteProfileJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_jPanel1, GroupLayout.f_DEFAULT_SIZE, 246, Short.f_MAX_VALUE).addComponent_4(this.f_genericProfilesJScrollPane, GroupLayout.f_DEFAULT_SIZE, 246, Short.f_MAX_VALUE))))
        this.f_genericJTabbedPane.addTab_2("Profiles", this.f_genericProfilesJPanel)
        l_blankGenericProfileActionsJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_blankGenericProfileActionsJPanel)
        this.f_blankGenericProfileActionsJPanel.setLayout_1(l_blankGenericProfileActionsJPanelLayout)
        l_blankGenericProfileActionsJPanelLayout.setHorizontalGroup_1(l_blankGenericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 395, Short.f_MAX_VALUE))
        l_blankGenericProfileActionsJPanelLayout.setVerticalGroup_1(l_blankGenericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 275, Short.f_MAX_VALUE))
        this.f_genericJTabbedPane.addTab_2("Actions", this.f_blankGenericProfileActionsJPanel)
        this.add_1(this.f_genericJTabbedPane)
    }
    savedCaptureJRadioButtonActionPerformed_1(l_evt) {
        try {
            if (this.f_savedCaptureJRadioButton.isSelected_0()) {
                this.f_logUtil.putF_3("Selected", this, "savedCaptureJRadioButtonActionPerformed")
                this.getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.f_SAVED_CAPTURE)
                this.getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.f_SCREEN_CAPTURE)
                this.f_screenCaptureJRadioButton.setSelected_1(false)
                this.getGenericProfiles_0().save_0()
            }
        } catch Any as jcaughtN77204e {
            jcaughtN77204 := JR.caught(jcaughtN77204e)
            if (JR.instanceOf(jcaughtN77204, "Exception")) {
                l_e := jcaughtN77204
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "savedCaptureJRadioButtonActionPerformed", l_e)
            } else {
                throw jcaughtN77204
            }
        }
    }
    screenCaptureJRadioButtonActionPerformed_1(l_evt) {
        try {
            if (this.f_screenCaptureJRadioButton.isSelected_0()) {
                this.f_logUtil.putF_3("Selected", this, "screenCaptureJRadioButtonActionPerformed")
                this.getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.f_SCREEN_CAPTURE)
                this.getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.f_SAVED_CAPTURE)
                this.f_savedCaptureJRadioButton.setSelected_1(false)
                this.getGenericProfiles_0().save_0()
            }
        } catch Any as jcaughtN77578e {
            jcaughtN77578 := JR.caught(jcaughtN77578e)
            if (JR.instanceOf(jcaughtN77578, "Exception")) {
                l_e := jcaughtN77578
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "screenCaptureJRadioButtonActionPerformed", l_e)
            } else {
                throw jcaughtN77578
            }
        }
    }
    captureMotionAnalysisJCheckBoxActionPerformed_1(l_evt) {
        try {
            if (this.f_captureMotionAnalysisJCheckBox.isSelected_0()) {
                this.getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.f_MOTION)
            } else {
                this.getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.f_MOTION)
            }
            this.getGenericProfiles_0().save_0()
        } catch Any as jcaughtN77952e {
            jcaughtN77952 := JR.caught(jcaughtN77952e)
            if (JR.instanceOf(jcaughtN77952, "Exception")) {
                l_e := jcaughtN77952
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", l_e)
            } else {
                throw jcaughtN77952
            }
        }
    }
    captureComparisonJCheckBoxActionPerformed_1(l_evt) {
        try {
            if (this.f_captureComparisonJCheckBox.isSelected_0()) {
                this.getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.f_COMPARISON)
            } else {
                this.getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.f_COMPARISON)
            }
            this.getGenericProfiles_0().save_0()
        } catch Any as jcaughtN78266e {
            jcaughtN78266 := JR.caught(jcaughtN78266e)
            if (JR.instanceOf(jcaughtN78266, "Exception")) {
                l_e := jcaughtN78266
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", l_e)
            } else {
                throw jcaughtN78266
            }
        }
    }
    updateProfileUI_1(l_profileNameString) {
        this.getBlankGenericProfileActionsJPanel_0().removeAll_0()
        if ((l_profileNameString != JNull)) {
            l_genericProfileActionsJPanel := GenericProfileActionsJPanel().jinit_GenericProfileActionsJPanel_0()
            this.setSelectedGenericProfile_1(this.getGenericProfiles_0().get_1(l_profileNameString))
            this.getSelectedGenericProfile_0().setGenericProfileActions_1(GenericProfileActions().jinit_GenericProfileActions_2(l_genericProfileActionsJPanel, l_profileNameString))
            l_genericProfileActionsJPanel.setGenericProfileActions_1(this.getSelectedGenericProfile_0().getGenericProfileActions_0())
            l_genericProfileActionsJPanel.selectFirstElement_0()
            l_layout := this.getBlankGenericProfileActionsJPanel_0().getLayout_0()
            l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 395, Short.f_MAX_VALUE).addComponent_4(l_genericProfileActionsJPanel, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
            l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 256, Short.f_MAX_VALUE).addComponent_4(l_genericProfileActionsJPanel, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
            this.updateProfileOptions_0()
            this.f_logUtil.putF_3("Setting Configuration Profile JPanel", this, "updateProfileUI")
        } else {
            this.f_logUtil.putF_3("Null Configuration Profile", this, "updateProfileUI")
        }
    }
    selectFirstElement_0() {
        this.f_genericProfilesJList.setModel_1(this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
        if ((this.f_genericProfilesJList.getModel_0().getSize_0() > 0)) {
            this.f_genericProfilesJList.setSelectedValue_2(this.f_genericProfilesJList.getModel_0().getElementAt_1(0), true)
            this.updateProfileUI_1(this.f_genericProfilesJList.getModel_0().getElementAt_1(0))
        }
    }
    updateProfileOptions_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "updateProfileOptions")
        l_genericProfile := this.getSelectedGenericProfile_0()
        l_vector := l_genericProfile.getGenericProfileDataWorkerTypeVector_0()
        this.f_screenCaptureJRadioButton.setSelected_1(false)
        this.f_savedCaptureJRadioButton.setSelected_1(false)
        this.f_captureComparisonJCheckBox.setSelected_1(false)
        this.f_captureMotionAnalysisJCheckBox.setSelected_1(false)
        l_size := l_vector.size_0()
        l_index := 0
        jforN79963 := true
        while ((jforN79963 ? (jforN79963 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_genericProfileDataWorkerType := l_vector.get_1(l_index)
            this.f_logUtil.putF_3(((l_genericProfile.getName_0() . " has GenericProfileDataWorkerType: ") . l_genericProfileDataWorkerType.toString_0()), this, "updateProfileOptions")
            if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_SCREEN_CAPTURE))) {
                this.f_logUtil.putF_3("Screen Capture Selected", this, "updateProfileOptions")
                this.f_screenCaptureJRadioButton.setSelected_1(true)
            } else if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_SAVED_CAPTURE))) {
                this.f_logUtil.putF_3("Saved Capture Selected", this, "updateProfileOptions")
                this.f_savedCaptureJRadioButton.setSelected_1(true)
            } else if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_COMPARISON))) {
                this.f_logUtil.putF_3("Checking Comparison Box", this, "updateProfileOptions")
                this.f_captureComparisonJCheckBox.setSelected_1(true)
            } else if ((JR.eq(l_genericProfileDataWorkerType, GenericProfileDataWorkerType.f_MOTION))) {
                this.f_logUtil.putF_3("Checking Motion Box", this, "updateProfileOptions")
                this.f_captureMotionAnalysisJCheckBox.setSelected_1(true)
            }
        }
        if (((!this.f_screenCaptureJRadioButton.isSelected_0()) && (!this.f_savedCaptureJRadioButton.isSelected_0()))) {
            this.f_screenCaptureJRadioButton.setSelected_1(true)
            this.getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.f_SCREEN_CAPTURE)
        }
        this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, "updateProfileOptions")
    }
    getBlankGenericProfileActionsJPanel_0() {
        return this.f_blankGenericProfileActionsJPanel
    }
    setBlankGenericProfileActionsJPanel_1(l_blankGenericProfileActionsJPanel) {
        this.f_blankGenericProfileActionsJPanel := l_blankGenericProfileActionsJPanel
    }
    getGenericProfiles_0() {
        return this.f_genericProfiles
    }
    setGenericProfiles_1(l_genericProfiles) {
        this.f_genericProfiles := l_genericProfiles
    }
    getSelectedGenericProfile_0() {
        return this.f_selectedGenericProfile
    }
    setSelectedGenericProfile_1(l_selectedGenericProfile) {
        this.f_selectedGenericProfile := l_selectedGenericProfile
    }
    genericProfilesJListValueChanged_1(l_evt) {
        try {
            l_profileNameString := this.f_genericProfilesJList.getSelectedValue_0()
            this.updateProfileUI_1(l_profileNameString)
        } catch Any as jcaughtN81195e {
            jcaughtN81195 := JR.caught(jcaughtN81195e)
            if (JR.instanceOf(jcaughtN81195, "Exception")) {
                l_e := jcaughtN81195
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "genericProfilesJListValueChanged", l_e)
            } else {
                throw jcaughtN81195
            }
        }
    }
    deleteProfileJButtonActionPerformed_1(l_evt) {
        try {
            l_anyType := this.f_genericProfilesJList.getSelectedValues_0()
            l_index := 0
            jforN81504 := true
            while ((jforN81504 ? (jforN81504 := false, true) : (l_index++, true)) && ((l_index < l_anyType.Length))) {
                l_nextSelectedValueString := l_anyType[l_index + 1]
                this.getGenericProfiles_0().remove_1(l_nextSelectedValueString)
            }
            this.selectFirstElement_0()
        } catch Any as jcaughtN81445e {
            jcaughtN81445 := JR.caught(jcaughtN81445e)
            if (JR.instanceOf(jcaughtN81445, "Exception")) {
                l_e := jcaughtN81445
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "deleteProfileJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN81445
            }
        }
    }
    okNewProfileJButtonActionPerformed_1(l_evt) {
        try {
            l_newProfileName := this.f_newProfileNameJTextField.getText_0()
            this.getGenericProfiles_0().add_1(l_newProfileName)
            this.f_genericProfilesJList.setModel_1(this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
            this.f_genericProfilesJList.setSelectedValue_2(l_newProfileName, true)
            this.f_newProfileJDialog.setVisible_1(false)
            this.updateProfileUI_1(l_newProfileName)
        } catch Any as jcaughtN81856e {
            jcaughtN81856 := JR.caught(jcaughtN81856e)
            if (JR.instanceOf(jcaughtN81856, "Exception")) {
                l_e := jcaughtN81856
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "okNewProfileJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN81856
            }
        }
    }
    newProfileJButtonActionPerformed_1(l_evt) {
        this.f_newProfileJDialog.setVisible_1(true)
    }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okNewProfileJButtonActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ListSelectionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        valueChanged_1(l_evt) {
            this.f_jouter.genericProfilesJListValueChanged_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newProfileJButtonActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.deleteProfileJButtonActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.screenCaptureJRadioButtonActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.savedCaptureJRadioButtonActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.captureMotionAnalysisJCheckBoxActionPerformed_1(l_evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8() {
    }
        jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.captureComparisonJCheckBoxActionPerformed_1(l_evt)
        }
}


