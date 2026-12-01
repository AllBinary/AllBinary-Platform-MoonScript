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
PersistentInputMapping.__index = PersistentInputMapping
PersistentInputMapping.className = 'PersistentInputMapping'
PersistentInputMapping.javaClassName = 'org.allbinary.game.input.mapping.PersistentInputMapping'
PersistentInputMapping._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.enumerationUtil = EnumerationUtil.getInstance()
  self.inputMapping = InputToGameKeyMapping.new()
  self.inputMappingEventListenerInterface = NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER
  if self.inputPersistance == nil
    self.inputPersistance = nil
  self.inputMappingEvent = InputMappingEvent.new(self)
  return
PersistentInputMapping.getNullInstance = ->
  if rawequal(PersistentInputMapping.instance_f, NullUtil.getInstance().NULL_OBJECT)
    PersistentInputMapping.instance_f = PersistentInputMapping.new(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID)
  return PersistentInputMapping.instance_f
PersistentInputMapping._jinit = (self, name) ->
  PersistentInputMapping._init_fields(self)
  self.inputPersistance = InputPersistance.new(name)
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
  self.inputPersistance\deleteAll(abeClientInformation)
  self\save(abeClientInformation)
  return
PersistentInputMapping.save = (abeClientInformation) =>
  self.inputPersistance\save(abeClientInformation, self\getInputMapping()\getHashtable())
  self.inputMappingEvent\setInputToGameKeyMapping(self\getInputMapping())
  if not rawequal(self\getInputMappingEventListenerInterface(), nil)
    self\getInputMappingEventListenerInterface()\onInputMappingEvent(self.inputMappingEvent)
  return
PersistentInputMapping.init = (abeClientInformation) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.INIT)
  jm_fn_4 = ->
    self.inputPersistance\loadAll(abeClientInformation)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
    self.inputPersistance\deleteRecoreStore(abeClientInformation)
    self\setDefault(abeClientInformation)
    self.inputPersistance\loadAll(abeClientInformation)
  list = self.inputPersistance\getList()
  totalMappedTo = 0
  size = list\size()
  hashtable = nil
  enumeration = nil
  mappedToInput = nil
  gameActionInput = nil
  for index = 0, size - 1
    hashtable = list.objectArray[index + 1]
    enumeration = hashtable\keys()
    while self.enumerationUtil\hasMoreElements(enumeration)
      mappedToInput = self.enumerationUtil\nextElement(enumeration)
      gameActionInput = hashtable\get(mappedToInput)
      totalMappedTo = totalMappedTo + 1
      self\getInputMapping()\add(gameActionInput, mappedToInput)
  stringBuffer = StringMaker.new()
  stringBuffer\append('End - Total Loaded Keys Mapped: ')
  stringBuffer\appendint(self\getTotalMapped())
  stringBuffer\append(' to: ')
  stringBuffer\appendint(totalMappedTo)
  self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.INIT)
  return
PersistentInputMapping.setInputMappingEventListenerInterface = (inputMappingEventListenerInterface) =>
  self.inputMappingEventListenerInterface = inputMappingEventListenerInterface
  return
PersistentInputMapping.getInputMappingEventListenerInterface = =>
  return self.inputMappingEventListenerInterface
PersistentInputMapping.getInputMapping = =>
  return self.inputMapping
PersistentInputMapping.isDelete = (input) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
PersistentInputMapping.isSystemInput = (input) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
PersistentInputMapping.instance_f = NullUtil.getInstance().NULL_OBJECT
return PersistentInputMapping

