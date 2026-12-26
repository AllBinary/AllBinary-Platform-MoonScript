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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
ImageUnifierJPanel.__index = ImageUnifierJPanel
ImageUnifierJPanel.className = 'ImageUnifierJPanel'
ImageUnifierJPanel.javaClassName = 'org.allbinary.image.gui.ImageUnifierJPanel'
setmetatable(ImageUnifierJPanel, {__index: JPanel})
ImageUnifierJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
ImageUnifierJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
ImageUnifierJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageUnifierJPanel = CommonStrings.getInstance()
  self.imageStrings_pImageUnifierJPanel = ImageStrings.getInstance()
  self.imagesRatioUtil_pImageUnifierJPanel = ImagesRatioUtil.getInstance()
  if self.imageProcessorInput_pImageUnifierJPanel == nil
    self.imageProcessorInput_pImageUnifierJPanel = nil
  if self.icon_pImageUnifierJPanel == nil
    self.icon_pImageUnifierJPanel = nil
  if self.imageUnifierProperties_pImageUnifierJPanel == nil
    self.imageUnifierProperties_pImageUnifierJPanel = nil
  if self.result_pImageUnifierJPanel == nil
    self.result_pImageUnifierJPanel = nil
  self.isImageFillIn_pImageUnifierJPanel = true
  if self.avgRatioJTextField_pImageUnifierJPanel == nil
    self.avgRatioJTextField_pImageUnifierJPanel = nil
  if self.cellHeightJTextField_pImageUnifierJPanel == nil
    self.cellHeightJTextField_pImageUnifierJPanel = nil
  if self.cellRatioJTextField_pImageUnifierJPanel == nil
    self.cellRatioJTextField_pImageUnifierJPanel = nil
  if self.cellWidthJTextField_pImageUnifierJPanel == nil
    self.cellWidthJTextField_pImageUnifierJPanel = nil
  if self.columnsJTextField_pImageUnifierJPanel == nil
    self.columnsJTextField_pImageUnifierJPanel = nil
  if self.downJButton_pImageUnifierJPanel == nil
    self.downJButton_pImageUnifierJPanel = nil
  if self.fudgeItJButton_pImageUnifierJPanel == nil
    self.fudgeItJButton_pImageUnifierJPanel = nil
  if self.imageJList_pImageUnifierJPanel == nil
    self.imageJList_pImageUnifierJPanel = nil
  if self.jButton1_pImageUnifierJPanel == nil
    self.jButton1_pImageUnifierJPanel = nil
  if self.jButton2_pImageUnifierJPanel == nil
    self.jButton2_pImageUnifierJPanel = nil
  if self.jButtonOrder_pImageUnifierJPanel == nil
    self.jButtonOrder_pImageUnifierJPanel = nil
  if self.jLabel1_pImageUnifierJPanel == nil
    self.jLabel1_pImageUnifierJPanel = nil
  if self.jLabel2_pImageUnifierJPanel == nil
    self.jLabel2_pImageUnifierJPanel = nil
  if self.jLabel3_pImageUnifierJPanel == nil
    self.jLabel3_pImageUnifierJPanel = nil
  if self.jLabel4_pImageUnifierJPanel == nil
    self.jLabel4_pImageUnifierJPanel = nil
  if self.jLabel5_pImageUnifierJPanel == nil
    self.jLabel5_pImageUnifierJPanel = nil
  if self.jLabel6_pImageUnifierJPanel == nil
    self.jLabel6_pImageUnifierJPanel = nil
  if self.jPanel1_pImageUnifierJPanel == nil
    self.jPanel1_pImageUnifierJPanel = nil
  if self.jScrollPane1_pImageUnifierJPanel == nil
    self.jScrollPane1_pImageUnifierJPanel = nil
  if self.jScrollPane2_pImageUnifierJPanel == nil
    self.jScrollPane2_pImageUnifierJPanel = nil
  if self.rowsJTextField_pImageUnifierJPanel == nil
    self.rowsJTextField_pImageUnifierJPanel = nil
  if self.upJButton_pImageUnifierJPanel == nil
    self.upJButton_pImageUnifierJPanel = nil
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
    self.icon_pImageUnifierJPanel = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    defaultListModel = DefaultListModel.new()
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      width = (bufferedImageArray[index + 1]\getWidth() + 0.0)
      height = (bufferedImageArray[index + 1]\getHeight() + 0.0)
      newWidth = 52
      oldRatio = width / height
      newHeight = java_int(((newWidth + 0.0) / oldRatio))
      iconBufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[index + 1], newWidth, newHeight, true)
      self.icon_pImageUnifierJPanel[index + 1] = ImageIconUnique.new(iconBufferedImage, index)
      defaultListModel\addElement(self.icon_pImageUnifierJPanel[index + 1])
    self.imageJList_pImageUnifierJPanel\setModel(defaultListModel)
    self\updateOnPropertiesChange()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageUnifierJPanel.EXCEPTION, self, self.commonStrings_pImageUnifierJPanel.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(ImageUnifierJPanel, 'init', 0, nil, '')
