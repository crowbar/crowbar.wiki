# https://www.ruby-toolbox.com/categories/markup_processors.html

%.html: %.md
	markup $< -F
#	redcarpet $< > $@
#	bluecloth $< > $@
#	kramdown $< > $@
#	maruku --html $<
