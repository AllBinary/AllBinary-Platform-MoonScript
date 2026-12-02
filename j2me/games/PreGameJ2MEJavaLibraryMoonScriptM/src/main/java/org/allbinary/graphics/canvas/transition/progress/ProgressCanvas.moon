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
-- package org.allbinary.graphics.canvas.transition.progress
ProgressCanvas = {}
package.loaded['org.allbinary.graphics.canvas.transition.progress.ProgressCanvas'] = ProgressCanvas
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
NullCanvas = java_lazy('javax.microedition.lcdui.NullCanvas')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
Processor = java_lazy('org.allbinary.canvas.Processor')
RunnableCanvas = require('org.allbinary.canvas.RunnableCanvas')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
ABCustomGaugeItem = java_lazy('org.allbinary.graphics.form.item.ABCustomGaugeItem')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryMidlet = java_lazy('org.allbinary.midlet.AllBinaryMidlet')
PathFindingThreadPool = java_lazy('org.allbinary.thread.PathFindingThreadPool')
ThreadPool = java_lazy('org.allbinary.thread.ThreadPool')
ProgressEndListener = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressEndListener')
ProgressPaintable = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressPaintable')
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
ProgressCanvas.__index = ProgressCanvas
ProgressCanvas.className = 'ProgressCanvas'
ProgressCanvas.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.ProgressCanvas'
setmetatable(ProgressCanvas, {__index: RunnableCanvas})
ProgressCanvas.java_implements = ' PaintableInterface UpdateMyFontInterface '
ProgressCanvas.java_interfaces = ->
  return {PaintableInterface, UpdateMyFontInterface}
ProgressCanvas._init_fields = =>
  if self.hasPainted == nil
    self.hasPainted = false
  if self.backgroundBasicColor == nil
    self.backgroundBasicColor = nil
  self.GAUGE_PAINTABLE = ProgressPaintable.new(self)
  self.maxValue = 100.0
  if self.gauge == nil
    self.gauge = nil
  self.TEXT = self.commonStrings.LOADING
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.allbinaryMidlet = AllBinaryMidlet.getNullInstance()
  if self.value == nil
    self.value = 0.0
  self.text = self.TEXT
  self.background = true
  self.paintable = self.GAUGE_PAINTABLE
  self.inProgress = false
  jm_fn_3 = ->
    o = Processor.new and Processor.new() or setmetatable({}, {__index: Processor})
    self.pathFindingThreadPool = PathFindingThreadPool.getInstance()
    o.process = =>
      self.pathFindingThreadPool\runAPriorityTask()
      return
    java_overload(o, 'process', 0)
    return o
  self.IN_GAME_PROCESSOR = (jm_fn_3)()
  self.inGameProcessor = Processor.getInstance()
  self.progressEndListener = ProgressEndListener.instance_f
  self.backgroundLabel = 'Background AI Game Loading...'
  self.START_BACKGROUND = 'startBackground'
  self.ADD_PORTION = 'addPortion'
  self.ADD_EARLY_PORTION = 'addEarlyPortion'
  return
ProgressCanvas._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(RunnableCanvas, self, NullCommandListener.NULL_COMMAND_LISTENER, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, false)
  ProgressCanvas._init_fields(self)
  self.backgroundBasicColor = backgroundBasicColor
  self.gauge = ABCustomGaugeItem.new(StringUtil.getInstance().EMPTY_STRING, java_int(self.maxValue), 0, backgroundBasicColor, foregroundBasicColor)
  return self
ProgressCanvas.new = (...) ->
  self = setmetatable({}, ProgressCanvas)
  ProgressCanvas._jinit(self, ...)
  return self
ProgressCanvas.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.gauge\setHeight(font\getHeight() + 2)
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'updateMeasurement', 1, jm_fn_4)
ProgressCanvas.init = (gameMidlet) =>
  self.allbinaryMidlet = gameMidlet
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryMidlet'))
  java_overload(ProgressCanvas, 'init', 1, jm_fn_5)
ProgressCanvas.update = (graphics) =>
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'update', 1, jm_fn_6)
ProgressCanvas.initCommands = (cmdListener) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(ProgressCanvas, 'initCommands', 1, jm_fn_7)
ProgressCanvas.getMaxValue = =>
  return self.maxValue
java_overload(ProgressCanvas, 'getMaxValue', 0)
ProgressCanvas.start = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
  self\setBackground(true)
  self.gauge\setHeight(30)
  self.gauge\setLabel(self.commonStrings.PLEASE_WAIT)
  self\setText(self.TEXT)
  self\setValue(0)
  self.inGameProcessor = Processor.getInstance()
  self.paintable = self.GAUGE_PAINTABLE
  self.inProgress = true
  return
