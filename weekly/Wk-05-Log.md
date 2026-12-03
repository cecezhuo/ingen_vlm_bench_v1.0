# Week 5 Log: Few-Shot Adaptation

This week, I focused on few-shot adaptation for the vision-language models used in the object-recognition benchmark. The main goal was to understand how much labeled data was needed to adapt pretrained models and whether different initialization methods affected performance.

I worked with OpenCLIP and Chinese-CLIP. To avoid repeatedly running the image encoders, I extracted and cached frozen image embeddings for the adaptation, validation, and test splits. I then trained linear probes using 1, 2, 4, 8, and 16 labeled examples per class. Each setting was repeated across five random seeds, and I compared random initialization with text-based initialization. I also included the zero-shot results as a baseline.

One of the most interesting findings was the difference between the two initialization methods. With random initialization, performance generally improved as more labeled examples were added. For example, OpenCLIP increased from 37.3% accuracy at k = 1 to 64.7% at k = 16. Chinese-CLIP increased from 45.3% to 64.7%. Text initialization performed much better with fewer examples. OpenCLIP achieved 100% accuracy at k = 1, 2, and 4, while Chinese-CLIP reached approximately 97% at k = 4. However, adding more examples did not consistently improve these results.

I also calculated bootstrap confidence intervals and examined performance across lighting conditions. This helped me understand the importance of looking beyond a single accuracy number. However, the test set only contained 30 images, including just two dim-light images, so the slice comparison was not large enough to support strong conclusions.

I attempted to fit power-law curves to estimate how many labeled examples might be needed to reach a target accuracy. However, several fitted parameters reached their limits and had large standard errors. I decided not to make a numerical target-data estimate because the fits were not reliable enough.

Overall, this week helped me better understand how pretrained representations can be adapted with limited labeled data. It also showed me that strong zero-shot performance can make it difficult to measure additional improvements from few-shot training. For future work, I would like to expand the experiment beyond the three evaluated classes, collect more representative test examples, and improve the slice annotations so that the results can better reflect real-world conditions.
