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
ResizeImageJPanel.__index = ResizeImageJPanel
ResizeImageJPanel.className = 'ResizeImageJPanel'
ResizeImageJPanel.javaClassName = 'org.allbinary.image.gui.ResizeImageJPanel'
setmetatable(ResizeImageJPanel, {__index: JPanel})
ResizeImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
ResizeImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
ResizeImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.aboveJButton == nil
    self.aboveJButton = nil
  if self.adjustFor16AboveJButton == nil
    self.adjustFor16AboveJButton = nil
  if self.adjustFor16BelowJButton == nil
    self.adjustFor16BelowJButton = nil
  if self.floatPercentJTextField == nil
    self.floatPercentJTextField = nil
  if self.jComboBox1 == nil
    self.jComboBox1 = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLabel3 == nil
    self.jLabel3 = nil
  if self.jTextField1 == nil
    self.jTextField1 = nil
  if self.jTextField2 == nil
    self.jTextField2 = nil
  if self.updateJButton == nil
    self.updateJButton = nil
  return
ResizeImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  ResizeImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput = imageProcessorInput
  numberStringArray = java_new_array(nil, 101)
  numberStringArray[1] = tostring(-1)
  for index = 1, 100 - 1
    numberStringArray[index + 1] = tostring(index)
  self.jComboBox1\setModel(DefaultComboBoxModel.new(numberStringArray))
  araster = self.imageProcessorInput\getBufferedImageArray()[1]\getAlphaRaster()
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
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        imageUtil = ImageUtil.getInstance()
        percent = tostring(java_outer_self.jComboBox1\getSelectedItem())
        percentAsFloat = tonumber(java_outer_self.floatPercentJTextField\getText())
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        files = imageProcessorInput\getFiles()
        generatedBufferedImageArray = nil
        if not rawequal(require('allbinary_java').number_value(percentAsFloat, 'intValue'), -1)
          generatedBufferedImageArray = imageUtil\createBufferedImage2(imageProcessorInput\getBufferedImageArray(), percentAsFloat, true)
        elseif not rawequal(require('allbinary_java').number_value(percent, 'intValue'), -1)
          generatedBufferedImageArray = imageUtil\createBufferedImageForResize(imageProcessorInput\getBufferedImageArray(), percent, true)
        else
          width = tostring(java_outer_self.jTextField1\getText())
          height = tostring(java_outer_self.jTextField2\getText())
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
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(java_outer_self.commonStrings.EXCEPTION, self, java_outer_self.commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  (jm_fn_3)()\start()
  return
java_overload(ResizeImageJPanel, 'process', 0)
ResizeImageJPanel.update = =>
  jm_fn_5 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_6 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1\setText(tostring(bufferedImage\getWidth()))
          java_outer_self.jTextField2\setText(tostring(bufferedImage\getHeight()))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(java_outer_self.commonStrings.EXCEPTION, self, java_outer_self.commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  (jm_fn_5)()\start()
  return
java_overload(ResizeImageJPanel, 'update', 0)
ResizeImageJPanel.updateFor16Above = =>
  jm_fn_7 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_8 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1\setText(tostring(bufferedImage\getWidth() / 16 * 16))
          java_outer_self.jTextField2\setText(tostring(bufferedImage\getHeight() / 16 * 16))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_8)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(java_outer_self.commonStrings.EXCEPTION, self, java_outer_self.commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  (jm_fn_7)()\start()
  return
java_overload(ResizeImageJPanel, 'updateFor16Above', 0)
ResizeImageJPanel.updateFor16Below = =>
  jm_fn_9 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_10 = ->
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        size = (imageProcessorInput\getBufferedImageArray().n or (#imageProcessorInput\getBufferedImageArray()))
        bufferedImageArray = imageProcessorInput\getBufferedImageArray()
        bufferedImage = nil
        for index = 0, size - 1
          bufferedImage = bufferedImageArray[1]
          java_outer_self.jTextField1\setText(tostring(((bufferedImage\getWidth() / 16) + 1) * 16))
          java_outer_self.jTextField2\setText(tostring(((bufferedImage\getHeight() / 16) + 1) * 16))
        java_outer_self\getParent()\repaint()
        return
      try_ok, try_error, try_value = pcall(jm_fn_10)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(java_outer_self.commonStrings.EXCEPTION, self, java_outer_self.commonStrings.RUN, e)
      return
    java_overload(o, 'run', 0)
    return o
  (jm_fn_9)()\start()
  return
java_overload(ResizeImageJPanel, 'updateFor16Below', 0)
ResizeImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(ResizeImageJPanel, 'getImageProcessorInput', 0)
ResizeImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(ResizeImageJPanel, 'setImageProcessorInput', 1, jm_fn_11)
ResizeImageJPanel.initComponents = =>
  self.jLabel1 = JLabel.new()
  self.jComboBox1 = JComboBox.new()
  self.aboveJButton = JButton.new()
  self.jTextField1 = JTextField.new()
  self.jLabel2 = JLabel.new()
  self.jLabel3 = JLabel.new()
  self.jTextField2 = JTextField.new()
  self.updateJButton = JButton.new()
  self.floatPercentJTextField = JTextField.new()
  self.adjustFor16AboveJButton = JButton.new()
  self.adjustFor16BelowJButton = JButton.new()
  self.jLabel1\setText('Percent:')
  self.jComboBox1\setModel(DefaultComboBoxModel.new({'Item 1', 'Item 2', 'Item 3', 'Item 4'}))
  self.aboveJButton\setText('Process')
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.aboveJButtonActionPerformed and self or java_outer_self)\aboveJButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13)
    return o
  self.aboveJButton\addActionListener((jm_fn_12)())
  self.jLabel2\setText('Width:')
  self.jLabel3\setText('Height:')
  self.updateJButton\setText('Update')
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.updateJButtonActionPerformed and self or java_outer_self)\updateJButtonActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15)
    return o
  self.updateJButton\addActionListener((jm_fn_14)())
  self.floatPercentJTextField\setText('-1.000000')
  self.floatPercentJTextField\setMinimumSize(Dimension.new(120, 22))
  self.adjustFor16AboveJButton\setText('Adjust for 16 Above')
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.adjustFor16AboveJButtonActionPerformed and self or java_outer_self)\adjustFor16AboveJButtonActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17)
    return o
  self.adjustFor16AboveJButton\addActionListener((jm_fn_16)())
  self.adjustFor16BelowJButton\setText('Adjust for 16 Below')
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.adjustFor16BelowJButtonActionPerformed and self or java_outer_self)\adjustFor16BelowJButtonActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19)
    return o
  self.adjustFor16BelowJButton\addActionListener((jm_fn_18)())
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel1)\addComponent(self.jLabel2)\addComponent(self.jLabel3))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.jComboBox1, 0, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.jTextField1)\addComponent(self.jTextField2))\addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.adjustFor16AboveJButton)\addComponent(self.adjustFor16BelowJButton))\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addGroup(layout\createSequentialGroup()\addComponent(self.updateJButton)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.aboveJButton)\addGap(0, 250, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2)\addComponent(self.adjustFor16AboveJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3)\addComponent(self.jTextField2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.adjustFor16BelowJButton))\addGap(18, 18, 18)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.aboveJButton)\addComponent(self.updateJButton))\addContainerGap(175, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(ResizeImageJPanel, 'initComponents', 0)
ResizeImageJPanel.aboveJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'aboveJButtonActionPerformed', 1, jm_fn_20)
ResizeImageJPanel.updateJButtonActionPerformed = (evt) =>
  self\update()
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'updateJButtonActionPerformed', 1, jm_fn_21)
ResizeImageJPanel.adjustFor16AboveJButtonActionPerformed = (evt) =>
  self\updateFor16Above()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'adjustFor16AboveJButtonActionPerformed', 1, jm_fn_22)
ResizeImageJPanel.adjustFor16BelowJButtonActionPerformed = (evt) =>
  self\updateFor16Below()
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ResizeImageJPanel, 'adjustFor16BelowJButtonActionPerformed', 1, jm_fn_23)
return ResizeImageJPanel

