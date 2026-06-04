import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/imageassets.dart';
import 'package:price_ckecker_app/lib/data/model/onboardingmodel.dart';

import '../../model/licensemodel.dart';

List<OnBoardingModel> onBoardingList = [
  OnBoardingModel(
    title: "titleone".tr,
    body: "bodyone".tr,
    image: AppImageAsset.onBoardingImageOne,
  ), //from constant
  OnBoardingModel(
    title: "titletwo".tr,
    body: "bodytwo".tr,
    image: AppImageAsset.onBoardingImageTwo,
  ),
  OnBoardingModel(
    title: "titlethree".tr,
    body: "bodythree".tr,
    image: AppImageAsset.onBoardingImageThree,
  ),
];
///////////////////////////////////////License///////////////////////////////////////////////////
List<LicenseModel> LicenseListEn = [
  LicenseModel(isTitle: true, text: "Important - Please read carefully:"),
  LicenseModel(
    text:
        "This Update for Technology and Business Solutions User License Agreement is a legal agreement between you (whether you are an individual or a legal entity, referred to in this License Agreement as “you”) and Update for Technology and Business Solutions about the Palmyra-system software product:",
  ),
  LicenseModel(
    text:
        "By installing, copying, downloading, accessing or otherwise using the Software Product, you agree to be bound by the terms of this License Agreement. If you do not agree to the terms of this Agreement, do not install, access or use the Software Product, and instead, you must return it to the place of purchase for a full refund.",
  ),
  LicenseModel(text: "Software Product License"),
  LicenseModel(
    text:
        "The Software Product is protected by intellectual property laws and agreements. The Software Product is not sold but licensed.",
  ),
  LicenseModel(
    text:
        "- General license to install and use the Software Product. You may install and use one copy of the Software Product in a machine, workstation, terminal or other digital electronic device",
  ),
  LicenseModel(
    text:
        "- You may not copy, print, reproduce, transmit, republish or reproduce the Media Elements (independently or as part of a collection, product or service) or authorize any other person or entity to do so for any reason, whether for profit or for any other purpose, except with the prior written permission of Update Company.",
  ),
  LicenseModel(
    text:
        "- Reservation of Rights: Update Company reserves all rights not expressly granted.",
  ),
  LicenseModel(
    isTitle: true,
    text: "2- A statement of other rights and restrictions:",
  ),
  LicenseModel(isTitle: true, text: "- Copy Protection:"),
  LicenseModel(
    text:
        "The Software Product may include copy protection technology to prevent unauthorized copying of the Software Product or may require the original medium to use the Software Product on the Device. It is illegal to make unauthorized copies of the Software Product or to circumvent any copy protection technology in the Software Product.",
  ),
  LicenseModel(isTitle: true, text: "- Separation of Components: "),
  LicenseModel(
    text:
        "The Software Product is licensed as a single product. Its components may not be separated for use on more than one device unless expressly permitted by this License Agreement.",
  ),
  LicenseModel(isTitle: true, text: "- Trademarks: "),
  LicenseModel(
    text:
        "This License Agreement does not grant you any rights to any trademarks or service marks of Update Company or its Palmyra system software",
  ),
  LicenseModel(
    text:
        '- No renting, leasing or commercial hosting. You may not rent, lease, lend or provide commercial hosting services to a third party via the Software Product.',
  ),
  LicenseModel(isTitle: true, text: "- Transfer of Software:"),
  LicenseModel(
    text:
        "The licensee of the Software Product may once and permanently transfer this License Agreement and the Software Product directly to another user. Such transfer must include the entire Software Product (including all components, printed materials, media, any upgrades, and this Agreement). Such transfer may not be made in the form of a deposit or any indirect transfer. The recipient of a one-time transfer must agree to be bound by the terms of this License Agreement, including an undertaking not to transfer this License Agreement and the Software Product again.",
  ),
  LicenseModel(isTitle: true, text: "- Termination:"),
  LicenseModel(
    text:
        " Without prejudice to its other rights, Update Company may terminate this License Agreement if you fail to comply with the terms and conditions contained herein. In such event, you must destroy all copies of the Software Product and all component parts thereof. ",
  ),
  LicenseModel(isTitle: true, text: "- Limitations:"),
  LicenseModel(
    text:
        "If the Software Product is limited in features or capabilities, i.e., the license includes certain features or certain features are limited, you may not exceed those limits and capabilities without the prior written permission of Update Company.",
  ),
  LicenseModel(isTitle: true, text: "3. Intellectual Property Rights: "),
  LicenseModel(
    text:
        "Update Company for Technology and Business Solutions or its suppliers own all intellectual property rights in the Software Product (including, without limitation, all images, photographs, photographs, animations, video, audio, music, text, and “embedded applications”), accompanying printed materials, or any copies of the Software Product. All copyrights in Product Content not contained in the Software Product but accessible through the operation of the Software Product are owned by the content owners and are protected by copyrights and other intellectual property laws and treaties. This License Agreement does not grant you the right to use such content. If the Software Product contains documents that are only available in electronic form, you may print one copy. You may not copy the printed documentation attached to the Software Product.",
  ),
  LicenseModel(isTitle: true, text: "4. Backup:"),
  LicenseModel(
    text:
        "After installing one copy of the Software pursuant to this License Agreement, you may retain the original medium on which Update Company provided the Software Product, solely for backup and archival purposes. If the argument is required to be able to use the Software Product on the Device, then you may make one copy of the Software Product solely for backup and archival purposes. You may not make copies of the Software Product or the accompanying printed materials, except as expressly provided in this License Agreement.",
  ),
  LicenseModel(isTitle: true, text: "5. Waiver of Warranties:"),
  LicenseModel(
    isTitle: true,
    text:
        "6- Exclusion of incidental, consequential and certain other damages:",
  ),
  LicenseModel(
    text:
        "To the maximum extent permitted by applicable law, in no event shall Update Company or its suppliers be liable for any special, indirect, incidental or consequential damages whatsoever (including, without limitation, the following damages: loss of profits, loss of confidential information, business interruption, personal injury, lack of privacy, or failure to fulfill any duty: loss of profits, loss of confidential or other information, business interruption, personal injury, personal injury, loss of privacy, failure to fulfill any duty including reasonable trust and care, negligence, financial or other loss whatsoever) arising out of or relating in any way to the use or inability to use the Product or Support Services, or the provision or failure to provide Support Services, or of any other kind under or in connection with this Agreement, even in the event of fault, tort (including negligence), strict liability, breach of contract, or breach of warranty by Update Company or any of its suppliers, even if Update Company or any supplier has been warned of the possibility of such damages.",
  ),
  LicenseModel(
    isTitle: true,
    text: "7. Limitation of Liability and Indemnification:",
  ),
  LicenseModel(
    text:
        "Notwithstanding any damages you may suffer for any reason whatsoever (including, without limitation, all damages referred to above and any direct or general damages), the entire legal liability of Update Company and any of its suppliers under any provision of this Agreement and the recipient's exclusive remedy for all of the foregoing will be limited to the amount actually paid by the user for the Product. If it is directly proven that the damage caused was directly caused by the software product.",
  ),
  LicenseModel(isTitle: true, text: "8. Privacy:	"),
  LicenseModel(
    text:
        "Through its programs, Update Company may collect some information about the computer and the way the programs are used, in order to improve its programs, increase their reliability and stability, and detect attempts to run the programs illegally, and Update Company guarantees its commitment not to disclose this information to any third party, and not to use it except for the purpose intended for that, if you do not want this, you can contact Update Company to learn how to prevent the collection of this information.",
  ),
  LicenseModel(
    isTitle: true,
    text: "Update Company for Technology and Business Solutions",
  ),
  LicenseModel(isTitle: true, text: "Palmyra Accounting and Management"),
];

