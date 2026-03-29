positive_phrases = c("excellent battery life", "great camera qty",
                     "awesome display","fast performance", "vfm","highly recommend")
negative_phrases = c("poor baterry life", "bad camera", "screen flickers", "slow performance","disappointed")
neutral_phrases = c("ok","average quality","works fine","good enugh","typcal features")

reviews=c(sample(positive_phrases,200,replace = TRUE),
          sample(negative_phrases,200,replace = TRUE),
          sample(neutral_phrases,200,replace = TRUE))
#add random filter words - text realistic
review_texts = sapply(reviews,function(txt){paste(txt,
                                                  sample(c("mobile","phone",
                                                           "battery","camera",
                                                           "performance","screen"),
                                                         sample(3:6,1), replace = TRUE),
                                                  collapse = "")})

mobile_reviews=data.frame(text=review_texts)
head(mobile_reviews)
# clean text
clean_reviews=mobile_reviews%>%
  mutate(text=tolower(text))%>%
  mutate(text=removePunctuation(text),
         text=removeNumbers(text),
         text=stripWhitespace(text))
head(clean_reviews,5)
tidy_reviews=clean_reviews%>%
  unnest_tokens(word,text)
tidy_reviews <- clean_reviews %>%
  unnest_tokens(word,text)  
stop_words <- get_stopwords()

tidy_reviews <- tidy_reviews%>%
  anti_join(stop_words,by="word")

head(tidy_reviews)

#word cloud visualisation
word_freq=tidy_reviews%>%
  count(word,sort = TRUE)
set.seed(143)  
wordcloud(words=word_freq$word, freq=word_freq$n,
          max.words = 90,colors=brewer.pal(9,"Dark2"))

sentiment = tidy_reviews


#time series
data = wipro_stock_prices
data
summary(data)
dim(data)




