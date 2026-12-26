-- Generated Code Do Not Modify
-- package org.allbinary.android
ViewSwapper = {}
package.loaded['org.allbinary.android.ViewSwapper'] = ViewSwapper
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
Activity = java_lazy('android.app.Activity')
View = java_lazy('android.view.View')
ViewGroup = java_lazy('android.view.ViewGroup')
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
ViewSwapper.__index = ViewSwapper
ViewSwapper.className = 'ViewSwapper'
ViewSwapper.javaClassName = 'org.allbinary.android.ViewSwapper'
ViewSwapper._init_fields = =>
  if self.rootViewId_pViewSwapper == nil
    self.rootViewId_pViewSwapper = 0
  if self.activity_pViewSwapper == nil
    self.activity_pViewSwapper = nil
  self.currentMainViewId_pViewSwapper = -(1)
  self.mainViewArray_pViewSwapper = ViewSwapper.NULL_VIEW_ARRAY
  self.topViewArray_pViewSwapper = ViewSwapper.NULL_VIEW_ARRAY
  return
ViewSwapper._jinit = (self, activity, rootViewId) ->
  ViewSwapper._init_fields(self)
  self.activity_pViewSwapper = activity
  self.rootViewId_pViewSwapper = rootViewId
  return self
ViewSwapper.new = (...) ->
  self = setmetatable({}, ViewSwapper)
  ViewSwapper._jinit(self, ...)
  return self
ViewSwapper.setMainViews = (viewArray) =>
  self.mainViewArray_pViewSwapper = viewArray
  return
ViewSwapper.setTopViewArray = (topViewArray) =>
  self.topViewArray_pViewSwapper = topViewArray
  return
ViewSwapper.setMainView = (id) =>
  viewGroup = self.activity_pViewSwapper\findViewById(self.rootViewId_pViewSwapper)
  if not rawequal(id, self.currentMainViewId_pViewSwapper)
    for index = 0, (self.topViewArray_pViewSwapper.n or (#self.topViewArray_pViewSwapper)) - 1
      viewGroup\removeView(self.topViewArray_pViewSwapper[index + 1])
    for index = 0, (self.mainViewArray_pViewSwapper.n or (#self.mainViewArray_pViewSwapper)) - 1
      if not rawequal(id, self.mainViewArray_pViewSwapper[index + 1]\getId())
        viewGroup\removeView(self.mainViewArray_pViewSwapper[index + 1])
    for index = 0, (self.mainViewArray_pViewSwapper.n or (#self.mainViewArray_pViewSwapper)) - 1
      if rawequal(id, self.mainViewArray_pViewSwapper[index + 1]\getId())
        viewGroup\addView(self.mainViewArray_pViewSwapper[index + 1])
        self.currentMainViewId_pViewSwapper = id
    for index = 0, (self.topViewArray_pViewSwapper.n or (#self.topViewArray_pViewSwapper)) - 1
      viewGroup\addView(self.topViewArray_pViewSwapper[index + 1])
  return
ViewSwapper.NULL_VIEW_ARRAY = java_new_array(nil, 0)
return ViewSwapper

