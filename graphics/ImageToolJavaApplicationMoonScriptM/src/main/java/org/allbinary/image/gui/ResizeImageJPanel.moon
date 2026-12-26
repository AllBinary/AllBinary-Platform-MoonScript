-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
ResizeImageJPanel = {}
package.loaded['org.allbinary.image.gui.ResizeImageJPanel'] = ResizeImageJPanel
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
Raster = java_lazy('java.awt.image.Raster')
File = java_lazy('java.io.File')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
ImagePersistanceUtil = java_lazy('org.allbinary.media.image.ImagePersistanceUtil')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JComboBox = java_lazy('javax.swing.JComboBox')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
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
ResizeImageJPanel.__index = ResizeImageJPanel
ResizeImageJPanel.className = 'ResizeImageJPanel'
ResizeImageJPanel.javaClassName = 'org.allbinary.image.gui.ResizeImageJPanel'
setmetatable(ResizeImageJPanel, {__index: JPanel})
ResizeImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
ResizeImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
ResizeImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pResizeImageJPanel = CommonStrings.getInstance()
  if self.imageProcessorInput_pResizeImageJPanel == nil
    self.imageProcessorInput_pResizeImageJPanel = nil
  if self.aboveJButton_pResizeImageJPanel == nil
    self.aboveJButton_pResizeImageJPanel = nil
  if self.adjustFor16AboveJButton_pResizeImageJPanel == nil
    self.adjustFor16AboveJButton_pResizeImageJPanel = nil
  if self.adjustFor16BelowJButton_pResizeImageJPanel == nil
    self.adjustFor16BelowJButton_pResizeImageJPanel = nil
  if self.floatPercentJTextField_pResizeImageJPanel == nil
    self.floatPercentJTextField_pResizeImageJPanel = nil
  if self.jComboBox1_pResizeImageJPanel == nil
    self.jComboBox1_pResizeImageJPanel = nil
  if self.jLabel1_pResizeImageJPanel == nil
    self.jLabel1_pResizeImageJPanel = nil
  if self.jLabel2_pResizeImageJPanel == nil
    self.jLabel2_pResizeImageJPanel = nil
  if self.jLabel3_pResizeImageJPanel == nil
    self.jLabel3_pResizeImageJPanel = nil
  if self.jTextField1_pResizeImageJPanel == nil
    self.jTextField1_pResizeImageJPanel = nil
  if self.jTextField2_pResizeImageJPanel == nil
    self.jTextField2_pResizeImageJPanel = nil
  if self.updateJButton_pResizeImageJPanel == nil
    self.updateJButton_pResizeImageJPanel = nil
  return
ResizeImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  ResizeImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput_pResizeImageJPanel = imageProcessorInput
  numberStringArray = java_new_array(nil, 101)
  numberStringArray[1] = require('java.lang.Integer').toString(-(1))
  for index = 1, 100 - 1
    numberStringArray[index + 1] = require('java.lang.Integer').toString(index)
  self.jComboBox1_pResizeImageJPanel\setModel(DefaultComboBoxModel.new(numberStringArray))
  araster = self.imageProcessorInput_pResizeImageJPanel\getBufferedImageArray()[1]\getAlphaRaster()
  if rawequal(araster, nil)
    print('there is no Alpha channel!!!!!!!!!')
  else
    print('Alpha channel found !')
  return self
ResizeImageJPanel.new = (...) ->
  self = setmetatable({}, ResizeImageJPanel)
  ResizeImageJPanel._jinit(self, ...)
  return self
ResizeImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        imageUtil = ImageUtil.getInstance()
        percent = require('java.lang.Integer').valueOf(java_outer_self.jComboBox1_pResizeImageJPanel\getSelectedItem())
        percentAsFloat = require('java.lang.Float').parseFloat(java_outer_self.floatPercentJTextField_pResizeImageJPanel\getText())
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        files = imageProcessorInput\getFiles()
        generatedBufferedImageArray = nil
        if not rawequal(require('allbinary_java').number_value(percentAsFloat, 'intValue'), -(1))
          generatedBufferedImageArray = imageUtil\createBufferedImage2(imageProcessorInput\getBufferedImageArray(), percentAsFloat, true)
        elseif not rawequal(require('allbinary_java').number_value(percent, 'intValue'), -(1))
          generatedBufferedImageArray = imageUtil\createBufferedImageForResize(imageProcessorInput\getBufferedImageArray(), percent, true)
        else
          width = require('java.lang.Integer').valueOf(java_outer_self.jTextField1_pResizeImageJPanel\getText())
          height = require('java.lang.Integer').valueOf(java_outer_self.jTextField2_pResizeImageJPanel\getText())
          generatedBufferedImageArray = imageUtil\createBufferedImage3(imageProcessorInput\getBufferedImageArray(), width, height, true)
        araster = generatedBufferedImageArray[1]\getAlphaRaster()
        if rawequal(araster, nil)
          print('No Alpha Channel In Result')
        else
          print('Found Alpha Channel In Result')
        imagePersistanceUtil = ImagePersistanceUtil.getInstance()
        for index = 0, (generatedBufferedImageArray.n or (#generatedBufferedImageArray)) - 1
          imagePersistanceUtil\saveWithBatik(FileWrapperUtil.wrapFile(files[index + 1]), generatedBufferedImageArray[index + 1])
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pResizeImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_3)()\start()
  return
java_overload(ResizeImageJPanel, 'process', 0, nil, '')
ResizeImageJPanel.update = =>
  jm_fn_5 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_6 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1_pResizeImageJPanel\setText(require('java.lang.Integer').toString(bufferedImage\getWidth()))
          java_outer_self.jTextField2_pResizeImageJPanel\setText(require('java.lang.Integer').toString(bufferedImage\getHeight()))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pResizeImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_5)()\start()
  return
java_overload(ResizeImageJPanel, 'update', 0, nil, '')
ResizeImageJPanel.updateFor16Above = =>
  jm_fn_7 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_8 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1_pResizeImageJPanel\setText(require('java.lang.Integer').toString(java_div(bufferedImage\getWidth(), 16) * 16))
          java_outer_self.jTextField2_pResizeImageJPanel\setText(require('java.lang.Integer').toString(java_div(bufferedImage\getHeight(), 16) * 16))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_8)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pResizeImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_7)()\start()
  return
java_overload(ResizeImageJPanel, 'updateFor16Above', 0, nil, '')
ResizeImageJPanel.updateFor16Below = =>
  jm_fn_9 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_10 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1_pResizeImageJPanel\setText(require('java.lang.Integer').toString(((java_div(bufferedImage\getWidth(), 16)) + 1) * 16))
          java_outer_self.jTextField2_pResizeImageJPanel\setText(require('java.lang.Integer').toString(((java_div(bufferedImage\getHeight(), 16)) + 1) * 16))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_10)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pResizeImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_9)()\start()
  return
