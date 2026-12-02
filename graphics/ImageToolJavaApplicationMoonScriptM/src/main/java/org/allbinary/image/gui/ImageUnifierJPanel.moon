-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
ImageUnifierJPanel = {}
package.loaded['org.allbinary.image.gui.ImageUnifierJPanel'] = ImageUnifierJPanel
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
BufferedImage = java_lazy('java.awt.image.BufferedImage')
File = java_lazy('java.io.File')
DefaultListModel = java_lazy('javax.swing.DefaultListModel')
ImageIcon = java_lazy('javax.swing.ImageIcon')
Icon = java_lazy('javax.swing.Icon')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ImagePersistanceUtil = java_lazy('org.allbinary.media.image.ImagePersistanceUtil')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ImageStrings = java_lazy('org.allbinary.media.image.ImageStrings')
ImageUnifierCell = java_lazy('org.allbinary.media.image.ImageUnifierCell')
ImageUnifierProperties = java_lazy('org.allbinary.media.image.ImageUnifierProperties')
ImageUnifierUtil = java_lazy('org.allbinary.media.image.ImageUnifierUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
ImagesRatioUtil = java_lazy('org.allbinary.media.image.ImagesRatioUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
KeyAdapter = java_lazy('java.awt.event.KeyAdapter')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
PropertyChangeEvent = java_lazy('java.beans.PropertyChangeEvent')
PropertyChangeListener = java_lazy('java.beans.PropertyChangeListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ImageIconUnique = java_lazy('org.allbinary.image.gui.ImageIconUnique')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
ImageUnifierJPanel.__index = ImageUnifierJPanel
ImageUnifierJPanel.className = 'ImageUnifierJPanel'
ImageUnifierJPanel.javaClassName = 'org.allbinary.image.gui.ImageUnifierJPanel'
setmetatable(ImageUnifierJPanel, {__index: JPanel})
ImageUnifierJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
ImageUnifierJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
ImageUnifierJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageStrings = ImageStrings.getInstance()
  self.imagesRatioUtil = ImagesRatioUtil.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.icon == nil
    self.icon = nil
  if self.imageUnifierProperties == nil
    self.imageUnifierProperties = nil
  if self.result == nil
    self.result = nil
  self.isImageFillIn = true
  if self.avgRatioJTextField == nil
    self.avgRatioJTextField = nil
  if self.cellHeightJTextField == nil
    self.cellHeightJTextField = nil
  if self.cellRatioJTextField == nil
    self.cellRatioJTextField = nil
  if self.cellWidthJTextField == nil
    self.cellWidthJTextField = nil
  if self.columnsJTextField == nil
    self.columnsJTextField = nil
  if self.downJButton == nil
    self.downJButton = nil
  if self.fudgeItJButton == nil
    self.fudgeItJButton = nil
  if self.imageJList == nil
    self.imageJList = nil
  if self.jButton1 == nil
    self.jButton1 = nil
  if self.jButton2 == nil
    self.jButton2 = nil
  if self.jButtonOrder == nil
    self.jButtonOrder = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jLabel4 == nil
    self.jLabel4 = nil
  if self.jLabel5 == nil
    self.jLabel5 = nil
  if self.jLabel6 == nil
    self.jLabel6 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.jScrollPane1 == nil
    self.jScrollPane1 = nil
  if self.jScrollPane2 == nil
    self.jScrollPane2 = nil
  if self.rowsJTextField == nil
    self.rowsJTextField = nil
  if self.upJButton == nil
    self.upJButton = nil
  return
ImageUnifierJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  ImageUnifierJPanel._init_fields(self)
  self\initComponents()
  self\setImageProcessorInput(imageProcessorInput)
  return self
ImageUnifierJPanel.new = (...) ->
  self = setmetatable({}, ImageUnifierJPanel)
  ImageUnifierJPanel._jinit(self, ...)
  return self
ImageUnifierJPanel.init = =>
  jm_fn_3 = ->
    imageProcessorInput = self\getImageProcessorInput()
    bufferedImageArray = imageProcessorInput\getBufferedImageArray()
    self.icon = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    defaultListModel = DefaultListModel.new()
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      width = bufferedImageArray[index + 1]\getWidth()
      height = bufferedImageArray[index + 1]\getHeight()
      newWidth = 52
      oldRatio = width / height
      newHeight = java_int(((newWidth + 0.0) / oldRatio))
      iconBufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[index + 1], newWidth, newHeight, true)
      self.icon[index + 1] = ImageIconUnique.new(iconBufferedImage, index)
      defaultListModel\addElement(self.icon[index + 1])
    self.imageJList\setModel(defaultListModel)
    self\updateOnPropertiesChange()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
java_overload(ImageUnifierJPanel, 'init', 0)
ImageUnifierJPanel.updateImage_j0 = =>
  jm_fn_4 = ->
    bufferedImageArray = self\getImageProcessorInput()\getBufferedImageArray()
    tempBufferedImageArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      indexedImageIcon = self.imageJList\getModel()\getElementAt(index)
      bufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[indexedImageIcon\getId() + 1], self.imageUnifierProperties\getImageUnifierCell()\getWidth(), self.imageUnifierProperties\getImageUnifierCell()\getHeight(), false)
      tempBufferedImageArray[index + 1] = bufferedImage
    totalImages = self.imageUnifierProperties\getRows() * self.imageUnifierProperties\getColumns()
    averageRatio = self.imagesRatioUtil\getAverage(tempBufferedImageArray, totalImages)
    averageRatioString = tostring(averageRatio)
    if (#averageRatioString) > 4
      averageRatioString = string.sub(averageRatioString, (0) + 1, 4)
    self.avgRatioJTextField\setText(averageRatioString)
    self.fudgeItJButton\setEnabled(false)
    if not (self.imagesRatioUtil\isEqual(tempBufferedImageArray, totalImages))
      if self.isImageFillIn
        self.fudgeItJButton\setEnabled(true)
    self\updateImage(tempBufferedImageArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updateImage', e)
  return
ImageUnifierJPanel.updateImageWithFudgedImages = =>
  jm_fn_5 = ->
    bufferedImageArray = self\getImageProcessorInput()\getBufferedImageArray()
    tempBufferedImageArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      indexedImageIcon = self.imageJList\getModel()\getElementAt(index)
      bufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[indexedImageIcon\getId() + 1], self.imageUnifierProperties\getImageUnifierCell()\getWidth(), self.imageUnifierProperties\getImageUnifierCell()\getHeight(), false)
      tempBufferedImageArray[index + 1] = bufferedImage
    totalImages = self.imageUnifierProperties\getRows() * self.imageUnifierProperties\getColumns()
    averageRatio = self.imagesRatioUtil\getAverage(tempBufferedImageArray, totalImages)
    fudgedBufferedImageArray = self.imagesRatioUtil\fudge(tempBufferedImageArray, totalImages, averageRatio)
    self\updateImage(fudgedBufferedImageArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updateImageWithFudgedImages', e)
  return
java_overload(ImageUnifierJPanel, 'updateImageWithFudgedImages', 0)
ImageUnifierJPanel.updateImage_j1 = (tempBufferedImageArray) =>
  self.result = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, self.imageUnifierProperties)
  image = ImageIcon.new(self.result)
  label = JLabel.new(image)
  self.jScrollPane2\getViewport()\add(label)
  self\updateUI()
  return
ImageUnifierJPanel.updateImage = (...) =>
  count = select('#', ...)
  if count == 0
    return self\updateImage_j0(...)
  if count == 1
    return self\updateImage_j1(...)
  parent = getmetatable(ImageUnifierJPanel).__index
  if parent.updateImage
    return parent.updateImage(self, ...)
  error('No method updateImage takes ' .. count .. ' arguments')
  return
ImageUnifierJPanel.updateImage__jdispatcher = ImageUnifierJPanel.updateImage
ImageUnifierJPanel.updateOnPropertiesChange = =>
  if self.rowsJTextField\getText()\length() > 0 and self.columnsJTextField\getText()\length() > 0 and self.cellWidthJTextField\getText()\length() > 0 and self.cellHeightJTextField\getText()\length() > 0
    self.imageUnifierProperties = ImageUnifierProperties.new()
    self.imageUnifierProperties\setRows(self.rowsJTextField\getText())
    self.imageUnifierProperties\setColumns(self.columnsJTextField\getText())
    imageUnifierCell = ImageUnifierCell.new(self.cellWidthJTextField\getText(), self.cellHeightJTextField\getText())
    self.imageUnifierProperties\setImageUnifierCell(imageUnifierCell)
    cellRatio = ((imageUnifierCell\getWidth() + 0.0) / imageUnifierCell\getHeight())
    cellRatioString = tostring(cellRatio)
    if (#cellRatioString) > 4
      cellRatioString = string.sub(cellRatioString, (0) + 1, 4)
    self.cellRatioJTextField\setText(cellRatioString)
    self\updateImage()
  return
java_overload(ImageUnifierJPanel, 'updateOnPropertiesChange', 0)
ImageUnifierJPanel.initComponents = =>
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  self.jScrollPane1 = JScrollPane.new()
  self.imageJList = JList.new()
  self.jScrollPane2 = JScrollPane.new()
  self.jPanel1 = JPanel.new()
  self.jButton1 = JButton.new()
  self.upJButton = JButton.new()
  self.downJButton = JButton.new()
  self.fudgeItJButton = JButton.new()
  self.jLabel2 = JLabel.new()
  self.columnsJTextField = JTextField.new()
  self.jLabel1 = JLabel.new()
  self.rowsJTextField = JTextField.new()
  self.jLabel3 = JLabel.new()
  self.cellWidthJTextField = JTextField.new()
  self.jLabel4 = JLabel.new()
  self.cellHeightJTextField = JTextField.new()
  self.jLabel5 = JLabel.new()
  self.cellRatioJTextField = JTextField.new()
  self.jLabel6 = JLabel.new()
  self.avgRatioJTextField = JTextField.new()
  self.jButton2 = JButton.new()
  self.jButtonOrder = JButton.new()
  self\setMinimumSize(Dimension.new(500, 375))
  self\setPreferredSize(Dimension.new(0, 0))
  self.imageJList\setMinimumSize(Dimension.new(50, 0))
  self.jScrollPane1\setViewportView(self.imageJList)
  self.jButton1\setText('Save')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.jButton1\addActionListener((jm_fn_6)())
  self.upJButton\setText('Up')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.upJButtonActionPerformed and self or java_outer_self)\upJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9)
    return o
  self.upJButton\addActionListener((jm_fn_8)())
  self.downJButton\setText('Down')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.downJButtonActionPerformed and self or java_outer_self)\downJButtonActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11)
    return o
  self.downJButton\addActionListener((jm_fn_10)())
  self.fudgeItJButton\setText('Fudge It!')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fudgeItJButtonActionPerformed and self or java_outer_self)\fudgeItJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13)
    return o
  self.fudgeItJButton\addActionListener((jm_fn_12)())
  self.jLabel2\setText('Columns:')
  self.columnsJTextField\setText(commonPhoneStrings.TWO)
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.columnsJTextFieldActionPerformed and self or java_outer_self)\columnsJTextFieldActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15)
    return o
  self.columnsJTextField\addActionListener((jm_fn_14)())
  jm_fn_16 = ->
    java_outer_self = self
    o = PropertyChangeListener.new and PropertyChangeListener.new() or setmetatable({}, {__index: PropertyChangeListener})
    o.propertyChange = (evt) =>
      (self.columnsJTextFieldPropertyChange and self or java_outer_self)\columnsJTextFieldPropertyChange(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PropertyChangeEvent'))
    java_overload(o, 'propertyChange', 1, jm_fn_17)
    return o
  self.columnsJTextField\addPropertyChangeListener((jm_fn_16)())
  jm_fn_18 = ->
    java_outer_self = self
    o = KeyAdapter.new and KeyAdapter.new() or setmetatable({}, {__index: KeyAdapter})
    o.keyPressed = (evt) =>
      (self.columnsJTextFieldKeyPressed and self or java_outer_self)\columnsJTextFieldKeyPressed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyPressed', 1, jm_fn_19)
    o.keyTyped = (evt) =>
      (self.columnsJTextFieldKeyTyped and self or java_outer_self)\columnsJTextFieldKeyTyped(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyTyped', 1, jm_fn_20)
    return o
  self.columnsJTextField\addKeyListener((jm_fn_18)())
  self.jLabel1\setText('Rows:')
  self.rowsJTextField\setText(commonPhoneStrings.TWO)
  jm_fn_21 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.rowsJTextFieldActionPerformed and self or java_outer_self)\rowsJTextFieldActionPerformed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_22)
    return o
  self.rowsJTextField\addActionListener((jm_fn_21)())
  self.jLabel3\setText('Cell Width:')
  self.cellWidthJTextField\setText('200')
  jm_fn_23 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.cellWidthJTextFieldActionPerformed and self or java_outer_self)\cellWidthJTextFieldActionPerformed(evt)
      return
    jm_fn_24 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_24)
    return o
  self.cellWidthJTextField\addActionListener((jm_fn_23)())
  self.jLabel4\setText('Cell Height:')
  self.cellHeightJTextField\setText('150')
  jm_fn_25 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.cellHeightJTextFieldActionPerformed and self or java_outer_self)\cellHeightJTextFieldActionPerformed(evt)
      return
    jm_fn_26 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_26)
    return o
  self.cellHeightJTextField\addActionListener((jm_fn_25)())
  self.jLabel5\setText('Cell Ratio:')
  self.cellRatioJTextField\setEditable(false)
  self.jLabel6\setText('Avg Image Ratio:')
  self.avgRatioJTextField\setEditable(false)
  self.jButton2\setText(self.commonStrings.UPDATE)
  jm_fn_27 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton2ActionPerformed and self or java_outer_self)\jButton2ActionPerformed(evt)
      return
    jm_fn_28 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_28)
    return o
  self.jButton2\addActionListener((jm_fn_27)())
  self.jButtonOrder\setText('Order')
  jm_fn_29 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButtonOrderActionPerformed and self or java_outer_self)\jButtonOrderActionPerformed(evt)
      return
    jm_fn_30 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_30)
    return o
  self.jButtonOrder\addActionListener((jm_fn_29)())
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, jPanel1Layout\createSequentialGroup()\addContainerGap()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.jButton1, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.upJButton, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 10, require('java.lang.Short').MAX_VALUE)\addComponent(self.downJButton, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE))\addComponent(self.fudgeItJButton, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel3)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE))\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE))\addComponent(self.avgRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jLabel6, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jLabel5, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellHeightJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellWidthJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jButton2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel2)\addComponent(self.jLabel1))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.rowsJTextField, GroupLayout.DEFAULT_SIZE, 103, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.columnsJTextField, GroupLayout.DEFAULT_SIZE, 102, require('java.lang.Short').MAX_VALUE)\addGap(1, 1, 1))))\addComponent(self.jButtonOrder, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE))\addContainerGap()))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addContainerGap()\addComponent(self.jButton1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.upJButton)\addComponent(self.downJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jButtonOrder)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.fudgeItJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel2)\addComponent(self.columnsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.rowsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.cellWidthJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel4)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.cellHeightJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jButton2)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel5)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(7, 7, 7)\addComponent(self.jLabel6)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.avgRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(66, 66, 66)))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jScrollPane2, GroupLayout.DEFAULT_SIZE, 527, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.jPanel1, GroupLayout.Alignment.LEADING, 0, 445, require('java.lang.Short').MAX_VALUE)\addComponent(self.jScrollPane2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, require('java.lang.Short').MAX_VALUE)\addComponent(self.jScrollPane1, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, require('java.lang.Short').MAX_VALUE))\addContainerGap()))
  return
