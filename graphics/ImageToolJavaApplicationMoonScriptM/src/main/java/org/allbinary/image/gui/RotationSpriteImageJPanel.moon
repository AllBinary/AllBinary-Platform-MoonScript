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
RotationSpriteImageJPanel.__index = RotationSpriteImageJPanel
RotationSpriteImageJPanel.className = 'RotationSpriteImageJPanel'
RotationSpriteImageJPanel.javaClassName = 'org.allbinary.image.gui.RotationSpriteImageJPanel'
setmetatable(RotationSpriteImageJPanel, {__index: JPanel})
RotationSpriteImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
RotationSpriteImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
RotationSpriteImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageStrings = ImageStrings.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.result == nil
    self.result = nil
  if self.generateJButton == nil
    self.generateJButton = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.jPanel2 == nil
    self.jPanel2 = nil
  if self.jPanel3 == nil
    self.jPanel3 = nil
  if self.totalAngleJComboBox == nil
    self.totalAngleJComboBox = nil
  if self.totalFramesJComboBox == nil
    self.totalFramesJComboBox = nil
  if self.writeOverOriginalJCheckBox == nil
    self.writeOverOriginalJCheckBox = nil
  return
RotationSpriteImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  RotationSpriteImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput = imageProcessorInput
  return self
RotationSpriteImageJPanel.new = (...) ->
  self = setmetatable({}, RotationSpriteImageJPanel)
  RotationSpriteImageJPanel._jinit(self, ...)
  return self
RotationSpriteImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        generatedBufferedImageArray = nil
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
          totalFrames = tostring(java_outer_self.totalFramesJComboBox\getSelectedItem())
          totalAngle = tostring(java_outer_self.totalAngleJComboBox\getSelectedItem())
          generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance()\getRotatedImages(bufferedImageArray[index + 1], totalFrames, totalAngle)
          java_outer_self.result = ImageJ2SERotationUtil.getInstance()\createSpriteImage(generatedBufferedImageArray)
          java_outer_self\getParent()\repaint()
          file = imageProcessorInput\getFiles()[index + 1]
          if not (java_outer_self.writeOverOriginalJCheckBox\isSelected())
            filePath = file\getAbsolutePath()
            extensionIndex = ((string.find(filePath, java_outer_self.imageStrings.PNG_EXTENSION, 1, true) or 0) - 1)
            filePath = tostring(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(CommonSeps.getInstance().UNDERSCORE)\append('sprite')\append(java_outer_self.imageStrings.PNG_EXTENSION))
            logUtil\putF(require('allbinary_java').to_string('New File Path: ') .. require('allbinary_java').to_string(filePath), self, java_outer_self.commonStrings.RUN)
            file = File.new(filePath)
          isWritten = ImageIO.write(java_outer_self.result, java_outer_self.imageStrings.PNG, file)
          logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('File: ') .. require('allbinary_java').to_string(file)) .. require('allbinary_java').to_string(' Wrote: ')) .. require('allbinary_java').to_string(isWritten), self, java_outer_self.commonStrings.RUN)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(java_outer_self.commonStrings.EXCEPTION, self, java_outer_self.commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  (jm_fn_3)()\start()
  return
java_overload(RotationSpriteImageJPanel, 'process', 0)
RotationSpriteImageJPanel.initComponents = =>
  jm_fn_5 = ->
    java_outer_self = self
    o = JPanel.new and JPanel.new() or setmetatable({}, {__index: JPanel})
    o.paint = (graphics) =>
      if not rawequal(java_outer_self.result, nil)
        graphics\drawImage(java_outer_self.result, 0, 0, java_outer_self.result\getWidth(nil), java_outer_self.result\getHeight(nil), nil)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
    java_overload(o, 'paint', 1, jm_fn_6)
    return o
  self.jPanel1 = (jm_fn_5)()
  self.jPanel2 = JPanel.new()
  self.totalFramesJComboBox = JComboBox.new()
  self.jLabel1 = JLabel.new()
  self.generateJButton = JButton.new()
  self.totalAngleJComboBox = JComboBox.new()
  self.jLabel3 = JLabel.new()
  self.writeOverOriginalJCheckBox = JCheckBox.new()
  self.jPanel3 = JPanel.new()
  self.jLabel2 = JLabel.new()
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(0, 436, require('java.lang.Short').MAX_VALUE))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(0, 227, require('java.lang.Short').MAX_VALUE))
  self.totalFramesJComboBox\setModel(DefaultComboBoxModel.new({CommonPhoneStrings.getInstance().FOUR, CommonPhoneStrings.getInstance().NINE, '18', '20', '36'}))
  self.jLabel1\setText('Total Frames:')
  self.generateJButton\setText('Generate')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.generateJButton\addActionListener((jm_fn_7)())
  self.totalAngleJComboBox\setModel(DefaultComboBoxModel.new({'360', '90'}))
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalAngleJComboBoxActionPerformed and self or java_outer_self)\totalAngleJComboBoxActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.totalAngleJComboBox\addActionListener((jm_fn_9)())
  self.jLabel3\setText('Total Angle:')
  self.writeOverOriginalJCheckBox\setText('Write Over Original')
  jPanel2Layout = GroupLayout.new(self.jPanel2)
  self.jPanel2\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel2Layout\createSequentialGroup()\add(8, 8, 8)\add(self.jLabel1)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.totalFramesJComboBox, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.jLabel3)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.totalAngleJComboBox, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.writeOverOriginalJCheckBox)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.generateJButton)\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.jLabel1)\add(self.totalFramesJComboBox, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\add(self.generateJButton)\add(self.totalAngleJComboBox, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\add(self.jLabel3)\add(self.writeOverOriginalJCheckBox)))
  self.jLabel2\setText('Results:')
  jPanel3Layout = GroupLayout.new(self.jPanel3)
  self.jPanel3\setLayout(jPanel3Layout)
  jPanel3Layout\setHorizontalGroup(jPanel3Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel3Layout\createSequentialGroup()\add(self.jLabel2)\addContainerGap(377, require('java.lang.Short').MAX_VALUE)))
  jPanel3Layout\setVerticalGroup(jPanel3Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(self.jLabel2))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(require('org.jdesktop.layout.GroupLayout').TRAILING, self.jPanel2, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(layout\createSequentialGroup()\addContainerGap()\add(self.jPanel3, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addContainerGap())\add(self.jPanel1, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(layout\createSequentialGroup()\add(self.jPanel2, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').UNRELATED)\add(self.jPanel3, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.jPanel1, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(RotationSpriteImageJPanel, 'initComponents', 0)
RotationSpriteImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(RotationSpriteImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_11)
RotationSpriteImageJPanel.totalAngleJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(RotationSpriteImageJPanel, 'totalAngleJComboBoxActionPerformed', 1, jm_fn_12)
RotationSpriteImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(RotationSpriteImageJPanel, 'getImageProcessorInput', 0)
RotationSpriteImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(RotationSpriteImageJPanel, 'setImageProcessorInput', 1, jm_fn_13)
return RotationSpriteImageJPanel

