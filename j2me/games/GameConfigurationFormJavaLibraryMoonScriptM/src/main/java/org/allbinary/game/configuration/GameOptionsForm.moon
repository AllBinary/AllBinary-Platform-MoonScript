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
GameOptionsForm = {}
package.loaded['org.allbinary.game.configuration.GameOptionsForm'] = GameOptionsForm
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Item = java_lazy('javax.microedition.lcdui.Item')
TextField = java_lazy('javax.microedition.lcdui.TextField')
MIDPUtil = java_lazy('org.allbinary.MIDPUtil')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
GameFeatureChoiceGroups = java_lazy('org.allbinary.game.configuration.feature.GameFeatureChoiceGroups')
GameFeatureFormUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFormUtil')
GameFeatureItemCommandListener = java_lazy('org.allbinary.game.configuration.feature.GameFeatureItemCommandListener')
GameFeatureItemStateListener = java_lazy('org.allbinary.game.configuration.feature.GameFeatureItemStateListener')
SensorFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.SensorFeatureFactory')
GameConfigurationPersistanceSingleton = java_lazy('org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton')
KeyValuePersistance = java_lazy('org.allbinary.game.configuration.persistance.KeyValuePersistance')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
CommandForm = require('org.allbinary.graphics.displayable.screen.CommandForm')
OrientationData = java_lazy('org.allbinary.input.gyro.OrientationData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
GameConfiguration = java_lazy('org.allbinary.game.configuration.GameConfiguration')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
GameConfigurationGauge = java_lazy('org.allbinary.game.configuration.GameConfigurationGauge')
GameConfigurationSingleton = java_lazy('org.allbinary.game.configuration.GameConfigurationSingleton')
GameConfigurationTextInput = java_lazy('org.allbinary.game.configuration.GameConfigurationTextInput')
GameConfigurationUtil = java_lazy('org.allbinary.game.configuration.GameConfigurationUtil')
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
GameOptionsForm.__index = GameOptionsForm
GameOptionsForm.className = 'GameOptionsForm'
GameOptionsForm.javaClassName = 'org.allbinary.game.configuration.GameOptionsForm'
setmetatable(GameOptionsForm, {__index: CommandForm})
GameOptionsForm._init_fields = =>
  self.meUtil_pGameOptionsForm = MIDPUtil.getInstance()
  return
GameOptionsForm._jinit = (self, commandListener, title, backgrounBasicColor, foregroundBasicColor) ->
  java_super_init(CommandForm, self, commandListener, title, backgrounBasicColor, foregroundBasicColor)
  GameOptionsForm._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\addConfiguration()
  gameFeatureFormUtil = GameFeatureFormUtil.getInstance()
  gameFeatureFormUtil\addChoiceGroup(self, GameFeatureChoiceGroups.getExclusiveInstance()\get(), Choice.EXCLUSIVE)
  gameFeatureFormUtil\addChoiceGroup(self, GameFeatureChoiceGroups.getMultipleInstance()\get(), Choice.MULTIPLE)
  self\initCommands(commandListener)
  self\setItemStateListener(GameFeatureItemStateListener.new(self))
  self\addTextFieldsIfSimulated()
  return self
GameOptionsForm.new = (...) ->
  self = setmetatable({}, GameOptionsForm)
  GameOptionsForm._jinit(self, ...)
  return self
GameOptionsForm.closeClientInformation = (abeClientInformation) =>
  java_super(CommandForm, 'close', 0)(self)
  self\save(abeClientInformation)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(GameOptionsForm, 'closeClientInformation', 1, jm_fn_3, 'ClassOrInterfaceType:AbeClientInformationInterface')
GameOptionsForm.addTextFieldsIfSimulated = =>
  key = OrientationData.getInstance().ORIENTATION_SENSOR_INPUT
  hashtable = GameFeatureChoiceGroups.getExclusiveInstance()\get()
  if not rawequal(hashtable, nil)
    listCanBeNull = hashtable\get(key)
    if not rawequal(listCanBeNull, nil)
      list = listCanBeNull
      if list\contains(SensorFeatureFactory.getInstance().SIMULATED_ORIENTATION_SENSORS)
        self\addTextFields()
  return
java_overload(GameOptionsForm, 'addTextFieldsIfSimulated', 0, nil, '')
GameOptionsForm.addTextFields = =>
  hashtable = GameConfigurationTextInput.getHashtable()
  size = hashtable\size()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  gameConfigurationTextInput = nil
  textField = nil
  for index = 0, size - 1
    gameConfigurationTextInput = hashtable\get(objectArray[index + 1])
    textField = TextField.new(gameConfigurationTextInput\getLabel(), gameConfigurationTextInput\getText(), 30, TextField.ANY)
    self.meUtil_pGameOptionsForm\appendItem(self, textField)
  return
java_overload(GameOptionsForm, 'addTextFields', 0, nil, '')
GameOptionsForm.addConfiguration = =>
  METHOD_NAME = 'addConfiguration'
  NAME = 'Name: '
  list = GameConfigurationSingleton.getInstance()\getOptionsBasicArrayList()
  GAUGE_CHANGE = MyCommandsFactory.getInstance().GAUGE_CHANGE
  stringMaker = StringMaker.new()
  size = list\size()
  gameConfiguration = nil
  gauge = nil
  for index = 0, size - 1
    gameConfiguration = list.objectArray[index + 1]
    stringMaker\delete(0, stringMaker\length())
    self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(NAME)\append(require('allbinary_java').to_string(gameConfiguration))), self, METHOD_NAME)
    gauge = GameConfigurationGauge.new(gameConfiguration)
    gauge\setDefaultCommand(GAUGE_CHANGE)
    gauge\setItemCommandListener(GameFeatureItemCommandListener.new(self))
    self.meUtil_pGameOptionsForm\appendItem(self, gauge)
  return
