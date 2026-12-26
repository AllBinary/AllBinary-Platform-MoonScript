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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
BasicHighScoresFactory.__index = BasicHighScoresFactory
BasicHighScoresFactory.className = 'BasicHighScoresFactory'
BasicHighScoresFactory.javaClassName = 'org.allbinary.game.score.BasicHighScoresFactory'
setmetatable(BasicHighScoresFactory, {__index: HighScoresBase})
BasicHighScoresFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.abeClientInformation_pBasicHighScoresFactory == nil
    self.abeClientInformation_pBasicHighScoresFactory = nil
  if self.softwareInformation_pBasicHighScoresFactory == nil
    self.softwareInformation_pBasicHighScoresFactory = nil
  self.highScoresArray_pBasicHighScoresFactory = java_new_array(nil, 2)
  self.TOP_pBasicHighScoresFactory = 'Top'
  self.SCORES_pBasicHighScoresFactory = 'Scores'
  self.PERSONAL_HIGH_SCORES_pBasicHighScoresFactory = 'Personal Top Scores'
  self.WORLD_TOP_SCORES_pBasicHighScoresFactory = 'World Top Scores'
  self.FETCH_pBasicHighScoresFactory = 'fetchHighScores'
  return
BasicHighScoresFactory._jinit = (self, abeClientInformation, softwareInformation) ->
  java_super_init(HighScoresBase, self)
  BasicHighScoresFactory._init_fields(self)
  self.abeClientInformation_pBasicHighScoresFactory = abeClientInformation
  self.softwareInformation_pBasicHighScoresFactory = softwareInformation
  return self
BasicHighScoresFactory.new = (...) ->
  self = setmetatable({}, BasicHighScoresFactory)
  BasicHighScoresFactory._jinit(self, ...)
  return self
BasicHighScoresFactory.fetchHighScores = (gameInfo, highScoresResultsListener) =>
  self.logUtil\putF('Getting Remote/Local HighScores', self, self.FETCH_pBasicHighScoresFactory)
  self\fetchHighScoresPreload(gameInfo, highScoresResultsListener, true)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo')) and (java_a2 == nil or java_is(java_a2, 'HighScoresResultsListener'))
  java_overload(BasicHighScoresFactory, 'fetchHighScores', 2, jm_fn_3, 'ClassOrInterfaceType:GameInfo,ClassOrInterfaceType:HighScoresResultsListener')
BasicHighScoresFactory.fetchHighScoresPreload = (gameInfo, highScoresResultsListener, preload) =>
  jm_fn_4 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      logUtil = LogUtil.getInstance()
      jm_fn_5 = ->
        logUtil\putF(java_outer_self.commonStrings.START, self, java_outer_self.FETCH_pBasicHighScoresFactory)
        java_outer_self.highScoresArray_pBasicHighScoresFactory[1] = RecordStoreHighScores.getInstance(java_outer_self.abeClientInformation_pBasicHighScoresFactory, gameInfo, java_outer_self.TOP_pBasicHighScoresFactory, java_outer_self.PERSONAL_HIGH_SCORES_pBasicHighScoresFactory, java_outer_self.SCORES_pBasicHighScoresFactory, ScoreComparator.new(true))
        gameType = gameInfo\getGameType()
        gameTypeFactory = GameTypeFactory.getInstance()
        gameInfo2 = gameInfo
        if rawequal(gameType, gameTypeFactory.SINGLE_PLAYER) or rawequal(gameType, gameTypeFactory.BOT)
          gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().SINGLE_PLAYER_SERVER
        elseif rawequal(gameType, gameTypeFactory.MULTI_PLAYER)
          gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().MULTI_PLAYER_SERVER
        java_outer_self.highScoresArray_pBasicHighScoresFactory[2] = RemoteHighScores.getInstancePreload(java_outer_self.abeClientInformation_pBasicHighScoresFactory, java_outer_self.softwareInformation_pBasicHighScoresFactory, gameInfo2, java_outer_self.WORLD_TOP_SCORES_pBasicHighScoresFactory, java_outer_self.SCORES_pBasicHighScoresFactory, BooleanFactory.getInstance().FALSE, preload)
        logUtil\putF(java_outer_self.commonStrings.END, self, java_outer_self.FETCH_pBasicHighScoresFactory)
        do
          java_o = LastFetchHighScoresFactory.getInstance()
          java_o.highScoresArray = java_outer_self.highScoresArray_pBasicHighScoresFactory
        highScoresResultsListener\setHighScoresArray(java_outer_self.highScoresArray_pBasicHighScoresFactory)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          logUtil\put(self.commonStrings.EXCEPTION, self, java_outer_self.FETCH_pBasicHighScoresFactory, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  SecondaryThreadPool.getInstance()\runTask((jm_fn_4)())
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo')) and (java_a2 == nil or java_is(java_a2, 'HighScoresResultsListener')) and type(java_a3) == 'boolean'
  java_overload(BasicHighScoresFactory, 'fetchHighScoresPreload', 3, jm_fn_6, 'ClassOrInterfaceType:GameInfo,ClassOrInterfaceType:HighScoresResultsListener,BOOLEAN:')
BasicHighScoresFactory.createHighScoresHelper = =>
  return HighScoresHelper2.new()
java_overload(BasicHighScoresFactory, 'createHighScoresHelper', 0, nil, '')
BasicHighScoresFactory.loaded = (index2) ->
  if index2 >= 0
    return true
  return false
return BasicHighScoresFactory