ImageUnifierJPanel.updateImage_j0 = =>
  jm_fn_4 = ->
    bufferedImageArray = self\getImageProcessorInput()\getBufferedImageArray()
    tempBufferedImageArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      indexedImageIcon = self.imageJList_pImageUnifierJPanel\getModel()\getElementAt(index)
      bufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[indexedImageIcon\getId() + 1], self.imageUnifierProperties_pImageUnifierJPanel\getImageUnifierCell()\getWidth(), self.imageUnifierProperties_pImageUnifierJPanel\getImageUnifierCell()\getHeight(), false)
      tempBufferedImageArray[index + 1] = bufferedImage
    totalImages = (((self.imageUnifierProperties_pImageUnifierJPanel\getRows() * self.imageUnifierProperties_pImageUnifierJPanel\getColumns()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    averageRatio = self.imagesRatioUtil_pImageUnifierJPanel\getAverage(tempBufferedImageArray, totalImages)
    averageRatioString = require('allbinary_java').to_string(averageRatio)
    if (#averageRatioString) > 4
      averageRatioString = string.sub(averageRatioString, (0) + 1, 4)
    self.avgRatioJTextField_pImageUnifierJPanel\setText(averageRatioString)
    self.fudgeItJButton_pImageUnifierJPanel\setEnabled(false)
    if not (self.imagesRatioUtil_pImageUnifierJPanel\isEqual(tempBufferedImageArray, totalImages))
      if self.isImageFillIn_pImageUnifierJPanel
        self.fudgeItJButton_pImageUnifierJPanel\setEnabled(true)
    self\updateImage(tempBufferedImageArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageUnifierJPanel.EXCEPTION, self, 'updateImage', e)
  if not try_ok
    error(try_error, 0)
  return
ImageUnifierJPanel.updateImageWithFudgedImages = =>
  jm_fn_5 = ->
    bufferedImageArray = self\getImageProcessorInput()\getBufferedImageArray()
    tempBufferedImageArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
    for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
      indexedImageIcon = self.imageJList_pImageUnifierJPanel\getModel()\getElementAt(index)
      bufferedImage = ImageUtil.getInstance()\createBufferedImage(bufferedImageArray[indexedImageIcon\getId() + 1], self.imageUnifierProperties_pImageUnifierJPanel\getImageUnifierCell()\getWidth(), self.imageUnifierProperties_pImageUnifierJPanel\getImageUnifierCell()\getHeight(), false)
      tempBufferedImageArray[index + 1] = bufferedImage
    totalImages = (((self.imageUnifierProperties_pImageUnifierJPanel\getRows() * self.imageUnifierProperties_pImageUnifierJPanel\getColumns()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    averageRatio = self.imagesRatioUtil_pImageUnifierJPanel\getAverage(tempBufferedImageArray, totalImages)
    fudgedBufferedImageArray = self.imagesRatioUtil_pImageUnifierJPanel\fudge(tempBufferedImageArray, totalImages, averageRatio)
    self\updateImage(fudgedBufferedImageArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageUnifierJPanel.EXCEPTION, self, 'updateImageWithFudgedImages', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(ImageUnifierJPanel, 'updateImageWithFudgedImages', 0, nil, '')
ImageUnifierJPanel.updateImage_j1 = (tempBufferedImageArray) =>
  self.result_pImageUnifierJPanel = ImageUnifierUtil.getInstance()\getImage(tempBufferedImageArray, self.imageUnifierProperties_pImageUnifierJPanel)
  image = ImageIcon.new(self.result_pImageUnifierJPanel)
  label = JLabel.new(image)
  self.jScrollPane2_pImageUnifierJPanel\getViewport()\add(label)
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
  if self.rowsJTextField_pImageUnifierJPanel\getText()\length() > 0 and self.columnsJTextField_pImageUnifierJPanel\getText()\length() > 0 and self.cellWidthJTextField_pImageUnifierJPanel\getText()\length() > 0 and self.cellHeightJTextField_pImageUnifierJPanel\getText()\length() > 0
    self.imageUnifierProperties_pImageUnifierJPanel = ImageUnifierProperties.new()
    self.imageUnifierProperties_pImageUnifierJPanel\setRows(self.rowsJTextField_pImageUnifierJPanel\getText())
    self.imageUnifierProperties_pImageUnifierJPanel\setColumns(self.columnsJTextField_pImageUnifierJPanel\getText())
    imageUnifierCell = ImageUnifierCell.new(self.cellWidthJTextField_pImageUnifierJPanel\getText(), self.cellHeightJTextField_pImageUnifierJPanel\getText())
    self.imageUnifierProperties_pImageUnifierJPanel\setImageUnifierCell(imageUnifierCell)
    cellRatio = ((imageUnifierCell\getWidth() + 0.0) / (imageUnifierCell\getHeight() + 0.0))
    cellRatioString = require('allbinary_java').to_string(cellRatio)
    if (#cellRatioString) > 4
      cellRatioString = string.sub(cellRatioString, (0) + 1, 4)
    self.cellRatioJTextField_pImageUnifierJPanel\setText(cellRatioString)
    self\updateImage()
  return
java_overload(ImageUnifierJPanel, 'updateOnPropertiesChange', 0, nil, '')
ImageUnifierJPanel.initComponents = =>
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  self.jScrollPane1_pImageUnifierJPanel = JScrollPane.new()
  self.imageJList_pImageUnifierJPanel = JList.new()
  self.jScrollPane2_pImageUnifierJPanel = JScrollPane.new()
  self.jPanel1_pImageUnifierJPanel = JPanel.new()
  self.jButton1_pImageUnifierJPanel = JButton.new()
  self.upJButton_pImageUnifierJPanel = JButton.new()
  self.downJButton_pImageUnifierJPanel = JButton.new()
  self.fudgeItJButton_pImageUnifierJPanel = JButton.new()
  self.jLabel2_pImageUnifierJPanel = JLabel.new()
  self.columnsJTextField_pImageUnifierJPanel = JTextField.new()
  self.jLabel1_pImageUnifierJPanel = JLabel.new()
  self.rowsJTextField_pImageUnifierJPanel = JTextField.new()
  self.jLabel3_pImageUnifierJPanel = JLabel.new()
  self.cellWidthJTextField_pImageUnifierJPanel = JTextField.new()
  self.jLabel4_pImageUnifierJPanel = JLabel.new()
  self.cellHeightJTextField_pImageUnifierJPanel = JTextField.new()
  self.jLabel5_pImageUnifierJPanel = JLabel.new()
  self.cellRatioJTextField_pImageUnifierJPanel = JTextField.new()
  self.jLabel6_pImageUnifierJPanel = JLabel.new()
  self.avgRatioJTextField_pImageUnifierJPanel = JTextField.new()
  self.jButton2_pImageUnifierJPanel = JButton.new()
  self.jButtonOrder_pImageUnifierJPanel = JButton.new()
  self\setMinimumSize(Dimension.new(500, 375))
  self\setPreferredSize(Dimension.new(0, 0))
  self.imageJList_pImageUnifierJPanel\setMinimumSize(Dimension.new(50, 0))
  self.jScrollPane1_pImageUnifierJPanel\setViewportView(self.imageJList_pImageUnifierJPanel)
  self.jButton1_pImageUnifierJPanel\setText('Save')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButton1_pImageUnifierJPanel\addActionListener((jm_fn_6)())
  self.upJButton_pImageUnifierJPanel\setText('Up')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.upJButtonActionPerformed and self or java_outer_self)\upJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.upJButton_pImageUnifierJPanel\addActionListener((jm_fn_8)())
  self.downJButton_pImageUnifierJPanel\setText('Down')
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.downJButtonActionPerformed and self or java_outer_self)\downJButtonActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.downJButton_pImageUnifierJPanel\addActionListener((jm_fn_10)())
  self.fudgeItJButton_pImageUnifierJPanel\setText('Fudge It!')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.fudgeItJButtonActionPerformed and self or java_outer_self)\fudgeItJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.fudgeItJButton_pImageUnifierJPanel\addActionListener((jm_fn_12)())
  self.jLabel2_pImageUnifierJPanel\setText('Columns:')
  self.columnsJTextField_pImageUnifierJPanel\setText(commonPhoneStrings.TWO)
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.columnsJTextFieldActionPerformed and self or java_outer_self)\columnsJTextFieldActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.columnsJTextField_pImageUnifierJPanel\addActionListener((jm_fn_14)())
  jm_fn_16 = ->
    java_outer_self = self
    o = PropertyChangeListener.new and PropertyChangeListener.new() or setmetatable({}, {__index: PropertyChangeListener})
    o.propertyChange = (evt) =>
      (self.columnsJTextFieldPropertyChange and self or java_outer_self)\columnsJTextFieldPropertyChange(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PropertyChangeEvent'))
    java_overload(o, 'propertyChange', 1, jm_fn_17, 'ClassOrInterfaceType:PropertyChangeEvent')
    return o
  self.columnsJTextField_pImageUnifierJPanel\addPropertyChangeListener((jm_fn_16)())
  jm_fn_18 = ->
    java_outer_self = self
    o = KeyAdapter.new and KeyAdapter.new() or setmetatable({}, {__index: KeyAdapter})
    o.keyPressed = (evt) =>
      (self.columnsJTextFieldKeyPressed and self or java_outer_self)\columnsJTextFieldKeyPressed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyPressed', 1, jm_fn_19, 'ClassOrInterfaceType:KeyEvent')
    o.keyTyped = (evt) =>
      (self.columnsJTextFieldKeyTyped and self or java_outer_self)\columnsJTextFieldKeyTyped(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
    java_overload(o, 'keyTyped', 1, jm_fn_20, 'ClassOrInterfaceType:KeyEvent')
    return o
  self.columnsJTextField_pImageUnifierJPanel\addKeyListener((jm_fn_18)())
  self.jLabel1_pImageUnifierJPanel\setText('Rows:')
  self.rowsJTextField_pImageUnifierJPanel\setText(commonPhoneStrings.TWO)
  jm_fn_21 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.rowsJTextFieldActionPerformed and self or java_outer_self)\rowsJTextFieldActionPerformed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_22, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.rowsJTextField_pImageUnifierJPanel\addActionListener((jm_fn_21)())
  self.jLabel3_pImageUnifierJPanel\setText('Cell Width:')
  self.cellWidthJTextField_pImageUnifierJPanel\setText('200')
  jm_fn_23 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.cellWidthJTextFieldActionPerformed and self or java_outer_self)\cellWidthJTextFieldActionPerformed(evt)
      return
    jm_fn_24 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_24, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.cellWidthJTextField_pImageUnifierJPanel\addActionListener((jm_fn_23)())
  self.jLabel4_pImageUnifierJPanel\setText('Cell Height:')
  self.cellHeightJTextField_pImageUnifierJPanel\setText('150')
  jm_fn_25 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.cellHeightJTextFieldActionPerformed and self or java_outer_self)\cellHeightJTextFieldActionPerformed(evt)
      return
    jm_fn_26 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_26, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.cellHeightJTextField_pImageUnifierJPanel\addActionListener((jm_fn_25)())
  self.jLabel5_pImageUnifierJPanel\setText('Cell Ratio:')
  self.cellRatioJTextField_pImageUnifierJPanel\setEditable(false)
  self.jLabel6_pImageUnifierJPanel\setText('Avg Image Ratio:')
  self.avgRatioJTextField_pImageUnifierJPanel\setEditable(false)
  self.jButton2_pImageUnifierJPanel\setText(self.commonStrings_pImageUnifierJPanel.UPDATE)
  jm_fn_27 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton2ActionPerformed and self or java_outer_self)\jButton2ActionPerformed(evt)
      return
    jm_fn_28 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_28, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButton2_pImageUnifierJPanel\addActionListener((jm_fn_27)())
  self.jButtonOrder_pImageUnifierJPanel\setText('Order')
  jm_fn_29 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButtonOrderActionPerformed and self or java_outer_self)\jButtonOrderActionPerformed(evt)
      return
    jm_fn_30 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_30, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.jButtonOrder_pImageUnifierJPanel\addActionListener((jm_fn_29)())
  jPanel1Layout = GroupLayout.new(self.jPanel1_pImageUnifierJPanel)
  self.jPanel1_pImageUnifierJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, jPanel1Layout\createSequentialGroup()\addContainerGap()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.jButton1_pImageUnifierJPanel, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.upJButton_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 10, require('java.lang.Short').MAX_VALUE)\addComponent(self.downJButton_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE))\addComponent(self.fudgeItJButton_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel3_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE))\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE))\addComponent(self.avgRatioJTextField_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jLabel6_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellRatioJTextField_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jLabel5_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellHeightJTextField_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellWidthJTextField_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addComponent(self.jButton2_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout\createSequentialGroup()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel2_pImageUnifierJPanel)\addComponent(self.jLabel1_pImageUnifierJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.rowsJTextField_pImageUnifierJPanel, GroupLayout.DEFAULT_SIZE, 103, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.columnsJTextField_pImageUnifierJPanel, GroupLayout.DEFAULT_SIZE, 102, require('java.lang.Short').MAX_VALUE)\addGap(1, 1, 1))))\addComponent(self.jButtonOrder_pImageUnifierJPanel, GroupLayout.DEFAULT_SIZE, 151, require('java.lang.Short').MAX_VALUE))\addContainerGap()))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addContainerGap()\addComponent(self.jButton1_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.upJButton_pImageUnifierJPanel)\addComponent(self.downJButton_pImageUnifierJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jButtonOrder_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.fudgeItJButton_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel2_pImageUnifierJPanel)\addComponent(self.columnsJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pImageUnifierJPanel)\addComponent(self.rowsJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.cellWidthJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel4_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.cellHeightJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jButton2_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel5_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.cellRatioJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(7, 7, 7)\addComponent(self.jLabel6_pImageUnifierJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.avgRatioJTextField_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(66, 66, 66)))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jScrollPane1_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1_pImageUnifierJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jScrollPane2_pImageUnifierJPanel, GroupLayout.DEFAULT_SIZE, 527, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.jPanel1_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, 0, 445, require('java.lang.Short').MAX_VALUE)\addComponent(self.jScrollPane2_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, require('java.lang.Short').MAX_VALUE)\addComponent(self.jScrollPane1_pImageUnifierJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, require('java.lang.Short').MAX_VALUE))\addContainerGap()))
  return