java_overload(GameOptionsForm, 'addConfiguration', 0, nil, '')
GameOptionsForm.initCommands = (cmdListener) =>
  gameCommandsFactory = GameCommandsFactory.getInstance()
  self\removeAllCommands()
  self\addCommand(gameCommandsFactory.CLOSE_OPTIONS)
  self\addCommand(gameCommandsFactory.DEFAULT_OPTIONS)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(GameOptionsForm, 'initCommands', 1, jm_fn_4, 'ClassOrInterfaceType:CommandListener')
GameOptionsForm.save = (abeClientInformation) =>
  size = self\size()
  item = nil
  for index = 0, size - 1
    item = self\get(index)
    if java_instanceof(item, GameConfigurationGauge)
      GameConfigurationUtil.getInstance()\update(item)
    elseif java_instanceof(item, TextField)
      GameConfigurationTextInput.update(item)
  GameConfigurationUtil.getInstance()\updateCompetitionValue()
  hashtable = StdUtil.getInstance()\createHashtable()
  SCALE = GameConfigurationCentral.getInstance().SCALE
  hashtable\put(SCALE\getName(), require('java.lang.Integer').toString(require('allbinary_java').number_value(SCALE\getValue(), 'intValue')))
  keyValuePersistance = GameConfigurationPersistanceSingleton.getInstance()
  keyValuePersistance\clear()
  keyValuePersistance\loadAll(abeClientInformation)
  list = keyValuePersistance\getIds()
  keyValuePersistance\save(abeClientInformation, hashtable)
  size2 = list\size()
  integer = nil
  for index = 0, size2 - 1
    integer = list.objectArray[index + 1]
    keyValuePersistance\delete(abeClientInformation, require('allbinary_java').number_value(integer, 'intValue'))
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(GameOptionsForm, 'save', 1, jm_fn_5, 'ClassOrInterfaceType:AbeClientInformationInterface')
return GameOptionsForm

