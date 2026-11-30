; Generated Code Do Not Modify
; package org.allbinary.image.gui

class MirrorSpriteImageJPanel extends JPanel {
    static jinterfaces := " ImageProcessorInputCompositeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageStrings := JNull
    f_imageProcessorInput := JNull
    f_result := JNull
    f_generateJButton := JNull
    f_horizontalJCheckBox := JNull
    f_imageHeightIsFrameSizeJCheckBox := JNull
    f_jLabel2 := JNull
    f_jLayeredPane1 := JNull
    f_jPanel1 := JNull
    f_jPanel2 := JNull
    f_jPanel3 := JNull
    f_verticleJCheckBox := JNull
    f_writeOverOriginalJCheckBox := JNull

    initFields_MirrorSpriteImageJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageStrings := ImageStrings.getInstance_0()
    }
    jinit_MirrorSpriteImageJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_MirrorSpriteImageJPanel()
        this.f_logUtil.putF_3("Starting", this, this.f_commonStrings.f_CONSTRUCTOR)
        this.initComponents_0()
        this.f_imageProcessorInput := l_imageProcessorInput
        return this
    }
    process_0() {
        MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1(this).start_0()
    }
    initComponents_0() {
        this.f_jLayeredPane1 := JLayeredPane().jinit_JLayeredPane_0()
        this.f_jPanel1 := MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1(this)
        this.f_jPanel2 := JPanel().jinit_JPanel_0()
        this.f_imageHeightIsFrameSizeJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_horizontalJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_verticleJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_writeOverOriginalJCheckBox := JCheckBox().jinit_JCheckBox_0()
        this.f_generateJButton := JButton().jinit_JButton_0()
        this.f_jPanel3 := JPanel().jinit_JPanel_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_3(0, 507, Short.f_MAX_VALUE))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_3(0, 230, Short.f_MAX_VALUE))
        this.f_imageHeightIsFrameSizeJCheckBox.setSelected_1(true)
        this.f_imageHeightIsFrameSizeJCheckBox.setText_1("Image Height Is Frame Size")
        this.f_imageHeightIsFrameSizeJCheckBox.setEnabled_1(false)
        this.f_imageHeightIsFrameSizeJCheckBox.addActionListener_1(MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1(this))
        this.f_horizontalJCheckBox.setSelected_1(true)
        this.f_horizontalJCheckBox.setText_1("Horizontal")
        this.f_horizontalJCheckBox.setEnabled_1(false)
        this.f_verticleJCheckBox.setText_1("Verticle")
        this.f_verticleJCheckBox.setEnabled_1(false)
        this.f_writeOverOriginalJCheckBox.setText_1("Write Over Original")
        this.f_generateJButton.setText_1("Generate")
        this.f_generateJButton.addActionListener_1(MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1(this))
        l_jPanel2Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel2)
        this.f_jPanel2.setLayout_1(l_jPanel2Layout)
        l_jPanel2Layout.setHorizontalGroup_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel2Layout.createSequentialGroup_0().addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).add_1(this.f_verticleJCheckBox).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_UNRELATED).add_1(this.f_horizontalJCheckBox).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_imageHeightIsFrameSizeJCheckBox).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_writeOverOriginalJCheckBox).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(this.f_generateJButton)))
        l_jPanel2Layout.setVerticalGroup_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel2Layout.createSequentialGroup_0().add_1(l_jPanel2Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_4(this.f_imageHeightIsFrameSizeJCheckBox, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).add_1(this.f_horizontalJCheckBox).add_1(this.f_verticleJCheckBox).add_1(this.f_writeOverOriginalJCheckBox).add_4(this.f_generateJButton, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, 25, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE)).addContainerGap_0()))
        this.f_jLabel2.setText_1("Results:")
        l_jPanel3Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel3)
        this.f_jPanel3.setLayout_1(l_jPanel3Layout)
        l_jPanel3Layout.setHorizontalGroup_1(l_jPanel3Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_jPanel3Layout.createSequentialGroup_0().add_1(this.f_jLabel2).addContainerGap_2(448, Short.f_MAX_VALUE)))
        l_jPanel3Layout.setVerticalGroup_1(l_jPanel3Layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(this.f_jLabel2))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, l_layout.createSequentialGroup_0().addContainerGap_0().add_4(this.f_jPanel3, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addContainerGap_0()).add_4(this.f_jPanel1, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).add_1(l_layout.createSequentialGroup_0().add_4(this.f_jPanel2, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_layout.createSequentialGroup_0().add_4(this.f_jPanel2, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, 25, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_4(this.f_jPanel3, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_4(this.f_jPanel1, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
    }
    generateJButtonActionPerformed_1(l_evt) {
        this.process_0()
    }
    imageHeightIsFrameSizeJCheckBoxActionPerformed_1(l_evt) {
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
    }
}

class MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 extends JThread {
    f_jouter := JNull

    initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1() {
    }
        jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1(l_jouter) {
            this.jinit_JThread_0()
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1()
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
                jforN76214 := true
                while ((jforN76214 ? (jforN76214 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
                    l_generatedBufferedImageArray := MirrorImageUtil.getInstance_0().getImages_3(l_bufferedImageArray[l_index + 1], this.f_jouter.f_verticleJCheckBox.isSelected_0(), this.f_jouter.f_horizontalJCheckBox.isSelected_0())
                    this.f_jouter.f_result := BufferedImageUtil2.getInstance_0().createSpriteImage_1(l_generatedBufferedImageArray)
                    this.f_jouter.getParent_0().repaint_0()
                    l_file := l_imageProcessorInput.getFiles_0()[l_index + 1]
                    if ((!this.f_jouter.f_writeOverOriginalJCheckBox.isSelected_0())) {
                        l_filePath := l_file.getAbsolutePath_0()
                        l_extensionIndex := l_filePath.indexOf_1(this.f_jouter.f_imageStrings.f_PNG_EXTENSION)
                        l_filePath := ((l_filePath.substring_2(0, l_extensionIndex) . "_mirror") . this.f_jouter.f_imageStrings.f_PNG_EXTENSION)
                        l_logUtil.putF_3(("Renamed File: " . l_filePath), this, this.f_jouter.f_commonStrings.f_RUN)
                        l_file := JFile().jinit_JFile_1(l_filePath)
                    }
                    l_isWritten := ImageIO.write_3(this.f_jouter.f_result, this.f_jouter.f_imageStrings.f_PNG, l_file)
                    l_logUtil.putF_3(((("File: " . JR.str(l_file)) . " Wrote: ") . JR.boolString(l_isWritten)), this, this.f_jouter.f_commonStrings.f_RUN)
                }
            } catch Any as jcaughtN76071e {
                jcaughtN76071 := JR.caught(jcaughtN76071e)
                if (JR.instanceOf(jcaughtN76071, "Exception")) {
                    l_e := jcaughtN76071
                l_logUtil.put_4(this.f_jouter.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN76071
                }
            }
        }
}

class MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 extends JPanel {
    f_jouter := JNull

    initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1() {
    }
        jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JPanel_0()
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        paint_1(l_graphics) {
            if ((this.f_jouter.f_result != JNull)) {
                l_graphics.drawImage_6(this.f_jouter.f_result, 0, 0, this.f_jouter.f_result.getWidth_1(JNull), this.f_jouter.f_result.getHeight_1(JNull), JNull)
            }
        }
}

class MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2() {
    }
        jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed_1(l_evt)
        }
}

class MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3() {
    }
        jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateJButtonActionPerformed_1(l_evt)
        }
}