java_overload(ImageUnifierJPanel, 'initComponents', 0, nil, '')
ImageUnifierJPanel.jButton2ActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButton2ActionPerformed', 1, jm_fn_31, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.columnsJTextFieldKeyPressed = (evt) =>
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldKeyPressed', 1, jm_fn_32, 'ClassOrInterfaceType:KeyEvent')
ImageUnifierJPanel.columnsJTextFieldKeyTyped = (evt) =>
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldKeyTyped', 1, jm_fn_33, 'ClassOrInterfaceType:KeyEvent')
ImageUnifierJPanel.columnsJTextFieldPropertyChange = (evt) =>
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PropertyChangeEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldPropertyChange', 1, jm_fn_34, 'ClassOrInterfaceType:PropertyChangeEvent')
ImageUnifierJPanel.fudgeItJButtonActionPerformed = (evt) =>
  self\updateImageWithFudgedImages()
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'fudgeItJButtonActionPerformed', 1, jm_fn_35, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.cellHeightJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'cellHeightJTextFieldActionPerformed', 1, jm_fn_36, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.cellWidthJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'cellWidthJTextFieldActionPerformed', 1, jm_fn_37, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.columnsJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'columnsJTextFieldActionPerformed', 1, jm_fn_38, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.rowsJTextFieldActionPerformed = (evt) =>
  self\updateOnPropertiesChange()
  return
