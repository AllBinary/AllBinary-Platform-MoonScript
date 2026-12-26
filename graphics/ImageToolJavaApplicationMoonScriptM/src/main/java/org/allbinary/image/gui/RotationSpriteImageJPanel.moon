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
RotationSpriteImageJPanel = {}
package.loaded['org.allbinary.image.gui.RotationSpriteImageJPanel'] = RotationSpriteImageJPanel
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
Graphics = java_lazy('java.awt.Graphics')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
RenderedImage = java_lazy('java.awt.image.RenderedImage')
File = java_lazy('java.io.File')
ImageIO = java_lazy('javax.imageio.ImageIO')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ImageJ2SERotationUtil = java_lazy('org.allbinary.media.image.ImageJ2SERotationUtil')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ImageStrings = java_lazy('org.allbinary.media.image.ImageStrings')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JComboBox = java_lazy('javax.swing.JComboBox')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
GroupLayout = java_lazy('org.jdesktop.layout.GroupLayout')
LayoutStyle = java_lazy('org.jdesktop.layout.LayoutStyle')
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
RotationSpriteImageJPanel.__index = RotationSpriteImageJPanel
RotationSpriteImageJPanel.className = 'RotationSpriteImageJPanel'
RotationSpriteImageJPanel.javaClassName = 'org.allbinary.image.gui.RotationSpriteImageJPanel'
setmetatable(RotationSpriteImageJPanel, {__index: JPanel})
RotationSpriteImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
RotationSpriteImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
RotationSpriteImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pRotationSpriteImageJPanel = CommonStrings.getInstance()
  self.imageStrings_pRotationSpriteImageJPanel = ImageStrings.getInstance()
  if self.imageProcessorInput_pRotationSpriteImageJPanel == nil
    self.imageProcessorInput_pRotationSpriteImageJPanel = nil
  if self.result_pRotationSpriteImageJPanel == nil
    self.result_pRotationSpriteImageJPanel = nil
  if self.generateJButton_pRotationSpriteImageJPanel == nil
    self.generateJButton_pRotationSpriteImageJPanel = nil
  if self.jLabel1_pRotationSpriteImageJPanel == nil
    self.jLabel1_pRotationSpriteImageJPanel = nil
  if self.jLabel2_pRotationSpriteImageJPanel == nil
    self.jLabel2_pRotationSpriteImageJPanel = nil
  if self.jLabel3_pRotationSpriteImageJPanel == nil
    self.jLabel3_pRotationSpriteImageJPanel = nil
  if self.jPanel1_pRotationSpriteImageJPanel == nil
    self.jPanel1_pRotationSpriteImageJPanel = nil
  if self.jPanel2_pRotationSpriteImageJPanel == nil
    self.jPanel2_pRotationSpriteImageJPanel = nil
  if self.jPanel3_pRotationSpriteImageJPanel == nil
    self.jPanel3_pRotationSpriteImageJPanel = nil
  if self.totalAngleJComboBox_pRotationSpriteImageJPanel == nil
    self.totalAngleJComboBox_pRotationSpriteImageJPanel = nil
  if self.totalFramesJComboBox_pRotationSpriteImageJPanel == nil
    self.totalFramesJComboBox_pRotationSpriteImageJPanel = nil
  if self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel == nil
    self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel = nil
  return
RotationSpriteImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  RotationSpriteImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput_pRotationSpriteImageJPanel = imageProcessorInput
  return self
RotationSpriteImageJPanel.new = (...) ->
  self = setmetatable({}, RotationSpriteImageJPanel)
  RotationSpriteImageJPanel._jinit(self, ...)
  return self
RotationSpriteImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        generatedBufferedImageArray = nil
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
          totalFrames = require('java.lang.Integer').valueOf(java_outer_self.totalFramesJComboBox_pRotationSpriteImageJPanel\getSelectedItem())
          totalAngle = require('java.lang.Integer').valueOf(java_outer_self.totalAngleJComboBox_pRotationSpriteImageJPanel\getSelectedItem())
          generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance()\getRotatedImages(bufferedImageArray[index + 1], totalFrames, totalAngle)
          java_outer_self.result_pRotationSpriteImageJPanel = ImageJ2SERotationUtil.getInstance()\createSpriteImage(generatedBufferedImageArray)
          java_outer_self\getParent()\repaint()
          file = imageProcessorInput\getFiles()[index + 1]
          if not (java_outer_self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel\isSelected())
            filePath = file\getAbsolutePath()
            extensionIndex = ((string.find(filePath, java_outer_self.imageStrings_pRotationSpriteImageJPanel.PNG_EXTENSION, 1, true) or 0) - 1)
            filePath = require('allbinary_java').to_string(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(CommonSeps.getInstance().UNDERSCORE)\append('sprite')\append(java_outer_self.imageStrings_pRotationSpriteImageJPanel.PNG_EXTENSION))
            logUtil\putF('New File Path: ' .. require('allbinary_java').to_string(filePath), self, java_outer_self.commonStrings_pRotationSpriteImageJPanel.RUN)
            file = File.new(filePath)
          isWritten = ImageIO.write(java_outer_self.result_pRotationSpriteImageJPanel, java_outer_self.imageStrings_pRotationSpriteImageJPanel.PNG, file)
          logUtil\putF('File: ' .. require('allbinary_java').to_string(file) .. ' Wrote: ' .. require('allbinary_java').to_string(isWritten), self, java_outer_self.commonStrings_pRotationSpriteImageJPanel.RUN)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pRotationSpriteImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pRotationSpriteImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_3)()\start()
  return
