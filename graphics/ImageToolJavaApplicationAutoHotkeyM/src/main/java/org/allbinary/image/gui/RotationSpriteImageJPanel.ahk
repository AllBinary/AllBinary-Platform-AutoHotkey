; Generated Code Do Not Modify
; package org.allbinary.image.gui

class RotationSpriteImageJPanel extends JPanel {
    static jinterfaces := " ImageProcessorInputCompositeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageStrings := JNull
    f_imageProcessorInput := JNull
    f_result := JNull
    f_generateJButton := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jPanel1 := JNull
    f_jPanel2 := JNull
    f_jPanel3 := JNull
    f_totalAngleJComboBox := JNull
    f_totalFramesJComboBox := JNull
    f_writeOverOriginalJCheckBox := JNull

    initFields_RotationSpriteImageJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageStrings := ImageStrings.getInstance_0()
    }
    jinit_RotationSpriteImageJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_RotationSpriteImageJPanel()
        this.initComponents_0()
        this.f_imageProcessorInput := l_imageProcessorInput
        return this
    }
    process_0() {
        RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1_1(this).start_0()
    }
    initComponents_0() {
        this.f_jPanel1 := RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1_1(this)
        this.f_jPanel2 := JPanel().jinit_JPanel_0()
        this.f_totalFramesJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_generateJButton := JButton().jinit_JButton_0()
        this.f_totalAngleJComboBox := JComboBox().jinit_JComboBox_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_writeOverOriginalJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_jPanel3 := JPanel().jinit_JPanel_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_3(0, 436, Short.f_MAX_VALUE))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_3(0, 227, Short.f_MAX_VALUE))
        this.f_totalFramesJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1([CommonPhoneStrings.getInstance_0().f_FOUR, CommonPhoneStrings.getInstance_0().f_NINE, "18", "20", "36"]))
        this.f_jLabel1.setText_1("Total Frames:")
        this.f_generateJButton.setText_1("Generate")
        this.f_generateJButton.addActionListener_1(RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2_1(this))
        this.f_totalAngleJComboBox.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["360", "90"]))
        this.f_totalAngleJComboBox.addActionListener_1(RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3_1(this))
        this.f_jLabel3.setText_1("Total Angle:")
        this.f_writeOverOriginalJCheckBox.setText_1("Write Over Original")
        l_jPanel2Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel2)
        this.f_jPanel2.setLayout_1(l_jPanel2Layout)
        l_jPanel2Layout.setHorizontalGroup_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel2Layout.createSequentialGroup_0().add_3(8, 8, 8).add_1(this.f_jLabel1).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_4(this.f_totalFramesJComboBox, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_jLabel3).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_4(this.f_totalAngleJComboBox, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_writeOverOriginalJCheckBox).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_generateJButton).addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_jPanel2Layout.setVerticalGroup_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_1(this.f_jLabel1).add_4(this.f_totalFramesJComboBox, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).add_1(this.f_generateJButton).add_4(this.f_totalAngleJComboBox, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).add_1(this.f_jLabel3).add_1(this.f_writeOverOriginalJCheckBox)))
        this.f_jLabel2.setText_1("Results:")
        l_jPanel3Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel3)
        this.f_jPanel3.setLayout_1(l_jPanel3Layout)
        l_jPanel3Layout.setHorizontalGroup_1(l_jPanel3Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel3Layout.createSequentialGroup_0().add_1(this.f_jLabel2).addContainerGap_2(377, Short.f_MAX_VALUE)))
        l_jPanel3Layout.setVerticalGroup_1(l_jPanel3Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(this.f_jLabel2))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_5(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, this.f_jPanel2, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).add_1(l_layout.createSequentialGroup_0().addContainerGap_0().add_4(this.f_jPanel3, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addContainerGap_0()).add_4(this.f_jPanel1, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_layout.createSequentialGroup_0().add_4(this.f_jPanel2, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_UNRELATED).add_4(this.f_jPanel3, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_4(this.f_jPanel1, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
    }
    generateJButtonActionPerformed_1(l_evt) {
        this.process_0()
    }
    totalAngleJComboBoxActionPerformed_1(l_evt) {
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
    }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 extends JThread {
    f_jouter := JNull

    initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1() {
    }
        jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_generatedBufferedImageArray := JNull
                l_imageProcessorInput := this.f_jouter.getImageProcessorInput_0()
                l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
                l_index := 0
                jforN76669 := true
                while ((jforN76669 ? (jforN76669 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
                    l_totalFrames := JInteger.valueOf_1(this.f_jouter.f_totalFramesJComboBox.getSelectedItem_0())
                    l_totalAngle := JInteger.valueOf_1(this.f_jouter.f_totalAngleJComboBox.getSelectedItem_0())
                    l_generatedBufferedImageArray := ImageJ2SERotationUtil.getInstance_0().getRotatedImages_3(l_bufferedImageArray[l_index + 1], l_totalFrames, l_totalAngle)
                    this.f_jouter.f_result := ImageJ2SERotationUtil.getInstance_0().createSpriteImage_1(l_generatedBufferedImageArray)
                    this.f_jouter.getParent_0().repaint_0()
                    l_file := l_imageProcessorInput.getFiles_0()[l_index + 1]
                    if ((!this.f_jouter.f_writeOverOriginalJCheckBox.isSelected_0())) {
                        l_filePath := l_file.getAbsolutePath_0()
                        l_extensionIndex := l_filePath.indexOf_1(this.f_jouter.f_imageStrings.f_PNG_EXTENSION)
                        l_filePath := StringMaker().jinit_StringMaker_0().append_1(l_filePath.substring_2(0, l_extensionIndex)).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1("sprite").append_1(this.f_jouter.f_imageStrings.f_PNG_EXTENSION).toString_0()
                        l_logUtil.putF_3(("New File Path: " . l_filePath), this, this.f_jouter.f_commonStrings.f_RUN)
                        l_file := JFile().jinit_JFile_1(l_filePath)
                    }
                    l_isWritten := ImageIO.write_3(this.f_jouter.f_result, this.f_jouter.f_imageStrings.f_PNG, l_file)
                    l_logUtil.putF_3(((("File: " . JR.str(l_file)) . " Wrote: ") . JR.boolString(l_isWritten)), this, this.f_jouter.f_commonStrings.f_RUN)
                }
            } catch Any as jcaughtN76540e {
                jcaughtN76540 := JR.caught(jcaughtN76540e)
                if (JR.instanceOf(jcaughtN76540, "Exception")) {
                    l_e := jcaughtN76540
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN76540
                }
            }
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 extends JPanel {
    f_jouter := JNull

    initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1() {
    }
        jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JPanel_0()
            this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        paint_1(l_graphics) {
            if ((this.f_jouter.f_result != JNull)) {
                l_graphics.drawImage_6(this.f_jouter.f_result, 0, 0, this.f_jouter.f_result.getWidth_1(JNull), this.f_jouter.f_result.getHeight_1(JNull), JNull)
            }
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2() {
    }
        jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateJButtonActionPerformed_1(l_evt)
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3() {
    }
        jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.totalAngleJComboBoxActionPerformed_1(l_evt)
        }
}


