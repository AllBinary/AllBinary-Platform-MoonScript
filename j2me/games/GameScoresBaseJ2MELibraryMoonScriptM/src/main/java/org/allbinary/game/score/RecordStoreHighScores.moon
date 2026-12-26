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
RecordStoreHighScores.__index = RecordStoreHighScores
RecordStoreHighScores.className = 'RecordStoreHighScores'
RecordStoreHighScores.javaClassName = 'org.allbinary.game.score.RecordStoreHighScores'
setmetatable(RecordStoreHighScores, {__index: HighScores})
RecordStoreHighScores._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pRecordStoreHighScores = CommonStrings.getInstance()
  self.platformRecordIdUtil_pRecordStoreHighScores = PlatformRecordIdUtil.getInstance()
  self.tsUtil_pRecordStoreHighScores = TsUtil.getInstance()
  self.RECORD_ID_pRecordStoreHighScores = '_HS'
  self.MAXHIGHSCORES_pRecordStoreHighScores = 100
  if self.gameInfo_pRecordStoreHighScores == nil
    self.gameInfo_pRecordStoreHighScores = nil
  if self.abeClientInformation_pRecordStoreHighScores == nil
    self.abeClientInformation_pRecordStoreHighScores = nil
  if self.recordComparatorInterface_pRecordStoreHighScores == nil
    self.recordComparatorInterface_pRecordStoreHighScores = nil
  return
RecordStoreHighScores._jinit = (self, abeClientInformation, gameInfo, name, heading, columnTwoHeading, recordComparatorInterface) ->
  java_super_init(HighScores, self, name, heading, columnTwoHeading)
  RecordStoreHighScores._init_fields(self)
  self.abeClientInformation_pRecordStoreHighScores = abeClientInformation
  self.gameInfo_pRecordStoreHighScores = gameInfo
  self.recordComparatorInterface_pRecordStoreHighScores = recordComparatorInterface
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
  return self.platformRecordIdUtil_pRecordStoreHighScores\getRecordId(abeClientInformation, require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().UNDERSCORE)\append(self\getName())\append(self.RECORD_ID_pRecordStoreHighScores)))
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(RecordStoreHighScores, 'getRecordId', 1, jm_fn_3, 'ClassOrInterfaceType:AbeClientInformationInterface')
RecordStoreHighScores.addHighScore = (newHighScore) =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_4 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Adding HighScore: ')\appendlong(newHighScore\getScore())), self, self.commonStrings_pRecordStoreHighScores.ADD)
    if self\isTooManyHighScores()
      self.logUtil\putF('Removing Lowest Score', self, self.commonStrings_pRecordStoreHighScores.ADD)
      self\removeLowestHighScore()
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation_pRecordStoreHighScores), true)
    highScoreBytes = newHighScore\getAsBytes()
    recordId = recordStore\addRecord(highScoreBytes, 0, (highScoreBytes.n or (#highScoreBytes)))
    self\load()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'RecordStoreException')
      jm_fn_5 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.ADD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
    elseif require('allbinary_java').catches(try_error, 'IOException')
      jm_fn_6 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.ADD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_6, try_error)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_7 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.ADD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_7, try_error)
  do
    jm_fn_8 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings_pRecordStoreHighScores.ADD)
        recordStore\closeRecordStore()
      return
    try_ok_jm9, try_error_jm10, try_value_jm11 = pcall(jm_fn_8)
    if not try_ok_jm9
      try_error_jm10 = require('allbinary_java').throwable(try_error_jm10)
      if require('allbinary_java').catches(try_error_jm10, 'RecordStoreException')
        try_ok_jm9 = true
        e = try_error_jm10
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.ADD, e)
    if not try_ok_jm9
      error(try_error_jm10, 0)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScore'))
  java_overload(RecordStoreHighScores, 'addHighScore', 1, jm_fn_12, 'ClassOrInterfaceType:HighScore')
RecordStoreHighScores.removeLowestHighScore = =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_13 = ->
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation_pRecordStoreHighScores), true)
    recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
    scoreComparator = (self.recordComparatorInterface_pRecordStoreHighScores)
    bestHighScore = HighScore.new(-(1), 'none', GameInfo.NONE, scoreComparator\getBestScore())
    recordAsBytes = nil
    byteArrayInputStream = nil
    inputStream = nil
    while recordEnum\hasNextElement()
      id = recordEnum\nextRecordId()
      recordAsBytes = self.tsUtil_pRecordStoreHighScores\getRecord(recordStore, id)
      if not rawequal(recordAsBytes, nil)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        name = inputStream\readUTF()
        nextScore = inputStream\readLong()
        nextCurrentHighScore = HighScore.new(id, name, GameInfo.NONE, nextScore)
        if rawequal(self.recordComparatorInterface_pRecordStoreHighScores\compare(nextCurrentHighScore\getAsBytes(), bestHighScore\getAsBytes()), RecordComparator.FOLLOWS)
          bestHighScore = nextCurrentHighScore
    if not rawequal(bestHighScore\getId(), -(1))
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Removing Lowest HighScore: ')\appendlong(bestHighScore\getScore())), self, self.commonStrings_pRecordStoreHighScores.LOAD)
      recordStore\deleteRecord(bestHighScore\getId())
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'RecordStoreException')
      jm_fn_14 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, 'removeLowestHighScore', e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_14, try_error)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_15 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, 'removeLowestHighScore', e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_15, try_error)
  do
    jm_fn_16 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, 'removeLowestHighScore')
        recordStore\closeRecordStore()
      return
    try_ok_jm17, try_error_jm18, try_value_jm19 = pcall(jm_fn_16)
    if not try_ok_jm17
      try_error_jm18 = require('allbinary_java').throwable(try_error_jm18)
      if require('allbinary_java').catches(try_error_jm18, 'RecordStoreException')
        try_ok_jm17 = true
        e = try_error_jm18
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, 'removeLowestHighScore', e)
    if not try_ok_jm17
      error(try_error_jm18, 0)
  if not try_ok
    error(try_error, 0)
  return