java_overload(RotationSpriteImageJPanel, 'process', 0, nil, '')
RotationSpriteImageJPanel.initComponents = =>
  jm_fn_5 = ->
    java_outer_self = self
    o = JPanel.new and JPanel.new() or setmetatable({}, {__index: JPanel})
    o.paint = (graphics) =>
      if not rawequal(java_outer_self.result_pRotationSpriteImageJPanel, nil)
        graphics\drawImage(java_outer_self.result_pRotationSpriteImageJPanel, 0, 0, java_outer_self.result_pRotationSpriteImageJPanel\getWidth(nil), java_outer_self.result_pRotationSpriteImageJPanel\getHeight(nil), nil)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
    java_overload(o, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
    return o
  self.jPanel1_pRotationSpriteImageJPanel = (jm_fn_5)()
  self.jPanel2_pRotationSpriteImageJPanel = JPanel.new()
  self.totalFramesJComboBox_pRotationSpriteImageJPanel = JComboBox.new()
  self.jLabel1_pRotationSpriteImageJPanel = JLabel.new()
  self.generateJButton_pRotationSpriteImageJPanel = JButton.new()
  self.totalAngleJComboBox_pRotationSpriteImageJPanel = JComboBox.new()
  self.jLabel3_pRotationSpriteImageJPanel = JLabel.new()
  self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel = JCheckBox.new()
  self.jPanel3_pRotationSpriteImageJPanel = JPanel.new()
  self.jLabel2_pRotationSpriteImageJPanel = JLabel.new()
  jPanel1Layout = GroupLayout.new(self.jPanel1_pRotationSpriteImageJPanel)
  self.jPanel1_pRotationSpriteImageJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.LEADING)\add(0, 436, require('java.lang.Short').MAX_VALUE))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.LEADING)\add(0, 227, require('java.lang.Short').MAX_VALUE))
  self.totalFramesJComboBox_pRotationSpriteImageJPanel\setModel(DefaultComboBoxModel.new({CommonPhoneStrings.getInstance().FOUR, CommonPhoneStrings.getInstance().NINE, '18', '20', '36'}))
  self.jLabel1_pRotationSpriteImageJPanel\setText('Total Frames:')
  self.generateJButton_pRotationSpriteImageJPanel\setText('Generate')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateJButton_pRotationSpriteImageJPanel\addActionListener((jm_fn_7)())
  self.totalAngleJComboBox_pRotationSpriteImageJPanel\setModel(DefaultComboBoxModel.new({'360', '90'}))
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalAngleJComboBoxActionPerformed and self or java_outer_self)\totalAngleJComboBoxActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.totalAngleJComboBox_pRotationSpriteImageJPanel\addActionListener((jm_fn_9)())
  self.jLabel3_pRotationSpriteImageJPanel\setText('Total Angle:')
  self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel\setText('Write Over Original')
  jPanel2Layout = GroupLayout.new(self.jPanel2_pRotationSpriteImageJPanel)
  self.jPanel2_pRotationSpriteImageJPanel\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel2Layout\createSequentialGroup()\add(8, 8, 8)\add(self.jLabel1_pRotationSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.totalFramesJComboBox_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.RELATED)\add(self.jLabel3_pRotationSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.totalAngleJComboBox_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.RELATED)\add(self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.generateJButton_pRotationSpriteImageJPanel)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel2Layout\createParallelGroup(GroupLayout.BASELINE)\add(self.jLabel1_pRotationSpriteImageJPanel)\add(self.totalFramesJComboBox_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\add(self.generateJButton_pRotationSpriteImageJPanel)\add(self.totalAngleJComboBox_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\add(self.jLabel3_pRotationSpriteImageJPanel)\add(self.writeOverOriginalJCheckBox_pRotationSpriteImageJPanel)))
  self.jLabel2_pRotationSpriteImageJPanel\setText('Results:')
  jPanel3Layout = GroupLayout.new(self.jPanel3_pRotationSpriteImageJPanel)
  self.jPanel3_pRotationSpriteImageJPanel\setLayout(jPanel3Layout)
  jPanel3Layout\setHorizontalGroup(jPanel3Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel3Layout\createSequentialGroup()\add(self.jLabel2_pRotationSpriteImageJPanel)\addContainerGap(377, require('java.lang.Short').MAX_VALUE)))
  jPanel3Layout\setVerticalGroup(jPanel3Layout\createParallelGroup(GroupLayout.LEADING)\add(self.jLabel2_pRotationSpriteImageJPanel))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.LEADING)\add(GroupLayout.TRAILING, self.jPanel2_pRotationSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(layout\createSequentialGroup()\addContainerGap()\add(self.jPanel3_pRotationSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addContainerGap())\add(self.jPanel1_pRotationSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.LEADING)\add(layout\createSequentialGroup()\add(self.jPanel2_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.UNRELATED)\add(self.jPanel3_pRotationSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.RELATED)\add(self.jPanel1_pRotationSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(RotationSpriteImageJPanel, 'initComponents', 0, nil, '')
RotationSpriteImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(RotationSpriteImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
RotationSpriteImageJPanel.totalAngleJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(RotationSpriteImageJPanel, 'totalAngleJComboBoxActionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
RotationSpriteImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pRotationSpriteImageJPanel
java_overload(RotationSpriteImageJPanel, 'getImageProcessorInput', 0, nil, '')
RotationSpriteImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pRotationSpriteImageJPanel = imageProcessorInput
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(RotationSpriteImageJPanel, 'setImageProcessorInput', 1, jm_fn_13, 'ClassOrInterfaceType:ImageProcessorInput')
return RotationSpriteImageJPanel

