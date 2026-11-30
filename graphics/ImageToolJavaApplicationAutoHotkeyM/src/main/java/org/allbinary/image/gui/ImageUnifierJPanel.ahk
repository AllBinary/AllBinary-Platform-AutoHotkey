; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ImageUnifierJPanel extends JPanel {
    static jinterfaces := " ImageProcessorInputCompositeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageStrings := JNull
    f_imagesRatioUtil := JNull
    f_imageProcessorInput := JNull
    f_icon := JNull
    f_imageUnifierProperties := JNull
    f_result := JNull
    f_isImageFillIn := false
    f_avgRatioJTextField := JNull
    f_cellHeightJTextField := JNull
    f_cellRatioJTextField := JNull
    f_cellWidthJTextField := JNull
    f_columnsJTextField := JNull
    f_downJButton := JNull
    f_fudgeItJButton := JNull
    f_imageJList := JNull
    f_jButton1 := JNull
    f_jButton2 := JNull
    f_jButtonOrder := JNull
    f_jLabel1 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jLabel4 := JNull
    f_jLabel5 := JNull
    f_jLabel6 := JNull
    f_jPanel1 := JNull
    f_jScrollPane1 := JNull
    f_jScrollPane2 := JNull
    f_rowsJTextField := JNull
    f_upJButton := JNull

    initFields_ImageUnifierJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageStrings := ImageStrings.getInstance_0()
        this.f_imagesRatioUtil := ImagesRatioUtil.getInstance_0()
        this.f_isImageFillIn := true
    }
    jinit_ImageUnifierJPanel_1(l_imageProcessorInput) {
        this.jinit_JPanel_0()
        this.initFields_ImageUnifierJPanel()
        this.initComponents_0()
        this.setImageProcessorInput_1(l_imageProcessorInput)
        return this
    }
    init_0() {
        try {
            l_imageProcessorInput := this.getImageProcessorInput_0()
            l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
            this.f_icon := JR.newArray(l_bufferedImageArray.Length, JNull)
            l_defaultListModel := DefaultListModel().jinit_DefaultListModel_0()
            l_index := 0
            jforN76477 := true
            while ((jforN76477 ? (jforN76477 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
                l_width := l_bufferedImageArray[l_index + 1].getWidth_0()
                l_height := l_bufferedImageArray[l_index + 1].getHeight_0()
                l_newWidth := 52
                l_oldRatio := JR.fdiv(l_width, l_height)
                l_newHeight := JR.d2i((JR.fdiv(Float(l_newWidth), l_oldRatio)))
                l_iconBufferedImage := ImageUtil.getInstance_0().createBufferedImage_4(l_bufferedImageArray[l_index + 1], l_newWidth, l_newHeight, true)
                this.f_icon[l_index + 1] := ImageIconUnique().jinit_ImageIconUnique_2(l_iconBufferedImage, l_index)
                l_defaultListModel.addElement_1(this.f_icon[l_index + 1])
            }
            this.f_imageJList.setModel_1(l_defaultListModel)
            this.updateOnPropertiesChange_0()
        } catch Any as jcaughtN76268e {
            jcaughtN76268 := JR.caught(jcaughtN76268e)
            if (JR.instanceOf(jcaughtN76268, "Exception")) {
                l_e := jcaughtN76268
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN76268
            }
        }
    }
    updateImage_0() {
        try {
            l_bufferedImageArray := this.getImageProcessorInput_0().getBufferedImageArray_0()
            l_tempBufferedImageArray := JR.newArray(l_bufferedImageArray.Length, JNull)
            l_index := 0
            jforN77357 := true
            while ((jforN77357 ? (jforN77357 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
                l_indexedImageIcon := this.f_imageJList.getModel_0().getElementAt_1(l_index)
                l_bufferedImage := ImageUtil.getInstance_0().createBufferedImage_4(l_bufferedImageArray[l_indexedImageIcon.getId_0() + 1], this.f_imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), this.f_imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false)
                l_tempBufferedImageArray[l_index + 1] := l_bufferedImage
            }
            l_totalImages := (this.f_imageUnifierProperties.getRows_0() * this.f_imageUnifierProperties.getColumns_0())
            l_averageRatio := this.f_imagesRatioUtil.getAverage_2(l_tempBufferedImageArray, l_totalImages)
            l_averageRatioString := l_averageRatio.toString_0()
            if ((l_averageRatioString.length_0() > 4)) {
                l_averageRatioString := l_averageRatioString.substring_2(0, 4)
            }
            this.f_avgRatioJTextField.setText_1(l_averageRatioString)
            this.f_fudgeItJButton.setEnabled_1(false)
            if ((!this.f_imagesRatioUtil.isEqual_2(l_tempBufferedImageArray, l_totalImages))) {
                if (this.f_isImageFillIn) {
                    this.f_fudgeItJButton.setEnabled_1(true)
                }
            }
            this.updateImage_1(l_tempBufferedImageArray)
        } catch Any as jcaughtN77217e {
            jcaughtN77217 := JR.caught(jcaughtN77217e)
            if (JR.instanceOf(jcaughtN77217, "Exception")) {
                l_e := jcaughtN77217
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateImage", l_e)
            } else {
                throw jcaughtN77217
            }
        }
    }
    updateImageWithFudgedImages_0() {
        try {
            l_bufferedImageArray := this.getImageProcessorInput_0().getBufferedImageArray_0()
            l_tempBufferedImageArray := JR.newArray(l_bufferedImageArray.Length, JNull)
            l_index := 0
            jforN78436 := true
            while ((jforN78436 ? (jforN78436 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
                l_indexedImageIcon := this.f_imageJList.getModel_0().getElementAt_1(l_index)
                l_bufferedImage := ImageUtil.getInstance_0().createBufferedImage_4(l_bufferedImageArray[l_indexedImageIcon.getId_0() + 1], this.f_imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), this.f_imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false)
                l_tempBufferedImageArray[l_index + 1] := l_bufferedImage
            }
            l_totalImages := (this.f_imageUnifierProperties.getRows_0() * this.f_imageUnifierProperties.getColumns_0())
            l_averageRatio := this.f_imagesRatioUtil.getAverage_2(l_tempBufferedImageArray, l_totalImages)
            l_fudgedBufferedImageArray := this.f_imagesRatioUtil.fudge_3(l_tempBufferedImageArray, l_totalImages, l_averageRatio)
            this.updateImage_1(l_fudgedBufferedImageArray)
        } catch Any as jcaughtN78296e {
            jcaughtN78296 := JR.caught(jcaughtN78296e)
            if (JR.instanceOf(jcaughtN78296, "Exception")) {
                l_e := jcaughtN78296
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateImageWithFudgedImages", l_e)
            } else {
                throw jcaughtN78296
            }
        }
    }
    updateImage_1(l_tempBufferedImageArray) {
        this.f_result := ImageUnifierUtil.getInstance_0().getImage_2(l_tempBufferedImageArray, this.f_imageUnifierProperties)
        l_image := ImageIcon().jinit_ImageIcon_1(this.f_result)
        l_label := JLabel().jinit_JLabel_1(l_image)
        this.f_jScrollPane2.getViewport_0().add_1(l_label)
        this.updateUI_0()
    }
    updateOnPropertiesChange_0() {
        if (((((this.f_rowsJTextField.getText_0().length_0() > 0) && (this.f_columnsJTextField.getText_0().length_0() > 0)) && (this.f_cellWidthJTextField.getText_0().length_0() > 0)) && (this.f_cellHeightJTextField.getText_0().length_0() > 0))) {
            this.f_imageUnifierProperties := ImageUnifierProperties().jinit_ImageUnifierProperties_0()
            this.f_imageUnifierProperties.setRows_1(this.f_rowsJTextField.getText_0())
            this.f_imageUnifierProperties.setColumns_1(this.f_columnsJTextField.getText_0())
            l_imageUnifierCell := ImageUnifierCell().jinit_ImageUnifierCell_2(this.f_cellWidthJTextField.getText_0(), this.f_cellHeightJTextField.getText_0())
            this.f_imageUnifierProperties.setImageUnifierCell_1(l_imageUnifierCell)
            l_cellRatio := (JR.fdiv(Float(l_imageUnifierCell.getWidth_0()), l_imageUnifierCell.getHeight_0()))
            l_cellRatioString := l_cellRatio.toString_0()
            if ((l_cellRatioString.length_0() > 4)) {
                l_cellRatioString := l_cellRatioString.substring_2(0, 4)
            }
            this.f_cellRatioJTextField.setText_1(l_cellRatioString)
            this.updateImage_0()
        }
    }
    initComponents_0() {
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        this.f_jScrollPane1 := JScrollPane().jinit_JScrollPane_0()
        this.f_imageJList := JList().jinit_JList_0()
        this.f_jScrollPane2 := JScrollPane().jinit_JScrollPane_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_jButton1 := JButton().jinit_JButton_0()
        this.f_upJButton := JButton().jinit_JButton_0()
        this.f_downJButton := JButton().jinit_JButton_0()
        this.f_fudgeItJButton := JButton().jinit_JButton_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_columnsJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_rowsJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_cellWidthJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel4 := JLabel().jinit_JLabel_0()
        this.f_cellHeightJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel5 := JLabel().jinit_JLabel_0()
        this.f_cellRatioJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel6 := JLabel().jinit_JLabel_0()
        this.f_avgRatioJTextField := JTextField().jinit_JTextField_0()
        this.f_jButton2 := JButton().jinit_JButton_0()
        this.f_jButtonOrder := JButton().jinit_JButton_0()
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(500, 375))
        this.setPreferredSize_1(Dimension().jinit_Dimension_2(0, 0))
        this.f_imageJList.setMinimumSize_1(Dimension().jinit_Dimension_2(50, 0))
        this.f_jScrollPane1.setViewportView_1(this.f_imageJList)
        this.f_jButton1.setText_1("Save")
        this.f_jButton1.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1(this))
        this.f_upJButton.setText_1("Up")
        this.f_upJButton.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1(this))
        this.f_downJButton.setText_1("Down")
        this.f_downJButton.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1(this))
        this.f_fudgeItJButton.setText_1("Fudge It!")
        this.f_fudgeItJButton.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1(this))
        this.f_jLabel2.setText_1("Columns:")
        this.f_columnsJTextField.setText_1(l_commonPhoneStrings.f_TWO)
        this.f_columnsJTextField.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1(this))
        this.f_columnsJTextField.addPropertyChangeListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1(this))
        this.f_columnsJTextField.addKeyListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1(this))
        this.f_jLabel1.setText_1("Rows:")
        this.f_rowsJTextField.setText_1(l_commonPhoneStrings.f_TWO)
        this.f_rowsJTextField.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1(this))
        this.f_jLabel3.setText_1("Cell Width:")
        this.f_cellWidthJTextField.setText_1("200")
        this.f_cellWidthJTextField.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1(this))
        this.f_jLabel4.setText_1("Cell Height:")
        this.f_cellHeightJTextField.setText_1("150")
        this.f_cellHeightJTextField.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1(this))
        this.f_jLabel5.setText_1("Cell Ratio:")
        this.f_cellRatioJTextField.setEditable_1(false)
        this.f_jLabel6.setText_1("Avg Image Ratio:")
        this.f_avgRatioJTextField.setEditable_1(false)
        this.f_jButton2.setText_1(this.f_commonStrings.f_UPDATE)
        this.f_jButton2.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1(this))
        this.f_jButtonOrder.setText_1("Order")
        this.f_jButtonOrder.addActionListener_1(ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1(this))
        l_jPanel1Layout := GroupLayout().jinit_GroupLayout_1(this.f_jPanel1)
        this.f_jPanel1.setLayout_1(l_jPanel1Layout)
        l_jPanel1Layout.setHorizontalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_4(this.f_jButton1, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addComponent_4(this.f_upJButton, GroupLayout.f_PREFERRED_SIZE, 71, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 10, Short.f_MAX_VALUE).addComponent_4(this.f_downJButton, GroupLayout.f_PREFERRED_SIZE, 70, GroupLayout.f_PREFERRED_SIZE)).addComponent_5(this.f_fudgeItJButton, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_jPanel1Layout.createSequentialGroup_0().addComponent_1(this.f_jLabel3).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 99, GroupLayout.f_PREFERRED_SIZE)).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_jPanel1Layout.createSequentialGroup_0().addComponent_1(this.f_jLabel4).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, 96, GroupLayout.f_PREFERRED_SIZE)).addComponent_5(this.f_avgRatioJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_jLabel6, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_cellRatioJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_jLabel5, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_cellHeightJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_cellWidthJTextField, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addComponent_5(this.f_jButton2, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE).addGroup_2(GroupLayout.f_Alignment.f_LEADING, l_jPanel1Layout.createSequentialGroup_0().addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jLabel2).addComponent_1(this.f_jLabel1)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_rowsJTextField, GroupLayout.f_DEFAULT_SIZE, 103, Short.f_MAX_VALUE).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addComponent_4(this.f_columnsJTextField, GroupLayout.f_DEFAULT_SIZE, 102, Short.f_MAX_VALUE).addGap_3(1, 1, 1)))).addComponent_4(this.f_jButtonOrder, GroupLayout.f_DEFAULT_SIZE, 151, Short.f_MAX_VALUE)).addContainerGap_0()))
        l_jPanel1Layout.setVerticalGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_jButton1).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_upJButton).addComponent_1(this.f_downJButton)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jButtonOrder).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_fudgeItJButton).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel2).addComponent_4(this.f_columnsJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_jPanel1Layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_4(this.f_rowsJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel3).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_cellWidthJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel4).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_cellHeightJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jButton2).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_1(this.f_jLabel5).addPreferredGap_3(LayoutStyle.f_ComponentPlacement.f_RELATED, GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE).addComponent_4(this.f_cellRatioJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addGap_3(7, 7, 7).addComponent_1(this.f_jLabel6).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_avgRatioJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addGap_3(66, 66, 66)))
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addComponent_4(this.f_jScrollPane1, GroupLayout.f_PREFERRED_SIZE, 84, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_jPanel1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addComponent_4(this.f_jScrollPane2, GroupLayout.f_DEFAULT_SIZE, 527, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_2(GroupLayout.f_Alignment.f_TRAILING, l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_TRAILING).addComponent_5(this.f_jPanel1, GroupLayout.f_Alignment.f_LEADING, 0, 445, Short.f_MAX_VALUE).addComponent_5(this.f_jScrollPane2, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 445, Short.f_MAX_VALUE).addComponent_5(this.f_jScrollPane1, GroupLayout.f_Alignment.f_LEADING, GroupLayout.f_DEFAULT_SIZE, 445, Short.f_MAX_VALUE)).addContainerGap_0()))
    }
    jButton2ActionPerformed_1(l_evt) {
        this.updateOnPropertiesChange_0()
    }
    columnsJTextFieldKeyPressed_1(l_evt) {
    }
    columnsJTextFieldKeyTyped_1(l_evt) {
    }
    columnsJTextFieldPropertyChange_1(l_evt) {
    }
    fudgeItJButtonActionPerformed_1(l_evt) {
        this.updateImageWithFudgedImages_0()
    }
    cellHeightJTextFieldActionPerformed_1(l_evt) {
        this.updateOnPropertiesChange_0()
    }
    cellWidthJTextFieldActionPerformed_1(l_evt) {
        this.updateOnPropertiesChange_0()
    }
    columnsJTextFieldActionPerformed_1(l_evt) {
        this.updateOnPropertiesChange_0()
    }
    rowsJTextFieldActionPerformed_1(l_evt) {
        this.updateOnPropertiesChange_0()
    }
    jButton1ActionPerformed_1(l_evt) {
        try {
            l_fileArray := this.f_imageProcessorInput.getFiles_0()
            l_file := l_fileArray[1]
            l_filePath := l_file.getAbsolutePath_0()
            l_extensionIndex := l_filePath.indexOf_1(this.f_imageStrings.f_PNG_EXTENSION)
            l_filePath := StringMaker().jinit_StringMaker_0().append_1(l_filePath.substring_2(0, l_extensionIndex)).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).appendint_1(JR.d2i(this.f_imageUnifierProperties.getColumns_0())).append_1("_By_").appendint_1(JR.d2i(this.f_imageUnifierProperties.getRows_0())).append_1("_Unified").append_1(this.f_imageStrings.f_PNG_EXTENSION).toString_0()
            this.f_logUtil.putF_3(("New File Path: " . l_filePath), this, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_outputFile := JFile().jinit_JFile_1(l_filePath)
            ImagePersistanceUtil.getInstance_0().saveWithBatik_2(FileWrapperUtil.wrapFile_1(l_outputFile), this.f_result)
        } catch Any as jcaughtN87004e {
            jcaughtN87004 := JR.caught(jcaughtN87004e)
            if (JR.instanceOf(jcaughtN87004, "Exception")) {
                l_e := jcaughtN87004
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "jButton1ActionPerformed", l_e)
            } else {
                throw jcaughtN87004
            }
        }
    }
    downJButtonActionPerformed_1(l_evt) {
        l_index := this.f_imageJList.getSelectedIndex_0()
        l_defaultListModel := this.f_imageJList.getModel_0()
        if (((l_index >= 0) && (JR.i32(l_index + 1) < l_defaultListModel.size_0()))) {
            l_indexedImageIcon := l_defaultListModel.remove_1(l_index)
            l_defaultListModel.insertElementAt_2(l_indexedImageIcon, JR.i32(l_index + 1))
            this.f_imageJList.setSelectedIndex_1(JR.i32(l_index + 1))
            this.updateImage_0()
        }
    }
    upJButtonActionPerformed_1(l_evt) {
        l_index := this.f_imageJList.getSelectedIndex_0()
        if ((l_index > 0)) {
            l_defaultListModel := this.f_imageJList.getModel_0()
            l_indexedImageIcon := l_defaultListModel.remove_1(l_index)
            l_defaultListModel.insertElementAt_2(l_indexedImageIcon, JR.i32(l_index - 1))
            this.f_imageJList.setSelectedIndex_1(JR.i32(l_index - 1))
            this.updateImage_0()
        }
    }
    jButtonOrderActionPerformed_1(l_evt) {
        l_defaultListModel := this.f_imageJList.getModel_0()
        l_size := l_defaultListModel.size_0()
        l_last := JR.i32(l_size - 1)
        l_index := l_last
        jforN88743 := true
        while ((jforN88743 ? (jforN88743 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_indexedImageIcon := l_defaultListModel.remove_1(l_last)
            l_defaultListModel.insertElementAt_2(l_indexedImageIcon, JR.i32(l_last - l_index))
        }
        if ((l_size > 0)) {
            this.f_imageJList.setSelectedIndex_1(0)
            this.updateImage_0()
        }
    }
    getImageProcessorInput_0() {
        return this.f_imageProcessorInput
    }
    setImageProcessorInput_1(l_imageProcessorInput) {
        this.f_imageProcessorInput := l_imageProcessorInput
        this.init_0()
    }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton1ActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.upJButtonActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.downJButtonActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.fudgeItJButtonActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.columnsJTextFieldActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 extends JObject {
    static jinterfaces := " PropertyChangeListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        propertyChange_1(l_evt) {
            this.f_jouter.columnsJTextFieldPropertyChange_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 extends KeyAdapter {
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1(l_jouter) {
            this.jinit_KeyAdapter_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        keyPressed_1(l_evt) {
            this.f_jouter.columnsJTextFieldKeyPressed_1(l_evt)
        }
        keyTyped_1(l_evt) {
            this.f_jouter.columnsJTextFieldKeyTyped_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.rowsJTextFieldActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.cellWidthJTextFieldActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.cellHeightJTextFieldActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton2ActionPerformed_1(l_evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12() {
    }
        jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButtonOrderActionPerformed_1(l_evt)
        }
}


