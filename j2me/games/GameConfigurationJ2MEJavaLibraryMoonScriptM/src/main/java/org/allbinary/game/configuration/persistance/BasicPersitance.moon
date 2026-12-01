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
-- package org.allbinary.game.configuration.persistance
BasicPersitance = {}
package.loaded['org.allbinary.game.configuration.persistance.BasicPersitance'] = BasicPersitance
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
RecordStore = java_lazy('javax.microedition.rms.RecordStore')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
PlatformRecordIdUtil = java_lazy('org.allbinary.persistance.PlatformRecordIdUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NullRecordStore = java_lazy('org.allbinary.game.configuration.persistance.NullRecordStore')
PersistanceStrings = java_lazy('org.allbinary.game.configuration.persistance.PersistanceStrings')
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
BasicPersitance.__index = BasicPersitance
BasicPersitance.className = 'BasicPersitance'
BasicPersitance.javaClassName = 'org.allbinary.game.configuration.persistance.BasicPersitance'
BasicPersitance._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.persistanceStrings = PersistanceStrings.getInstance()
  self.platformRecordIdUtil = PlatformRecordIdUtil.getInstance()
  if self.recordId == nil
    self.recordId = nil
  self.valueList = BasicArrayListD.new()
  self.idList = BasicArrayListD.new()
  return
BasicPersitance._jinit = (self, recordId) ->
  BasicPersitance._init_fields(self)
  self.recordId = recordId
  return self
BasicPersitance.new = (...) ->
  self = setmetatable({}, BasicPersitance)
  BasicPersitance._jinit(self, ...)
  return self
BasicPersitance.deleteRecoreStore = (abeClientInformation) =>
  RecordStore.deleteRecordStore(self\getRecordId(abeClientInformation))
  return
BasicPersitance.deleteAll = (abeClientInformation) =>
  size = self.idList\size()
  for index = 0, size - 1
    integer = self.idList.objectArray[index + 1]
    self\delete(abeClientInformation, require('allbinary_java').number_value(integer, 'intValue'))
  self\clear()
  return
BasicPersitance.delete = (abeClientInformation, deleteId) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_3 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append(self.persistanceStrings.DELETING_WITH_ID)\appendint(deleteId)), self, self.commonStrings.delete)
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    recordStore\deleteRecord(deleteId)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  do
    if not rawequal(recordStore, nil)
      PreLogUtil.put(self.persistanceStrings.CLOSING_RECORDSTORE, self, self.commonStrings.delete)
      recordStore\closeRecordStore()
  return
BasicPersitance.getRecordId = (abeClientInformation) =>
  return self.platformRecordIdUtil\getRecordId(abeClientInformation, self.recordId)
BasicPersitance.getList = =>
  return self.valueList
BasicPersitance.getIds = =>
  return self.idList
BasicPersitance.clear = =>
  self.valueList\clear()
  self.idList\clear()
  return
return BasicPersitance

