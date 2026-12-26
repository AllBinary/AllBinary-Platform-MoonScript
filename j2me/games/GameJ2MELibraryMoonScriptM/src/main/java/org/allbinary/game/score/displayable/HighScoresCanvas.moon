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
HighScoresCanvas = {}
package.loaded['org.allbinary.game.score.displayable.HighScoresCanvas'] = HighScoresCanvas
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
GameCommandCanvas = require('org.allbinary.game.displayable.canvas.GameCommandCanvas')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
ColorFillBasePaintable = java_lazy('org.allbinary.game.paint.ColorFillBasePaintable')
ColorFillPaintableFactory = java_lazy('org.allbinary.game.paint.ColorFillPaintableFactory')
HighScoreCommandsFactory = java_lazy('org.allbinary.game.score.HighScoreCommandsFactory')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
HighScoresCanvasInputProcessor = java_lazy('org.allbinary.game.score.HighScoresCanvasInputProcessor')
HighScoresCanvasInputProcessorFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
HighScoresHelperBase = java_lazy('org.allbinary.game.score.HighScoresHelperBase')
HighScoresPaintable = java_lazy('org.allbinary.game.score.HighScoresPaintable')
HighScoresResultsListener = java_lazy('org.allbinary.game.score.HighScoresResultsListener')
NoHighScoresFactory = java_lazy('org.allbinary.game.score.NoHighScoresFactory')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
SimpleTextPaintable = java_lazy('org.allbinary.graphics.paint.SimpleTextPaintable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SecondaryThreadPool = java_lazy('org.allbinary.thread.SecondaryThreadPool')
HighScoreRunnable = java_lazy('org.allbinary.game.score.displayable.HighScoreRunnable')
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
HighScoresCanvas.__index = HighScoresCanvas
HighScoresCanvas.className = 'HighScoresCanvas'
HighScoresCanvas.javaClassName = 'org.allbinary.game.score.displayable.HighScoresCanvas'
setmetatable(HighScoresCanvas, {__index: GameCommandCanvas})
HighScoresCanvas.java_implements = ' HighScoresResultsListener '
HighScoresCanvas.java_interfaces = ->
  return {HighScoresResultsListener}
HighScoresCanvas._init_fields = =>
  self.paintable_pHighScoresCanvas = NullPaintable.getInstance()
  self.highScoreCommandsFactory_pHighScoresCanvas = HighScoreCommandsFactory.getInstance()
  self.waitPaintable_pHighScoresCanvas = SimpleTextPaintable.new(self.commonStrings.PLEASE_WAIT_FOR_SERVER, BasicColorFactory.getInstance().WHITE)
  if self.highScoresPaintable_pHighScoresCanvas == nil
    self.highScoresPaintable_pHighScoresCanvas = nil
  if self.highScoresFactoryInterface_pHighScoresCanvas == nil
    self.highScoresFactoryInterface_pHighScoresCanvas = nil
  if self.colorFillPaintable == nil
    self.colorFillPaintable = nil
  self.highScoresHelper_pHighScoresCanvas = HighScoresHelperBase.new()
  if self.gameInfo_pHighScoresCanvas == nil
    self.gameInfo_pHighScoresCanvas = nil
  if self.highScoresCanvasInputProcessor_pHighScoresCanvas == nil
    self.highScoresCanvasInputProcessor_pHighScoresCanvas = nil
  self.currentCommand_pHighScoresCanvas = self.highScoreCommandsFactory_pHighScoresCanvas.HIGH_SCORE_COMMANDS[1]
  self.hasPainted = false
  return
HighScoresCanvas._jinit = (self, commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface) ->
  java_super_init(GameCommandCanvas, self, commandListener, HighScoresCanvas.NAME, allBinaryGameLayerManager\getBackgroundBasicColor(), allBinaryGameLayerManager\getForegroundBasicColor())
  HighScoresCanvas._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.highScoresPaintable_pHighScoresCanvas = paintable
  self.highScoresFactoryInterface_pHighScoresCanvas = highScoresFactoryInterface
  self.highScoresCanvasInputProcessor_pHighScoresCanvas = highScoresCanvasInputProcessorFactoryInterface\getInstance(self)
  self.gameInfo_pHighScoresCanvas = gameInfo
  self.waitPaintable_pHighScoresCanvas\setBasicColorP(allBinaryGameLayerManager\getForegroundBasicColor())
  self\getHighScoresPaintable()\setBasicColorP(allBinaryGameLayerManager\getForegroundBasicColor())
  self.colorFillPaintable = ColorFillPaintableFactory.getInstance()\getInstance(allBinaryGameLayerManager\getBackgroundBasicColor(), false)
  if rawequal((self.highScoresHelper_pHighScoresCanvas\getHighScoresArray().n or (#self.highScoresHelper_pHighScoresCanvas\getHighScoresArray())), (NoHighScoresFactory.getInstance().NO_HIGH_SCORES.n or (#NoHighScoresFactory.getInstance().NO_HIGH_SCORES)))
    self\setPaintable(self.waitPaintable_pHighScoresCanvas)
  else
    self.logUtil\putF('Show HighScores that are already loaded', self, self.commonStrings.CONSTRUCTOR)
    self\updateCommand(self.currentCommand_pHighScoresCanvas)
    self\setPaintable(self\getHighScoresPaintable())
  SecondaryThreadPool.getInstance()\runTask(HighScoreRunnable.new(self))
  return self
HighScoresCanvas.new = (...) ->
  self = setmetatable({}, HighScoresCanvas)
  HighScoresCanvas._jinit(self, ...)
  return self
HighScoresCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(HighScoresCanvas, 'initCommands', 1, jm_fn_3, 'ClassOrInterfaceType:CommandListener')
HighScoresCanvas.open = =>
  java_super(GameCommandCanvas, 'open', 0)(self)
  self.highScoresCanvasInputProcessor_pHighScoresCanvas\open()
  return
java_overload(HighScoresCanvas, 'open', 0, nil, '')
HighScoresCanvas.close = =>
  java_super(GameCommandCanvas, 'close', 0)(self)
  self.highScoresCanvasInputProcessor_pHighScoresCanvas\close()
  return
java_overload(HighScoresCanvas, 'close', 0, nil, '')
HighScoresCanvas.paint = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  self.paintable_pHighScoresCanvas\paint(graphics)
  if not rawequal(self.waitPaintable_pHighScoresCanvas, self.paintable_pHighScoresCanvas)
    self.highScoresCanvasInputProcessor_pHighScoresCanvas\paint(graphics)
  java_super(GameCommandCanvas, 'paint', 1)(self, graphics)
  self.hasPainted = true
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HighScoresCanvas, 'paint', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
HighScoresCanvas.executeUpdate = =>
  jm_fn_5 = ->
    self.highScoresFactoryInterface_pHighScoresCanvas\fetchHighScores(self\getGameInfo(), self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(HighScoresCanvas, 'executeUpdate', 0, nil, '')
HighScoresCanvas.getHighScoresPaintable = =>
  return self.highScoresPaintable_pHighScoresCanvas
java_overload(HighScoresCanvas, 'getHighScoresPaintable', 0, nil, '')
HighScoresCanvas.setHighScoresArray = (highScoresArray) =>
  jm_fn_6 = ->
    if not rawequal(highScoresArray, nil)
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\appendint((highScoresArray.n or (#highScoresArray)))), self, 'setHighScoresArray')
    else
      self.logUtil\putF(self.commonStrings.START, self, 'setHighScoresArray')
    self.highScoresHelper_pHighScoresCanvas\setHighScoresArray(highScoresArray)
    self\updateCommand(self.currentCommand_pHighScoresCanvas)
    self\setPaintable(self\getHighScoresPaintable())
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(HighScoresCanvas, 'setHighScoresArray', 1, jm_fn_7, 'ArrayType:[ClassOrInterfaceType:HighScores')
HighScoresCanvas.updateCommand = (command) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\append(self.stringUtil\toString(command))), self, self.commonStrings.UPDATE)
  gameCommandsFactory = GameCommandsFactory.getInstance()
  if self.highScoreCommandsFactory_pHighScoresCanvas\isHighScoreCommand(command)
    index = self.highScoreCommandsFactory_pHighScoresCanvas\getIndex(command)
    nextIndex = (((index + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    highScoresArray = self.highScoresHelper_pHighScoresCanvas\getHighScoresArray()
    if nextIndex >= (highScoresArray.n or (#highScoresArray))
      nextIndex = 0
    if (highScoresArray.n or (#highScoresArray)) > 0
      self\getHighScoresPaintable()\setHighScores(highScoresArray[index + 1])
    else
      self\getHighScoresPaintable()\setHighScores(NullHighScoresSingletonFactory.getInstance())
    if not rawequal(index, nextIndex)
      self\removeAllCommands()
      self\addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
      self\addCommand(self.highScoreCommandsFactory_pHighScoresCanvas.HIGH_SCORE_COMMANDS[nextIndex + 1])
  self.currentCommand_pHighScoresCanvas = command
  self\close()
  java_super(GameCommandCanvas, 'initMenu', 0)(self)
  self\open()
  self.repaintBehavior\onChangeRepaint(self)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(HighScoresCanvas, 'updateCommand', 1, jm_fn_8, 'ClassOrInterfaceType:Command')
HighScoresCanvas.getGameInfo = =>
  return self.gameInfo_pHighScoresCanvas
java_overload(HighScoresCanvas, 'getGameInfo', 0, nil, '')
HighScoresCanvas.setPaintable = (paintable) =>
  self.paintable_pHighScoresCanvas = paintable
  self.repaintBehavior\onChangeRepaint(self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(HighScoresCanvas, 'setPaintable', 1, jm_fn_9, 'ClassOrInterfaceType:Paintable')
HighScoresCanvas.NAME = 'HighScoresCanvas'
return HighScoresCanvas