java_overload(ImageUnifierJPanel, 'initComponents', 0)
ImageUnifierJPanel.jButton2ActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButton2ActionPerformed', 1, jm_fn_31)
ImageUnifierJPanel.columnsJTextFieldKeyPressed = (evt) =>
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldKeyPressed', 1, jm_fn_32)
ImageUnifierJPanel.columnsJTextFieldKeyTyped = (evt) =>
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldKeyTyped', 1, jm_fn_33)
ImageUnifierJPanel.columnsJTextFieldPropertyChange = (evt) =>
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PropertyChangeEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldPropertyChange', 1, jm_fn_34)
ImageUnifierJPanel.fudgeItJButtonActionPerformed = (evt) =>
  self\updateImageWithFudgedImages()
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'fudgeItJButtonActionPerformed', 1, jm_fn_35)
ImageUnifierJPanel.cellHeightJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'cellHeightJTextFieldActionPerformed', 1, jm_fn_36)
ImageUnifierJPanel.cellWidthJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'cellWidthJTextFieldActionPerformed', 1, jm_fn_37)
ImageUnifierJPanel.columnsJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldActionPerformed', 1, jm_fn_38)
ImageUnifierJPanel.rowsJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'rowsJTextFieldActionPerformed', 1, jm_fn_39)
ImageUnifierJPanel.jButton1ActionPerformed = (evt) =>
  jm_fn_40 = ->
    fileArray = self.imageProcessorInput\getFiles()
    file = fileArray[1]
    filePath = file\getAbsolutePath()
    extensionIndex = ((string.find(filePath, self.imageStrings.PNG_EXTENSION, 1, true) or 0) - 1)
    filePath = tostring(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(CommonSeps.getInstance().UNDERSCORE)\appendint(java_int(self.imageUnifierProperties\getColumns()))\append('_By_')\appendint(java_int(self.imageUnifierProperties\getRows()))\append('_Unified')\append(self.imageStrings.PNG_EXTENSION))
    self.logUtil\putF(require('allbinary_java').to_string('New File Path: ') .. require('allbinary_java').to_string(filePath), self, StringUtil.getInstance().EMPTY_STRING)
    outputFile = File.new(filePath)
    ImagePersistanceUtil.getInstance()\saveWithBatik(FileWrapperUtil.wrapFile(outputFile), self.result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_40)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'jButton1ActionPerformed', e)
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButton1ActionPerformed', 1, jm_fn_41)
ImageUnifierJPanel.downJButtonActionPerformed = (evt) =>
  index = self.imageJList\getSelectedIndex()
  defaultListModel = self.imageJList\getModel()
  if index >= 0 and index + 1 < defaultListModel\size()
    indexedImageIcon = defaultListModel\remove(index)
    defaultListModel\insertElementAt(indexedImageIcon, index + 1)
    self.imageJList\setSelectedIndex(index + 1)
    self\updateImage()
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'downJButtonActionPerformed', 1, jm_fn_42)
ImageUnifierJPanel.upJButtonActionPerformed = (evt) =>
  index = self.imageJList\getSelectedIndex()
  if index > 0
    defaultListModel = self.imageJList\getModel()
    indexedImageIcon = defaultListModel\remove(index)
    defaultListModel\insertElementAt(indexedImageIcon, index - 1)
    self.imageJList\setSelectedIndex(index - 1)
    self\updateImage()
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'upJButtonActionPerformed', 1, jm_fn_43)
ImageUnifierJPanel.jButtonOrderActionPerformed = (evt) =>
  defaultListModel = self.imageJList\getModel()
  size = defaultListModel\size()
  last = size - 1
  for index = last, 0, -1
    indexedImageIcon = defaultListModel\remove(last)
    defaultListModel\insertElementAt(indexedImageIcon, last - index)
  if size > 0
    self.imageJList\setSelectedIndex(0)
    self\updateImage()
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButtonOrderActionPerformed', 1, jm_fn_44)
ImageUnifierJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(ImageUnifierJPanel, 'getImageProcessorInput', 0)
ImageUnifierJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  self\init()
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(ImageUnifierJPanel, 'setImageProcessorInput', 1, jm_fn_45)
return ImageUnifierJPanel

