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
-- package org.allbinary.game.configuration.feature
GameFeatureFormUtil = {}
package.loaded['org.allbinary.game.configuration.feature.GameFeatureFormUtil'] = GameFeatureFormUtil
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
ChoiceGroup = java_lazy('javax.microedition.lcdui.ChoiceGroup')
Item = java_lazy('javax.microedition.lcdui.Item')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
MIDPUtil = java_lazy('org.allbinary.MIDPUtil')
GameConfigurationGauge = java_lazy('org.allbinary.game.configuration.GameConfigurationGauge')
GameConfigurationUtil = java_lazy('org.allbinary.game.configuration.GameConfigurationUtil')
CommandForm = java_lazy('org.allbinary.graphics.displayable.screen.CommandForm')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureUtil')
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
GameFeatureFormUtil.__index = GameFeatureFormUtil
GameFeatureFormUtil.className = 'GameFeatureFormUtil'
GameFeatureFormUtil.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureFormUtil'
GameFeatureFormUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.meUtil_pGameFeatureFormUtil = MIDPUtil.getInstance()
  return
GameFeatureFormUtil._jinit = (self) ->
  GameFeatureFormUtil._init_fields(self)
  return self
GameFeatureFormUtil.new = ->
  return GameFeatureFormUtil._jinit(setmetatable({}, GameFeatureFormUtil))
GameFeatureFormUtil.getInstance = ->
  return GameFeatureFormUtil.instance_f
GameFeatureFormUtil.getChoiceGroup = (hashtable, name, option) =>
  stringMaker = StringMaker.new()
  choiceGroup = ChoiceGroup.new(name, option, StringUtil.getInstance()\getArrayInstance(), NullImage.NULL_IMAGE_ARRAY)
  list = hashtable\get(name)
  features = Features.getInstance()
  ADD_CHOICE = ': Adding Choice: '
  GET_CHOICE_GROUP = 'getChoiceGroup'
  size = list\size()
  for index = 0, size - 1
    gameFeature = list.objectArray[index + 1]
    stringMaker\delete(0, stringMaker\length())
    self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(name)\append(ADD_CHOICE)\append(require('allbinary_java').to_string(gameFeature))), self, GET_CHOICE_GROUP)
    choiceGroup\append(require('allbinary_java').to_string(gameFeature), NullImage.NULL_IMAGE)
    if features\isFeature(gameFeature)
      choiceGroup\setSelectedIndex(index, true)
  return choiceGroup
GameFeatureFormUtil.addChoiceGroup = (form, hashtable, option) =>
  stringMaker = StringMaker.new()
  ADDING_CHOICE_GROUP = 'Adding Choice Group: '
  ADD_CHOICE_GROUP = 'addChoiceGroup'
  size = hashtable\size()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  name = nil
  for index = 0, size - 1
    name = objectArray[index + 1]
    stringMaker\delete(0, stringMaker\length())
    self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(ADDING_CHOICE_GROUP)\append(name)), self, ADD_CHOICE_GROUP)
    self.meUtil_pGameFeatureFormUtil\appendItem(form, self\getChoiceGroup(hashtable, name, option))
  return
GameFeatureFormUtil.setDefault = (form) =>
  size = form\size()
  for index = 0, size - 1
    item = form\get(index)
    if java_instanceof(item, GameConfigurationGauge)
      GameConfigurationUtil.getInstance()\setDefault(item)
    elseif java_instanceof(item, ChoiceGroup)
      GameFeatureUtil.getInstance()\setDefault(item)
  return
GameFeatureFormUtil.instance_f = GameFeatureFormUtil.new()
return GameFeatureFormUtil