java_overload(ResizeImageJPanel, 'updateFor16Below', 0, nil, '')
ResizeImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pResizeImageJPanel
java_overload(ResizeImageJPanel, 'getImageProcessorInput', 0, nil, '')
ResizeImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pResizeImageJPanel = imageProcessorInput
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(ResizeImageJPanel, 'setImageProcessorInput', 1, jm_fn_11, 'ClassOrInterfaceType:ImageProcessorInput')
ResizeImageJPanel.initComponents = =>
  self.jLabel1_pResizeImageJPanel = JLabel.new()
  self.jComboBox1_pResizeImageJPanel = JComboBox.new()
  self.aboveJButton_pResizeImageJPanel = JButton.new()
  self.jTextField1_pResizeImageJPanel = JTextField.new()
  self.jLabel2_pResizeImageJPanel = JLabel.new()
  self.jLabel3_pResizeImageJPanel = JLabel.new()
  self.jTextField2_pResizeImageJPanel = JTextField.new()
  self.updateJButton_pResizeImageJPanel = JButton.new()
  self.floatPercentJTextField_pResizeImageJPanel = JTextField.new()
  self.adjustFor16AboveJButton_pResizeImageJPanel = JButton.new()
  self.adjustFor16BelowJButton_pResizeImageJPanel = JButton.new()
  self.jLabel1_pResizeImageJPanel\setText('Percent:')
  self.jComboBox1_pResizeImageJPanel\setModel(DefaultComboBoxModel.new({'Item 1', 'Item 2', 'Item 3', 'Item 4'}))
  self.aboveJButton_pResizeImageJPanel\setText('Process')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.aboveJButtonActionPerformed and self or java_outer_self)\aboveJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.aboveJButton_pResizeImageJPanel\addActionListener((jm_fn_12)())
  self.jLabel2_pResizeImageJPanel\setText('Width:')
  self.jLabel3_pResizeImageJPanel\setText('Height:')
  self.updateJButton_pResizeImageJPanel\setText('Update')
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.updateJButtonActionPerformed and self or java_outer_self)\updateJButtonActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.updateJButton_pResizeImageJPanel\addActionListener((jm_fn_14)())
  self.floatPercentJTextField_pResizeImageJPanel\setText('-1.000000')
  self.floatPercentJTextField_pResizeImageJPanel\setMinimumSize(Dimension.new(120, 22))
  self.adjustFor16AboveJButton_pResizeImageJPanel\setText('Adjust for 16 Above')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.adjustFor16AboveJButtonActionPerformed and self or java_outer_self)\adjustFor16AboveJButtonActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.adjustFor16AboveJButton_pResizeImageJPanel\addActionListener((jm_fn_16)())
  self.adjustFor16BelowJButton_pResizeImageJPanel\setText('Adjust for 16 Below')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.adjustFor16BelowJButtonActionPerformed and self or java_outer_self)\adjustFor16BelowJButtonActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.adjustFor16BelowJButton_pResizeImageJPanel\addActionListener((jm_fn_18)())
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel1_pResizeImageJPanel)\addComponent(self.jLabel2_pResizeImageJPanel)\addComponent(self.jLabel3_pResizeImageJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.jComboBox1_pResizeImageJPanel, 0, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.jTextField1_pResizeImageJPanel)\addComponent(self.jTextField2_pResizeImageJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.floatPercentJTextField_pResizeImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.adjustFor16AboveJButton_pResizeImageJPanel)\addComponent(self.adjustFor16BelowJButton_pResizeImageJPanel))\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addGroup(layout\createSequentialGroup()\addComponent(self.updateJButton_pResizeImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.aboveJButton_pResizeImageJPanel)\addGap(0, 250, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pResizeImageJPanel)\addComponent(self.jComboBox1_pResizeImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.floatPercentJTextField_pResizeImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jTextField1_pResizeImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2_pResizeImageJPanel)\addComponent(self.adjustFor16AboveJButton_pResizeImageJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3_pResizeImageJPanel)\addComponent(self.jTextField2_pResizeImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.adjustFor16BelowJButton_pResizeImageJPanel))\addGap(18, 18, 18)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.aboveJButton_pResizeImageJPanel)\addComponent(self.updateJButton_pResizeImageJPanel))\addContainerGap(175, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(ResizeImageJPanel, 'initComponents', 0, nil, '')
ResizeImageJPanel.aboveJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'aboveJButtonActionPerformed', 1, jm_fn_20, 'ClassOrInterfaceType:ActionEvent')
ResizeImageJPanel.updateJButtonActionPerformed = (evt) =>
  self\update()
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'updateJButtonActionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
ResizeImageJPanel.adjustFor16AboveJButtonActionPerformed = (evt) =>
  self\updateFor16Above()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'adjustFor16AboveJButtonActionPerformed', 1, jm_fn_22, 'ClassOrInterfaceType:ActionEvent')
ResizeImageJPanel.adjustFor16BelowJButtonActionPerformed = (evt) =>
  self\updateFor16Below()
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'adjustFor16BelowJButtonActionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
return ResizeImageJPanel

