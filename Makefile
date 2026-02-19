SHELL := /bin/bash
VENV_DIR := venv
PYTHON := $(VENV_DIR)/bin/python
ACTIVATE := source $(VENV_DIR)/bin/activate

# Sets the max sentences per entry
SENTENCES ?= 3

# This flag determines wheter only good and verified sentences are used in the
# dictionary. Set it to TRUE if you only want those sentences.
ONLY_CHECKED_SENTENCES ?= FALSE

# If true adds pronunciations to entries. The combined dictionary ignores this flag due to size constraints
PRONUNCIATIONS ?= TRUE

# If true adds additional information to entries. The combined dictionary ignores this flag due to size constraints
ADDITIONAL_INFO ?= TRUE

FORMAT ?= stardict

ifeq ($(PRONUNCIATIONS), TRUE)
	FLAGS += -p
endif

ifeq ($(ADDITIONAL_INFO), TRUE)
	FLAGS += -i
endif


# Create virtual environment if it doesn't exist
venv:
	@test -d $(VENV_DIR) || python3 -m venv $(VENV_DIR)
	@$(ACTIVATE) && pip install -r requirements.txt
	if [[ $(FORMAT) == "slob" ]]; then \
		$(ACTIVATE) && pip install --no-binary=:pyicu: pyicu ; \
	fi

all: jmdict jmnedict combined

cache:
	mkdir $@

JMdict_e.gz:
	wget -nv -N http://ftp.edrdg.org/pub/Nihongo/$@

JMnedict.xml.gz:
	wget -nv -N http://ftp.edrdg.org/pub/Nihongo/$@

sentences.tar.bz2:
	wget -nv -N https://downloads.tatoeba.org/exports/$@

jpn_indices.tar.bz2:
	wget -nv -N https://downloads.tatoeba.org/exports/$@


jmdict: venv JMdict_e.gz sentences.tar.bz2 jpn_indices.tar.bz2
ifeq ($(ONLY_CHECKED_SENTENCES), TRUE)
	$(PYTHON) jmdict.py -f $(FORMAT) -s $(SENTENCES) -d j $(FLAGS)
else
	$(PYTHON) jmdict.py -f $(FORMAT) -a -s $(SENTENCES) -d j $(FLAGS)
endif

jmnedict: venv JMnedict.xml.gz style.css JMnedict-Frontmatter.html
	$(PYTHON) jmdict.py -f $(FORMAT) -d n $(FLAGS)

combined: venv JMdict_e.gz JMnedict.xml.gz sentences.tar.bz2 jpn_indices.tar.bz2
	if [ $(SENTENCES) -gt 2 ]; then \
		$(PYTHON) jmdict.py -f $(FORMAT) -s 2 -d c ; \
	else  \
		$(PYTHON) jmdict.py -f $(FORMAT) -s $(SENTENCES) -d c ; \
	fi

clean:
	rm -rf *.tar.bz2 *.gz *.csv *.tmp *.zip out cache

.PHONY: all clean jmdict jmnedict combined venv
