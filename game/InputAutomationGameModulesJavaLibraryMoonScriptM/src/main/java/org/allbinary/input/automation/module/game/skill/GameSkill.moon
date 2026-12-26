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
-- package org.allbinary.input.automation.module.game.skill
GameSkill = {}
package.loaded['org.allbinary.input.automation.module.game.skill.GameSkill'] = GameSkill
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GameSkillPropertyInterface = java_lazy('org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface')
GameSkillType = java_lazy('org.allbinary.input.automation.module.game.skill.GameSkillType')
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
GameSkill.__index = GameSkill
GameSkill.className = 'GameSkill'
GameSkill.javaClassName = 'org.allbinary.input.automation.module.game.skill.GameSkill'
GameSkill._init_fields = =>
  if self.gameSkillType_pGameSkill == nil
    self.gameSkillType_pGameSkill = nil
  if self.extra_pGameSkill == nil
    self.extra_pGameSkill = nil
  if self.time_pGameSkill == nil
    self.time_pGameSkill = 0
  if self.vector_pGameSkill == nil
    self.vector_pGameSkill = nil
  self.GAME_SKILL_LABEL_pGameSkill = 'GameSkill: '
  self.EXTRA_LABEL_pGameSkill = 'Extra: '
  self.TIME_LABEL_pGameSkill = 'Time: '
  return
GameSkill._jinit = (self, gameSkillType, extra, time) ->
  GameSkill._init_fields(self)
  self\setGameSkillType(gameSkillType)
  self\setExtra(extra)
  self\setTime(time)
  self.vector_pGameSkill = BasicArrayListD.new()
  GameSkill.hashMap\put(require('allbinary_java').to_string(StringMaker.new()\append(self\getGameSkillType()\getName())\append(CommonSeps.getInstance().SPACE)\append(extra)), self)
  return self
GameSkill.new = (...) ->
  self = setmetatable({}, GameSkill)
  GameSkill._jinit(self, ...)
  return self
GameSkill.getGameSkillType = =>
  return self.gameSkillType_pGameSkill
GameSkill.setGameSkillType = (gameSkillType) =>
  self.gameSkillType_pGameSkill = gameSkillType
  return
GameSkill.getExtra = =>
  return self.extra_pGameSkill
GameSkill.setExtra = (extra) =>
  self.extra_pGameSkill = extra
  return
GameSkill.getTime = =>
  return self.time_pGameSkill
GameSkill.setTime = (time) =>
  self.time_pGameSkill = time
  return
GameSkill.addProperty = (gameSkillPropertyInterface) =>
  self.vector_pGameSkill\add(gameSkillPropertyInterface)
  return
GameSkill.getProperties = =>
  return self.vector_pGameSkill
GameSkill.getInstance = (gameSkillType, extra) ->
  return GameSkill.hashMap\get(require('allbinary_java').to_string(StringMaker.new()\append(gameSkillType\getName())\append(CommonSeps.getInstance().SPACE)\append(extra)))
GameSkill.toString = =>
  commonSeps = CommonSeps.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GAME_SKILL_LABEL_pGameSkill)
  stringBuffer\append(require('allbinary_java').to_string(self\getGameSkillType()))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(self.EXTRA_LABEL_pGameSkill)
  stringBuffer\append(self\getExtra())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(self.TIME_LABEL_pGameSkill)
  stringBuffer\appendlong(self\getTime())
  return require('allbinary_java').to_string(stringBuffer)
GameSkill.__tostring = (self) ->
  return self\toString()
GameSkill.hashMap = StdUtil.getInstance()\createHashMap()
return GameSkill