java_overload(RecordStoreHighScores, 'removeLowestHighScore', 0, nil, '')
RecordStoreHighScores.load = =>
  recordStore = NullRecordStore.NULL_RECORD_STORE
  jm_fn_20 = ->
    recordStore = RecordStore.openRecordStore(self\getRecordId(self.abeClientInformation_pRecordStoreHighScores), true)
    self\setList(BasicArrayListD.new())
    recordEnum = recordStore\enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
    recordAsBytes = nil
    byteArrayInputStream = nil
    inputStream = nil
    while recordEnum\hasNextElement()
      id = recordEnum\nextRecordId()
      recordAsBytes = self.tsUtil_pRecordStoreHighScores\getRecord(recordStore, id)
      if not rawequal(recordAsBytes, nil)
        byteArrayInputStream = ByteArrayInputStream.new(recordAsBytes)
        inputStream = DataInputStream.new(byteArrayInputStream)
        jm_fn_21 = ->
          name = inputStream\readUTF()
          score = inputStream\readLong()
          newHighScore = HighScore.new(id, name, GameInfo.NONE, score)
          list = self\getList()
          size = list\size()
          lastIndex = size
          for index = 0, size - 1
            highScore = list.objectArray[index + 1]
            if rawequal(self.recordComparatorInterface_pRecordStoreHighScores\compare(newHighScore\getAsBytes(), highScore\getAsBytes()), RecordComparator.PRECEDES)
              lastIndex = index
              break
          list\addAt(lastIndex, newHighScore)
          return
        try_ok, try_error, try_value = pcall(jm_fn_21)
        if not try_ok
          try_error = require('allbinary_java').throwable(try_error)
          if require('allbinary_java').catches(try_error, 'EOFException')
            try_ok = true
            e = try_error
            self.logUtil\put('EOF', self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
            error(e, 0)
        if not try_ok
          error(try_error, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_20)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'RecordStoreNotFoundException')
      jm_fn_22 = (e) ->
        self.logUtil\put('No High Scores', self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_22, try_error)
    elseif require('allbinary_java').catches(try_error, 'RecordStoreException')
      jm_fn_23 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.UNKNOWN, self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_23, try_error)
    elseif require('allbinary_java').catches(try_error, 'IOException')
      jm_fn_24 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.UNKNOWN, self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_24, try_error)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_25 = (e) ->
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.UNKNOWN, self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_25, try_error)
  do
    jm_fn_26 = ->
      if not rawequal(recordStore, nil)
        PreLogUtil.put('Closing RecordStore', self, self.commonStrings_pRecordStoreHighScores.LOAD)
        recordStore\closeRecordStore()
      return
    try_ok_jm27, try_error_jm28, try_value_jm29 = pcall(jm_fn_26)
    if not try_ok_jm27
      try_error_jm28 = require('allbinary_java').throwable(try_error_jm28)
      if require('allbinary_java').catches(try_error_jm28, 'RecordStoreException')
        try_ok_jm27 = true
        e = try_error_jm28
        self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.LOAD, e)
    if not try_ok_jm27
      error(try_error_jm28, 0)
  if not try_ok
    error(try_error, 0)
  return
java_overload(RecordStoreHighScores, 'load', 0, nil, '')
RecordStoreHighScores.isTooManyHighScores = =>
  if (not rawequal(self\getList(), nil)) and self\getList()\size() < self.MAXHIGHSCORES_pRecordStoreHighScores
    return false
  else
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('HighScores RecordStore Max Reached: ')\appendint(self.MAXHIGHSCORES_pRecordStoreHighScores)), self, 'isTooManyHighScores')
    return true
  return
java_overload(RecordStoreHighScores, 'isTooManyHighScores', 0, nil, '')
RecordStoreHighScores.isBestScore = (newHighScore) =>
  jm_fn_30 = ->
    if not (self\isTooManyHighScores())
      self.logUtil\putF('Slot Available for a High Score', self, 'isBestScore')
      do
        return '__jreturn', true
    else
      list = self\getList()
      size = list\size()
      for index = 0, size - 1
        highScore = list.objectArray[index + 1]
        if rawequal(self.recordComparatorInterface_pRecordStoreHighScores\compare(newHighScore\getAsBytes(), highScore\getAsBytes()), RecordComparator.FOLLOWS)
          self.logUtil\putF('Obtained a High Score', self, 'isBestScore')
          do
            return '__jreturn', true
    self.logUtil\putF('Not a High Score', self, 'isBestScore')
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_30)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pRecordStoreHighScores.EXCEPTION, self, self.commonStrings_pRecordStoreHighScores.ADD, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScore'))
  java_overload(RecordStoreHighScores, 'isBestScore', 1, jm_fn_31, 'ClassOrInterfaceType:HighScore')
RecordStoreHighScores.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(HighScores))
  list = self\getList()
  size = list\size()
  for index = 0, size - 1
    highScore = list.objectArray[index + 1]
    stringBuffer\append(highScore\getScoreString())
    stringBuffer\append(CommonSeps.getInstance().COMMA_SEP)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(RecordStoreHighScores, 'toString', 0, nil, '')
RecordStoreHighScores.__tostring = (self) ->
  return self\toString()
RecordStoreHighScores.hashTable = StdUtil.getInstance()\createHashtable()
return RecordStoreHighScores

