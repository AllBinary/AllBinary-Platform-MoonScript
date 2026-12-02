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
MirrorSpriteImageJPanel.__index = MirrorSpriteImageJPanel
MirrorSpriteImageJPanel.className = 'MirrorSpriteImageJPanel'
MirrorSpriteImageJPanel.javaClassName = 'org.allbinary.image.gui.MirrorSpriteImageJPanel'
setmetatable(MirrorSpriteImageJPanel, {__index: JPanel})
MirrorSpriteImageJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
MirrorSpriteImageJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
MirrorSpriteImageJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageStrings = ImageStrings.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.result == nil
    self.result = nil
  if self.generateJButton == nil
    self.generateJButton = nil
  if self.horizontalJCheckBox == nil
    self.horizontalJCheckBox = nil
  if self.imageHeightIsFrameSizeJCheckBox == nil
    self.imageHeightIsFrameSizeJCheckBox = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jLayeredPane1 == nil
    self.jLayeredPane1 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.jPanel2 == nil
    self.jPanel2 = nil
  if self.jPanel3 == nil
    self.jPanel3 = nil
  if self.verticleJCheckBox == nil
    self.verticleJCheckBox = nil
  if self.writeOverOriginalJCheckBox == nil
    self.writeOverOriginalJCheckBox = nil
  return
MirrorSpriteImageJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  MirrorSpriteImageJPanel._init_fields(self)
  self.logUtil\putF('Starting', self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.imageProcessorInput = imageProcessorInput
  return self
MirrorSpriteImageJPanel.new = (...) ->
  self = setmetatable({}, MirrorSpriteImageJPanel)
  MirrorSpriteImageJPanel._jinit(self, ...)
  return self
MirrorSpriteImageJPanel.process = =>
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
          generatedBufferedImageArray = MirrorImageUtil.getInstance()\getImages(bufferedImageArray[index + 1], java_outer_self.verticleJCheckBox\isSelected(), java_outer_self.horizontalJCheckBox\isSelected())
          java_outer_self.result = BufferedImageUtil2.getInstance()\createSpriteImage(generatedBufferedImageArray)
          java_outer_self\getParent()\repaint()
          file = imageProcessorInput\getFiles()[index + 1]
          if not (java_outer_self.writeOverOriginalJCheckBox\isSelected())
            filePath = file\getAbsolutePath()
            extensionIndex = ((string.find(filePath, java_outer_self.imageStrings.PNG_EXTENSION, 1, true) or 0) - 1)
            filePath = require('allbinary_java').to_string(require('allbinary_java').to_string(string.sub(filePath, (0) + 1, extensionIndex)) .. require('allbinary_java').to_string('_mirror')) .. require('allbinary_java').to_string(java_outer_self.imageStrings.PNG_EXTENSION)
            logUtil\putF(require('allbinary_java').to_string('Renamed File: ') .. require('allbinary_java').to_string(filePath), self, java_outer_self.commonStrings.RUN)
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
java_overload(MirrorSpriteImageJPanel, 'process', 0)
MirrorSpriteImageJPanel.initComponents = =>
  self.jLayeredPane1 = JLayeredPane.new()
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
  self.imageHeightIsFrameSizeJCheckBox = JCheckBox.new()
  self.horizontalJCheckBox = JCheckBox.new()
  self.verticleJCheckBox = JCheckBox.new()
  self.writeOverOriginalJCheckBox = JCheckBox.new()
  self.generateJButton = JButton.new()
  self.jPanel3 = JPanel.new()
  self.jLabel2 = JLabel.new()
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(0, 507, require('java.lang.Short').MAX_VALUE))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(0, 230, require('java.lang.Short').MAX_VALUE))
  self.imageHeightIsFrameSizeJCheckBox\setSelected(true)
  self.imageHeightIsFrameSizeJCheckBox\setText('Image Height Is Frame Size')
  self.imageHeightIsFrameSizeJCheckBox\setEnabled(false)
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.imageHeightIsFrameSizeJCheckBoxActionPerformed and self or java_outer_self)\imageHeightIsFrameSizeJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.imageHeightIsFrameSizeJCheckBox\addActionListener((jm_fn_7)())
  self.horizontalJCheckBox\setSelected(true)
  self.horizontalJCheckBox\setText('Horizontal')
  self.horizontalJCheckBox\setEnabled(false)
  self.verticleJCheckBox\setText('Verticle')
  self.verticleJCheckBox\setEnabled(false)
  self.writeOverOriginalJCheckBox\setText('Write Over Original')
  self.generateJButton\setText('Generate')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.generateJButtonActionPerformed and self or java_outer_self)\generateJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10)
    return o
  self.generateJButton\addActionListener((jm_fn_9)())
  jPanel2Layout = GroupLayout.new(self.jPanel2)
  self.jPanel2\setLayout(jPanel2Layout)
  jPanel2Layout\setHorizontalGroup(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel2Layout\createSequentialGroup()\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(self.verticleJCheckBox)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').UNRELATED)\add(self.horizontalJCheckBox)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.imageHeightIsFrameSizeJCheckBox)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.writeOverOriginalJCheckBox)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.generateJButton)))
  jPanel2Layout\setVerticalGroup(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel2Layout\createSequentialGroup()\add(jPanel2Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').BASELINE)\add(self.imageHeightIsFrameSizeJCheckBox, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(self.horizontalJCheckBox)\add(self.verticleJCheckBox)\add(self.writeOverOriginalJCheckBox)\add(self.generateJButton, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, 25, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE))\addContainerGap()))
  self.jLabel2\setText('Results:')
  jPanel3Layout = GroupLayout.new(self.jPanel3)
  self.jPanel3\setLayout(jPanel3Layout)
  jPanel3Layout\setHorizontalGroup(jPanel3Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(jPanel3Layout\createSequentialGroup()\add(self.jLabel2)\addContainerGap(448, require('java.lang.Short').MAX_VALUE)))
  jPanel3Layout\setVerticalGroup(jPanel3Layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(self.jLabel2))
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(require('org.jdesktop.layout.GroupLayout').TRAILING, layout\createSequentialGroup()\addContainerGap()\add(self.jPanel3, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addContainerGap())\add(self.jPanel1, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(layout\createSequentialGroup()\add(self.jPanel2, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(layout\createSequentialGroup()\add(self.jPanel2, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, 25, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.jPanel3, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addPreferredGap(require('org.jdesktop.layout.LayoutStyle').RELATED)\add(self.jPanel1, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(MirrorSpriteImageJPanel, 'initComponents', 0)
MirrorSpriteImageJPanel.generateJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MirrorSpriteImageJPanel, 'generateJButtonActionPerformed', 1, jm_fn_11)
MirrorSpriteImageJPanel.imageHeightIsFrameSizeJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MirrorSpriteImageJPanel, 'imageHeightIsFrameSizeJCheckBoxActionPerformed', 1, jm_fn_12)
MirrorSpriteImageJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(MirrorSpriteImageJPanel, 'getImageProcessorInput', 0)
MirrorSpriteImageJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(MirrorSpriteImageJPanel, 'setImageProcessorInput', 1, jm_fn_13)
return MirrorSpriteImageJPanel

