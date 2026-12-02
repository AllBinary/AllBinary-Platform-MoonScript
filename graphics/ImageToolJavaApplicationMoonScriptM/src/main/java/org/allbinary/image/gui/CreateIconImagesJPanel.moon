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
CreateIconImagesJPanel = {}
package.loaded['org.allbinary.image.gui.CreateIconImagesJPanel'] = CreateIconImagesJPanel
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
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ImagePersistanceUtil = java_lazy('org.allbinary.media.image.ImagePersistanceUtil')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageProcessorInputCompositeInterface = java_lazy('org.allbinary.media.image.ImageProcessorInputCompositeInterface')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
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
CreateIconImagesJPanel.__index = CreateIconImagesJPanel
CreateIconImagesJPanel.className = 'CreateIconImagesJPanel'
CreateIconImagesJPanel.javaClassName = 'org.allbinary.image.gui.CreateIconImagesJPanel'
setmetatable(CreateIconImagesJPanel, {__index: JPanel})
CreateIconImagesJPanel.java_implements = ' ImageProcessorInputCompositeInterface '
CreateIconImagesJPanel.java_interfaces = ->
  return {ImageProcessorInputCompositeInterface}
CreateIconImagesJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.imageProcessorInput == nil
    self.imageProcessorInput = nil
  if self.aboveJButton == nil
    self.aboveJButton = nil
  return
CreateIconImagesJPanel._jinit = (self, imageProcessorInput) ->
  java_super_init(JPanel, self)
  CreateIconImagesJPanel._init_fields(self)
  self\initComponents()
  self.imageProcessorInput = imageProcessorInput
  numberStringArray = java_new_array(nil, 101)
  numberStringArray[1] = tostring(-1)
  for index = 1, 100 - 1
    numberStringArray[index + 1] = tostring(index)
  araster = self.imageProcessorInput\getBufferedImageArray()[1]\getAlphaRaster()
  if rawequal(araster, nil)
    print('there is no Alpha channel!!!!!!!!!')
  else
    print('Alpha channel found !')
  return self
CreateIconImagesJPanel.new = (...) ->
  self = setmetatable({}, CreateIconImagesJPanel)
  CreateIconImagesJPanel._jinit(self, ...)
  return self
CreateIconImagesJPanel.process = =>
  jm_fn_3 = ->
    java_outer_self = self
    o = Thread.new and Thread.new() or setmetatable({}, {__index: Thread})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_4 = ->
        imageUtil = ImageUtil.getInstance()
        stringMaker = StringMaker.new()
        imageProcessorInput = java_outer_self\getImageProcessorInput()
        files = imageProcessorInput\getFiles()
        iconWidthList = BasicArrayListD.new()
        iconHeightList = BasicArrayListD.new()
        iconWidthList\add(864)
        iconHeightList\add(864)
        ANDROID = 'android-icon-'
        IOS = 'ios-icon-'
        size = iconWidthList\size()
        width = 0
        height = 0
        for index2 = 0, size - 1
          width = require('allbinary_java').number_value((iconWidthList\get(index2)), 'intValue')
          height = require('allbinary_java').number_value((iconHeightList\get(index2)), 'intValue')
          generatedBufferedImageArray = imageUtil\createBufferedImage3(imageProcessorInput\getBufferedImageArray(), width, height, true)
          imagePersistanceUtil = ImagePersistanceUtil.getInstance()
          for index = 0, (generatedBufferedImageArray.n or (#generatedBufferedImageArray)) - 1
            filePath = files[index + 1]\getAbsolutePath()
            endIndex = filePath\lastIndexOf('\\')
            path = string.sub(filePath, (0) + 1, endIndex + 1)
            stringMaker\delete(0, stringMaker\length())
            stringMaker\append(path)\append(ANDROID)\appendint(width)\append(CanvasStrings.getInstance()._PNG)
            newFilePath = tostring(stringMaker)
            imagePersistanceUtil\saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index + 1])
            stringMaker\delete(0, stringMaker\length())
            stringMaker\append(path)\append(IOS)\appendint(width)\append(CanvasStrings.getInstance()._PNG)
            newFilePath = tostring(stringMaker)
            imagePersistanceUtil\saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index + 1])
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
java_overload(CreateIconImagesJPanel, 'process', 0)
CreateIconImagesJPanel.getImageProcessorInput = =>
  return self.imageProcessorInput
java_overload(CreateIconImagesJPanel, 'getImageProcessorInput', 0)
CreateIconImagesJPanel.setImageProcessorInput = (imageProcessorInput) =>
  self.imageProcessorInput = imageProcessorInput
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageProcessorInput'))
  java_overload(CreateIconImagesJPanel, 'setImageProcessorInput', 1, jm_fn_5)
CreateIconImagesJPanel.initComponents = =>
  self.aboveJButton = JButton.new()
  self.aboveJButton\setText('Process')
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.aboveJButtonActionPerformed and self or java_outer_self)\aboveJButtonActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7)
    return o
  self.aboveJButton\addActionListener((jm_fn_6)())
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.aboveJButton)\addGap(0, 335, require('java.lang.Short').MAX_VALUE)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addComponent(self.aboveJButton)\addContainerGap(286, require('java.lang.Short').MAX_VALUE)))
  return
java_overload(CreateIconImagesJPanel, 'initComponents', 0)
CreateIconImagesJPanel.aboveJButtonActionPerformed = (evt) =>
  self\process()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(CreateIconImagesJPanel, 'aboveJButtonActionPerformed', 1, jm_fn_8)
return CreateIconImagesJPanel