java_overload(ProgressCanvas, 'start', 0)
ProgressCanvas.startBackground = (background) =>
  self.logUtil\putF(self.commonStrings.START, self, self.START_BACKGROUND)
  self\setBackground(background)
  self.myFontProcessor = self.updateMyFontProcessor
  self.gauge\setLabel(self.backgroundLabel)
  self\setText(self.TEXT)
  self\setValue(0)
  self.inGameProcessor = Processor.getInstance()
  self.paintable = self.GAUGE_PAINTABLE
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ProgressCanvas, 'startBackground', 1, jm_fn_8)
ProgressCanvas.endActual = =>
  self.allbinaryMidlet\commandAction(GameCommandsFactory.getInstance().SHOW_GAME_CANVAS, NullCanvas.NULL_CANVAS)
  self.inProgress = false
  self\inGame()
  return
java_overload(ProgressCanvas, 'endActual', 0)
ProgressCanvas.inGame = =>
  self.progressEndListener\onEndEvent()
  self.inGameProcessor = self.IN_GAME_PROCESSOR
  return
java_overload(ProgressCanvas, 'inGame', 0)
ProgressCanvas.end_ = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
  self.gauge\setValue(self\getMaxValue())
  self\endActual()
  self.paintable = NullPaintable.getInstance()
  return
java_overload(ProgressCanvas, 'end_', 0)
ProgressCanvas.endFromInitialLazyLoadingComplete = =>
  self.progressEndListener\onEndEvent()
  self.gauge\setValue(self\getMaxValue())
  self.inGameProcessor = self.IN_GAME_PROCESSOR
  return
java_overload(ProgressCanvas, 'endFromInitialLazyLoadingComplete', 0)
ProgressCanvas.isInGame = =>
  if rawequal(self.inGameProcessor, self.IN_GAME_PROCESSOR)
    return true
  return false
java_overload(ProgressCanvas, 'isInGame', 0)
ProgressCanvas.endIfPaintedSinceStart = =>
  return
java_overload(ProgressCanvas, 'endIfPaintedSinceStart', 0)
ProgressCanvas.addEarlyPortion = (value, text, index) =>
  self\setText(tostring(StringMaker.new()\append(text)\append(tostring(SmallIntegerSingletonFactory.getInstance()\getAt(index)))))
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(ProgressCanvas, 'addEarlyPortion', 3, jm_fn_9)
ProgressCanvas.addPortion = (value, text, index) =>
  self\setText(tostring(StringMaker.new()\append(text)\append(tostring(SmallIntegerSingletonFactory.getInstance()\getAt(index)))))
  PreLogUtil.put(self.text, self, self.ADD_PORTION)
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(ProgressCanvas, 'addPortion', 3, jm_fn_10)
ProgressCanvas.addNormalPortion = (value, text) =>
  if not rawequal(self.text, text)
    PreLogUtil.put(text, self, self.ADD_PORTION)
  self\setText(text)
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(ProgressCanvas, 'addNormalPortion', 2, jm_fn_11)
ProgressCanvas.setValue = (value) =>
  self.value = (value + 0.0)
  self.gauge\setValue((value + 0.0))
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ProgressCanvas, 'setValue', 1, jm_fn_12)
ProgressCanvas.paint = (graphics) =>
  self.paintable\paint(graphics)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paint', 1, jm_fn_13)
ProgressCanvas.paint2 = (graphics) =>
  self.myFontProcessor\process(graphics)
  graphics\setColor(require('allbinary_java').number_value(self.backgroundBasicColor, 'intValue'))
  graphics\fillRect(0, 0, self.displayInfo\getLastWidth(), self.displayInfo\getLastHeight())
  self.gauge\paintXY(graphics, 0, 0)
  self.hasPainted = true
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paint2', 1, jm_fn_14)
ProgressCanvas.paintThreed = (graphics) =>
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paintThreed', 1, jm_fn_15)
ProgressCanvas.getValue = =>
  return self.value
java_overload(ProgressCanvas, 'getValue', 0)
ProgressCanvas.setText = (text) =>
  self.text = text
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(ProgressCanvas, 'setText', 1, jm_fn_16)
ProgressCanvas.getText = =>
  return self.text
java_overload(ProgressCanvas, 'getText', 0)
ProgressCanvas.setBackground = (background) =>
  self.background = background
  return
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ProgressCanvas, 'setBackground', 1, jm_fn_17)
ProgressCanvas.isBackground = =>
  return self.background
java_overload(ProgressCanvas, 'isBackground', 0)
return ProgressCanvas

