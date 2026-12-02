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
-- package org.allbinary.game.score.displayable
HighScoreTextBox = {}
package.loaded['org.allbinary.game.score.displayable.HighScoreTextBox'] = HighScoreTextBox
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
TextField = java_lazy('javax.microedition.lcdui.TextField')
PostGameCommandFactory = java_lazy('org.allbinary.PostGameCommandFactory')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
HighScoresHelperBaseInterface = java_lazy('org.allbinary.game.score.HighScoresHelperBaseInterface')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CustomTextBox = require('org.allbinary.graphics.form.item.CustomTextBox')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
SimpleTextPaintable = java_lazy('org.allbinary.graphics.paint.SimpleTextPaintable')
VirtualKeyboardEventHandler = java_lazy('org.allbinary.input.event.VirtualKeyboardEventHandler')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
InApplicationPurchaseFactory = java_lazy('org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory')
HighScoreUtil = java_lazy('org.allbinary.game.score.displayable.HighScoreUtil')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
HighScoreTextBox.__index = HighScoreTextBox
HighScoreTextBox.className = 'HighScoreTextBox'
HighScoreTextBox.javaClassName = 'org.allbinary.game.score.displayable.HighScoreTextBox'
setmetatable(HighScoreTextBox, {__index: CustomTextBox})
HighScoreTextBox._init_fields = =>
  self.virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
  if self.highScoreUtil == nil
    self.highScoreUtil = nil
  self.pleaseWait = SimpleTextPaintable.new(self.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance().WHITE)
  self.paintable = NullPaintable.getInstance()
  self.submitted = false
  return
HighScoreTextBox._jinit = (self, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore, backgrounBasicColor, foregroundBasicColor) ->
  java_super_init(CustomTextBox, self, cmdListener, 'New High Score Enter Name:', name, 12, TextField.ANY, Font.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
  HighScoreTextBox._init_fields(self)
  self.highScoreUtil = HighScoreUtil.new(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore)
  operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
  if operatingSystemInterface\isOverScan()
    username = InApplicationPurchaseFactory.getInstance()\getUserName()
    self\getTextFieldItem()\setString(username)
  return self
HighScoreTextBox.new = (...) ->
  self = setmetatable({}, HighScoreTextBox)
  HighScoreTextBox._jinit(self, ...)
  return self
HighScoreTextBox.initCommands = (cmdListener) =>
  self\removeAllCommands()
  PostGameCommandFactory.getInstance()\addCommands(self)
  self\addCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(HighScoreTextBox, 'initCommands', 1, jm_fn_3)
HighScoreTextBox.open = =>
  self.virtualKeyboardEventHandler\open()
  self.paintable = NullPaintable.getInstance()
  java_super(CustomTextBox, 'open', 0)(self)
  return
java_overload(HighScoreTextBox, 'open', 0)
HighScoreTextBox.close = =>
  self.virtualKeyboardEventHandler\close()
  self.paintable = self.pleaseWait
  self.repaintBehavior\onChangeRepaint(self)
  java_super(CustomTextBox, 'close', 0)(self)
  self\removeCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
  self\update()
  if self.submitted
    self.highScoreUtil\saveHighScore()
  else
    nil
  self.paintable = NullPaintable.getInstance()
  self.repaintBehavior\onChangeRepaint(self)
  return
java_overload(HighScoreTextBox, 'close', 0)
HighScoreTextBox.update = =>
  name = self\getTextFieldItem()\getString()
  self.highScoreUtil\update(name)
  java_super(CustomTextBox, 'update', 0)(self)
  return
java_overload(HighScoreTextBox, 'update', 0)
HighScoreTextBox.paint = (graphics) =>
  java_super(CustomTextBox, 'paint', 1)(self, graphics)
  self.paintable\paint(graphics)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HighScoreTextBox, 'paint', 1, jm_fn_4)
HighScoreTextBox.saveHighScore = =>
  self.highScoreUtil\saveHighScore()
  return
java_overload(HighScoreTextBox, 'saveHighScore', 0)
HighScoreTextBox.submit = =>
  self.highScoreUtil\submit(self)
  return
java_overload(HighScoreTextBox, 'submit', 0)
return HighScoreTextBox

