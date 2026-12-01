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
-- package org.allbinary.game.score
HighScoreNamePersistanceSingleton = {}
package.loaded['org.allbinary.game.score.HighScoreNamePersistanceSingleton'] = HighScoreNamePersistanceSingleton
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
RecordStoreException = java_lazy('javax.microedition.rms.RecordStoreException')
TsUtil = java_lazy('org.allbinary.TsUtil')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
NullRecordComparator = java_lazy('org.allbinary.game.configuration.persistance.NullRecordComparator')
NullRecordFilter = java_lazy('org.allbinary.game.configuration.persistance.NullRecordFilter')
NullRecordStore = java_lazy('org.allbinary.game.configuration.persistance.NullRecordStore')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ExceptionUtil = java_lazy('org.allbinary.logic.java.exception.ExceptionUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
PlatformRecordIdUtil = java_lazy('org.allbinary.persistance.PlatformRecordIdUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
HighScoreNamePersistanceSingleton.__index = HighScoreNamePersistanceSingleton
HighScoreNamePersistanceSingleton.className = 'HighScoreNamePersistanceSingleton'
HighScoreNamePersistanceSingleton.javaClassName = 'org.allbinary.game.score.HighScoreNamePersistanceSingleton'
HighScoreNamePersistanceSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.platformRecordIdUtil = PlatformRecordIdUtil.getInstance()
  self.RECORD_ID = '_SN'
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  self.nameBasicArrayList = BasicArrayListD.new()
  return
HighScoreNamePersistanceSingleton._jinit = (self) ->
  HighScoreNamePersistanceSingleton._init_fields(self)
  return self
HighScoreNamePersistanceSingleton.new = ->
  return HighScoreNamePersistanceSingleton._jinit(setmetatable({}, HighScoreNamePersistanceSingleton))
HighScoreNamePersistanceSingleton.getInstance = ->
  return HighScoreNamePersistanceSingleton.SINGLETON
HighScoreNamePersistanceSingleton.clear = =>
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  return
HighScoreNamePersistanceSingleton.deleteAll = (abeClientInformation, gameInfo) =>
  size = self.nameBasicArrayList\size()
  for index = 0, size - 1
    integer = self.nameBasicArrayList.objectArray[index + 1]
    self\delete(abeClientInformation, gameInfo, require('allbinary_java').number_value(integer, 'intValue'))
  self\clear()
  return
HighScoreNamePersistanceSingleton.getRecordId = (abeClientInformation) =>
  return self.platformRecordIdUtil\getRecordId(abeClientInformation, self.RECORD_ID)
HighScoreNamePersistanceSingleton.delete = (abeClientInformation, gameInfo, deleteId) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_3 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append('Deleting: ')\appendint(deleteId)), self, self.commonStrings.delete)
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
      PreLogUtil.put('Closing RecordStore', self, self.commonStrings.delete)
      recordStore\closeRecordStore()
  return
HighScoreNamePersistanceSingleton.getIds = =>
  return self.nameBasicArrayList
HighScoreNamePersistanceSingleton.load = (abeClientInformation, gameInfo) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_4 = ->
    if rawequal(self.name_f, StringUtil.getInstance().EMPTY_STRING)
      LOADING_ID = 'Loading id: '
      recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
      recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
      smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
      recordAsBytes = nil
      byteArrayInputStream = nil
      inputStream = nil
      while recordEnum\hasNextElement()
        id = recordEnum\nextRecordId()
        self.logUtil\putF(tostring(StringMaker.new()\append(LOADING_ID)\appendint(id)), self, self.commonStrings.LOAD)
        recordAsBytes = self.tsUtil\getRecord(recordStore, id)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        while inputStream\available() > 0
          self.name_f = inputStream\readUTF()
        self.nameBasicArrayList\add(smallIntegerSingletonFactory\getAt(id))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self\save(abeClientInformation, gameInfo, self.name_f)
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.EXCEPTION_LABEL)\append(ExceptionUtil.getInstance()\getStackTrace(e))), self, self.commonStrings.LOAD)
  do
    jm_fn_5 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings.LOAD)
        recordStore\closeRecordStore()
      return
    try_ok_jm6, try_error_jm7, try_value_jm8 = pcall(jm_fn_5)
    if not try_ok_jm6
      e = try_error_jm7
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.LOAD, e)
  return self.name_f
HighScoreNamePersistanceSingleton.save = (abeClientInformation, gameInfo, name) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_9 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append('Saving: ')\append(name)), self, self.commonStrings.SAVE)
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    outputStream = DataOutputStream.new(byteArrayOutputStream)
    outputStream\writeUTF(name)
    savedGameBytes = byteArrayOutputStream\toByteArray()
    recordStore\addRecord(savedGameBytes, 0, (savedGameBytes.n or (#savedGameBytes)))
    self.name_f = name
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
  do
    jm_fn_10 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings.SAVE)
        recordStore\closeRecordStore()
      return
    try_ok_jm11, try_error_jm12, try_value_jm13 = pcall(jm_fn_10)
    if not try_ok_jm11
      e = try_error_jm12
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
  return
HighScoreNamePersistanceSingleton.SINGLETON = HighScoreNamePersistanceSingleton.new()
return HighScoreNamePersistanceSingleton

