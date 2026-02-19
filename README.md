jmpolydict
=====

What is this?
-------------

This is a **Japanese-English dictionary** based on 
[JMdict](http://www.edrdg.org/jmdict/j_jmdict.html),
[JMnedict](https://www.edrdg.org/enamdict/enamdict_doc.html)
and the [Tatoeba](https://tatoeba.org/) database.
It is meant to provide a consistent, learner-friendly and up-to-date
experience across different formats.

It is a fork of [jmdict-kindle](https://github.com/jmdict-kindle/jmdict-kindle),
leveraging [PyGlossary](https://github.com/ilius/pyglossary/) to adapt it to multiple formats.

Why is this?
------------

I made this because I was not satisfied with the existing state of JMDict-based dictionaries, which tend to omit
esesential information such as pitch accent, not be available in the formats I needed, or use outdated versions
of JMDict data.

- Currently available formats are **Stardict** (used by KOReader) and **slob** (used by Aard 2 and OSS-Dict).
I may add support for more formats as I need them, otherwise pull requests are welcome.

- Includes pitch accent and supports lookup of inflected words.

- Optionally includes example sentences from the Tatoeba database.

- Built from up-to-date JMDict data with a Python script.

Screenshots
-----------

| ![](./screenshots/hirugohan.png) | ![](./screenshots/baka.png) |
| -----                            | -----                       |


Download
--------

Will be available as soon as I figure out GitHub Actions.

Build
-----

On Debian, the following packages are required:
`build-essential python3 python3-venv wget`

To build the slob version, you also need:
`python3-dev pkg-config libicu-dev`

```sh
# General dictionary:
make jmdict FORMAT=STARDICT
# Name dictionary:
make jmnedict FORMAT=STARDICT
# Both combined in one dictionary:
make combined FORMAT=STARDICT

# Build slob version
make jmdict FORMAT=SLOB

# Build stardict version w/o example sentences
make jmdict FORMAT=STARDICT SENTENCES=0
```

Consult the `Makefile` for other available variables.

To do
-----

- Furigana in example sentences
- Kanji dictionary
- Support for Russian via Rowadai(?)
- Better build script


Credits
-------

* José Fonseca for creating the original [Kindle version](https://github.com/jmdict-kindle/jmdict-kindle/tree/main)
* Jim Breen and the [JMdict/EDICT project](http://www.edrdg.org/jmdict/j_jmdict.html) as well as the [ENAMDICT/JMnedict](https://www.edrdg.org/enamdict/enamdict_doc.html)
* The [Tatoeba](https://tatoeba.org/) project
* John Mettraux for his [EDICT2 Japanese-English Kindle dictionary](https://github.com/jmettraux/edict2-kindle)
* Choplair-network for their [Nihongo conjugator](http://www.choplair.org/?Nihongo%20conjugator)
* javdejong for the [pronunciation data and the parser](https://github.com/javdejong/nhk-pronunciation)
* mifunetoshiro for the [additional pronunciation data] (https://github.com/mifunetoshiro/kanjium/blob/main/data/source_files/raw/accents.txt)
