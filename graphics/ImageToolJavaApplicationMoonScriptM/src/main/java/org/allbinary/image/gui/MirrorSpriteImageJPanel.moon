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
MirrorSpriteImageJPanel = {}
package.loaded['org.allbinary.image.gui.MirrorSpriteImageJPanel'] = MirrorSpriteImageJPanel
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
BufferedImageUtil2 = java_lazy('org.allbinary.media.image.BufferedImageUtil2')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ImageStrings = java_lazy('org.allbinary.media.image.ImageStrings')
MirrorImageUtil = java_lazy('org.allbinary.media.image.MirrorImageUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JLabel = java_lazy('javax.swing.JLabel')
JLayeredPane = java_lazy('javax.swing.JLayeredPane')
JPanel = java_lazy('javax.swing.JPanel')
GroupLayout = java_lazy('org.jdesktop.layout.GroupLayout')
LayoutStyle = java_lazy('org.jdesktop.layout.LayoutStyle')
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
MirrorSpriteImageJPanel.__index = MirrorSpriteImageJPanel
MirrorSpriteImageJPanel.className = 'MirrorSpriteImageJPanel'
MirrorSpriteImageJPanel.javaClassName = 'org.allbinary.image.gui.MirrorSpriteImageJPanel'
setmetatable(MirrorSpriteImageJPanel, {__index: JPanel})
MirrorSpriteImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
MirrorSpriteImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
MirrorSpriteImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pMirrorSpriteImageJPanel = CommonStrings.getInstance()
  self.imageStrings_pMirrorSpriteImageJPanel = ImageStrings.getInstance()
  if self.imageProcessorInput_pMirrorSpriteImageJPanel == nil
    self.imageProcessorInput_pMirrorSpriteImageJPanel = nil
  if self.result_pMirrorSpriteImageJPanel == nil
    self.result_pMirrorSpriteImageJPanel = nil
  if self.generateJButton_pMirrorSpriteImageJPanel == nil
    self.generateJButton_pMirrorSpriteImageJPanel = nil
  if self.horizontalJCheckBox_pMirrorSpriteImageJPanel == nil
    self.horizontalJCheckBox_pMirrorSpriteImageJPanel = nil
  if self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel == nil
    self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel = nil
  if self.jLabel2_pMirrorSpriteImageJPanel == nil
    self.jLabel2_pMirrorSpriteImageJPanel = nil
  if self.jLayeredPane1_pMirrorSpriteImageJPanel == nil
    self.jLayeredPane1_pMirrorSpriteImageJPanel = nil
  if self.jPanel1_pMirrorSpriteImageJPanel == nil
    self.jPanel1_pMirrorSpriteImageJPanel = nil
  if self.jPanel2_pMirrorSpriteImageJPanel == nil
    self.jPanel2_pMirrorSpriteImageJPanel = nil
  if self.jPanel3_pMirrorSpriteImageJPanel == nil
    self.jPanel3_pMirrorSpriteImageJPanel = nil
  if self.verticleJCheckBox_pMirrorSpriteImageJPanel == nil
    self.verticleJCheckBox_pMirrorSpriteImageJPanel = nil
  if self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel == nil
    self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel = nil
  return
MirrorSpriteImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  MirrorSpriteImageJPanel._init_fields(self)
  self.logUtil\putF('Starting', self, self.commonStrings_pMirrorSpriteImageJPanel.CONSTRUCTOR)
  self\initComponents()
  self.imageProcessorInput_pMirrorSpriteImageJPanel = imageProcessorInput
  return self
MirrorSpriteImageJPanel.new = (...) ->
  self = setmetatable({}, MirrorSpriteImageJPanel)
  MirrorSpriteImageJPanel._jinit(self, ...)
  return self
MirrorSpriteImageJPanel.process = =>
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
          generatedBufferedImageArray = MirrorImageUtil.getInstance()\getImages(bufferedImageArray[index + 1], java_outer_self.verticleJCheckBox_pMirrorSpriteImageJPanel\isSelected(), java_outer_self.horizontalJCheckBox_pMirrorSpriteImageJPanel\isSelected())
          java_outer_self.result_pMirrorSpriteImageJPanel = BufferedImageUtil2.getInstance()\createSpriteImage(generatedBufferedImageArray)
          java_outer_self\getParent()\repaint()
          file = imageProcessorInput\getFiles()[index + 1]
          if not (java_outer_self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel\isSelected())
            filePath = file\getAbsolutePath()
            extensionIndex = ((string.find(filePath, java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG_EXTENSION, 1, true) or 0) - 1)
            filePath = require('allbinary_java').to_string(string.sub(filePath, (0) + 1, extensionIndex)) .. '_mirror' .. require('allbinary_java').to_string(java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG_EXTENSION)
            logUtil\putF('Renamed File: ' .. require('allbinary_java').to_string(filePath), self, java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN)
            file = File.new(filePath)
          isWritten = ImageIO.write(java_outer_self.result_pMirrorSpriteImageJPanel, java_outer_self.imageStrings_pMirrorSpriteImageJPanel.PNG, file)
          logUtil\putF('File: ' .. require('allbinary_java').to_string(file) .. ' Wrote: ' .. require('allbinary_java').to_string(isWritten), self, java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(java_outer_self.commonStrings_pMirrorSpriteImageJPanel.EXCEPTION, self, java_outer_self.commonStrings_pMirrorSpriteImageJPanel.RUN, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  (jm_fn_3)()\start()
  return
java_overload(MirrorSpriteImageJPanel, 'process', 0, nil, '')
MirrorSpriteImageJPanel.initComponents = =>
  self.jLayeredPane1_pMirrorSpriteImageJPanel = JLayeredPane.new()
  jm_fn_5 = ->
    java_outer_self = self
    o = JPanel.new and JPanel.new() or setmetatable({}, {__index: JPanel})
    o.paint = (graphics) =>
      if not rawequal(java_outer_self.result_pMirrorSpriteImageJPanel, nil)
        graphics\drawImage(java_outer_self.result_pMirrorSpriteImageJPanel, 0, 0, java_outer_self.result_pMirrorSpriteImageJPanel\getWidth(nil), java_outer_self.result_pMirrorSpriteImageJPanel\getHeight(nil), nil)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
    java_overload(o, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
    return o
  self.jPanel1_pMirrorSpriteImageJPanel = (jm_fn_5)()
  self.jPanel2_pMirrorSpriteImageJPanel = JPanel.new()
  self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel = JCheckBox.new()
  self.horizontalJCheckBox_pMirrorSpriteImageJPanel = JCheckBox.new()
  self.verticleJCheckBox_pMirrorSpriteImageJPanel = JCheckBox.new()
  self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel = JCheckBox.new()
  self.generateJButton_pMirrorSpriteImageJPanel = JButton.new()
  self.jPanel3_pMirrorSpriteImageJPanel = JPanel.new()
  self.jLabel2_pMirrorSpriteImageJPanel = JLabel.new()
  jPanel1Layout = GroupLayout.new(self.jPanel1_pMirrorSpriteImageJPanel)
  self.jPanel1_pMirrorSpriteImageJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.LEADING)\add(0, 507, require('java.lang.Short').MAX_VALUE))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.LEADING)\add(0, 230, require('java.lang.Short').MAX_VALUE))
  self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel\setSelected(true)
  self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel\setText('Image Height Is Frame Size')
  self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel\setEnabled(false)
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.imageHeightIsFrameSizeJCheckBoxActionPerformed and self or java_outer_self)\imageHeightIsFrameSizeJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel\addActionListener((jm_fn_7)())
  self.horizontalJCheckBox_pMirrorSpriteImageJPanel\setSelected(true)
  self.horizontalJCheckBox_pMirrorSpriteImageJPanel\setText('Horizontal')
  self.horizontalJCheckBox_pMirrorSpriteImageJPanel\setEnabled(false)
  self.verticleJCheckBox_pMirrorSpriteImageJPanel\setText('Verticle')
  self.verticleJCheckBox_pMirrorSpriteImageJPanel\setEnabled(false)
  self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel\setText('Write Over Original')
  self.generateJButton_pMirrorSpriteImageJPanel\setText('Generate')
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
  self.generateJButton_pMirrorSpriteImageJPanel\addActionListener((jm_fn_9)())
  jPanel2Layout = GroupLayout.new(self.jPanel2_pMirrorSpriteImageJPanel)
  self.jPanel2_pMirrorSpriteImageJPanel\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel2Layout\createSequentialGroup()\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(self.verticleJCheckBox_pMirrorSpriteImageJPanel)\addPreferredGap(LayoutStyle.UNRELATED)\add(self.horizontalJCheckBox_pMirrorSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel)\addPreferredGap(LayoutStyle.RELATED)\add(self.generateJButton_pMirrorSpriteImageJPanel)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel2Layout\createSequentialGroup()\add(jPanel2Layout\createParallelGroup(GroupLayout.BASELINE)\add(self.imageHeightIsFrameSizeJCheckBox_pMirrorSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(self.horizontalJCheckBox_pMirrorSpriteImageJPanel)\add(self.verticleJCheckBox_pMirrorSpriteImageJPanel)\add(self.writeOverOriginalJCheckBox_pMirrorSpriteImageJPanel)\add(self.generateJButton_pMirrorSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, 25, GroupLayout.PREFERRED_SIZE))\addContainerGap()))
  self.jLabel2_pMirrorSpriteImageJPanel\setText('Results:')
  jPanel3Layout = GroupLayout.new(self.jPanel3_pMirrorSpriteImageJPanel)
  self.jPanel3_pMirrorSpriteImageJPanel\setLayout(jPanel3Layout)
  jPanel3Layout\setHorizontalGroup(jPanel3Layout\createParallelGroup(GroupLayout.LEADING)\add(jPanel3Layout\createSequentialGroup()\add(self.jLabel2_pMirrorSpriteImageJPanel)\addContainerGap(448, require('java.lang.Short').MAX_VALUE)))
  jPanel3Layout\setVerticalGroup(jPanel3Layout\createParallelGroup(GroupLayout.LEADING)\add(self.jLabel2_pMirrorSpriteImageJPanel))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.LEADING)\add(GroupLayout.TRAILING, layout\createSequentialGroup()\addContainerGap()\add(self.jPanel3_pMirrorSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addContainerGap())\add(self.jPanel1_pMirrorSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(layout\createSequentialGroup()\add(self.jPanel2_pMirrorSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addContainerGap(GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.LEADING)\add(layout\createSequentialGroup()\add(self.jPanel2_pMirrorSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, 25, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.RELATED)\add(self.jPanel3_pMirrorSpriteImageJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.RELATED)\add(self.jPanel1_pMirrorSpriteImageJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(MirrorSpriteImageJPanel, 'initComponents', 0, nil, '')
MirrorSpriteImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MirrorSpriteImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
MirrorSpriteImageJPanel.imageHeightIsFrameSizeJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MirrorSpriteImageJPanel, 'imageHeightIsFrameSizeJCheckBoxActionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
MirrorSpriteImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput_pMirrorSpriteImageJPanel
java_overload(MirrorSpriteImageJPanel, 'getImageProcessorInput', 0, nil, '')
MirrorSpriteImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput_pMirrorSpriteImageJPanel = imageProcessorInput
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(MirrorSpriteImageJPanel, 'setImageProcessorInput', 1, jm_fn_13, 'ClassOrInterfaceType:ImageProcessorInput')
return MirrorSpriteImageJPanel

