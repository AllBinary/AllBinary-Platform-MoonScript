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
HighScoreNamePersistanceSingleton.__index = HighScoreNamePersistanceSingleton
HighScoreNamePersistanceSingleton.className = 'HighScoreNamePersistanceSingleton'
HighScoreNamePersistanceSingleton.javaClassName = 'org.allbinary.game.score.HighScoreNamePersistanceSingleton'
HighScoreNamePersistanceSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tsUtil_pHighScoreNamePersistanceSingleton = TsUtil.getInstance()
  self.commonStrings_pHighScoreNamePersistanceSingleton = CommonStrings.getInstance()
  self.platformRecordIdUtil_pHighScoreNamePersistanceSingleton = PlatformRecordIdUtil.getInstance()
  self.RECORD_ID_pHighScoreNamePersistanceSingleton = '_SN'
  self.name_f_pHighScoreNamePersistanceSingleton = StringUtil.getInstance().EMPTY_STRING
  self.nameBasicArrayList_pHighScoreNamePersistanceSingleton = BasicArrayListD.new()
  return
HighScoreNamePersistanceSingleton._jinit = (self) ->
  HighScoreNamePersistanceSingleton._init_fields(self)
  return self
HighScoreNamePersistanceSingleton.new = ->
  return HighScoreNamePersistanceSingleton._jinit(setmetatable({}, HighScoreNamePersistanceSingleton))
HighScoreNamePersistanceSingleton.getInstance = ->
  return HighScoreNamePersistanceSingleton.SINGLETON
HighScoreNamePersistanceSingleton.clear = =>
  self.name_f_pHighScoreNamePersistanceSingleton = StringUtil.getInstance().EMPTY_STRING
  return
HighScoreNamePersistanceSingleton.deleteAll = (abeClientInformation, gameInfo) =>
  size = self.nameBasicArrayList_pHighScoreNamePersistanceSingleton\size()
  for index = 0, size - 1
    integer = self.nameBasicArrayList_pHighScoreNamePersistanceSingleton.objectArray[index + 1]
    self\delete(abeClientInformation, gameInfo, require('allbinary_java').number_value(integer, 'intValue'))
  self\clear()
  return
HighScoreNamePersistanceSingleton.getRecordId = (abeClientInformation) =>
  return self.platformRecordIdUtil_pHighScoreNamePersistanceSingleton\getRecordId(abeClientInformation, self.RECORD_ID_pHighScoreNamePersistanceSingleton)
HighScoreNamePersistanceSingleton.delete = (abeClientInformation, gameInfo, deleteId) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_3 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Deleting: ')\appendint(deleteId)), self, self.commonStrings_pHighScoreNamePersistanceSingleton.delete)
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    recordStore\deleteRecord(deleteId)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_4 = (e) ->
        error(e, 0)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4, try_error)
  do
    if not rawequal(recordStore, nil)
      PreLogUtil.put('Closing RecordStore', self, self.commonStrings_pHighScoreNamePersistanceSingleton.delete)
      recordStore\closeRecordStore()
  if not try_ok
    error(try_error, 0)
  return
HighScoreNamePersistanceSingleton.getIds = =>
  return self.nameBasicArrayList_pHighScoreNamePersistanceSingleton
HighScoreNamePersistanceSingleton.load = (abeClientInformation, gameInfo) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_5 = ->
    if rawequal(self.name_f_pHighScoreNamePersistanceSingleton, StringUtil.getInstance().EMPTY_STRING)
      LOADING_ID = 'Loading id: '
      recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
      recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
      smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
      recordAsBytes = nil
      byteArrayInputStream = nil
      inputStream = nil
      while recordEnum\hasNextElement()
        id = recordEnum\nextRecordId()
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(LOADING_ID)\appendint(id)), self, self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
        recordAsBytes = self.tsUtil_pHighScoreNamePersistanceSingleton\getRecord(recordStore, id)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        while inputStream\available() > 0
          self.name_f_pHighScoreNamePersistanceSingleton = inputStream\readUTF()
        self.nameBasicArrayList_pHighScoreNamePersistanceSingleton\add(smallIntegerSingletonFactory\getAt(id))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_6 = (e) ->
        self\save(abeClientInformation, gameInfo, self.name_f_pHighScoreNamePersistanceSingleton)
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION_LABEL)\append(ExceptionUtil.getInstance()\getStackTrace(e))), self, self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
        return
      try_ok, try_error, try_value = pcall(jm_fn_6, try_error)
  do
    jm_fn_7 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
        recordStore\closeRecordStore()
      return
    try_ok_jm8, try_error_jm9, try_value_jm10 = pcall(jm_fn_7)
    if not try_ok_jm8
      try_error_jm9 = require('allbinary_java').throwable(try_error_jm9)
      if require('allbinary_java').catches(try_error_jm9, 'RecordStoreException')
        try_ok_jm8 = true
        e = try_error_jm9
        self.logUtil\put(self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION, self, self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD, e)
    if not try_ok_jm8
      error(try_error_jm9, 0)
  if not try_ok
    error(try_error, 0)
  return self.name_f_pHighScoreNamePersistanceSingleton
HighScoreNamePersistanceSingleton.save = (abeClientInformation, gameInfo, name) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_11 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Saving: ')\append(name)), self, self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE)
    recordStore = RecordStore.openRecordStore(self\getRecordId(abeClientInformation), true)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    outputStream = DataOutputStream.new(byteArrayOutputStream)
    outputStream\writeUTF(name)
    savedGameBytes = byteArrayOutputStream\toByteArray()
    recordStore\addRecord(savedGameBytes, 0, (savedGameBytes.n or (#savedGameBytes)))
    self.name_f_pHighScoreNamePersistanceSingleton = name
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_12 = (e) ->
        self.logUtil\put(self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION, self, self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_12, try_error)
  do
    jm_fn_13 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE)
        recordStore\closeRecordStore()
      return
    try_ok_jm14, try_error_jm15, try_value_jm16 = pcall(jm_fn_13)
    if not try_ok_jm14
      try_error_jm15 = require('allbinary_java').throwable(try_error_jm15)
      if require('allbinary_java').catches(try_error_jm15, 'RecordStoreException')
        try_ok_jm14 = true
        e = try_error_jm15
        self.logUtil\put(self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION, self, self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE, e)
    if not try_ok_jm14
      error(try_error_jm15, 0)
  if not try_ok
    error(try_error, 0)
  return
HighScoreNamePersistanceSingleton.SINGLETON = HighScoreNamePersistanceSingleton.new()
return HighScoreNamePersistanceSingleton

