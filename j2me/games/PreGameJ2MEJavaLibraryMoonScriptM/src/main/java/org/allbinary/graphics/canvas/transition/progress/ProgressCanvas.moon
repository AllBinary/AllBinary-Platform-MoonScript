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
  if self.backgroundBasicColor_pProgressCanvas == nil
    self.backgroundBasicColor_pProgressCanvas = nil
  self.GAUGE_PAINTABLE = ProgressPaintable.new(self)
  self.maxValue_pProgressCanvas = 100.0
  if self.gauge == nil
    self.gauge = nil
  self.TEXT_pProgressCanvas = self.commonStrings.LOADING
  self.updateMyFontProcessor_pProgressCanvas = UpdateMyFontProcessor.new(self)
  self.myFontProcessor_pProgressCanvas = self.updateMyFontProcessor_pProgressCanvas
  self.allbinaryMidlet = AllBinaryMidlet.getNullInstance()
  if self.value_pProgressCanvas == nil
    self.value_pProgressCanvas = 0.0
  self.text_pProgressCanvas = self.TEXT_pProgressCanvas
  self.background_pProgressCanvas = true
  self.paintable = self.GAUGE_PAINTABLE
  self.inProgress = false
  jm_fn_3 = ->
    o = Processor.new and Processor.new() or setmetatable({}, {__index: Processor})
    o.pathFindingThreadPool = PathFindingThreadPool.getInstance()
    o.process = =>
      self.pathFindingThreadPool\runAPriorityTask()
      return
    java_overload(o, 'process', 0, nil, '')
    return o
  self.IN_GAME_PROCESSOR_pProgressCanvas = (jm_fn_3)()
  self.inGameProcessor = Processor.getInstance()
  self.progressEndListener = ProgressEndListener.instance_f
  self.backgroundLabel_pProgressCanvas = 'Background AI Game Loading...'
  self.START_BACKGROUND_pProgressCanvas = 'startBackground'
  self.ADD_PORTION = 'addPortion'
  self.ADD_EARLY_PORTION = 'addEarlyPortion'
  return
