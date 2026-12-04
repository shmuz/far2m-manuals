# Examples:
#   make                   (builds all manuals)
#   make lf lm l4          (builds listed manuals)
#   make lf SHOW=1 ARTICLE_ID=10

HH_COMPILER = hhc.exe
HH_VIEWER   = hh.exe
HH_DIR      = C:\Program Files (x86)\HTML Help Workshop
PATH       := $(HH_DIR);$(PATH)

PYTHON   = python
SCRIPT   = tp2hh.py
LANG     = "0x809 English (British)"
TEMPL    = templates\api.tem
CSS      = templates\github-markdown.css
CODEPAGE = 1252

ifdef ARTICLE_ID
  SUFFIX = ::$(ARTICLE_ID).html
endif

ifdef FILE_SRC

name    = $(basename $(notdir $(FILE_SRC)))
DIR_OUT = out\$(name)
CHM     = $(DIR_OUT)\$(name).chm
HHP     = $(DIR_OUT)\$(name).hhp

build lf lm l4: $(CHM)

$(CHM): $(HHP)
	-$(HH_COMPILER) "$(HHP)"
ifdef SHOW
	$(ComSpec) /C start "" $(HH_VIEWER) "$(CHM)$(SUFFIX)"
endif

$(HHP): $(FILE_SRC) $(SCRIPT) $(TEMPL) $(CSS)
	@if not exist "$(DIR_OUT)" mkdir "$(DIR_OUT)"
	copy /Y "$(CSS)" "$(DIR_OUT)\" >nul
	$(PYTHON) "$(SCRIPT)" "$(FILE_SRC)" $(LANG) "$(TEMPL)" $(CODEPAGE) "$(DIR_OUT)"

else

all: lf lm l4

lf:
	$(MAKE) FILE_SRC=src\luafar2m_manual.tsi

lm:
	$(MAKE) FILE_SRC=src\macroapi_manual_linux.tsi

l4:
	$(MAKE) FILE_SRC=src\lf4ed_manual.tsi

endif

clean:
	@if exist out rmdir /s /q out

.PHONY: all build lf lm l4 clean
