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
-- package org.allbinary.game.configuration
GameDifficultyOptions = {}
package.loaded['org.allbinary.game.configuration.GameDifficultyOptions'] = GameDifficultyOptions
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
Choice = java_lazy('javax.microedition.lcdui.Choice')
ChoiceGroup = java_lazy('javax.microedition.lcdui.ChoiceGroup')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
MIDPUtil = java_lazy('org.allbinary.MIDPUtil')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
GameDifficultyFactory = java_lazy('org.allbinary.game.configuration.persistance.GameDifficultyFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CommandForm = require('org.allbinary.graphics.displayable.screen.CommandForm')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
GameDifficultyOptions.__index = GameDifficultyOptions
GameDifficultyOptions.className = 'GameDifficultyOptions'
GameDifficultyOptions.javaClassName = 'org.allbinary.game.configuration.GameDifficultyOptions'
setmetatable(GameDifficultyOptions, {__index: CommandForm})
GameDifficultyOptions._init_fields = =>
  self.meUtil_pGameDifficultyOptions = MIDPUtil.getInstance()
  if self.list_pGameDifficultyOptions == nil
    self.list_pGameDifficultyOptions = nil
  return
GameDifficultyOptions._jinit = (self, commandListener, title, list, backgrounBasicColor, foregroundBasicColor) ->
  java_super_init(CommandForm, self, commandListener, title, backgrounBasicColor, foregroundBasicColor)
  GameDifficultyOptions._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.list_pGameDifficultyOptions = list
  self\update()
  self\initCommands(commandListener)
  gameDifficultyFactory = GameDifficultyFactory.getInstance()
  self\setSelectedId(gameDifficultyFactory\getLevel())
  return self
GameDifficultyOptions.new = (...) ->
  self = setmetatable({}, GameDifficultyOptions)
  GameDifficultyOptions._jinit(self, ...)
  return self
GameDifficultyOptions.open = =>
  java_super(CommandForm, 'open', 0)(self)
  return
java_overload(GameDifficultyOptions, 'open', 0, nil, '')
GameDifficultyOptions.close = =>
  java_super(CommandForm, 'close', 0)(self)
  self\save()
  return
java_overload(GameDifficultyOptions, 'close', 0, nil, '')
GameDifficultyOptions.save = =>
  gameDifficultyFactory = GameDifficultyFactory.getInstance()
  gameDifficultyFactory\setLevel(self\getSelectedId())
  return
java_overload(GameDifficultyOptions, 'save', 0, nil, '')
GameDifficultyOptions.initCommands = (cmdListener) =>
  gameCommandsFactory = GameCommandsFactory.getInstance()
  self\removeAllCommands()
  self\addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(GameDifficultyOptions, 'initCommands', 1, jm_fn_3, 'ClassOrInterfaceType:CommandListener')
GameDifficultyOptions.update = =>
  self\deleteAll()
  self\add(self.list_pGameDifficultyOptions, 'Difficulty', Choice.EXCLUSIVE)
  java_super(CommandForm, 'update', 0)(self)
  return
java_overload(GameDifficultyOptions, 'update', 0, nil, '')
GameDifficultyOptions.add = (list, name, option) =>
  choiceGroup = self\getChoiceGroup(list, name, option)
  if list\size() > 0
    choiceGroup\setSelectedIndex(0, true)
  self.meUtil_pGameDifficultyOptions\appendItem(self, choiceGroup)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(GameDifficultyOptions, 'add', 3, jm_fn_4, 'ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,INT:')
GameDifficultyOptions.getChoiceGroup = (list, name, option) =>
  METHOD_NAME = 'addChoiceGroup'
  NAME = 'Adding Choice: '
  choiceGroup = ChoiceGroup.new(name, option, StringUtil.getInstance()\getArrayInstance(), NullImage.NULL_IMAGE_ARRAY)
  size = list\size()
  anyType = nil
  for index = 0, size - 1
    anyType = list.objectArray[index + 1]
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(NAME)\append(require('allbinary_java').to_string(anyType))), self, METHOD_NAME)
    choiceGroup\append(require('allbinary_java').to_string(anyType), NullImage.NULL_IMAGE)
  return choiceGroup
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number'
  java_overload(GameDifficultyOptions, 'getChoiceGroup', 3, jm_fn_5, 'ClassOrInterfaceType:BasicArrayList,ClassOrInterfaceType:String,INT:')
GameDifficultyOptions.setSelectedId = (id) =>
  choiceGroup = self\get(0)
  choiceGroup\setSelectedIndex(id, true)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameDifficultyOptions, 'setSelectedId', 1, jm_fn_6, 'INT:')
GameDifficultyOptions.getSelectedId = =>
  choiceGroup = self\get(0)
  return choiceGroup\getSelectedIndex()
java_overload(GameDifficultyOptions, 'getSelectedId', 0, nil, '')
GameDifficultyOptions.getSelectedText = =>
  choiceGroup = self\get(0)
  value = require('allbinary_java').number_value(require('java.lang.Integer').valueOf(choiceGroup\getString(choiceGroup\getSelectedIndex())), 'intValue')
  return value
java_overload(GameDifficultyOptions, 'getSelectedText', 0, nil, '')
return GameDifficultyOptions

