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
-- package org.allbinary.graphics.displayable
MyCanvas = {}
package.loaded['org.allbinary.graphics.displayable.MyCanvas'] = MyCanvas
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
Canvas = require('javax.microedition.lcdui.Canvas')
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
MyCommandInterface = java_lazy('org.allbinary.graphics.displayable.command.MyCommandInterface')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
TouchJ2ME = java_lazy('org.allbinary.input.TouchJ2ME')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Sound = java_lazy('org.allbinary.media.audio.Sound')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABStack = java_lazy('org.allbinary.util.ABStack')
DisplayableInterface = require('org.allbinary.graphics.displayable.DisplayableInterface')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
MyCanvas.__index = MyCanvas
MyCanvas.className = 'MyCanvas'
MyCanvas.javaClassName = 'org.allbinary.graphics.displayable.MyCanvas'
setmetatable(MyCanvas, {__index: Canvas})
MyCanvas.java_implements = ' DisplayableInterface MyCommandInterface '
MyCanvas.java_interfaces = ->
  return {DisplayableInterface, MyCommandInterface}
MyCanvas._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.canvasStrings = CanvasStrings.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.displayInfo = DisplayInfoSingleton.getInstance()
  if self.name_f_pMyCanvas == nil
    self.name_f_pMyCanvas = nil
  if self.childNameList_pMyCanvas == nil
    self.childNameList_pMyCanvas = nil
  if self.commandStack_pMyCanvas == nil
    self.commandStack_pMyCanvas = nil
  self.commandListener_pMyCanvas = NullCommandListener.NULL_COMMAND_LISTENER
  if self.paused_pMyCanvas == nil
    self.paused_pMyCanvas = false
  self.touchME_pMyCanvas = TouchJ2ME.new()
  return
MyCanvas._jinit = (self, name, childNameList) ->
  java_super_init(Canvas, self)
  MyCanvas._init_fields(self)
  self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
  self.displayInfo\update(self, self.canvasStrings.CONSTRUCTOR)
  self.name_f_pMyCanvas = name
  self.childNameList_pMyCanvas = childNameList
  self.commandStack_pMyCanvas = StdUtil.getInstance()\createStack()
  return self
MyCanvas.new = (...) ->
  self = setmetatable({}, MyCanvas)
  MyCanvas._jinit(self, ...)
  return self
MyCanvas.getWidth = =>
  return java_super(Canvas, 'getWidth', 0)(self)
java_overload(MyCanvas, 'getWidth', 0, nil, '')
MyCanvas.getHeight = =>
  return java_super(Canvas, 'getHeight', 0)(self)
java_overload(MyCanvas, 'getHeight', 0, nil, '')
MyCanvas.setFullScreenMode = (mode) =>
  java_super(Canvas, 'setFullScreenMode', 1)(self, mode)
  self.displayInfo\update(self, self.canvasStrings.SET_FULL_SCREEN_MODE)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(MyCanvas, 'setFullScreenMode', 1, jm_fn_3, 'BOOLEAN:')
MyCanvas.sizeChanged = (w, h) =>
  self.displayInfo\update(self, self.canvasStrings.SIZE_CHANGED)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'sizeChanged', 2, jm_fn_4, 'INT:,INT:')
MyCanvas.getCommandStack = =>
  return self.commandStack_pMyCanvas
java_overload(MyCanvas, 'getCommandStack', 0, nil, '')
MyCanvas.isCommand = (command) =>
  return self.commandStack_pMyCanvas\contains(command)
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(MyCanvas, 'isCommand', 1, jm_fn_5, 'ClassOrInterfaceType:Command')
MyCanvas.addCommand = (command) =>
  if not (self.commandStack_pMyCanvas\contains(command))
    self.commandStack_pMyCanvas\push(command)
    java_super(Canvas, 'addCommand', 1)(self, command)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(MyCanvas, 'addCommand', 1, jm_fn_6, 'ClassOrInterfaceType:Command')
MyCanvas.removeCommand = (command) =>
  self.commandStack_pMyCanvas\removeElement(command)
  java_super(Canvas, 'removeCommand', 1)(self, command)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(MyCanvas, 'removeCommand', 1, jm_fn_7, 'ClassOrInterfaceType:Command')
MyCanvas.removeAllCommands = =>
  size = self.commandStack_pMyCanvas\size()
  for index = 0, size - 1
    java_super(Canvas, 'removeCommand', 1)(self, self.commandStack_pMyCanvas\pop())
  return
java_overload(MyCanvas, 'removeAllCommands', 0, nil, '')
MyCanvas.setCommandListener = (l) =>
  java_super(Canvas, 'setCommandListener', 1)(self, l)
  self.commandListener_pMyCanvas = l
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(MyCanvas, 'setCommandListener', 1, jm_fn_8, 'ClassOrInterfaceType:CommandListener')
MyCanvas.getCustomCommandListener = =>
  return self.commandListener_pMyCanvas
java_overload(MyCanvas, 'getCustomCommandListener', 0, nil, '')
MyCanvas.isPaused = =>
  return self.paused_pMyCanvas
java_overload(MyCanvas, 'isPaused', 0, nil, '')
MyCanvas.removePauseCommand = =>
  self\removeCommand(MyCommandsFactory.getInstance().PAUSE_COMMAND)
  return
java_overload(MyCanvas, 'removePauseCommand', 0, nil, '')
MyCanvas.pause = =>
  self.logUtil\putF(self.commonStrings.START, self, self.canvasStrings.PAUSE)
  self\removePauseCommand()
  self\addCommand(MyCommandsFactory.getInstance().RESUME_COMMAND)
  self\setPaused(true)
  return
java_overload(MyCanvas, 'pause', 0, nil, '')
MyCanvas.unPause = =>
  self.logUtil\putF(self.commonStrings.START, self, self.canvasStrings.UN_PAUSE)
  self\removeCommand(MyCommandsFactory.getInstance().RESUME_COMMAND)
  self\addCommand(MyCommandsFactory.getInstance().PAUSE_COMMAND)
  self\setPaused(false)
  return
java_overload(MyCanvas, 'unPause', 0, nil, '')
MyCanvas.process = =>
  self.displayInfo\process()
  return
java_overload(MyCanvas, 'process', 0, nil, '')
MyCanvas.paint = (graphics) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MyCanvas, 'paint', 1, jm_fn_9, 'ClassOrInterfaceType:Graphics')
MyCanvas.draw = (graphics) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MyCanvas, 'draw', 1, jm_fn_10, 'ClassOrInterfaceType:Graphics')
MyCanvas.hasChild = (displayable) =>
  return self.childNameList_pMyCanvas\contains(displayable.name_f_pMyCanvas)
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyCanvas'))
  java_overload(MyCanvas, 'hasChild', 1, jm_fn_11, 'ClassOrInterfaceType:MyCanvas')
MyCanvas.destroy = =>
  self.logUtil\putF('Destroyed MyCanvas', self, 'destroy')
  return
java_overload(MyCanvas, 'destroy', 0, nil, '')
MyCanvas.setPaused = (isPaused) =>
  self.paused_pMyCanvas = isPaused
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(MyCanvas, 'setPaused', 1, jm_fn_12, 'BOOLEAN:')
MyCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'keyPressedByDevice', 2, jm_fn_13, 'INT:,INT:')
MyCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'keyRepeatedByDevice', 2, jm_fn_14, 'INT:,INT:')
MyCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'keyReleasedByDevice', 2, jm_fn_15, 'INT:,INT:')
MyCanvas.pointerDragged = (x, y) =>
  self.touchME_pMyCanvas\pointerDragged(x, y)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'pointerDragged', 2, jm_fn_16, 'INT:,INT:')
MyCanvas.pointerPressed = (x, y) =>
  self.touchME_pMyCanvas\pointerPressed(x, y)
  return
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'pointerPressed', 2, jm_fn_17, 'INT:,INT:')
MyCanvas.pointerReleased = (x, y) =>
  self.touchME_pMyCanvas\pointerReleased(x, y)
  return
do
  jm_fn_18 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(MyCanvas, 'pointerReleased', 2, jm_fn_18, 'INT:,INT:')
MyCanvas.nextSong = (nextSongSound, leftVolume, rightVolume) =>
  return
do
  jm_fn_19 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Sound')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(MyCanvas, 'nextSong', 3, jm_fn_19, 'ClassOrInterfaceType:Sound,INT:,INT:')
return MyCanvas

