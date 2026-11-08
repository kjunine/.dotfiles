-- AstroNvim 템플릿 위에 덮어쓰는 개인 vim 옵션
---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = {
    options = {
      opt = {
        wrap = true, -- 긴 줄 자동 줄바꿈
      },
    },
  },
}
