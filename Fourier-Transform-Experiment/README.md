# تجربة تحويل فورييه والتحويل العكسي

## 1. نظرة عامة (Overview)

تهدف هذه التجربة إلى دراسة العلاقة بين المجال الزمني (Time Domain) والمجال الترددي (Frequency Domain)، من خلال توليد ثلاث إشارات جيبية (Sinusoidal Signals) بترددات مختلفة وجمعها في إشارة مركبة (Composite Signal).

بعد ذلك، يتم تطبيق تحويل فورييه الأمامي (Forward Fourier Transform) لاستخراج المكونات الترددية للإشارة، ثم تطبيق التحويل العكسي (Inverse Fourier Transform) لإعادة بناء الإشارة في المجال الزمني.

تم تنفيذ عمليتي التحويل باستخدام دوال مخصصة في MATLAB دون استخدام الدوال الجاهزة `fft` و`ifft`.

## 2. توليد الإشارات (Signal Generation)

تم توليد الإشارات الجيبية باستخدام العلاقة:

$$
x_i(t)=A\\sin(2\\pi f_i t)
$$

حيث:
- A: سعة الإشارة (Amplitude).
- f: التردد (Frequency).
- t: الزمن (Time).

### معاملات الإشارات (Signal Parameters)

| Parameter | Value |
|---|---:|
| Amplitude (A) | 1 |
| Frequency 1 | 5 Hz |
| Frequency 2 | 10 Hz |
| Frequency 3 | 20 Hz |
| Sampling Frequency (Fs) | 1000 Hz |
| Sampling Period (Ts) | 0.001 s |
| Signal Duration | 1 s |

الإشارة المركبة:

$$
x(t)=x_1(t)+x_2(t)+x_3(t)
$$

وبالتعويض:

$$
x(t)=\\sin(2\\pi 5t)+\\sin(2\\pi 10t)+\\sin(2\\pi 20t)
$$

## 3. تحويل فورييه الأمامي (Forward Fourier Transform)

يُستخدم تحويل فورييه لنقل تمثيل الإشارة من المجال الزمني إلى المجال الترددي.

العلاقة الرياضية:

$$
X(f)=\\int_{-\\infty}^{+\\infty}x(t)e^{-j2\\pi ft}\\,dt
$$

### التطبيق العددي (Numerical Approximation)

تم تقريب التكامل باستخدام مجموع عددي:

$$
X(f_k)\\approx\\sum_{n=1}^{N}x(t_n)e^{-j2\\pi f_k t_n}\\Delta t
$$

تم تنفيذ الحساب باستخدام الدالة `my_fourier.m`، بالاعتماد على حلقتين متداخلتين (Nested Loops).

إعدادات المجال الترددي:
- Minimum Frequency: -50 Hz
- Maximum Frequency: 50 Hz
- Frequency Resolution: 0.05 Hz

## 4. التحويل العكسي (Inverse Fourier Transform)

يُستخدم التحويل العكسي لإعادة بناء الإشارة في المجال الزمني انطلاقًا من تمثيلها الترددي.

العلاقة الرياضية:

$$
x(t)=\\int_{-\\infty}^{+\\infty}X(f)e^{j2\\pi ft}\\,df
$$

التقريب العددي:

$$
x_{rec}(t_m)\\approx\\sum_{k=1}^{K}X(f_k)e^{j2\\pi f_k t_m}\\Delta f
$$

تم تنفيذ العملية باستخدام الدالة `my_inverse_fourier.m`.

## 5. نتائج إعادة البناء (Signal Reconstruction)

بعد تنفيذ التحويل الأمامي والعكسي، تمت مقارنة الإشارة الأصلية (Original Signal) بالإشارة المستعادة (Reconstructed Signal).

تم استخدام الجزء الحقيقي من الإشارة المستعادة في المقارنة:

$$
x_{rec,real}(t)=\\operatorname{Re}\\{x_{rec}(t)\\}
$$

## 6. مقاييس الخطأ (Error Measurements)

### Maximum Absolute Error

يمثل أكبر فرق مطلق بين عينات الإشارة الأصلية والمستعادة:

$$
E_{max}=\\max_n|x[n]-x_{rec}[n]|
$$

### Root Mean Square Error (RMSE)

يمثل الجذر التربيعي لمتوسط مربعات الأخطاء:

$$
RMSE=\\sqrt{\\frac{1}{N}\\sum_{n=1}^{N}(x[n]-x_{rec}[n])^2}
$$

### النتائج المسجلة (Recorded Results)

| Measurement | Result |
|---|---:|
| Maximum Absolute Error | 0.229480 |
| RMSE | 0.016003 |

تشير النتائج إلى تقارب الإشارة المستعادة مع الإشارة الأصلية، مع وجود أخطاء عددية ناتجة عن محدودية المجال الترددي والتقريب العددي.

## 7. هيكل المشروع (Project Structure)

```text
MATLAB-Communication-Systems/
├── Fourier-Transform-Experiment/
│   ├── Three_sinusoidal_signals_of_different_frequencies_and_their_summation.m
│   └── README.md
│
└── Functions/
    ├── my_fourier.m
    └── my_inverse_fourier.m
```

## 8. متطلبات التشغيل (Requirements)

- MATLAB.
- الدالة `my_fourier.m`.
- الدالة `my_inverse_fourier.m`.
- إمكانية الوصول إلى مجلد `Functions` من خلال MATLAB Search Path.

## 9. طريقة التشغيل (Execution)

1. افتح ملف `Three_sinusoidal_signals_of_different_frequencies_and_their_summation.m`.
2. تأكد من إمكانية الوصول إلى مجلد `Functions`.
3. شغّل الملف باستخدام `Run`.

سينفذ البرنامج توليد الإشارات، وتجميعها، وحساب الطيف، وإعادة بناء الإشارة، ثم عرض نتائج المقارنة ومقاييس الخطأ.

## 10. الأهداف التعليمية (Learning Objectives)

1. فهم العلاقة بين Time Domain وFrequency Domain.
2. فهم المبدأ الرياضي لتحويل فورييه وتحويله العكسي.
3. تطبيق Numerical Integration باستخدام المجاميع العددية.
4. تحويل المعادلات الرياضية إلى خوارزميات MATLAB.
5. تحليل المكونات الترددية للإشارات المركبة.
6. تقييم دقة إعادة بناء الإشارات باستخدام Error Measurements.