ProgressCanvas._jinit = (self, title, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(RunnableCanvas, self, NullCommandListener.NULL_COMMAND_LISTENER, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, false)
  ProgressCanvas._init_fields(self)
  self.backgroundBasicColor_pProgressCanvas = backgroundBasicColor
  self.gauge = ABCustomGaugeItem.new(StringUtil.getInstance().EMPTY_STRING, java_int(self.maxValue_pProgressCanvas), 0, backgroundBasicColor, foregroundBasicColor)
  return self
ProgressCanvas.new = (...) ->
  self = setmetatable({}, ProgressCanvas)
  ProgressCanvas._jinit(self, ...)
  return self
ProgressCanvas.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.gauge\setHeight((((font\getHeight() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.myFontProcessor_pProgressCanvas = MyFontProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'updateMeasurement', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
ProgressCanvas.init = (gameMidlet) =>
  self.allbinaryMidlet = gameMidlet
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryMidlet'))
  java_overload(ProgressCanvas, 'init', 1, jm_fn_5, 'ClassOrInterfaceType:AllBinaryMidlet')
ProgressCanvas.update = (graphics) =>
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'update', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
ProgressCanvas.initCommands = (cmdListener) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(ProgressCanvas, 'initCommands', 1, jm_fn_7, 'ClassOrInterfaceType:CommandListener')
ProgressCanvas.getMaxValue = =>
  return self.maxValue_pProgressCanvas
java_overload(ProgressCanvas, 'getMaxValue', 0, nil, '')
ProgressCanvas.start = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
  self\setBackground(true)
  self.gauge\setHeight(30)
  self.gauge\setLabel(self.commonStrings.PLEASE_WAIT)
  self\setText(self.TEXT_pProgressCanvas)
  self\setValue(0)
  self.inGameProcessor = Processor.getInstance()
  self.paintable = self.GAUGE_PAINTABLE
  self.inProgress = true
  return
java_overload(ProgressCanvas, 'start', 0, nil, '')
ProgressCanvas.startBackground = (background) =>
  self.logUtil\putF(self.commonStrings.START, self, self.START_BACKGROUND_pProgressCanvas)
  self\setBackground(background)
  self.myFontProcessor_pProgressCanvas = self.updateMyFontProcessor_pProgressCanvas
  self.gauge\setLabel(self.backgroundLabel_pProgressCanvas)
  self\setText(self.TEXT_pProgressCanvas)
  self\setValue(0)
  self.inGameProcessor = Processor.getInstance()
  self.paintable = self.GAUGE_PAINTABLE
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ProgressCanvas, 'startBackground', 1, jm_fn_8, 'BOOLEAN:')
ProgressCanvas.endActual = =>
  self.allbinaryMidlet\commandAction(GameCommandsFactory.getInstance().SHOW_GAME_CANVAS, NullCanvas.NULL_CANVAS)
  self.inProgress = false
  self\inGame()
  return
java_overload(ProgressCanvas, 'endActual', 0, nil, '')
ProgressCanvas.inGame = =>
  self.progressEndListener\onEndEvent()
  self.inGameProcessor = self.IN_GAME_PROCESSOR_pProgressCanvas
  return
java_overload(ProgressCanvas, 'inGame', 0, nil, '')
ProgressCanvas.end_ = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
  self.gauge\setValue(self\getMaxValue())
  self\endActual()
  self.paintable = NullPaintable.getInstance()
  return
java_overload(ProgressCanvas, 'end_', 0, nil, '')
ProgressCanvas.endFromInitialLazyLoadingComplete = =>
  self.progressEndListener\onEndEvent()
  self.gauge\setValue(self\getMaxValue())
  self.inGameProcessor = self.IN_GAME_PROCESSOR_pProgressCanvas
  return
java_overload(ProgressCanvas, 'endFromInitialLazyLoadingComplete', 0, nil, '')
ProgressCanvas.isInGame = =>
  if rawequal(self.inGameProcessor, self.IN_GAME_PROCESSOR_pProgressCanvas)
    return true
  return false
java_overload(ProgressCanvas, 'isInGame', 0, nil, '')
ProgressCanvas.endIfPaintedSinceStart = =>
  return
java_overload(ProgressCanvas, 'endIfPaintedSinceStart', 0, nil, '')
ProgressCanvas.addEarlyPortion = (value, text, index) =>
  self\setText(require('allbinary_java').to_string(StringMaker.new()\append(text)\append(require('allbinary_java').to_string(SmallIntegerSingletonFactory.getInstance()\getAt(index)))))
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(ProgressCanvas, 'addEarlyPortion', 3, jm_fn_9, 'INT:,ClassOrInterfaceType:String,INT:')
ProgressCanvas.addPortion = (value, text, index) =>
  self\setText(require('allbinary_java').to_string(StringMaker.new()\append(text)\append(require('allbinary_java').to_string(SmallIntegerSingletonFactory.getInstance()\getAt(index)))))
  PreLogUtil.put(self.text_pProgressCanvas, self, self.ADD_PORTION)
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(ProgressCanvas, 'addPortion', 3, jm_fn_10, 'INT:,ClassOrInterfaceType:String,INT:')
ProgressCanvas.addNormalPortion = (value, text) =>
  if not rawequal(self.text_pProgressCanvas, text)
    PreLogUtil.put(text, self, self.ADD_PORTION)
  self\setText(text)
  self.gauge\setValue(self.gauge\getValue() + self\getMaxValue() / (value + 0.0))
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(ProgressCanvas, 'addNormalPortion', 2, jm_fn_11, 'INT:,ClassOrInterfaceType:String')
ProgressCanvas.setValue = (value) =>
  self.value_pProgressCanvas = (value + 0.0)
  self.gauge\setValue((value + 0.0))
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ProgressCanvas, 'setValue', 1, jm_fn_12, 'INT:')
ProgressCanvas.paint = (graphics) =>
  self.paintable\paint(graphics)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paint', 1, jm_fn_13, 'ClassOrInterfaceType:Graphics')
ProgressCanvas.paint2 = (graphics) =>
  self.myFontProcessor_pProgressCanvas\process(graphics)
  graphics\setColor(require('allbinary_java').number_value(self.backgroundBasicColor_pProgressCanvas, 'intValue'))
  graphics\fillRect(0, 0, self.displayInfo\getLastWidth(), self.displayInfo\getLastHeight())
  self.gauge\paintXY(graphics, 0, 0)
  self.hasPainted = true
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paint2', 1, jm_fn_14, 'ClassOrInterfaceType:Graphics')
ProgressCanvas.paintThreed = (graphics) =>
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(ProgressCanvas, 'paintThreed', 1, jm_fn_15, 'ClassOrInterfaceType:Graphics')
ProgressCanvas.getValue = =>
  return self.value_pProgressCanvas
java_overload(ProgressCanvas, 'getValue', 0, nil, '')
ProgressCanvas.setText = (text) =>
  self.text_pProgressCanvas = text
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(ProgressCanvas, 'setText', 1, jm_fn_16, 'ClassOrInterfaceType:String')
ProgressCanvas.getText = =>
  return self.text_pProgressCanvas
java_overload(ProgressCanvas, 'getText', 0, nil, '')
ProgressCanvas.setBackground = (background) =>
  self.background_pProgressCanvas = background
  return
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ProgressCanvas, 'setBackground', 1, jm_fn_17, 'BOOLEAN:')
ProgressCanvas.isBackground = =>
  return self.background_pProgressCanvas
java_overload(ProgressCanvas, 'isBackground', 0, nil, '')
return ProgressCanvas

