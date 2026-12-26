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
CanvasImageJPanel = {}
package.loaded['org.allbinary.image.gui.CanvasImageJPanel'] = CanvasImageJPanel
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
CanvasExpandUtil = java_lazy('org.allbinary.media.image.CanvasExpandUtil')
CanvasTrimUtil = java_lazy('org.allbinary.media.image.CanvasTrimUtil')
ImageProcessedVisitor = java_lazy('org.allbinary.media.image.ImageProcessedVisitor')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageStrings = java_lazy('org.allbinary.media.image.ImageStrings')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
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
CanvasImageJPanel.__index = CanvasImageJPanel
CanvasImageJPanel.className = 'CanvasImageJPanel'
CanvasImageJPanel.javaClassName = 'org.allbinary.image.gui.CanvasImageJPanel'
setmetatable(CanvasImageJPanel, {__index: JPanel})
CanvasImageJPanel.java_implements = ' ImageProcessedVisitor '
CanvasImageJPanel.java_interfaces = ->
  return {ImageProcessedVisitor}
CanvasImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pCanvasImageJPanel = CommonStrings.getInstance()
  self.commonSeps_pCanvasImageJPanel = CommonSeps.getInstance()
  self.imageStrings_pCanvasImageJPanel = ImageStrings.getInstance()
  if self.imageProcessorInput_pCanvasImageJPanel == nil
    self.imageProcessorInput_pCanvasImageJPanel = nil
  if self.result_pCanvasImageJPanel == nil
    self.result_pCanvasImageJPanel = nil
  if self.generateJButton_pCanvasImageJPanel == nil
    self.generateJButton_pCanvasImageJPanel = nil
  if self.heightReductionTextField_pCanvasImageJPanel == nil
    self.heightReductionTextField_pCanvasImageJPanel = nil
  if self.heightReductionTextField1_pCanvasImageJPanel == nil
    self.heightReductionTextField1_pCanvasImageJPanel = nil
  if self.jLabel4_pCanvasImageJPanel == nil
    self.jLabel4_pCanvasImageJPanel = nil
  if self.jLabel5_pCanvasImageJPanel == nil
    self.jLabel5_pCanvasImageJPanel = nil
  if self.jLabel6_pCanvasImageJPanel == nil
    self.jLabel6_pCanvasImageJPanel = nil
  if self.jLabel7_pCanvasImageJPanel == nil
    self.jLabel7_pCanvasImageJPanel = nil
  if self.jLabel8_pCanvasImageJPanel == nil
    self.jLabel8_pCanvasImageJPanel = nil
  if self.jPanel1_pCanvasImageJPanel == nil
    self.jPanel1_pCanvasImageJPanel = nil
  if self.jPanel2_pCanvasImageJPanel == nil
    self.jPanel2_pCanvasImageJPanel = nil
  if self.widthReductionTextField_pCanvasImageJPanel == nil
    self.widthReductionTextField_pCanvasImageJPanel = nil
  if self.widthReductionTextField1_pCanvasImageJPanel == nil
    self.widthReductionTextField1_pCanvasImageJPanel = nil
  if self.writeOverOriginalJCheckBox_pCanvasImageJPanel == nil
    self.writeOverOriginalJCheckBox_pCanvasImageJPanel = nil
  return
CanvasImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  CanvasImageJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput_pCanvasImageJPanel = imageProcessorInput
  return self
CanvasImageJPanel.new = (...) ->
  self = setmetatable({}, CanvasImageJPanel)
  CanvasImageJPanel._jinit(self, ...)
  return self
CanvasImageJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = require('java.lang.Thread').new and require('java.lang.Thread').new() or setmetatable({}, {__index: require('java.lang.Thread')})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        canvasTrimUtil = CanvasTrimUtil.getInstance()
        canvasExpandUtil = CanvasExpandUtil.getInstance()
        leftReduction = require('java.lang.Integer').valueOf(java_outer_self.widthReductionTextField1_pCanvasImageJPanel\getText())
        topReduction = require('java.lang.Integer').valueOf(java_outer_self.heightReductionTextField1_pCanvasImageJPanel\getText())
        widthReduction = require('java.lang.Integer').valueOf(java_outer_self.widthReductionTextField_pCanvasImageJPanel\getText())
        heightReduction = require('java.lang.Integer').valueOf(java_outer_self.heightReductionTextField_pCanvasImageJPanel\getText())
        if leftReduction <= 0 or topReduction <= 0 or widthReduction <= 0 or heightReduction <= 0
          canvasTrimUtil\process(java_outer_self\getImageProcessorInput(), (((-(leftReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(topReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(widthReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(heightReduction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_outer_self)
        else
          canvasExpandUtil\process(java_outer_self\getImageProcessorInput(), leftReduction, topReduction, java_outer_self)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pCanvasImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pCanvasImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_3)()\start()
  return
java_overload(CanvasImageJPanel, 'process', 0, nil, '')
CanvasImageJPanel.initComponents = =>
  self.writeOverOriginalJCheckBox_pCanvasImageJPanel = JCheckBox.new()
  jm_fn_5 = ->
    java_outer_self = self
    o = JPanel.new and JPanel.new() or setmetatable({}, {__index: JPanel})
    o.paint = (graphics) =>
      if not rawequal(java_outer_self.result_pCanvasImageJPanel, nil)
        graphics\drawImage(java_outer_self.result_pCanvasImageJPanel, 0, 0, java_outer_self.result_pCanvasImageJPanel\getWidth(nil), java_outer_self.result_pCanvasImageJPanel\getHeight(nil), nil)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
    java_overload(o, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
    return o
  self.jPanel1_pCanvasImageJPanel = (jm_fn_5)()
  self.generateJButton_pCanvasImageJPanel = JButton.new()
  self.jLabel4_pCanvasImageJPanel = JLabel.new()
  self.jPanel2_pCanvasImageJPanel = JPanel.new()
  self.jLabel5_pCanvasImageJPanel = JLabel.new()
  self.widthReductionTextField_pCanvasImageJPanel = JTextField.new()
  self.jLabel6_pCanvasImageJPanel = JLabel.new()
  self.heightReductionTextField_pCanvasImageJPanel = JTextField.new()
  self.widthReductionTextField1_pCanvasImageJPanel = JTextField.new()
  self.jLabel7_pCanvasImageJPanel = JLabel.new()
  self.jLabel8_pCanvasImageJPanel = JLabel.new()
  self.heightReductionTextField1_pCanvasImageJPanel = JTextField.new()
  self.writeOverOriginalJCheckBox_pCanvasImageJPanel\setSelected(true)
  self.writeOverOriginalJCheckBox_pCanvasImageJPanel\setText('Write Over Original')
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
  self.writeOverOriginalJCheckBox_pCanvasImageJPanel\addActionListener((jm_fn_7)())
  jPanel1Layout = GroupLayout.new(self.jPanel1_pCanvasImageJPanel)
  self.jPanel1_pCanvasImageJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 0, require('java.lang.Short').MAX_VALUE))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 196, require('java.lang.Short').MAX_VALUE))
  self.generateJButton_pCanvasImageJPanel\setText('Generate')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.generateJButton_pCanvasImageJPanel\addActionListener((jm_fn_9)())
  self.jLabel4_pCanvasImageJPanel\setText('Results:')
  self.jLabel5_pCanvasImageJPanel\setText('Right:')
  self.widthReductionTextField_pCanvasImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.widthReductionTextFieldActionPerformed and self or java_outer_self)\widthReductionTextFieldActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.widthReductionTextField_pCanvasImageJPanel\addActionListener((jm_fn_11)())
  self.jLabel6_pCanvasImageJPanel\setText('Bottom')
  self.heightReductionTextField_pCanvasImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.widthReductionTextField1_pCanvasImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.widthReductionTextField1ActionPerformed and self or java_outer_self)\widthReductionTextField1ActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.widthReductionTextField1_pCanvasImageJPanel\addActionListener((jm_fn_13)())
  self.jLabel7_pCanvasImageJPanel\setText('Top')
  self.jLabel8_pCanvasImageJPanel\setText('Left:')
  self.heightReductionTextField1_pCanvasImageJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  jPanel2Layout = GroupLayout.new(self.jPanel2_pCanvasImageJPanel)
  self.jPanel2_pCanvasImageJPanel\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel2Layout\createSequentialGroup()\addContainerGap()\addComponent(self.jLabel8_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.widthReductionTextField1_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel5_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.widthReductionTextField_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel7_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.heightReductionTextField1_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel6_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.heightReductionTextField_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE)\addContainerGap(140, require('java.lang.Short').MAX_VALUE)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout\createSequentialGroup()\addGap(0, 16, require('java.lang.Short').MAX_VALUE)\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel6_pCanvasImageJPanel)\addComponent(self.heightReductionTextField_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel8_pCanvasImageJPanel)\addComponent(self.widthReductionTextField1_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel7_pCanvasImageJPanel)\addComponent(self.heightReductionTextField1_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addGroup(jPanel2Layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel5_pCanvasImageJPanel)\addComponent(self.widthReductionTextField_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)))))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2_pCanvasImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGap(78, 78, 78))\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addComponent(self.jPanel1_pCanvasImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel4_pCanvasImageJPanel)\addGroup(layout\createSequentialGroup()\addComponent(self.writeOverOriginalJCheckBox_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.generateJButton_pCanvasImageJPanel)))\addGap(0, 0, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jPanel2_pCanvasImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.generateJButton_pCanvasImageJPanel)\addComponent(self.writeOverOriginalJCheckBox_pCanvasImageJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel4_pCanvasImageJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1_pCanvasImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(CanvasImageJPanel, 'initComponents', 0, nil, '')
CanvasImageJPanel.writeOverOriginalJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(CanvasImageJPanel, 'writeOverOriginalJCheckBoxActionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
CanvasImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(CanvasImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_16, 'ClassOrInterfaceType:ActionEvent')
CanvasImageJPanel.widthReductionTextFieldActionPerformed = (evt) =>
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(CanvasImageJPanel, 'widthReductionTextFieldActionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
CanvasImageJPanel.widthReductionTextField1ActionPerformed = (evt) =>
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(CanvasImageJPanel, 'widthReductionTextField1ActionPerformed', 1, jm_fn_18, 'ClassOrInterfaceType:ActionEvent')
CanvasImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pCanvasImageJPanel
java_overload(CanvasImageJPanel, 'getImageProcessorInput', 0, nil, '')
CanvasImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pCanvasImageJPanel = imageProcessorInput
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(CanvasImageJPanel, 'setImageProcessorInput', 1, jm_fn_19, 'ClassOrInterfaceType:ImageProcessorInput')
CanvasImageJPanel.visit = (generatedBufferedImage, name, index) =>
  self.logUtil\putF(self.commonStrings_pCanvasImageJPanel.VISIT, self, self.commonStrings_pCanvasImageJPanel.VISIT)
  self.result_pCanvasImageJPanel = generatedBufferedImage
  self\getParent()\repaint()
  file = self.imageProcessorInput_pCanvasImageJPanel\getFiles()[index + 1]
  if not (self.writeOverOriginalJCheckBox_pCanvasImageJPanel\isSelected())
    filePath = file\getAbsolutePath()
    extensionIndex = ((string.find(filePath, self.imageStrings_pCanvasImageJPanel.PNG_EXTENSION, 1, true) or 0) - 1)
    filePath = require('allbinary_java').to_string(StringMaker.new()\append(string.sub(filePath, (0) + 1, extensionIndex))\append(self.commonSeps_pCanvasImageJPanel.UNDERSCORE)\append(name)\append(self.imageStrings_pCanvasImageJPanel.PNG_EXTENSION))
    file = File.new(filePath)
  isWritten = ImageIO.write(self.result_pCanvasImageJPanel, self.imageStrings_pCanvasImageJPanel.PNG, file)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('File: ')\append(StringUtil.getInstance()\toString(file))\append(' Wrote: ')\appendboolean(isWritten)), self, self.commonStrings_pCanvasImageJPanel.RUN)
  return
do
  jm_fn_20 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BufferedImage')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(CanvasImageJPanel, 'visit', 3, jm_fn_20, 'ClassOrInterfaceType:BufferedImage,ClassOrInterfaceType:String,INT:')
return CanvasImageJPanel

