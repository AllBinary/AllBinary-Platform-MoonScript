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
-- package org.allbinary.game.commands
GameCommandsFactory = {}
package.loaded['org.allbinary.game.commands.GameCommandsFactory'] = GameCommandsFactory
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
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
GameCommandsFactory.__index = GameCommandsFactory
GameCommandsFactory.className = 'GameCommandsFactory'
GameCommandsFactory.javaClassName = 'org.allbinary.game.commands.GameCommandsFactory'
GameCommandsFactory._init_fields = =>
  self.TOGGLE_FULLSCREEN = Command.new('Toggle FullScreen', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.TOGGLE_KEYBOARD = Command.new('Keyboard', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.SET_MENU_DISPLAYABLE = Command.new('Set Menu Displayable', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.APPLICATION_UPDATE = Command.new(CommonStrings.getInstance().UPDATE, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.DISPLAY_ABOUT = Command.new(CanvasStrings.getInstance().ABOUT, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
  self.OPEN_WEB_URL = Command.new('Open Web URL', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
  self.CLOSE_OPTIONS = Command.new('Back', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.DISPLAY_OPTIONS = Command.new(CanvasStrings.getInstance().OPTIONS, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
  self.START_TRACE = Command.new('Start Trace', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.STOP_TRACE = Command.new('Stop Trace', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.DEFAULT_OPTIONS = Command.new('Default', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.SHOW_GAME_CANVAS = Command.new('Back to Game', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.CLOSE_AND_SHOW_GAME_CANVAS = Command.new('Back', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.QUIT_COMMAND = Command.new('Quit', StringUtil.getInstance().EMPTY_STRING, Command.STOP, 1)
  self.RESTART_COMMAND = Command.new('Restart', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0)
  self.DISPLAY_SAVE_FORM = Command.new('Save To', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
  self.SAVE = Command.new('Save', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
  self.DISPLAY_LOAD_FORM = Command.new('Load', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
  self.LOAD_FILE = Command.new('Load File', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3)
  self.DELETE_FILE = Command.new('Delete File', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.EXIT_COMMAND = Command.new('Exit', StringUtil.getInstance().EMPTY_STRING, Command.EXIT, 2)
  self.EXIT_WITHOUT_PROGRESS_COMMAND = Command.new('Exit Without Progress', StringUtil.getInstance().EMPTY_STRING, Command.EXIT, 2)
  self.START_COMMAND = Command.new(CommonStrings.getInstance().START, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.CONTINUE_COMMAND = Command.new('Continue', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.SELECT_COMMAND = Command.new('Select', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.FEATURE_UPDATE = Command.new('Feature Update', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  self.BUY_COMMAND = Command.new('BUY', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
  return
GameCommandsFactory.getInstance = ->
  if rawequal(GameCommandsFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameCommandsFactory.instance_f = GameCommandsFactory.new()
  return GameCommandsFactory.instance_f
GameCommandsFactory._jinit = (self) ->
  GameCommandsFactory._init_fields(self)
  return self
GameCommandsFactory.new = (...) ->
  self = setmetatable({}, GameCommandsFactory)
  GameCommandsFactory._jinit(self, ...)
  return self
GameCommandsFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameCommandsFactory

