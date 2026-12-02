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
RecordStoreHighScores = {}
package.loaded['org.allbinary.game.score.RecordStoreHighScores'] = RecordStoreHighScores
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
DataInputStream = java_lazy('java.io.DataInputStream')
EOFException = java_lazy('java.io.EOFException')
IOException = java_lazy('java.io.IOException')
RecordComparator = java_lazy('javax.microedition.rms.RecordComparator')
RecordEnumeration = java_lazy('javax.microedition.rms.RecordEnumeration')
RecordStore = java_lazy('javax.microedition.rms.RecordStore')
RecordStoreException = java_lazy('javax.microedition.rms.RecordStoreException')
RecordStoreNotFoundException = java_lazy('javax.microedition.rms.RecordStoreNotFoundException')
TsUtil = java_lazy('org.allbinary.TsUtil')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
NullRecordComparator = java_lazy('org.allbinary.game.configuration.persistance.NullRecordComparator')
NullRecordFilter = java_lazy('org.allbinary.game.configuration.persistance.NullRecordFilter')
NullRecordStore = java_lazy('org.allbinary.game.configuration.persistance.NullRecordStore')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
PlatformRecordIdUtil = java_lazy('org.allbinary.persistance.PlatformRecordIdUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HighScores = require('org.allbinary.game.score.HighScores')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
ScoreComparator = java_lazy('org.allbinary.game.score.ScoreComparator')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
RecordStoreHighScores.__index = RecordStoreHighScores
RecordStoreHighScores.className = 'RecordStoreHighScores'
RecordStoreHighScores.javaClassName = 'org.allbinary.game.score.RecordStoreHighScores'
setmetatable(RecordStoreHighScores, {__index: HighScores})
RecordStoreHighScores._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.platformRecordIdUtil = PlatformRecordIdUtil.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.RECORD_ID = '_HS'
  self.MAXHIGHSCORES = 100
  if self.gameInfo == nil
    self.gameInfo = nil
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.recordComparatorInterface == nil
    self.recordComparatorInterface = nil
  return
RecordStoreHighScores._jinit = (self, abeClientInformation, gameInfo, name, heading, columnTwoHeading, recordComparatorInterface) ->
  java_super_init(HighScores, self, name, heading, columnTwoHeading)
  RecordStoreHighScores._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self.gameInfo = gameInfo
  self.recordComparatorInterface = recordComparatorInterface
  self\load()
  return self
RecordStoreHighScores.new = (...) ->
  self = setmetatable({}, RecordStoreHighScores)
  RecordStoreHighScores._jinit(self, ...)
  return self
RecordStoreHighScores.getInstance = (abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface) ->
  highScoresCanBeNull = RecordStoreHighScores.hashTable\get(highScoreName)
  if rawequal(highScoresCanBeNull, nil)
    highScores = RecordStoreHighScores.new(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface)
    RecordStoreHighScores.hashTable\put(highScores\getName(), highScores)
    return highScores
  return highScoresCanBeNull
RecordStoreHighScores.getRecordId = (abeClientInformation) =>
  return self.platformRecordIdUtil\getRecordId(abeClientInformation, tostring(StringMaker.new()\append(CommonSeps.getInstance().UNDERSCORE)\append(self\getName())\append(self.RECORD_ID)))
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(RecordStoreHighScores, 'getRecordId', 1, jm_fn_3)
RecordStoreHighScores.addHighScore = (newHighScore) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_4 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append('Adding HighScore: ')\appendlong(java_int(newHighScore\getScore()))), self, self.commonStrings.ADD)
    if self\isTooManyHighScores()
      self.logUtil\putF('Removing Lowest Score', self, self.commonStrings.ADD)
      self\removeLowestHighScore()
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation), true)
    highScoreBytes = newHighScore\getAsBytes()
    recordId = recordStore\addRecord(highScoreBytes, 0, (highScoreBytes.n or (#highScoreBytes)))
    self\load()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
  do
    jm_fn_5 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings.ADD)
        recordStore\closeRecordStore()
      return
    try_ok_jm6, try_error_jm7, try_value_jm8 = pcall(jm_fn_5)
    if not try_ok_jm6
      e = try_error_jm7
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScore'))
  java_overload(RecordStoreHighScores, 'addHighScore', 1, jm_fn_9)
RecordStoreHighScores.removeLowestHighScore = =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_10 = ->
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation), true)
    recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
    scoreComparator = (self.recordComparatorInterface)
    bestHighScore = HighScore.new(-1, 'none', GameInfo.NONE, scoreComparator\getBestScore())
    recordAsBytes = nil
    byteArrayInputStream = nil
    inputStream = nil
    while recordEnum\hasNextElement()
      id = recordEnum\nextRecordId()
      recordAsBytes = self.tsUtil\getRecord(recordStore, id)
      if not rawequal(recordAsBytes, nil)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        name = inputStream\readUTF()
        nextScore = inputStream\readLong()
        nextCurrentHighScore = HighScore.new(id, name, GameInfo.NONE, nextScore)
        if rawequal(self.recordComparatorInterface\compare(nextCurrentHighScore\getAsBytes(), bestHighScore\getAsBytes()), RecordComparator.FOLLOWS)
          bestHighScore = nextCurrentHighScore
    if not rawequal(bestHighScore\getId(), -1)
      self.logUtil\putF(tostring(StringMaker.new()\append('Removing Lowest HighScore: ')\appendlong(java_int(bestHighScore\getScore()))), self, self.commonStrings.LOAD)
      recordStore\deleteRecord(bestHighScore\getId())
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'removeLowestHighScore', e)
  do
    jm_fn_11 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, 'removeLowestHighScore')
        recordStore\closeRecordStore()
      return
    try_ok_jm12, try_error_jm13, try_value_jm14 = pcall(jm_fn_11)
    if not try_ok_jm12
      e = try_error_jm13
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'removeLowestHighScore', e)
  return
