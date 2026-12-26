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
SpriteSplitterImageJPanel.__index = SpriteSplitterImageJPanel
SpriteSplitterImageJPanel.className = 'SpriteSplitterImageJPanel'
SpriteSplitterImageJPanel.javaClassName = 'org.allbinary.image.gui.SpriteSplitterImageJPanel'
setmetatable(SpriteSplitterImageJPanel, {__index: JPanel})
SpriteSplitterImageJPanel.java_implements = ' ImageProcessedVisitor '
SpriteSplitterImageJPanel.java_interfaces = ->
  return {ImageProcessedVisitor}
SpriteSplitterImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pSpriteSplitterImageJPanel = CommonStrings.getInstance()
  self.commonSeps_pSpriteSplitterImageJPanel = CommonSeps.getInstance()
  self.imageStrings_pSpriteSplitterImageJPanel = ImageStrings.getInstance()
  if self.imageProcessorInput_pSpriteSplitterImageJPanel == nil
    self.imageProcessorInput_pSpriteSplitterImageJPanel = nil
  if self.result_pSpriteSplitterImageJPanel == nil
    self.result_pSpriteSplitterImageJPanel = nil
  if self.generateJButton_pSpriteSplitterImageJPanel == nil
    self.generateJButton_pSpriteSplitterImageJPanel = nil
  if self.heightReductionTextField_pSpriteSplitterImageJPanel == nil
    self.heightReductionTextField_pSpriteSplitterImageJPanel = nil
  if self.increaseHeightTextField_pSpriteSplitterImageJPanel == nil
    self.increaseHeightTextField_pSpriteSplitterImageJPanel = nil
  if self.increaseWidthTextField_pSpriteSplitterImageJPanel == nil
    self.increaseWidthTextField_pSpriteSplitterImageJPanel = nil
  if self.jLabel1_pSpriteSplitterImageJPanel == nil
    self.jLabel1_pSpriteSplitterImageJPanel = nil
  if self.jLabel2_pSpriteSplitterImageJPanel == nil
    self.jLabel2_pSpriteSplitterImageJPanel = nil
  if self.jLabel3_pSpriteSplitterImageJPanel == nil
    self.jLabel3_pSpriteSplitterImageJPanel = nil
  if self.jLabel4_pSpriteSplitterImageJPanel == nil
    self.jLabel4_pSpriteSplitterImageJPanel = nil
  if self.jLabel5_pSpriteSplitterImageJPanel == nil
    self.jLabel5_pSpriteSplitterImageJPanel = nil
  if self.jLabel6_pSpriteSplitterImageJPanel == nil
    self.jLabel6_pSpriteSplitterImageJPanel = nil
  if self.jLabel7_pSpriteSplitterImageJPanel == nil
    self.jLabel7_pSpriteSplitterImageJPanel = nil
  if self.jLabel8_pSpriteSplitterImageJPanel == nil
    self.jLabel8_pSpriteSplitterImageJPanel = nil
  if self.jPanel1_pSpriteSplitterImageJPanel == nil
    self.jPanel1_pSpriteSplitterImageJPanel = nil
  if self.jPanel2_pSpriteSplitterImageJPanel == nil
    self.jPanel2_pSpriteSplitterImageJPanel = nil
  if self.spriteTypeJComboBox_pSpriteSplitterImageJPanel == nil
    self.spriteTypeJComboBox_pSpriteSplitterImageJPanel = nil
  if self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel == nil
    self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel = nil
  if self.totalFramesJComboBox_pSpriteSplitterImageJPanel == nil
    self.totalFramesJComboBox_pSpriteSplitterImageJPanel = nil
  if self.widthReductionTextField_pSpriteSplitterImageJPanel == nil
    self.widthReductionTextField_pSpriteSplitterImageJPanel = nil
  if self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel == nil
    self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel = nil
  return
SpriteSplitterImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  SpriteSplitterImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput_pSpriteSplitterImageJPanel = imageProcessorInput
  return self
SpriteSplitterImageJPanel.new = (...) ->
  self = setmetatable({}, SpriteSplitterImageJPanel)
  SpriteSplitterImageJPanel._jinit(self, ...)
  return self
SpriteSplitterImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        spriteSplitterUtil = SpriteSplitterUtil.getInstance()
        spriteType = java_outer_self.spriteTypeJComboBox_pSpriteSplitterImageJPanel\getSelectedItem()
        totalFrames = require('java.lang.Integer').valueOf(java_outer_self.totalFramesJComboBox_pSpriteSplitterImageJPanel\getSelectedItem())
        totalAnimations = require('java.lang.Integer').valueOf(java_outer_self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel\getSelectedItem())
        widthReduction = require('java.lang.Integer').valueOf(java_outer_self.widthReductionTextField_pSpriteSplitterImageJPanel\getText())
        heightReduction = require('java.lang.Integer').valueOf(java_outer_self.heightReductionTextField_pSpriteSplitterImageJPanel\getText())
        increaseWidth = require('java.lang.Integer').valueOf(java_outer_self.increaseWidthTextField_pSpriteSplitterImageJPanel\getText())
        increaseHeight = require('java.lang.Integer').valueOf(java_outer_self.increaseHeightTextField_pSpriteSplitterImageJPanel\getText())
        spriteSplitterUtil\process(java_outer_self\getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, java_outer_self)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pSpriteSplitterImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pSpriteSplitterImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_3)()\start()
  return
java_overload(SpriteSplitterImageJPanel, 'process', 0, nil, '')
SpriteSplitterImageJPanel.initComponents = =>
  self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel = JCheckBox.new()
  self.widthReductionTextField_pSpriteSplitterImageJPanel = JTextField.new()
  self.jLabel5_pSpriteSplitterImageJPanel = JLabel.new()
  jm_fn_5 = ->
    java_outer_self = self
    o = JPanel.new and JPanel.new() or setmetatable({}, {__index: JPanel})
    o.paint = (graphics) =>
      if not rawequal(java_outer_self.result_pSpriteSplitterImageJPanel, nil)
        graphics\drawImage(java_outer_self.result_pSpriteSplitterImageJPanel, 0, 0, java_outer_self.result_pSpriteSplitterImageJPanel\getWidth(nil), java_outer_self.result_pSpriteSplitterImageJPanel\getHeight(nil), nil)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
    java_overload(o, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
    return o
  self.jPanel1_pSpriteSplitterImageJPanel = (jm_fn_5)()
  self.jLabel4_pSpriteSplitterImageJPanel = JLabel.new()
  self.jLabel6_pSpriteSplitterImageJPanel = JLabel.new()
  self.heightReductionTextField_pSpriteSplitterImageJPanel = JTextField.new()
  self.generateJButton_pSpriteSplitterImageJPanel = JButton.new()
  self.jPanel2_pSpriteSplitterImageJPanel = JPanel.new()
  self.jLabel1_pSpriteSplitterImageJPanel = JLabel.new()
  self.totalFramesJComboBox_pSpriteSplitterImageJPanel = JComboBox.new()
  size = 70
  animationStringArray2 = java_new_array(nil, size - 1)
  for index = 1, size - 1
    animationStringArray2[index - 1 + 1] = require('java.lang.Integer').toString(index)
  self.totalFramesJComboBox_pSpriteSplitterImageJPanel\setModel(DefaultComboBoxModel.new(animationStringArray2))
  self.jLabel2_pSpriteSplitterImageJPanel = JLabel.new()
  self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel = JComboBox.new()
  animationStringArray = java_new_array(nil, size - 1)
  for index = 1, size - 1
    animationStringArray[index - 1 + 1] = require('java.lang.Integer').toString(index)
  self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel\setModel(DefaultComboBoxModel.new(animationStringArray))
  self.jLabel3_pSpriteSplitterImageJPanel = JLabel.new()
  self.spriteTypeJComboBox_pSpriteSplitterImageJPanel = JComboBox.new()
  self.spriteTypeJComboBox_pSpriteSplitterImageJPanel\setModel(DefaultComboBoxModel.new({SpriteSplitterUtil.getInstance().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_SPRITE}))
  self.jLabel7_pSpriteSplitterImageJPanel = JLabel.new()
  self.increaseWidthTextField_pSpriteSplitterImageJPanel = JTextField.new()
  self.jLabel8_pSpriteSplitterImageJPanel = JLabel.new()
  self.increaseHeightTextField_pSpriteSplitterImageJPanel = JTextField.new()
  self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel\setText('Write Over Original')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.writeOverOriginalJCheckBoxActionPerformed and self or java_outer_self)\writeOverOriginalJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel\addActionListener((jm_fn_7)())
  self.widthReductionTextField_pSpriteSplitterImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.widthReductionTextFieldActionPerformed and self or java_outer_self)\widthReductionTextFieldActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.widthReductionTextField_pSpriteSplitterImageJPanel\addActionListener((jm_fn_9)())
  self.jLabel5_pSpriteSplitterImageJPanel\setText('Less Width:')
  self.jLabel4_pSpriteSplitterImageJPanel\setText('Results:')
  jPanel1Layout = GroupLayout.new(self.jPanel1_pSpriteSplitterImageJPanel)
  self.jPanel1_pSpriteSplitterImageJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4_pSpriteSplitterImageJPanel)\addGap(0, 0, require('java.lang.Short').MAX_VALUE)))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel4_pSpriteSplitterImageJPanel)\addGap(0, 184, require('java.lang.Short').MAX_VALUE)))
  self.jLabel6_pSpriteSplitterImageJPanel\setText('Less Height:')
  self.heightReductionTextField_pSpriteSplitterImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.generateJButton_pSpriteSplitterImageJPanel\setText('Generate')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateJButton_pSpriteSplitterImageJPanel\addActionListener((jm_fn_11)())
  self.jLabel1_pSpriteSplitterImageJPanel\setText('Row Total:')
  self.totalFramesJComboBox_pSpriteSplitterImageJPanel\setSelectedIndex(1)
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalFramesJComboBoxActionPerformed and self or java_outer_self)\totalFramesJComboBoxActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.totalFramesJComboBox_pSpriteSplitterImageJPanel\addActionListener((jm_fn_13)())
  self.jLabel2_pSpriteSplitterImageJPanel\setText('Column Total :')
  self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel\setSelectedIndex(3)
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.totalAnimationsJComboBoxActionPerformed and self or java_outer_self)\totalAnimationsJComboBoxActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel\addActionListener((jm_fn_15)())
  self.jLabel3_pSpriteSplitterImageJPanel\setText('Type:')
  jm_fn_17 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.spriteTypeJComboBoxActionPerformed and self or java_outer_self)\spriteTypeJComboBoxActionPerformed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_18, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.spriteTypeJComboBox_pSpriteSplitterImageJPanel\addActionListener((jm_fn_17)())
  jPanel2Layout = GroupLayout.new(self.jPanel2_pSpriteSplitterImageJPanel)
  self.jPanel2_pSpriteSplitterImageJPanel\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout\createSequentialGroup()\addContainerGap()\addComponent(self.jLabel1_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.totalFramesJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel2_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.spriteTypeJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel2Layout\createSequentialGroup()\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pSpriteSplitterImageJPanel)\addComponent(self.totalFramesJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2_pSpriteSplitterImageJPanel)\addComponent(self.totalAnimationsJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel3_pSpriteSplitterImageJPanel)\addComponent(self.spriteTypeJComboBox_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
  self.jLabel7_pSpriteSplitterImageJPanel\setText('More Width:')
  self.increaseWidthTextField_pSpriteSplitterImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_19 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.increaseWidthTextFieldActionPerformed and self or java_outer_self)\increaseWidthTextFieldActionPerformed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_20, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.increaseWidthTextField_pSpriteSplitterImageJPanel\addActionListener((jm_fn_19)())
  self.jLabel8_pSpriteSplitterImageJPanel\setText('More Height:')
  self.increaseHeightTextField_pSpriteSplitterImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 415, require('java.lang.Short').MAX_VALUE)\addGap(78, 78, 78))\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jPanel1_pSpriteSplitterImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.generateJButton_pSpriteSplitterImageJPanel))\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel5_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.widthReductionTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel6_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.heightReductionTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel7_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.increaseWidthTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel8_pSpriteSplitterImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.increaseHeightTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)))\addGap(0, 0, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel7_pSpriteSplitterImageJPanel)\addComponent(self.increaseWidthTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel8_pSpriteSplitterImageJPanel)\addComponent(self.increaseHeightTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel5_pSpriteSplitterImageJPanel)\addComponent(self.widthReductionTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel6_pSpriteSplitterImageJPanel)\addComponent(self.heightReductionTextField_pSpriteSplitterImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel)\addComponent(self.generateJButton_pSpriteSplitterImageJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1_pSpriteSplitterImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(SpriteSplitterImageJPanel, 'initComponents', 0, nil, '')
SpriteSplitterImageJPanel.writeOverOriginalJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'writeOverOriginalJCheckBoxActionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_22, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.spriteTypeJComboBoxActionPerformed = (evt) =>
  spriteSplitterUtil = SpriteSplitterUtil.getInstance()
  self.jLabel1_pSpriteSplitterImageJPanel\setText(spriteSplitterUtil.ANIMATIONS_LABELS[self.spriteTypeJComboBox_pSpriteSplitterImageJPanel\getSelectedIndex() + 1])
  self.jLabel2_pSpriteSplitterImageJPanel\setText(spriteSplitterUtil.ANIMATIONS_LABELS[self.spriteTypeJComboBox_pSpriteSplitterImageJPanel\getSelectedIndex() + 1 + 1])
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'spriteTypeJComboBoxActionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.totalAnimationsJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'totalAnimationsJComboBoxActionPerformed', 1, jm_fn_24, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.totalFramesJComboBoxActionPerformed = (evt) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'totalFramesJComboBoxActionPerformed', 1, jm_fn_25, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.widthReductionTextFieldActionPerformed = (evt) =>
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'widthReductionTextFieldActionPerformed', 1, jm_fn_26, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.increaseWidthTextFieldActionPerformed = (evt) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(SpriteSplitterImageJPanel, 'increaseWidthTextFieldActionPerformed', 1, jm_fn_27, 'ClassOrInterfaceType:ActionEvent')
SpriteSplitterImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pSpriteSplitterImageJPanel
java_overload(SpriteSplitterImageJPanel, 'getImageProcessorInput', 0, nil, '')
SpriteSplitterImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pSpriteSplitterImageJPanel = imageProcessorInput
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(SpriteSplitterImageJPanel, 'setImageProcessorInput', 1, jm_fn_28, 'ClassOrInterfaceType:ImageProcessorInput')
SpriteSplitterImageJPanel.visit = (generatedBufferedImage, name, index) =>
  self.logUtil\putF(self.commonStrings_pSpriteSplitterImageJPanel.VISIT, self, self.commonStrings_pSpriteSplitterImageJPanel.VISIT)
  self.result_pSpriteSplitterImageJPanel = generatedBufferedImage
  self\getParent()\repaint()
  file = self.imageProcessorInput_pSpriteSplitterImageJPanel\getFiles()[index + 1]
  if not (self.writeOverOriginalJCheckBox_pSpriteSplitterImageJPanel\isSelected())
    filePath = file\getAbsolutePath()
    extensionIndex = ((string.find(filePath, self.imageStrings_pSpriteSplitterImageJPanel.PNG_EXTENSION, 1, true) or 0) - 1)
    filePath = require('allbinary_java').to_string(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(self.commonSeps_pSpriteSplitterImageJPanel.UNDERSCORE)\append(name)\append(self.imageStrings_pSpriteSplitterImageJPanel.PNG_EXTENSION))
    file = File.new(filePath)
  isWritten = ImageIO.write(self.result_pSpriteSplitterImageJPanel, self.imageStrings_pSpriteSplitterImageJPanel.PNG, file)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('File: ')\append(StringUtil.getInstance()\toString(file))\append(' Wrote: ')\appendboolean(isWritten)), self, self.commonStrings_pSpriteSplitterImageJPanel.RUN)
  return
do
  jm_fn_29 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BufferedImage')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(SpriteSplitterImageJPanel, 'visit', 3, jm_fn_29, 'ClassOrInterfaceType:BufferedImage,ClassOrInterfaceType:String,INT:')
return SpriteSplitterImageJPanel

