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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GameSkillPropertyInterface = java_lazy('org.allbinary.input.automation.module.game.skill.GameSkillPropertyInterface')
GameSkillType = java_lazy('org.allbinary.input.automation.module.game.skill.GameSkillType')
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
GameSkill.__index = GameSkill
GameSkill.className = 'GameSkill'
GameSkill.javaClassName = 'org.allbinary.input.automation.module.game.skill.GameSkill'
GameSkill._init_fields = =>
  if self.gameSkillType == nil
    self.gameSkillType = nil
  if self.extra == nil
    self.extra = nil
  if self.time == nil
    self.time = 0
  if self.vector == nil
    self.vector = nil
  self.GAME_SKILL_LABEL = 'GameSkill: '
  self.EXTRA_LABEL = 'Extra: '
  self.TIME_LABEL = 'Time: '
  return
GameSkill._jinit = (self, gameSkillType, extra, time) ->
  GameSkill._init_fields(self)
  self\setGameSkillType(gameSkillType)
  self\setExtra(extra)
  self\setTime(time)
  self.vector = BasicArrayListD.new()
  GameSkill.hashMap\put(tostring(StringMaker.new()\append(self\getGameSkillType()\getName())\append(CommonSeps.getInstance().SPACE)\append(extra)), self)
  return self
GameSkill.new = (...) ->
  self = setmetatable({}, GameSkill)
  GameSkill._jinit(self, ...)
  return self
GameSkill.getGameSkillType = =>
  return self.gameSkillType
GameSkill.setGameSkillType = (gameSkillType) =>
  self.gameSkillType = gameSkillType
  return
GameSkill.getExtra = =>
  return self.extra
GameSkill.setExtra = (extra) =>
  self.extra = extra
  return
GameSkill.getTime = =>
  return self.time
GameSkill.setTime = (time) =>
  self.time = time
  return
GameSkill.addProperty = (gameSkillPropertyInterface) =>
  self.vector\add(gameSkillPropertyInterface)
  return
GameSkill.getProperties = =>
  return self.vector
GameSkill.getInstance = (gameSkillType, extra) ->
  return GameSkill.hashMap\get(tostring(StringMaker.new()\append(gameSkillType\getName())\append(CommonSeps.getInstance().SPACE)\append(extra)))
GameSkill.toString = =>
  commonSeps = CommonSeps.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GAME_SKILL_LABEL)
  stringBuffer\append(tostring(self\getGameSkillType()))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(self.EXTRA_LABEL)
  stringBuffer\append(self\getExtra())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(self.TIME_LABEL)
  stringBuffer\appendlong(self\getTime())
  return tostring(stringBuffer)
GameSkill.__tostring = (self) ->
  return self\toString()
GameSkill.hashMap = StdUtil.getInstance()\createHashMap()
return GameSkill