//////////////////////////////////////////////////////////////////
List<LicenseModel> LicenseListAr = [
  LicenseModel(isTitle: true, text: "هام – الرجاء القراءة بعناية:"),
  LicenseModel(
    text:
        "إن اتفاقية الترخيص للمستخدم من ابديت للتكنولوجيا وحلول الأعمال هي اتفاقية قانونية بينك (سواء كنت فرداً أو كياناً قانونياً، وسيشار إلى ذلك في اتفاقية الترخيص هذه بـ'أنت') وبين شركة ابديت للتكنولوجيا وحلول الأعمال حول المنتج البرمجي Palmyra-system:",
  ),
  LicenseModel(
    text:
        "يعد تثبيتك للمنتج البرمجي، أو نسخه، أو تحميله أو الوصول إليه أو استخدامه بطرق أخرى، إقراراً منك بالالتزام بشروط اتفاقية الترخيص هذه. إذا لم توافق على شروط هذه الاتفاقية، لا تقم بتثبيت المنتج البرمجي، أو الوصول إليه أو استخدامه، وبدلاً من ذلك، يجب عليك أن تعيده لمكان شرائه حتى تستعيد ثمنه كاملاً.",
  ),
  LicenseModel(text: "ترخيص المنتج البرمجي"),
  LicenseModel(
    text:
        "يتمتع المنتج البرمجي بحماية قوانين واتفاقات الملكية الفكرية. ولا يعد المنتج البرمجي مباعاً بل مرخصاً به.",
  ),
  LicenseModel(isTitle: true, text: "1-	منح الترخيص: "),
  LicenseModel(
    text:
        "يصف هذا القسم من اتفاقية الترخيص حقوقك العامة في تثبيت واستخدام المنتج البرمجي. وإن حقوق الترخيص المذكورة في هذا القسم خاضعة لكافة الشروط والأحكام الأخرى لاتفاقية الترخيص هذه.",
  ),
  LicenseModel(
    text:
        "•	منح الترخيص العام لتثبيت المنتج البرمجي واستخدامه. يمكنك تثبيت واستخدام نسخة واحدة من المنتج البرمجي في جهاز أو محطة عمل أو محطة طرفية أو أي جهاز إلكتروني رقمي أخر",
  ),
  LicenseModel(
    text:
        "•	لا يحق لك نسخ أو طبع أو نقل أو إعادة نشر أو إعادة إنتاج عناصر الوسائط (بصفة مستقلة أو كجزء من مجموعة أو منتج أو خدمة) أو الترخيص لأي شخص أو جهة أخرى القيام بذلك لأي سبب سواء بغرض الربح أو لأي غرض آخر إلا بإذن خطي مسبق من شركة أبديت وما ينطبق على الأصل ينطبق على النسخ والترجمة إلى لغات أخرى أو صيغ أخرى.",
  ),
  LicenseModel(
    text: "•	حفظ الحقوق: تحتفظ شركة أبديت بكافة الحقوق غير الممنوحة صراحة.",
  ),
  LicenseModel(isTitle: true, text: "2-	بيان بالحقوق والقيود الأخرى:"),
  LicenseModel(isTitle: true, text: "•	حماية النسخة:"),
  LicenseModel(
    text:
        " قد يتضمن المنتج البرمجي تقنية حماية النسخة حتى تمنع النسخ غير المصرح به للمنتج البرمجي أو قد يتطلب الوسيطة الأصلية لاستخدام المنتج البرمجي على الجهاز. ويعد إجراء نسخ غير مصرح بها من المنتج البرمجي أو التحايل على أية تقنية لحماية النسخة في المنتج البرمجي فعلاً غير قانوني.",
  ),
  LicenseModel(isTitle: true, text: "•	فصل المكونات: "),
  LicenseModel(
    text:
        "يعد المنتج البرمجي مرخصاً بوصفه منتجاً واحداً. ولا يجوز فصل مكوناته لاستخدامها على أكثر من جهاز إلاّ إذا سمحت اتفاقية الترخيص هذه بذلك صراحةً.",
  ),
  LicenseModel(isTitle: true, text: "•	العلامات التجارية. "),
  LicenseModel(
    text:
        "لا تمنحك اتفاقية الترخيص هذه أية حقوق تتعلق بأية علامات تجارية أو علامات خدمة تخص شركة أبديت أو برنامجها Palmyra system",
  ),
  LicenseModel(
    text:
        "•	ممنوع التأجير، والاستئجار والاستضافة التجارية. لا يحق لك تأجير المنتج البرمجي، أو استئجاره، أو إعارته أو توفير خدمات الاستضافة التجارية لجهة خارجية عن طريق المنتج.",
  ),
  LicenseModel(isTitle: true, text: "•	نقل البرامج:"),
  LicenseModel(
    text:
        "يجوز لصاحب رخصة المنتج البرمجي أن ينقل مرة واحدة وبشكل دائم اتفاقية الترخيص هذه والمنتج البرمجي مباشرةً إلى مستخدم آخر. ويجب أن يتضمن هذا النقل كامل المنتج البرمجي (بما فيه كافة المكونات، والمواد المطبوعة والوسائط، وأية ترقيات، وهذه الاتفاقية). ومثل هذا النقل لا يجوز إجراؤه بشكل وديعة أو أي نقل غير مباشر. ويجب على من يتلقى النقل مرة واحدة أن يوافق على الالتزام بأحكام اتفاقية الترخيص هذه، بما في ذلك التعهد بعدم نقل اتفاقية الترخيص هذه والمنتج البرمجي من جديد.",
  ),
  LicenseModel(isTitle: true, text: "•	الإنهاء:"),
  LicenseModel(
    text:
        " يجوز لشركة أبديت دون إجحاف بحقوق أخرى، إنهاء اتفاقية الترخيص هذه إذا لم تلتزم بالأحكام والشروط الواردة فيها. وفي مثل هذه الحالة، يجب عليك إتلاف كافة نسخ المنتج البرمجي وكافة الأجزاء المكونة له. ",
  ),
  LicenseModel(isTitle: true, text: "•	الحدود:"),
  LicenseModel(
    text:
        "إذا كان المنتج البرمجي محدود المزايا أو القدرات أي أن الترخيص يشمل بعض المزايا أو أن بعض المزايا محدودة فلا يحق لك تجاوز هذه الحدود والقدرات بدون إذن خطي مسبق من شركة أبديت",
  ),
  LicenseModel(isTitle: true, text: "3-	حقوق الملكية الفكرية: "),
  LicenseModel(
    text:
        "تمتلك شركة أبديت للتكنولوجيا وحلول الأعمال أو موردوها كل حقوق الملكية الفكرية في المنتج البرمجي (بما في ذلك ودون حصر كل ما يدرج في المنتج البرمجي من صور، وصور ضوئية، وأشكال متحركة، وفيديو، وصوت، وموسيقى، ونصوص، و’تطبيقات مضمنة’)، والمواد المطبوعة المرافقة، أو أية نسخ من المنتج البرمجي. إن كافة حقوق المؤلف المتعلقة بمحتوى المنتج غير المحتواة في المنتج البرمجي ولكن يمكن الوصول إليها عن طريق تشغيله، هي ملك لأصحاب المحتوى وهي محمية بموجب حقوق التأليف وقوانين ومعاهدات الملكية الفكرية الأخرى. ولا تمنحك اتفاقية الترخيص هذه الحق في استخدام مثل هذا المحتوى. إذا كان المنتج البرمجي يحتوي على مستندات متوفرة بشكل إلكتروني فقط، فيمكنك طباعة نسخة واحدة منها. ولا يجوز لك نسخ الوثائق المطبوعة المرفقة بالمنتج البرمجي.",
  ),
  LicenseModel(isTitle: true, text: "4-	النسخة الاحتياطية:"),
  LicenseModel(
    text:
        "يجوز لك بعد تثبيت نسخة واحدة من البرنامج طبقاً لاتفاقية الترخيص هذه أن تحتفظ بالوسيطة الأصلية التي وفرت عليها شركة أبديت المنتج البرمجي، وذلك فقط لأغراض الاحتياط والأرشفة. وإذا كانت الوسيطة مطلوبة للتمكن من استخدام المنتج البرمجي على الجهاز، فيجوز لك عندها عمل نسخة واحدة من البرنامج فقط لأغراض الاحتياط والأرشفة. ولا يجوز لك عمل نسخ من المنتج البرمجي أو المواد المطبوعة المرفقة به، باستثناء ما هو منصوص عليه صراحةً في اتفاقية الترخيص هذه.",
  ),
  LicenseModel(isTitle: true, text: "5-	التنازل عن الضمانات:"),
  LicenseModel(
    text:
        "إن الضمان المحدود المشار إليه أدناه هو الضمان الصريح الوحيد المعطى لك وقد تم توفيره بدلاً من أية ضمانات صريحة أخرى تعطيها أية وثائق أخرى. باستثناء الضمان المحدود وضمن الحدود القصوى التي يصرح بها القانون الواجب التطبيق، بذلك تنفي مسؤوليتها شركة أبديت عن كل الضمانات والشروط الأخرى، الصريحة منها، أو الضمنية، أو القانونية، بما في ذلك ودون حصر، أية ضمانات (إن وجدت)، أو واجبات، أو شروط متعلقة بإمكانية التسويق، والملائمة لغرض معيّن، والدقة، وإتمام الاستجابات، والنتائج، والعمل الاحترافي، والخلو من الفيروسات، والخلو من الإهمال، وكل ذلك فيما يتعلق بالمنتج البرمجي، وكذلك توفير خدمات الدعم أو الفشل في توفيرها. كذلك، ليس هناك من ضمان أو شرط تجاه الملكية، أو الاستفادة التامة، أو الملكية التامة، أو مطابقة الأوصاف أو عدم الإخلال بها فيما يتعلق بالمنتج البرمجي.",
  ),
  LicenseModel(
    isTitle: true,
    text: "6-	استبعاد الأضرار العارضة، والتابعة وبعض الأضرار الأخرى:",
  ),
  LicenseModel(
    text:
        "في الحدود القصوى التي يسمح بها القانون الواجب التطبيق، وفي أي حال من الأحوال، ليست شركة أبديت  أو موردوها مسؤولة قانونياً عن أية أضرار خاصة، أو غير مباشرة، أو عارضة، أو تابعة أياً كانت (بما في ذلك ودون حصر، الأضرار التالية: النقص في الأرباح، أو فقدان المعلومات السرية أو غيرها، أو توقف الأعمال، أو الأذى الشخصي، أو النقص في الخصوصية، أو الإخفاق في تحقيق أي واجب بما في ذلك الثقة والعناية المناسبة، أو الإهمال، أو ضياع مالي أو غيره أياً كان) والناشئة عن أو المتعلقة بأي شكل باستخدام أو عدم إمكانية استخدام المنتج أو خدمات الدعم، أو التزويد بخدمات الدعم أو الإخفاق في توفيرها، أو من نوع آخر يندرج تحت نص هذه الاتفاقية أو يتصل بها، حتى في حالة الخطأ، أو الضرر (بما في ذلك الإهمال)، أو المسؤولية الإلزامية، أو خرق العقد، أو خرق ضمان شركة أبديت أو أي من مورديها، حتى لو حذّرت  شركة أبديت أو أي مورّد من احتمال حدوث هذه الأضرار.",
  ),
  LicenseModel(isTitle: true, text: "7-	تحديد المسؤولية القانونية والتعويضات:"),
  LicenseModel(
    text:
        "على الرغم من أية أضرار قد تتعرض لها لأي سبب كان (بما في ذلك، ودون حصر، كافة الأضرار المشار إليها أعلاه وأية أضرار مباشرة أو عامة)، فإن المسؤولية القانونية الكاملة لـ شركة أبديت وأي من مورديها المندرجة تحت أي نص في هذه الاتفاقية والتعويض الاستثنائي للمتلقي عن كل ما سبق سيتم تحديدها بالقيمة المدفوعة فعلياً من قبل المستخدم مقابل المنتج حصرا. في حال ثبت وبشكل مباشر أن الضرر الذي حدث سببه المباشر المنتج البرمجي.",
  ),
  LicenseModel(isTitle: true, text: "8-	الخصوصية:"),
  LicenseModel(
    text:
        "قد تقوم شركة أبديت من خلال برامجها بجمع بعض المعلومات عن الحاسب وطريقة استخدام البرامج، وذلك بغرض تحسين برامجها ورفع وثوقيتها واستقرارها، وكشف محاولات تشغيل البرامج بشكل غير قانوني، وتضمن شركة أبديت التزامها بعدم كشف هذه المعلومات لأي طرف ثالث، وعدم استخدامها إلا في الغرض المخصص لذلك، إذا كنت لا ترغب في هذا الأمر، يمكنك التواصل مع شركة أبديت بغرض التعرف على كيفية منع جمع هذه المعلومات.",
  ),
  LicenseModel(isTitle: true, text: "شركة أبديت للتكنولوجيا وحلول الأعمال"),
  LicenseModel(isTitle: true, text: "بالميرا للمحاسبة والإدارة"),
];
///////////////////////////////////////////Abou Us ///////////////////////////////////////
List<String> aboutUsEn = [
  "UPDATE company, a dynamic and innovative provider of comprehensive business solutions and creative services. Our flagship product, the Palmyra ERP system, is designed to streamline your business operations, enhance efficiency, and drive growth. With Palmyra, you can manage everything from finances and inventory to human resources and customer relationships, all within a single, integrated platform. In addition to our powerful ERP solution, we specialize in a full spectrum of media design services. Our talented team of designers and developers excels in creating stunning websites that not only look great but also deliver exceptional user experiences. Whether you need a corporate website, an e-commerce platform, or a personal blog, we’ve got you covered.",
  "Moreover, our graphics services are second to none. From eye-catching logos and branding materials to intricate illustrations and digital art, we bring your vision to life with creativity and precision. We are committed to providing high-quality, innovative designs that help your brand stand out in a crowded marketplace. With our combined expertise in ERP systems and creative design, we offer a unique, holistic approach to meeting your business needs. Partner with us and experience the perfect blend of technology and artistry",
];
List<String> aboutUsAr = [
  "شركة أبديت هي شركة ديناميكية ومبتكرة تقدم حلول أعمال شاملة وخدمات إبداعية. تم تصميم منتجنا الرائد، نظام تخطيط موارد المؤسسات بالميرا، لتبسيط عمليات عملك وتعزيز الكفاءة ودفع النمو. مع بالميرا، يمكنك إدارة كل شيء من الشؤون المالية والمخزون إلى الموارد البشرية وعالقات العمالء، كل ذلك ضمن منصة واحدة متكاملة. بالإضافة إلى حل تخطيط موارد المؤسسات القوي لدينا، نحن متخصصون في مجموعة كاملة من خدمات تصميم الوسائط. يتميز فريقنا الموهوب من المصممين والمطورين في إنشاء مواقع ويب مذهلة لا تبدو رائعة فحسب، بل تقدم أيضا تجارب للمستخدم استثنائية. سواء كنت بحاجة إلى موقع ويب خاص بالشركة أو منصة للتجارة الإلكترونية أو مدونة شخصية، فنحن نلبي احتياجاتك. ",
  "علاوة على ذلك، فإن الخدمات الرسومية لدينا لا مثيل لها. من الشعارات الجذابة ومواد العالمات التجارية إلى الرسوم التوضيحية المعقدة والفن الرقمي، نجعل رؤيتك حقيقة بالإبداع والدقة.  نحن نقوم بتوفير تصميمات مبتكرة عالية الجودة تساعد عالمتك التجارية على التميز في سوق مزدحم. بفضل خبرتنا المشتركة في أنظمة تخطيط موارد المؤسسات والتصميم الإبداعي، نقدم نهجا فريًدا وشاماًل لتلبية احتياجات عملك. انضم إلينا واستمتع بالمزيج المثالي بين التكنولوجيا والبراعة.",
];