do
  jm_fn_39 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'rowsJTextFieldActionPerformed', 1, jm_fn_39, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.jButton1ActionPerformed = (evt) =>
  jm_fn_40 = ->
    fileArray = self.imageProcessorInput_pImageUnifierJPanel\getFiles()
    file = fileArray[1]
    filePath = file\getAbsolutePath()
    extensionIndex = ((string.find(filePath, self.imageStrings_pImageUnifierJPanel.PNG_EXTENSION, 1, true) or 0) - 1)
    filePath = require('allbinary_java').to_string(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(CommonSeps.getInstance().UNDERSCORE)\appendint(self.imageUnifierProperties_pImageUnifierJPanel\getColumns())\append('_By_')\appendint(self.imageUnifierProperties_pImageUnifierJPanel\getRows())\append('_Unified')\append(self.imageStrings_pImageUnifierJPanel.PNG_EXTENSION))
    self.logUtil\putF('New File Path: ' .. require('allbinary_java').to_string(filePath), self, StringUtil.getInstance().EMPTY_STRING)
    outputFile = File.new(filePath)
    ImagePersistanceUtil.getInstance()\saveWithBatik(FileWrapperUtil.wrapFile(outputFile), self.result_pImageUnifierJPanel)
    return
  try_ok, try_error, try_value = pcall(jm_fn_40)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageUnifierJPanel.EXCEPTION, self, 'jButton1ActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_41 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButton1ActionPerformed', 1, jm_fn_41, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.downJButtonActionPerformed = (evt) =>
  index = self.imageJList_pImageUnifierJPanel\getSelectedIndex()
  defaultListModel = self.imageJList_pImageUnifierJPanel\getModel()
  if index >= 0 and (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < defaultListModel\size()
    indexedImageIcon = defaultListModel\remove(index)
    defaultListModel\insertElementAt(indexedImageIcon, (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.imageJList_pImageUnifierJPanel\setSelectedIndex((((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self\updateImage()
  return
do
  jm_fn_42 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'downJButtonActionPerformed', 1, jm_fn_42, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.upJButtonActionPerformed = (evt) =>
  index = self.imageJList_pImageUnifierJPanel\getSelectedIndex()
  if index > 0
    defaultListModel = self.imageJList_pImageUnifierJPanel\getModel()
    indexedImageIcon = defaultListModel\remove(index)
    defaultListModel\insertElementAt(indexedImageIcon, (((index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.imageJList_pImageUnifierJPanel\setSelectedIndex((((index - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self\updateImage()
  return
do
  jm_fn_43 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'upJButtonActionPerformed', 1, jm_fn_43, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.jButtonOrderActionPerformed = (evt) =>
  defaultListModel = self.imageJList_pImageUnifierJPanel\getModel()
  size = defaultListModel\size()
  last = size - 1
  for index = last, 0, -1
    indexedImageIcon = defaultListModel\remove(last)
    defaultListModel\insertElementAt(indexedImageIcon, last - index)
  if size > 0
    self.imageJList_pImageUnifierJPanel\setSelectedIndex(0)
    self\updateImage()
  return
do
  jm_fn_44 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageUnifierJPanel, 'jButtonOrderActionPerformed', 1, jm_fn_44, 'ClassOrInterfaceType:ActionEvent')
ImageUnifierJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pImageUnifierJPanel
java_overload(ImageUnifierJPanel, 'getImageProcessorInput', 0, nil, '')
ImageUnifierJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pImageUnifierJPanel = imageProcessorInput
  self\init()
  return
do
  jm_fn_45 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(ImageUnifierJPanel, 'setImageProcessorInput', 1, jm_fn_45, 'ClassOrInterfaceType:ImageProcessorInput')
return ImageUnifierJPanel

