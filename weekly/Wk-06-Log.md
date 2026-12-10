# Week 6 Weekly Log: Model Adaptation and Robustness Testing

This week, I focused on exploring different ways to adapt the pretrained OpenCLIP model and evaluating how well it performed under different conditions. Building on the zero-shot and linear probing experiments from previous weeks, I worked with CoOp prompt learning and partial fine-tuning.

For the CoOp experiment, I trained 16 learnable context vectors while keeping the image encoder frozen. I ran the experiment with three random seeds (42, 123, and 2026) to compare the results across different training runs. I also tested partial fine-tuning by unfreezing the final two transformer blocks and training them together with a three-class classification head. Both methods achieved 100% validation accuracy across all three seeds.

After training, I evaluated the models on the 30-image benchmark test set. The zero-shot baseline, all three CoOp runs, and all three partial fine-tuning runs achieved 100% accuracy and macro-F1. Since the original zero-shot model was already performing perfectly, the adaptation methods did not improve clean test accuracy. However, the experiments helped me understand how prompt learning and fine-tuning can be used to adapt a pretrained model.

I also tested robustness using five types of image corruptions: defocus blur, Gaussian noise, JPEG compression, low brightness, and motion blur. Each corruption was tested at three severity levels. The models maintained high performance overall, although the zero-shot baseline had the highest average accuracy and partial fine-tuning had the highest average macro-F1.

Another part of the week involved evaluating the models on a separate Aido Rover outdoor dataset containing 59 images across Backpack, Watch, and Remote control categories. The zero-shot baseline and partial fine-tuning both achieved 100% accuracy and macro-F1. I also completed a WiSE-FT-style interpolation experiment, testing 11 different interpolation values between pretrained and fine-tuned visual encoder weights. All settings produced the same test accuracy and macro-F1.

Overall, this week helped me better understand different model adaptation techniques and how to evaluate performance beyond a standard test set. One important takeaway was that additional training does not always lead to better results, especially when the original pretrained model already performs very well. It also showed me why larger and more challenging evaluation datasets are important for understanding real-world model performance.
