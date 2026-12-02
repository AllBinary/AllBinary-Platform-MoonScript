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
-- package org.allbinary.game.score.remote
RemoteHighScores = {}
package.loaded['org.allbinary.game.score.remote.RemoteHighScores'] = RemoteHighScores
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
HighScores = require('org.allbinary.game.score.HighScores')
RemoteErrorHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
SoftwareInformation = java_lazy('org.allbinary.logic.system.SoftwareInformation')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
RemoteHighScoresData = java_lazy('org.allbinary.game.score.remote.RemoteHighScoresData')
RemoteHighScoresProcessorFactory = java_lazy('org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory')
RemoteHighScoresSubmissionProcessorFactory = java_lazy('org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory')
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
RemoteHighScores.__index = RemoteHighScores
RemoteHighScores.className = 'RemoteHighScores'
RemoteHighScores.javaClassName = 'org.allbinary.game.score.remote.RemoteHighScores'
setmetatable(RemoteHighScores, {__index: HighScores})
RemoteHighScores._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.enumerationUtil = EnumerationUtil.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.softwareInformation == nil
    self.softwareInformation = nil
  if self.ascending == nil
    self.ascending = nil
  self.ASCENDING = 'ASCENDING'
  return
RemoteHighScores._jinit = (self, abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, ascending, preload) ->
  java_super_init(HighScores, self, tostring(gameInfo), heading, columnTwoHeading)
  RemoteHighScores._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self.softwareInformation = softwareInformation
  self\setAscending(ascending)
  if preload
    RemoteHighScoresProcessorFactory.getInstance()\process(self, self.abeClientInformation, gameInfo)
  return self
RemoteHighScores.new = (...) ->
  self = setmetatable({}, RemoteHighScores)
  RemoteHighScores._jinit(self, ...)
  return self
RemoteHighScores.getInstance = (abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending) ->
  return RemoteHighScores.getInstancePreload(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, true)
RemoteHighScores.getInstancePreload = (abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload) ->
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    highScores = RemoteHighScores.hashTable\get(gameInfo)
    if rawequal(highScores, nil)
      highScores = RemoteHighScores.new(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload)
      RemoteHighScores.hashTable\put(gameInfo, highScores)
    do
      return '__jreturn', highScores
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, RemoteErrorHighScoresSingletonFactory.getInstance(), commonStrings.GET_INSTANCE, e)
    return RemoteErrorHighScoresSingletonFactory.getInstance()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RemoteHighScores.addHighScore = (newHighScore) =>
  RemoteHighScoresSubmissionProcessorFactory.getInstance()\process(self, self.abeClientInformation, newHighScore)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HighScore'))
  java_overload(RemoteHighScores, 'addHighScore', 1, jm_fn_4)
RemoteHighScores.update = (hashtable) =>
  self\getList()\clear()
  vector = hashtable\get(RemoteHighScoresData.getInstance().HIGH_SCORES)
  if not rawequal(vector, nil)
    size = vector\size()
    for index = 0, size - 1
      highScoreVector = vector\get(index)
      displayName = highScoreVector\get(0)
      score = highScoreVector\get(1)
      longScore = math.tointeger(tonumber(score))
      highScore = HighScore.new(-1, displayName, nil, longScore)
      self\getList()\add(highScore)
  else
    NEXT_ELEMENT = tostring(StringMaker.new()\append(CommonLabels.getInstance().NEXT)\append('Element: '))
    commonStrings = CommonStrings.getInstance()
    enumeration = hashtable\elements()
    nextElement = nil
    while self.enumerationUtil\hasMoreElements(enumeration)
      nextElement = self.enumerationUtil\nextElement(enumeration)
      self.logUtil\putF(require('allbinary_java').to_string(NEXT_ELEMENT) .. require('allbinary_java').to_string(nextElement), self, commonStrings.PROCESS)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(RemoteHighScores, 'update', 1, jm_fn_5)
RemoteHighScores.setAscending = (ascending) =>
  self.ascending = ascending
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'boolean')
  java_overload(RemoteHighScores, 'setAscending', 1, jm_fn_6)
RemoteHighScores.getAscending = =>
  return self.ascending
java_overload(RemoteHighScores, 'getAscending', 0)
RemoteHighScores.getSoftwareInformation = =>
  return self.softwareInformation
java_overload(RemoteHighScores, 'getSoftwareInformation', 0)
RemoteHighScores.hashTable = StdUtil.getInstance()\createHashtable()
return RemoteHighScores

