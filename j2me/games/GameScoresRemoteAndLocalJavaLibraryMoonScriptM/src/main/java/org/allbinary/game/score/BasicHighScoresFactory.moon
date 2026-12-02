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
BasicHighScoresFactory = {}
package.loaded['org.allbinary.game.score.BasicHighScoresFactory'] = BasicHighScoresFactory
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
BasicHighScoresGameInfoFactory = java_lazy('org.allbinary.game.BasicHighScoresGameInfoFactory')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
GameType = java_lazy('org.allbinary.game.GameType')
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
RemoteHighScores = java_lazy('org.allbinary.game.score.remote.RemoteHighScores')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
SoftwareInformation = java_lazy('org.allbinary.logic.system.SoftwareInformation')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
SecondaryThreadPool = java_lazy('org.allbinary.thread.SecondaryThreadPool')
HighScoresBase = require('org.allbinary.game.score.HighScoresBase')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
HighScoresHelper2 = java_lazy('org.allbinary.game.score.HighScoresHelper2')
HighScoresHelperBaseInterface = java_lazy('org.allbinary.game.score.HighScoresHelperBaseInterface')
HighScoresResultsListener = java_lazy('org.allbinary.game.score.HighScoresResultsListener')
LastFetchHighScoresFactory = java_lazy('org.allbinary.game.score.LastFetchHighScoresFactory')
RecordStoreHighScores = java_lazy('org.allbinary.game.score.RecordStoreHighScores')
ScoreComparator = java_lazy('org.allbinary.game.score.ScoreComparator')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
BasicHighScoresFactory.__index = BasicHighScoresFactory
BasicHighScoresFactory.className = 'BasicHighScoresFactory'
BasicHighScoresFactory.javaClassName = 'org.allbinary.game.score.BasicHighScoresFactory'
setmetatable(BasicHighScoresFactory, {__index: HighScoresBase})
BasicHighScoresFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.softwareInformation == nil
    self.softwareInformation = nil
  self.highScoresArray = java_new_array(nil, 2)
  self.TOP = 'Top'
  self.SCORES = 'Scores'
  self.PERSONAL_HIGH_SCORES = 'Personal Top Scores'
  self.WORLD_TOP_SCORES = 'World Top Scores'
  self.FETCH = 'fetchHighScores'
  return
BasicHighScoresFactory._jinit = (self, abeClientInformation, softwareInformation) ->
  java_super_init(HighScoresBase, self)
  BasicHighScoresFactory._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self.softwareInformation = softwareInformation
  return self
BasicHighScoresFactory.new = (...) ->
  self = setmetatable({}, BasicHighScoresFactory)
  BasicHighScoresFactory._jinit(self, ...)
  return self
BasicHighScoresFactory.fetchHighScores = (gameInfo, highScoresResultsListener) =>
  self.logUtil\putF('Getting Remote/Local HighScores', self, self.FETCH)
  self\fetchHighScoresPreload(gameInfo, highScoresResultsListener, true)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo')) and (java_a2 == nil or java_is(java_a2, 'HighScoresResultsListener'))
  java_overload(BasicHighScoresFactory, 'fetchHighScores', 2, jm_fn_3)
BasicHighScoresFactory.fetchHighScoresPreload = (gameInfo, highScoresResultsListener, preload) =>
  jm_fn_4 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_5 = ->
        logUtil\putF(java_outer_self.commonStrings.START, self, java_outer_self.FETCH)
        java_outer_self.highScoresArray[1] = RecordStoreHighScores.getInstance(java_outer_self.abeClientInformation, gameInfo, java_outer_self.TOP, java_outer_self.PERSONAL_HIGH_SCORES, java_outer_self.SCORES, ScoreComparator.new(true))
        gameType = gameInfo\getGameType()
        gameTypeFactory = GameTypeFactory.getInstance()
        gameInfo2 = gameInfo
        if rawequal(gameType, gameTypeFactory.SINGLE_PLAYER) or rawequal(gameType, gameTypeFactory.BOT)
          gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().SINGLE_PLAYER_SERVER
        elseif rawequal(gameType, gameTypeFactory.MULTI_PLAYER)
          gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().MULTI_PLAYER_SERVER
        java_outer_self.highScoresArray[2] = RemoteHighScores.getInstancePreload(java_outer_self.abeClientInformation, java_outer_self.softwareInformation, gameInfo2, java_outer_self.WORLD_TOP_SCORES, java_outer_self.SCORES, BooleanFactory.getInstance().FALSE, preload)
        logUtil\putF(java_outer_self.commonStrings.END, self, java_outer_self.FETCH)
        LastFetchHighScoresFactory.getInstance().highScoresArray = java_outer_self.highScoresArray
        highScoresResultsListener\setHighScoresArray(java_outer_self.highScoresArray)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        logUtil\put(self.commonStrings.EXCEPTION, self, java_outer_self.FETCH, e)
      return
    java_overload(o, 'run', 0)
    return o
  SecondaryThreadPool.getInstance()\runTask((jm_fn_4)())
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo')) and (java_a2 == nil or java_is(java_a2, 'HighScoresResultsListener')) and type(java_a3) == 'boolean'
  java_overload(BasicHighScoresFactory, 'fetchHighScoresPreload', 3, jm_fn_6)
BasicHighScoresFactory.createHighScoresHelper = =>
  return HighScoresHelper2.new()
java_overload(BasicHighScoresFactory, 'createHighScoresHelper', 0)
BasicHighScoresFactory.loaded = (index2) ->
  if index2 >= 0
    return true
  return false
return BasicHighScoresFactory

