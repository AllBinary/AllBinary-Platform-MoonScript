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
-- package org.allbinary.game.input.mapping
PersistentInputMapping = {}
package.loaded['org.allbinary.game.input.mapping.PersistentInputMapping'] = PersistentInputMapping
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
Enumeration = java_lazy('java.util.Enumeration')
GamePersistanceStrings = java_lazy('org.allbinary.game.configuration.persistance.GamePersistanceStrings')
Input = java_lazy('org.allbinary.game.input.Input')
InputPersistance = java_lazy('org.allbinary.game.input.InputPersistance')
InputMappingEvent = java_lazy('org.allbinary.game.input.mapping.event.InputMappingEvent')
InputMappingEventListenerInterface = java_lazy('org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface')
NullInputMappingEventListener = java_lazy('org.allbinary.game.input.mapping.event.NullInputMappingEventListener')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
PersistentInputMapping.__index = PersistentInputMapping
PersistentInputMapping.className = 'PersistentInputMapping'
PersistentInputMapping.javaClassName = 'org.allbinary.game.input.mapping.PersistentInputMapping'
PersistentInputMapping._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.enumerationUtil_pPersistentInputMapping = EnumerationUtil.getInstance()
  self.inputMapping_pPersistentInputMapping = InputToGameKeyMapping.new()
  self.inputMappingEventListenerInterface_pPersistentInputMapping = NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER
  if self.inputPersistance_pPersistentInputMapping == nil
    self.inputPersistance_pPersistentInputMapping = nil
  self.inputMappingEvent_pPersistentInputMapping = InputMappingEvent.new(self)
  return
PersistentInputMapping.getNullInstance = ->
  if rawequal(PersistentInputMapping.instance_f, NullUtil.getInstance().NULL_OBJECT)
    PersistentInputMapping.instance_f = PersistentInputMapping.new(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID)
  return PersistentInputMapping.instance_f
PersistentInputMapping._jinit = (self, name) ->
  PersistentInputMapping._init_fields(self)
  self.inputPersistance_pPersistentInputMapping = InputPersistance.new(name)
  return self
PersistentInputMapping.new = (...) ->
  self = setmetatable({}, PersistentInputMapping)
  PersistentInputMapping._jinit(self, ...)
  return self
PersistentInputMapping.getTotalMapped = =>
  return self\getInputMapping()\getHashtable()\size()
PersistentInputMapping.isDefaultNew = =>
  return false
PersistentInputMapping.getDefault = =>
  return InputToGameKeyMapping.getNullInstance()
PersistentInputMapping.setDefault = (abeClientInformation) =>
  self\getInputMapping()\removeAll()
  self\getInputMapping()\addMapping(self\getDefault())
  self\save(abeClientInformation)
  return
PersistentInputMapping.update = (abeClientInformation) =>
  self.inputPersistance_pPersistentInputMapping\deleteAll(abeClientInformation)
  self\save(abeClientInformation)
  return
PersistentInputMapping.save = (abeClientInformation) =>
  self.inputPersistance_pPersistentInputMapping\save(abeClientInformation, self\getInputMapping()\getHashtable())
  self.inputMappingEvent_pPersistentInputMapping\setInputToGameKeyMapping(self\getInputMapping())
  if not rawequal(self\getInputMappingEventListenerInterface(), nil)
    self\getInputMappingEventListenerInterface()\onInputMappingEvent(self.inputMappingEvent_pPersistentInputMapping)
  return
PersistentInputMapping.init = (abeClientInformation) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.INIT)
  jm_fn_4 = ->
    self.inputPersistance_pPersistentInputMapping\loadAll(abeClientInformation)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
      self.inputPersistance_pPersistentInputMapping\deleteRecoreStore(abeClientInformation)
      self\setDefault(abeClientInformation)
      self.inputPersistance_pPersistentInputMapping\loadAll(abeClientInformation)
  if not try_ok
    error(try_error, 0)
  list = self.inputPersistance_pPersistentInputMapping\getList()
  totalMappedTo = 0
  size = list\size()
  hashtable = nil
  enumeration = nil
  mappedToInput = nil
  gameActionInput = nil
  for index = 0, size - 1
    hashtable = list.objectArray[index + 1]
    enumeration = hashtable\keys()
    while self.enumerationUtil_pPersistentInputMapping\hasMoreElements(enumeration)
      mappedToInput = self.enumerationUtil_pPersistentInputMapping\nextElement(enumeration)
      gameActionInput = hashtable\get(mappedToInput)
      totalMappedTo = (((totalMappedTo + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self\getInputMapping()\add(gameActionInput, mappedToInput)
  stringBuffer = StringMaker.new()
  stringBuffer\append('End - Total Loaded Keys Mapped: ')
  stringBuffer\appendint(self\getTotalMapped())
  stringBuffer\append(' to: ')
  stringBuffer\appendint(totalMappedTo)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.INIT)
  return
PersistentInputMapping.setInputMappingEventListenerInterface = (inputMappingEventListenerInterface) =>
  self.inputMappingEventListenerInterface_pPersistentInputMapping = inputMappingEventListenerInterface
  return
PersistentInputMapping.getInputMappingEventListenerInterface = =>
  return self.inputMappingEventListenerInterface_pPersistentInputMapping
PersistentInputMapping.getInputMapping = =>
  return self.inputMapping_pPersistentInputMapping
PersistentInputMapping.isDelete = (input) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
PersistentInputMapping.isSystemInput = (input) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
PersistentInputMapping.instance_f = NullUtil.getInstance().NULL_OBJECT
return PersistentInputMapping

