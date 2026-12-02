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
-- package org.allbinary.game.input
InputPersistance = {}
package.loaded['org.allbinary.game.input.InputPersistance'] = InputPersistance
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
DataInputStream = java_lazy('java.io.DataInputStream')
DataOutputStream = java_lazy('java.io.DataOutputStream')
RecordEnumeration = java_lazy('javax.microedition.rms.RecordEnumeration')
RecordStore = java_lazy('javax.microedition.rms.RecordStore')
TsUtil = java_lazy('org.allbinary.TsUtil')
BasicPersitance = require('org.allbinary.game.configuration.persistance.BasicPersitance')
NullRecordComparator = java_lazy('org.allbinary.game.configuration.persistance.NullRecordComparator')
NullRecordFilter = java_lazy('org.allbinary.game.configuration.persistance.NullRecordFilter')
NullRecordStore = java_lazy('org.allbinary.game.configuration.persistance.NullRecordStore')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
GameKeyMappingFactory = java_lazy('org.allbinary.game.input.GameKeyMappingFactory')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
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
InputPersistance.__index = InputPersistance
InputPersistance.className = 'InputPersistance'
InputPersistance.javaClassName = 'org.allbinary.game.input.InputPersistance'
setmetatable(InputPersistance, {__index: BasicPersitance})
InputPersistance._init_fields = =>
  self.tsUtil = TsUtil.getInstance()
  self.hashtableUtil = HashtableUtil.getInstance()
  return
InputPersistance._jinit = (self, name) ->
  java_super_init(BasicPersitance, self, name)
  InputPersistance._init_fields(self)
  return self
InputPersistance.new = (...) ->
  self = setmetatable({}, InputPersistance)
  InputPersistance._jinit(self, ...)
  return self
InputPersistance.loadAll = (abeClientInformation) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_3 = ->
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
    gameActionInputId = 0
    inputId = 0
    gameActionInput = nil
    input = nil
    hashtable = nil
    gameKeyFactory = GameKeyMappingFactory.getInstance()
    stringBuffer = StringMaker.new()
    inputFactory = InputFactory.getInstance()
    smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
    stdUtil = StdUtil.getInstance()
    recordAsBytes = nil
    byteArrayInputStream = nil
    inputStream = nil
    while recordEnum\hasNextElement()
      id = recordEnum\nextRecordId()
      stringBuffer\delete(0, stringBuffer\length())
      self.logUtil\putF(tostring(stringBuffer\append(self.persistanceStrings.LOADING_ID)\appendint(id)), self, self.persistanceStrings.LOAD_ALL)
      recordAsBytes = self.tsUtil\getRecord(recordStore, id)
      if not rawequal(recordAsBytes, nil)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        hashtable = stdUtil\createHashtable()
        value = 0
        while inputStream\available() > 0
          gameActionInputIdAsString = inputStream\readUTF()
          value = math.tointeger(tonumber(gameActionInputIdAsString))
          gameActionInputId = value
          inputStream\readUTF()
          value = math.tointeger(tonumber(inputStream\readUTF()))
          inputId = value
          gameActionInput = gameKeyFactory\getGameKey(gameActionInputId)
          input = inputFactory\getInstanceById(inputId)
          if rawequal(input, inputFactory.NO_INPUT) or rawequal(gameActionInput, nil)
            stringBuffer\delete(0, stringBuffer\length())
            if rawequal(input, inputFactory.NO_INPUT)
              stringBuffer\append(self.persistanceStrings.ERROR_LOADING_ID)
              stringBuffer\appendlong(inputId)
              stringBuffer\append(self.persistanceStrings.GAME_ACTION_INPUT)
              stringBuffer\appendlong(gameActionInputId)
              PreLogUtil.put(tostring(stringBuffer), self, self.persistanceStrings.LOAD_ALL)
            if rawequal(gameActionInput, nil)
              stringBuffer\delete(0, stringBuffer\length())
              stringBuffer\append(self.persistanceStrings.ERROR_LOADING)
              stringBuffer\appendlong(gameActionInputId)
              stringBuffer\append(self.persistanceStrings.ID)
              stringBuffer\appendlong(inputId)
              PreLogUtil.put(tostring(stringBuffer), self, self.persistanceStrings.LOAD_ALL)
          else
            nil
          hashtable\put(input, gameActionInput)
        self.valueList\add(hashtable)
        self.idList\add(smallIntegerSingletonFactory\getAt(id))
      else
        nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  do
    if not rawequal(recordStore, nil)
      PreLogUtil.put(self.persistanceStrings.CLOSING_RECORDSTORE, self, self.persistanceStrings.LOAD_ALL)
      recordStore\closeRecordStore()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(InputPersistance, 'loadAll', 1, jm_fn_4)
InputPersistance.save = (abeClientInformation, hashtable) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    PreLogUtil.put(tostring(stringBuffer\append(self.persistanceStrings.SAVING)\append(StringUtil.getInstance()\toString(hashtable))), self, self.commonStrings.SAVE)
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    outputStream = DataOutputStream.new(byteArrayOutputStream)
    gameActionInput = nil
    list = nil
    input = nil
    savedGameBytes = nil
    commonSeps = CommonSeps.getInstance()
    smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
    inputObjectArray = self.hashtableUtil\getKeysAsArray(hashtable)
    size = (inputObjectArray.n or (#inputObjectArray))
    for index = 0, size - 1
      gameActionInput = inputObjectArray[index + 1]
      list = hashtable\get(inputObjectArray[index + 1])
      for index2 = 0, list\size() - 1
        gameActionInputIdAsString = tostring(smallIntegerSingletonFactory\getAt(gameActionInput\getId()))
        outputStream\writeUTF(gameActionInputIdAsString)
        outputStream\writeUTF(commonSeps.EQUALS)
        input = list.objectArray[index2 + 1]
        inputIdAsString = tostring(smallIntegerSingletonFactory\getAt(input\getId()))
        outputStream\writeUTF(inputIdAsString)
    savedGameBytes = byteArrayOutputStream\toByteArray()
    recordStore\addRecord(savedGameBytes, 0, (savedGameBytes.n or (#savedGameBytes)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  do
    if not rawequal(recordStore, nil)
      PreLogUtil.put(self.persistanceStrings.CLOSING_RECORDSTORE, self, self.commonStrings.SAVE)
      recordStore\closeRecordStore()
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or java_is(java_a2, 'ABHashtable'))
  java_overload(InputPersistance, 'save', 2, jm_fn_6)
return InputPersistance

