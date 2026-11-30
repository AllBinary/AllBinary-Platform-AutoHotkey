; Generated Code Do Not Modify
; package org.allbinary.image.gui

class SpriteSplitterImageJPanel extends JPanel {
    static jinterfaces := " ImageProcessedVisitor "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_imageStrings := JNull
    f_imageProcessorInput := JNull
    f_result := JNull
    f_generateJButton := JNull
    f_heightReductionTextField := JNull
    f_increaseHeightTextField := JNull
    f_increaseWidthTextField := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jLabel4 := JNull
    f_jLabel5 := JNull
    f_jLabel6 := JNull
    f_jLabel7 := JNull
    f_jLabel8 := JNull
    f_jPanel1 := JNull
    f_jPanel2 := JNull
    f_spriteTypeJComboBox := JNull
    f_totalAnimationsJComboBox := JNull
    f_totalFramesJComboBox := JNull
    f_widthReductionTextField := JNull
    f_writeOverOriginalJCheckBox := JNull

    initFields_SpriteSplitterImageJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_imageStrings := ImageStrings.getInstance_0()
    }
    jinit_SpriteSplitterImageJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_SpriteSplitterImageJPanel()
        this.initComponents_0()
        this.f_imageProcessorInput := l_imageProcessorInput
        return this
    }
    process_0() {
        SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1(this).start_0()
    }
    initComponents_0() {
        this.f_writeOverOriginalJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_widthReductionTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel5 := JLabel().jinit_JLabel_0()
        this.f_jPanel1 := SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1(this)
        this.f_jLabel4 := JLabel().jinit_JLabel_0()
        this.f_jLabel6 := JLabel().jinit_JLabel_0()
        this.f_heightReductionTextField := JTextField().jinit_JTextField_0()
        this.f_generateJButton := JButton().jinit_JButton_0()
        this.f_jPanel2 := JPanel().jinit_JPanel_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_totalFramesJComboBox := JComboBox().jinit_JComboBox_0()
        l_size := 70
        l_animationStringArray2 := JR.newArray(JR.i32(l_size - 1), JNull)
        l_index := 1
        jforN72249 := true
        while ((jforN72249 ? (jforN72249 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_animationStringArray2[JR.i32(l_index - 1) + 1] := JInteger.toString_1(l_index)
        }
        this.f_totalFramesJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(l_animationStringArray2))
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_totalAnimationsJComboBox := JComboBox().jinit_JComboBox_0()
        l_animationStringArray := JR.newArray(JR.i32(l_size - 1), JNull)
        l_index := 1
        jforN72580 := true
        while ((jforN72580 ? (jforN72580 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_animationStringArray[JR.i32(l_index - 1) + 1] := JInteger.toString_1(l_index)
        }
        this.f_totalAnimationsJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(l_animationStringArray))
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_spriteTypeJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_spriteTypeJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1([SpriteSplitterUtil.getInstance_0().f_DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance_0().f_HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance_0().f_HORIZONTAL_SPRITE]))
        this.f_jLabel7 := JLabel().jinit_JLabel_0()
        this.f_increaseWidthTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel8 := JLabel().jinit_JLabel_0()
        this.f_increaseHeightTextField := JTextField().jinit_JTextField_0()
        this.f_writeOverOriginalJCheckBox.setText_1("Write Over Original")
        this.f_writeOverOriginalJCheckBox.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1(this))
        this.f_widthReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_widthReductionTextField.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1(this))
        this.f_jLabel5.setText_1("Less Width:")
        this.f_jLabel4.setText_1("Results:")
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addComponent_1(this.f_jLabel4).addGap_3(0, 0, Short.f_MAX_VALUE)))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addComponent_1(this.f_jLabel4).addGap_3(0, 184, Short.f_MAX_VALUE)))
        this.f_jLabel6.setText_1("Less Height:")
        this.f_heightReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_generateJButton.setText_1("Generate")
        this.f_generateJButton.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1(this))
        this.f_jLabel1.setText_1("Row Total:")
        this.f_totalFramesJComboBox.setSelectedIndex_1(1)
        this.f_totalFramesJComboBox.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1(this))
        this.f_jLabel2.setText_1("Column Total :")
        this.f_totalAnimationsJComboBox.setSelectedIndex_1(3)
        this.f_totalAnimationsJComboBox.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1(this))
        this.f_jLabel3.setText_1("Type:")
        this.f_spriteTypeJComboBox.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1(this))
        l_jPanel2Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel2)
        this.f_jPanel2.setLayout_1(l_jPanel2Layout)
        l_jPanel2Layout.setHorizontalGroup_1(l_jPanel2Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_jLabel1).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_totalFramesJComboBox, GroupLayout.f_PREFERRED_SIZE, 48, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel2).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_totalAnimationsJComboBox, GroupLayout.f_PREFERRED_SIZE, 39, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel3).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_spriteTypeJComboBox, GroupLayout.f_PREFERRED_SIZE, 172, GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_jPanel2Layout.setVerticalGroup_1(l_jPanel2Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel2Layout.createSequentialGroup_0().addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addGroup_1(l_jPanel2Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_4(this.f_totalFramesJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel2).addComponent_4(this.f_totalAnimationsJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel3).addComponent_4(this.f_spriteTypeJComboBox, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))))
        this.f_jLabel7.setText_1("More Width:")
        this.f_increaseWidthTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_increaseWidthTextField.addActionListener_1(SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1(this))
        this.f_jLabel8.setText_1("More Height:")
        this.f_increaseHeightTextField.setText_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_4(this.f_jPanel2, GroupLayout.f_PREFERRED_SIZE, 415, Short.f_MAX_VALUE).addGap_3(78, 78, 78)).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_jPanel1, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addGroup_1(l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_writeOverOriginalJCheckBox).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_generateJButton)).addGroup_1(l_layout.createSequentialGroup_0().addComponent_1(this.f_jLabel5).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_widthReductionTextField, GroupLayout.f_PREFERRED_SIZE, 41, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel6).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_heightReductionTextField, GroupLayout.f_PREFERRED_SIZE, 46, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel7).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_increaseWidthTextField, GroupLayout.f_PREFERRED_SIZE, 41, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel8).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_increaseHeightTextField, GroupLayout.f_PREFERRED_SIZE, 46, GroupLayout.f_PREFERRED_SIZE))).addGap_3(0, 0, Short.f_MAX_VALUE))).addContainerGap_0()))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_4(this.f_jPanel2, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel7).addComponent_4(this.f_increaseWidthTextField, GroupLayout.f_PREFERRED_SIZE, 22, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel8).addComponent_4(this.f_increaseHeightTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel5).addComponent_4(this.f_widthReductionTextField, GroupLayout.f_PREFERRED_SIZE, 22, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel6).addComponent_4(this.f_heightReductionTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_writeOverOriginalJCheckBox).addComponent_1(this.f_generateJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_jPanel1, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
    }
    writeOverOriginalJCheckBoxActionPerformed_1(l_evt) {
    }
    generateJButtonActionPerformed_1(l_evt) {
        this.process_0()
    }
    spriteTypeJComboBoxActionPerformed_1(l_evt) {
        l_spriteSplitterUtil := SpriteSplitterUtil.getInstance_0()
        this.f_jLabel1.setText_1(l_spriteSplitterUtil.f_ANIMATIONS_LABELS[this.f_spriteTypeJComboBox.getSelectedIndex_0() + 1])
        this.f_jLabel2.setText_1(l_spriteSplitterUtil.f_ANIMATIONS_LABELS[JR.i32(this.f_spriteTypeJComboBox.getSelectedIndex_0() + 1) + 1])
    }
    totalAnimationsJComboBoxActionPerformed_1(l_evt) {
    }
    totalFramesJComboBoxActionPerformed_1(l_evt) {
    }
    widthReductionTextFieldActionPerformed_1(l_evt) {
    }
    increaseWidthTextFieldActionPerformed_1(l_evt) {
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
    }
    visit_3(l_generatedBufferedImage, l_name, l_index) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_VISIT, this, this.f_commonStrings.f_VISIT)
        this.f_result := l_generatedBufferedImage
        this.getParent_0().repaint_0()
        l_file := this.f_imageProcessorInput.getFiles_0()[l_index + 1]
        if ((!this.f_writeOverOriginalJCheckBox.isSelected_0())) {
            l_filePath := l_file.getAbsolutePath_0()
            l_extensionIndex := l_filePath.indexOf_1(this.f_imageStrings.f_PNG_EXTENSION)
            l_filePath := StringMaker().jinit_StringMaker_0().append_1(l_filePath.substring_2(0, l_extensionIndex)).append_1(this.f_commonSeps.f_UNDERSCORE).append_1(l_name).append_1(this.f_imageStrings.f_PNG_EXTENSION).toString_0()
            l_file := JFile().jinit_JFile_1(l_filePath)
        }
        l_isWritten := ImageIO.write_3(this.f_result, this.f_imageStrings.f_PNG, l_file)
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("File: ").append_1(StringUtil.getInstance_0().toString_1(l_file)).append_1(" Wrote: ").appendboolean_1(l_isWritten).toString_0(), this, this.f_commonStrings.f_RUN)
    }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 extends JThread {
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_spriteSplitterUtil := SpriteSplitterUtil.getInstance_0()
                l_spriteType := this.f_jouter.f_spriteTypeJComboBox.getSelectedItem_0()
                l_totalFrames := JInteger.valueOf_1(this.f_jouter.f_totalFramesJComboBox.getSelectedItem_0())
                l_totalAnimations := JInteger.valueOf_1(this.f_jouter.f_totalAnimationsJComboBox.getSelectedItem_0())
                l_widthReduction := JInteger.valueOf_1(this.f_jouter.f_widthReductionTextField.getText_0())
                l_heightReduction := JInteger.valueOf_1(this.f_jouter.f_heightReductionTextField.getText_0())
                l_increaseWidth := JInteger.valueOf_1(this.f_jouter.f_increaseWidthTextField.getText_0())
                l_increaseHeight := JInteger.valueOf_1(this.f_jouter.f_increaseHeightTextField.getText_0())
                l_spriteSplitterUtil.process_9(this.f_jouter.getImageProcessorInput_0(), l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, this.f_jouter)
            } catch Any as jcaughtN79907e {
                jcaughtN79907 := JR.caught(jcaughtN79907e)
                if (JR.instanceOf(jcaughtN79907, "Exception")) {
                    l_e := jcaughtN79907
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN79907
                }
            }
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 extends JPanel {
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JPanel_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        paint_1(l_graphics) {
            if ((this.f_jouter.f_result != JNull)) {
                l_graphics.drawImage_6(this.f_jouter.f_result, 0, 0, this.f_jouter.f_result.getWidth_1(JNull), this.f_jouter.f_result.getHeight_1(JNull), JNull)
            }
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.writeOverOriginalJCheckBoxActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.widthReductionTextFieldActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateJButtonActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.totalFramesJComboBoxActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.totalAnimationsJComboBoxActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.spriteTypeJComboBoxActionPerformed_1(l_evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8() {
    }
        jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.increaseWidthTextFieldActionPerformed_1(l_evt)
        }
}


