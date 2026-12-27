# Create a Wordcloud

Create a Wordcloud

## Usage

``` r
v_wordcloud(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  ...,
  serie_id = NULL,
  data_id = NULL
)
```

## Arguments

- vc:

  A chart initialized with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- mapping:

  Default list of aesthetic mappings to use for chart.

- data:

  Default dataset to use for chart. If not already a `data.frame`, it
  will be coerced to with `as.data.frame`.

- name:

  Name for the serie, only used for single serie (no `color`/`fill`
  aesthetic supplied).

- ...:

  Additional parameters for the serie.

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

vchart(top_cran_downloads) %>%
  v_wordcloud(aes(word = package, count = count))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed72de67743","values":{"__vchartr_columns__":{"word":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"],"count":[1491160,1451053,1412080,1324009,1274766,1252373,1215195,1125178,1065285,1062736,1034116,1009128,971669,949049,931127,899184,899142,893758,889982,887159,883584,878356,864257,857780,851021,846869,840062,823054,822876,815128,813676,813507,811639,809752,805490,802951,799627,794609,783752,778251,774571,762019,757623,756215,741320,733889,729366,719576,717651,712783,709479,708773,698207,689404,686254,684145,679856,679283,671995,664662,662582,654845,654493,644481,644436,641160,640680,636669,635157,623128,617635,615345,608043,603742,596133,589479,570018,567217,560572,555660,549858,545419,538321,534973,531877,530001,523267,520861,520597,511659,506568,501146,493218,490945,485406,482673,477811,474410,470981,466708]}}}],"series":[{"type":"wordCloud","id":"serie_1ed75f9fd14","dataId":"data_1ed72de67743","name":"package","nameField":"word","valueField":"count"}]},"lazy":false},"evals":[],"jsHooks":[]}
vchart(top_cran_downloads) %>%
  v_wordcloud(aes(word = package, count = count, color = package))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed759054290","values":{"__vchartr_columns__":{"word":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"],"count":[1491160,1451053,1412080,1324009,1274766,1252373,1215195,1125178,1065285,1062736,1034116,1009128,971669,949049,931127,899184,899142,893758,889982,887159,883584,878356,864257,857780,851021,846869,840062,823054,822876,815128,813676,813507,811639,809752,805490,802951,799627,794609,783752,778251,774571,762019,757623,756215,741320,733889,729366,719576,717651,712783,709479,708773,698207,689404,686254,684145,679856,679283,671995,664662,662582,654845,654493,644481,644436,641160,640680,636669,635157,623128,617635,615345,608043,603742,596133,589479,570018,567217,560572,555660,549858,545419,538321,534973,531877,530001,523267,520861,520597,511659,506568,501146,493218,490945,485406,482673,477811,474410,470981,466708],"colour":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"]}}}],"series":[{"type":"wordCloud","id":"serie_1ed7b0b008f","dataId":"data_1ed759054290","name":"package","nameField":"word","valueField":"count","seriesField":"colour"}]},"lazy":false},"evals":[],"jsHooks":[]}
vchart(top_cran_downloads) %>%
  v_wordcloud(
    aes(word = package, count = count, color = package),
    wordCloudConfig = list(
      zoomToFit = list(
        enlarge = TRUE,
        fontSizeLimitMax = 30
      )
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed72f8a0a66","values":{"__vchartr_columns__":{"word":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"],"count":[1491160,1451053,1412080,1324009,1274766,1252373,1215195,1125178,1065285,1062736,1034116,1009128,971669,949049,931127,899184,899142,893758,889982,887159,883584,878356,864257,857780,851021,846869,840062,823054,822876,815128,813676,813507,811639,809752,805490,802951,799627,794609,783752,778251,774571,762019,757623,756215,741320,733889,729366,719576,717651,712783,709479,708773,698207,689404,686254,684145,679856,679283,671995,664662,662582,654845,654493,644481,644436,641160,640680,636669,635157,623128,617635,615345,608043,603742,596133,589479,570018,567217,560572,555660,549858,545419,538321,534973,531877,530001,523267,520861,520597,511659,506568,501146,493218,490945,485406,482673,477811,474410,470981,466708],"colour":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"]}}}],"series":[{"type":"wordCloud","id":"serie_1ed728bb7928","dataId":"data_1ed72f8a0a66","name":"package","nameField":"word","valueField":"count","seriesField":"colour","wordCloudConfig":{"zoomToFit":{"enlarge":true,"fontSizeLimitMax":30}}}]},"lazy":false},"evals":[],"jsHooks":[]}# \donttest{

# Use an image to shape the wordcloud
vchart(top_cran_downloads) %>%
  v_wordcloud(
    aes(word = package, count = count, color = package),
    maskShape = "https://jeroen.github.io/images/Rlogo.png"
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed72097f907","values":{"__vchartr_columns__":{"word":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"],"count":[1491160,1451053,1412080,1324009,1274766,1252373,1215195,1125178,1065285,1062736,1034116,1009128,971669,949049,931127,899184,899142,893758,889982,887159,883584,878356,864257,857780,851021,846869,840062,823054,822876,815128,813676,813507,811639,809752,805490,802951,799627,794609,783752,778251,774571,762019,757623,756215,741320,733889,729366,719576,717651,712783,709479,708773,698207,689404,686254,684145,679856,679283,671995,664662,662582,654845,654493,644481,644436,641160,640680,636669,635157,623128,617635,615345,608043,603742,596133,589479,570018,567217,560572,555660,549858,545419,538321,534973,531877,530001,523267,520861,520597,511659,506568,501146,493218,490945,485406,482673,477811,474410,470981,466708],"colour":["rlang","ggplot2","cli","lifecycle","jsonlite","dplyr","vctrs","Rcpp","glue","tibble","pillar","withr","xfun","magrittr","knitr","fansi","scales","stringr","tidyverse","utf8","digest","R6","tidyselect","yaml","ragg","curl","stringi","textshaping","rmarkdown","pkgconfig","farver","bslib","purrr","colorspace","tidyr","htmltools","fastmap","gtable","fs","sf","crayon","munsell","cachem","tinytex","sass","highr","evaluate","generics","RColorBrewer","viridisLite","openssl","labeling","readxl","httr","isoband","data.table","systemfonts","ps","jquerylib","mime","cpp11","fontawesome","lubridate","DBI","memoise","xml2","base64enc","readr","rappdirs","hms","askpass","sys","processx","devtools","callr","prettyunits","rstudioapi","progress","backports","broom","tzdb","igraph","timechange","vroom","zoo","shiny","bit","rematch2","bit64","remotes","quantreg","clipr","dbplyr","uuid","rvest","MatrixModels","haven","htmlwidgets","promises","modelr"]}}}],"series":[{"type":"wordCloud","id":"serie_1ed72ac1600a","dataId":"data_1ed72097f907","name":"package","nameField":"word","valueField":"count","seriesField":"colour","maskShape":"https://jeroen.github.io/images/Rlogo.png"}]},"lazy":false},"evals":[],"jsHooks":[]}  
# }
```
