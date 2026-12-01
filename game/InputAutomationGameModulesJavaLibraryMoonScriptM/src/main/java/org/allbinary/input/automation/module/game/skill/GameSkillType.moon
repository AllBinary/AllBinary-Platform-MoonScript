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
GameSkillType = {}
package.loaded['org.allbinary.input.automation.module.game.skill.GameSkillType'] = GameSkillType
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
GameSkillType.__index = GameSkillType
GameSkillType.className = 'GameSkillType'
GameSkillType.javaClassName = 'org.allbinary.input.automation.module.game.skill.GameSkillType'
GameSkillType._init_fields = =>
  self.SPELL_GAME_SKILL_TYPE = 'SpellGameSkillType: '
  if self.name_f == nil
    self.name_f = nil
  return
GameSkillType._jinit = (self, name) ->
  GameSkillType._init_fields(self)
  self\setName(name)
  return self
GameSkillType.new = (...) ->
  self = setmetatable({}, GameSkillType)
  GameSkillType._jinit(self, ...)
  return self
GameSkillType.getName = =>
  return self.name_f
GameSkillType.setName = (name) =>
  self.name_f = name
  return
GameSkillType.toString = =>
  return require('allbinary_java').to_string(self.SPELL_GAME_SKILL_TYPE) .. require('allbinary_java').to_string(self\getName())
GameSkillType.__tostring = (self) ->
  return self\toString()
GameSkillType.MANA = GameSkillType.new('Mana')
GameSkillType.REPLENISH = GameSkillType.new('Replenish')
GameSkillType.TIMED = GameSkillType.new('Timed')
GameSkillType.ATTACK = GameSkillType.new('Attack')
GameSkillType.TRANSPORT = GameSkillType.new('Transport')
return GameSkillType

