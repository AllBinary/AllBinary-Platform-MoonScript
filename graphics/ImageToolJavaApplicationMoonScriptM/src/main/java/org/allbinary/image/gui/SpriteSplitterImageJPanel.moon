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
SpriteSplitterImageJPanel = {}
package.loaded['org.allbinary.image.gui.SpriteSplitterImageJPanel'] = SpriteSplitterImageJPanel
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
IOException = java_lazy('java.io.IOException')
ImageIO = java_lazy('javax.imageio.ImageIO')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ImageProcessedVisitor = java_lazy('org.allbinary.media.image.ImageProcessedVisitor')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageStrings = java_lazy('org.allbinary.media.image.ImageStrings')
SpriteSplitterUtil = java_lazy('org.allbinary.media.image.SpriteSplitterUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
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
SpriteSplitterImageJPanel.__index = SpriteSplitterImageJPanel
SpriteSplitterImageJPanel.className = 'SpriteSplitterImageJPanel'
SpriteSplitterImageJPanel.javaClassName = 'org.allbinary.image.gui.SpriteSplitterImageJPanel'
setmetatable(SpriteSplitterImageJPanel, {__index: JPanel})
SpriteSplitterImageJPanel.java_implements = ' ImageProcessedVisitor '
SpriteSplitterImageJPanel.java_interfaces = ->
  return {ImageProcessedVisitor}
SpriteSplitterImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.imageStrings = ImageStrings.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.result == nil
    self.result = nil
  if self.generateJButton == nil
    self.generateJButton = nil
  if self.heightReductionTextField == nil
    self.heightReductionTextField = nil
  if self.increaseHeightTextField == nil
    self.increaseHeightTextField = nil
  if self.increaseWidthTextField == nil
    self.increaseWidthTextField = nil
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
  if self.jLabel7 == nil
    self.jLabel7 = nil
  if self.jLabel8 == nil
    self.jLabel8 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.jPanel2 == nil
    self.jPanel2 = nil
  if self.spriteTypeJComboBox == nil
    self.spriteTypeJComboBox = nil
  if self.totalAnimationsJComboBox == nil
    self.totalAnimationsJComboBox = nil
  if self.totalFramesJComboBox == nil
    self.totalFramesJComboBox = nil
  if self.widthReductionTextField == nil
    self.widthReductionTextField = nil
  if self.writeOverOriginalJCheckBox == nil
    self.writeOverOriginalJCheckBox = nil
  return
SpriteSplitterImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  SpriteSplitterImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput = imageProcessorInput
  return self
SpriteSplitterImageJPanel.new = (...) ->
  self = setmetatable({}, SpriteSplitterImageJPanel)
  SpriteSplitterImageJPanel._jinit(self, ...)
  return self
SpriteSplitterImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        spriteSplitterUtil = SpriteSplitterUtil.getInstance()
        spriteType = java_outer_self.spriteTypeJComboBox\getSelectedItem()
        totalFrames = tostring(java_outer_self.totalFramesJComboBox\getSelectedItem())
        totalAnimations = tostring(java_outer_self.totalAnimationsJComboBox\getSelectedItem())
        widthReduction = tostring(java_outer_self.widthReductionTextField\getText())
        heightReduction = tostring(java_outer_self.heightReductionTextField\getText())
        increaseWidth = tostring(java_outer_self.increaseWidthTextField\getText())
        increaseHeight = tostring(java_outer_self.increaseHeightTextField\getText())
        spriteSplitterUtil\process(java_outer_self\getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, java_outer_self)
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
java_overload(SpriteSplitterImageJPanel, 'process', 0)
SpriteSplitterImageJPanel.initComponents = =>
  self.writeOverOriginalJCheckBox = JCheckBox.new()
  self.widthReductionTextField = JTextField.new()
  self.jLabel5 = JLabel.new()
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
  self.jLabel4 = JLabel.new()
  self.jLabel6 = JLabel.new()
  self.heightReductionTextField = JTextField.new()
  self.generateJButton = JButton.new()
  self.jPanel2 = JPanel.new()
  self.jLabel1 = JLabel.new()
  self.totalFramesJComboBox = JComboBox.new()
  size = 70
  animationStringArray2 = java_new_array(nil, size - 1)
  for index = 1, size - 1
    animationStringArray2[index - 1 + 1] = tostring(index)
  self.totalFramesJComboBox\setModel(DefaultComboBoxModel.new(animationStringArray2))
  self.jLabel2 = JLabel.new()
  self.totalAnimationsJComboBox = JComboBox.new()
  animationStringArray = java_new_array(nil, size - 1)
  for index = 1, size - 1
    animationStringArray[index - 1 + 1] = tostring(index)
  self.totalAnimationsJComboBox\setModel(DefaultComboBoxModel.new(animationStringArray))
  self.jLabel3 = JLabel.new()
  self.spriteTypeJComboBox = JComboBox.new()
  self.spriteTypeJComboBox\setModel(DefaultComboBoxModel.new({SpriteSplitterUtil.getInstance().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_SPRITE}))
  self.jLabel7 = JLabel.new()
  self.increaseWidthTextField = JTextField.new()
  self.jLabel8 = JLabel.new()
  self.increaseHeightTextField = JTextField.new()
  self.writeOverOriginalJCheckBox\setText('Write Over Original')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.writeOverOriginalJCheckBoxActionPerformed and self or java_outer_self)\writeOverOriginalJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.writeOverOriginalJCheckBox\addActionListener((jm_fn_7)())
  self.widthReductionTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.widthReductionTextFieldActionPerformed and self or java_outer_self)\widthReductionTextFieldActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.widthReductionTextField\addActionListener((jm_fn_9)())
  self.jLabel5\setText('Less Width:')
  self.jLabel4\setText('Results:')
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4)\addGap(0, 0, require('java.lang.Short').MAX_VALUE)))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4)\addGap(0, 184, require('java.lang.Short').MAX_VALUE)))
  self.jLabel6\setText('Less Height:')
  self.heightReductionTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  self.generateJButton\setText('Generate')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12)
    return o
  self.generateJButton\addActionListener((jm_fn_11)())
  self.jLabel1\setText('Row Total:')
  self.totalFramesJComboBox\setSelectedIndex(1)
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalFramesJComboBoxActionPerformed and self or java_outer_self)\totalFramesJComboBoxActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14)
    return o
  self.totalFramesJComboBox\addActionListener((jm_fn_13)())
  self.jLabel2\setText('Column Total :')
  self.totalAnimationsJComboBox\setSelectedIndex(3)
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalAnimationsJComboBoxActionPerformed and self or java_outer_self)\totalAnimationsJComboBoxActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16)
    return o
  self.totalAnimationsJComboBox\addActionListener((jm_fn_15)())
  self.jLabel3\setText('Type:')
  jm_fn_17 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.spriteTypeJComboBoxActionPerformed and self or java_outer_self)\spriteTypeJComboBoxActionPerformed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_18)
    return o
  self.spriteTypeJComboBox\addActionListener((jm_fn_17)())
  jPanel2Layout = GroupLayout.new(self.jPanel2)
  self.jPanel2\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout\createSequentialGroup()\addContainerGap()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel2)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel2Layout\createSequentialGroup()\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2)\addComponent(self.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel3)\addComponent(self.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
  self.jLabel7\setText('More Width:')
  self.increaseWidthTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_19 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.increaseWidthTextFieldActionPerformed and self or java_outer_self)\increaseWidthTextFieldActionPerformed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_20)
    return o
  self.increaseWidthTextField\addActionListener((jm_fn_19)())
  self.jLabel8\setText('More Height:')
  self.increaseHeightTextField\setText(CommonPhoneStrings.getInstance().ZERO)
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2, GroupLayout.PREFERRED_SIZE, 415, require('java.lang.Short').MAX_VALUE)\addGap(78, 78, 78))\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.writeOverOriginalJCheckBox)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.generateJButton))\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel5)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel6)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel7)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel8)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)))\addGap(0, 0, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel7)\addComponent(self.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel8)\addComponent(self.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel5)\addComponent(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel6)\addComponent(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.writeOverOriginalJCheckBox)\addComponent(self.generateJButton))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(SpriteSplitterImageJPanel, 'initComponents', 0)
SpriteSplitterImageJPanel.writeOverOriginalJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'writeOverOriginalJCheckBoxActionPerformed', 1, jm_fn_21)
SpriteSplitterImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_22)
SpriteSplitterImageJPanel.spriteTypeJComboBoxActionPerformed = (evt) =>
  spriteSplitterUtil = SpriteSplitterUtil.getInstance()
  self.jLabel1\setText(spriteSplitterUtil.ANIMATIONS_LABELS[self.spriteTypeJComboBox\getSelectedIndex() + 1])
  self.jLabel2\setText(spriteSplitterUtil.ANIMATIONS_LABELS[self.spriteTypeJComboBox\getSelectedIndex() + 1 + 1])
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'spriteTypeJComboBoxActionPerformed', 1, jm_fn_23)
SpriteSplitterImageJPanel.totalAnimationsJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'totalAnimationsJComboBoxActionPerformed', 1, jm_fn_24)
SpriteSplitterImageJPanel.totalFramesJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'totalFramesJComboBoxActionPerformed', 1, jm_fn_25)
SpriteSplitterImageJPanel.widthReductionTextFieldActionPerformed = (evt) =>
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'widthReductionTextFieldActionPerformed', 1, jm_fn_26)
SpriteSplitterImageJPanel.increaseWidthTextFieldActionPerformed = (evt) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'increaseWidthTextFieldActionPerformed', 1, jm_fn_27)
SpriteSplitterImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(SpriteSplitterImageJPanel, 'getImageProcessorInput', 0)
SpriteSplitterImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(SpriteSplitterImageJPanel, 'setImageProcessorInput', 1, jm_fn_28)
SpriteSplitterImageJPanel.visit = (generatedBufferedImage, name, index) =>
  self.logUtil\putF(self.commonStrings.VISIT, self, self.commonStrings.VISIT)
  self.result = generatedBufferedImage
  self\getParent()\repaint()
  file = self.imageProcessorInput\getFiles()[index + 1]
  if not (self.writeOverOriginalJCheckBox\isSelected())
    filePath = file\getAbsolutePath()
    extensionIndex = ((string.find(filePath, self.imageStrings.PNG_EXTENSION, 1, true) or 0) - 1)
    filePath = tostring(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(self.commonSeps.UNDERSCORE)\append(name)\append(self.imageStrings.PNG_EXTENSION))
    file = File.new(filePath)
  isWritten = ImageIO.write(self.result, self.imageStrings.PNG, file)
  self.logUtil\putF(tostring(StringMaker.new()\append('File: ')\append(StringUtil.getInstance()\toString(file))\append(' Wrote: ')\appendboolean(isWritten)), self, self.commonStrings.RUN)
  return
do
  jm_fn_29 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BufferedImage')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(SpriteSplitterImageJPanel, 'visit', 3, jm_fn_29)
return SpriteSplitterImageJPanel

