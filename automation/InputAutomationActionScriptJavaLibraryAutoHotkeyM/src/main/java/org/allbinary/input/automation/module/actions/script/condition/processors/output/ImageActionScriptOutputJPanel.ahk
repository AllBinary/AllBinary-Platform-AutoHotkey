; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutputJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_capturedImageActionScriptOutputInterface := JNull
    f_capturedImageActionJButton := JNull
    f_capturedImageActionJDialog := JNull
    f_displayJCheckBox := JNull
    f_itemTypesJList := JNull
    f_jLabel1 := JNull
    f_jScrollPane1 := JNull
    f_okJButton := JNull
    f_saveJCheckBox := JNull
    f_titleJLabel := JNull

    initFields_ImageActionScriptOutputJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ImageActionScriptOutputJPanel_1(l_capturedImageActionScriptOutputInterface) {
        this.jinit_JPanel_0()
        this.initFields_ImageActionScriptOutputJPanel()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_capturedImageActionScriptOutputInterface := l_capturedImageActionScriptOutputInterface
        this.set_0()
        return this
    }
    set_0() {
        this.setImageTypeJlistModel_0()
        l_imageTypes := this.f_capturedImageActionScriptOutputInterface.getImageTypes_0()
        l_vector := l_imageTypes.getVector_0()
        l_selectedArray := JR.newArray(l_vector.size_0(), 0)
        l_size := l_vector.size_0()
        l_index := 0
        jforN69219 := true
        while ((jforN69219 ? (jforN69219 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageType := l_vector.get_1(l_index)
            l_selectedArray[(l_index++) + 1] := l_imageType.getIndex_0()
        }
        this.f_itemTypesJList.setSelectedIndices_1(l_selectedArray)
        if (this.f_capturedImageActionScriptOutputInterface.isSaved_0()) {
            this.f_saveJCheckBox.setSelected_1(true)
        }
        if (this.f_capturedImageActionScriptOutputInterface.isSaved_0()) {
            this.f_displayJCheckBox.setSelected_1(true)
        }
        this.f_capturedImageActionScriptOutputInterface.log_0()
    }
    update_0() {
        l_anyType := this.f_itemTypesJList.getSelectedValues_0()
        l_imageTypes := ImageTypes.valueOf_1(l_anyType)
        this.f_capturedImageActionScriptOutputInterface.setImageTypes_1(l_imageTypes)
        if (this.f_saveJCheckBox.isSelected_0()) {
            this.f_capturedImageActionScriptOutputInterface.setSaved_1(true)
        } else {
            this.f_capturedImageActionScriptOutputInterface.setSaved_1(false)
        }
        if (this.f_displayJCheckBox.isSelected_0()) {
            this.f_capturedImageActionScriptOutputInterface.setDisplay_1(true)
        } else {
            this.f_capturedImageActionScriptOutputInterface.setDisplay_1(false)
        }
        this.f_capturedImageActionScriptOutputInterface.log_0()
    }
    setImageTypeJlistModel_0() {
        l_defaultListModel := DefaultListModel().jinit_DefaultListModel_0()
        l_vector := InputImageType.getAllAsVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN70122 := true
        while ((jforN70122 ? (jforN70122 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageType := l_vector.get_1(l_index)
            l_defaultListModel.addElement_1(l_imageType.getName_0())
        }
        this.f_itemTypesJList.setModel_1(l_defaultListModel)
    }
    getCapturedImageActionJDialog_0() {
        return this.f_capturedImageActionJDialog
    }
    setCapturedImageActionJDialog_1(l_capturedImageActionJDialog) {
        this.f_capturedImageActionJDialog := l_capturedImageActionJDialog
    }
    initComponents_0() {
        this.f_capturedImageActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_saveJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_displayJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_jScrollPane1 := JScrollPane().jinit_JScrollPane_0()
        this.f_itemTypesJList := JList().jinit_JList_0()
        this.f_capturedImageActionJButton := JButton().jinit_JButton_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_capturedImageActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(250, 250))
        this.f_titleJLabel.setText_1("Image Output Options")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1(this))
        this.f_saveJCheckBox.setText_1("Save To File")
        this.f_saveJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_saveJCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_displayJCheckBox.setText_1("Display")
        this.f_displayJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
        this.f_displayJCheckBox.setMargin_1(Insets().jinit_Insets_4(0, 0, 0, 0))
        this.f_displayJCheckBox.addActionListener_1(ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1(this))
        this.f_itemTypesJList.setModel_1(ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0())
        this.f_jScrollPane1.setViewportView_1(this.f_itemTypesJList)
        l_capturedImageActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_capturedImageActionJDialog.getContentPane_0())
        this.f_capturedImageActionJDialog.getContentPane_0().setLayout_1(l_capturedImageActionJDialogLayout)
        l_capturedImageActionJDialogLayout.setHorizontalGroup_1(l_capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addGroup_1(l_capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(61, 61, 61).addComponent_1(this.f_titleJLabel)).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_displayJCheckBox).addComponent_2(this.f_saveJCheckBox, GroupLayout.f_Alignment.f_TRAILING)).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(84, 84, 84).addComponent_1(this.f_okJButton)))).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_4(this.f_jScrollPane1, GroupLayout.f_DEFAULT_SIZE, 216, Short.f_MAX_VALUE))).addContainerGap_0()))
        l_capturedImageActionJDialogLayout.setVerticalGroup_1(l_capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_capturedImageActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.f_titleJLabel).addGap_3(5, 5, 5).addComponent_4(this.f_jScrollPane1, GroupLayout.f_DEFAULT_SIZE, 105, Short.f_MAX_VALUE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_saveJCheckBox).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_displayJCheckBox).addGap_3(9, 9, 9).addComponent_1(this.f_okJButton).addContainerGap_0()))
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(100, 0))
        this.f_capturedImageActionJButton.setText_1("Edit")
        this.f_capturedImageActionJButton.addActionListener_1(ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1(this))
        this.f_jLabel1.setText_1("Capture Image:")
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel1).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_1(this.f_capturedImageActionJButton)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_1(this.f_capturedImageActionJButton)))
    }
    displayJCheckBoxActionPerformed_1(l_evt) {
    }
    okJButtonActionPerformed_1(l_evt) {
        this.update_0()
        this.getCapturedImageActionJDialog_0().setVisible_1(false)
    }
    capturedImageActionJButtonActionPerformed_1(l_evt) {
        this.getCapturedImageActionJDialog_0().setVisible_1(true)
    }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1() {
    }
        jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2() {
    }
        jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.displayJCheckBoxActionPerformed_1(l_evt)
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 extends AbstractListModel {
    f_strings := JNull

    initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3() {
    }
        jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0() {
            this.jinit_AbstractListModel_0()
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3()
            this.f_strings := ["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]
            return this
        }
        getSize_0() {
            return this.f_strings.Length
        }
        getElementAt_1(l_i) {
            return this.f_strings[l_i + 1]
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4() {
    }
        jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.capturedImageActionJButtonActionPerformed_1(l_evt)
        }
}