java_overload(RecordStoreHighScores, 'removeLowestHighScore', 0)
RecordStoreHighScores.load = =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_15 = ->
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation), true)
    self\setList(BasicArrayListD.new())
    recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
    recordAsBytes = nil
    byteArrayInputStream = nil
    inputStream = nil
    while recordEnum\hasNextElement()
      id = recordEnum\nextRecordId()
      recordAsBytes = self.tsUtil\getRecord(recordStore, id)
      if not rawequal(recordAsBytes, nil)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        jm_fn_16 = ->
          name = inputStream\readUTF()
          score = inputStream\readLong()
          newHighScore = HighScore.new(id, name, GameInfo.NONE, score)
          list = self\getList()
          size = list\size()
          lastIndex = size
          for index = 0, size - 1
            highScore = list.objectArray[index + 1]
            if rawequal(self.recordComparatorInterface\compare(newHighScore\getAsBytes(), highScore\getAsBytes()), RecordComparator.PRECEDES)
              lastIndex = index
              break
          list\addAt(lastIndex, newHighScore)
          return
        try_ok, try_error, try_value = pcall(jm_fn_16)
        if not try_ok
          e = try_error
          if type(e) != 'table'
            e = require('java.lang.RuntimeException').new(tostring(e))
          self.logUtil\put('EOF', self, self.commonStrings.LOAD, e)
          error(e, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('No High Scores', self, self.commonStrings.LOAD, e)
  do
    jm_fn_17 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings.LOAD)
        recordStore\closeRecordStore()
      return
    try_ok_jm18, try_error_jm19, try_value_jm20 = pcall(jm_fn_17)
    if not try_ok_jm18
      e = try_error_jm19
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.LOAD, e)
  return
java_overload(RecordStoreHighScores, 'load', 0)
RecordStoreHighScores.isTooManyHighScores = =>
  if (not rawequal(self\getList(), nil)) and self\getList()\size() < self.MAXHIGHSCORES
    return false
  else
    self.logUtil\putF(tostring(StringMaker.new()\append('HighScores RecordStore Max Reached: ')\appendint(self.MAXHIGHSCORES)), self, 'isTooManyHighScores')
    return true
  return
java_overload(RecordStoreHighScores, 'isTooManyHighScores', 0)
RecordStoreHighScores.isBestScore = (newHighScore) =>
  jm_fn_21 = ->
    if not (self\isTooManyHighScores())
      self.logUtil\putF('Slot Available for a High Score', self, 'isBestScore')
      do
        return '__jreturn', true
    else
      list = self\getList()
      size = list\size()
      for index = 0, size - 1
        highScore = list.objectArray[index + 1]
        if rawequal(self.recordComparatorInterface\compare(newHighScore\getAsBytes(), highScore\getAsBytes()), RecordComparator.FOLLOWS)
          self.logUtil\putF('Obtained a High Score', self, 'isBestScore')
          do
            return '__jreturn', true
    self.logUtil\putF('Not a High Score', self, 'isBestScore')
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_21)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScore'))
  java_overload(RecordStoreHighScores, 'isBestScore', 1, jm_fn_22)
RecordStoreHighScores.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(HighScores))
  list = self\getList()
  size = list\size()
  for index = 0, size - 1
    highScore = list.objectArray[index + 1]
    stringBuffer\append(highScore\getScoreString())
    stringBuffer\append(CommonSeps.getInstance().COMMA_SEP)
  return tostring(stringBuffer)
java_overload(RecordStoreHighScores, 'toString', 0)
RecordStoreHighScores.__tostring = (self) ->
  return self\toString()
RecordStoreHighScores.hashTable = StdUtil.getInstance()\createHashtable()
return RecordStoreHighScores

