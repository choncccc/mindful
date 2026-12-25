import 'package:flutter/material.dart';

import 'content.dart';

// Wording follows prototype/contents/module-1.pdf, except week 3, which
// follows prototype/contents/Week-3-activity.docx.

/// One activity for each of weeks 1 to 7, in order.
const weeklyActivities = [
  Activity(
    'breathing',
    'Breathing Exercise',
    'Pagsasanay sa Paghinga',
    Icons.air_rounded,
    Color(0xFFB23585),
    Color(0xFFFFD3E2),
    Color(0xFFFFF0F4),
    [
      Section(
        'Magandang araw, Nanay!',
        body:
            'Maligayang pagdating sa ating Week 1: Breathing Exercises o Pagsasanay sa Paghinga.\n\n'
            'Sa gawaing ito, bibigyan natin ang ating sarili ng oras upang magpahinga, mapansin ang ating paghinga, at maging mulat sa kasalukuyang sandali.\n\n'
            'Humanap ng tahimik at komportableng lugar. Umupo nang maayos at maghanda para sa isang banayad na pagsasanay sa paghinga.',
      ),
      Section(
        'Pagsusuri sa Damdamin',
        body:
            'Tandaan, mahalagang kilalanin ang iyong nararamdaman nang hindi hinuhusgahan ang iyong sarili.',
        questions: [
          Question(
            'feeling',
            'Bago tayo magsimula, kumusta ka ngayon, Nanay?',
            options: [
              'Kalmado',
              'Ayos lang',
              'Nai-stress',
              'Nag-aalala',
              'Malungkot',
              otherOption,
            ],
          ),
        ],
      ),
      Section(
        'Pagsasanay sa Paghinga',
        breathingGuide: true,
        body:
            'Umupo nang komportable at ipahinga ang iyong mga kamay sa iyong kandungan.\n\n'
            'Dahan-dahang huminga papasok sa pamamagitan ng iyong ilong, at pagkatapos ay natural na ilabas ang hangin.\n\n'
            'Huwag piliting palalimin ang iyong paghinga. Sundan lamang ang natural na paghinga. Habang gumagalaw ang breathing animation sa screen, ituon ang iyong pansin sa pagpasok at paglabas ng hangin.\n\n'
            'Kung may ibang pumasok sa iyong isip, ayos lamang iyon. Dahan-dahang ibalik ang iyong pansin sa iyong paghinga.\n\n'
            'Ipagpatuloy ang pagsasanay nang 5–10 minuto sa sarili mong komportableng bilis.\n\n'
            'Kung makaramdam ka ng pagkahilo, hirap sa paghinga, o anumang hindi komportableng pakiramdam, huminto at bumalik sa normal na paghinga.',
      ),
      Section(
        'Pagkilala sa Katawan',
        body:
            'Habang patuloy kang humihinga nang natural, pansinin ang iyong katawan.\n\n'
            'Simulan sa iyong ulo, mukha, balikat, dibdib, tiyan, mga binti, at mga paa.\n\n'
            'Pansinin kung saan ka nakakaramdam ng tensiyon o ginhawa. Hindi mo kailangang baguhin ang anumang nararamdaman.\n\n'
            'Manatiling komportable at bigyan ang iyong sarili ng oras upang magpahinga.',
      ),
      Section(
        'Grounding Exercise: 5-4-3-2-1',
        body:
            'Ngayon, ibalik ang iyong pansin sa iyong paligid. Dahan-dahan lamang, Nanay. Pansinin ang bawat bagay at manatili sa kasalukuyang sandali.',
        points: [
          ('5', 'Limang bagay na nakikita mo'),
          ('4', 'Apat na tunog na naririnig mo'),
          ('3', 'Tatlong bagay na nararamdaman mo sa pamamagitan ng paghipo'),
          ('2', 'Dalawang amoy na naaamoy mo'),
          ('1', 'Isang lasa na nalalasahan mo'),
        ],
      ),
      Section(
        'Pagninilay',
        body:
            'Mahusay, Nanay! Bago tayo magtapos, pag-isipan ang iyong karanasan. Walang tama o maling sagot. Ang mahalaga ay makilala mo ang iyong sariling karanasan.',
        questions: [
          Question(
            'noticed',
            'Ano ang napansin mo habang ginagawa ang breathing exercises?',
          ),
          Question(
            'before_after',
            'Ano ang naramdaman mo bago at pagkatapos ng pagsasanay?',
          ),
        ],
      ),
      Section(
        'Pagtatapos',
        body:
            'Binabati kita, Nanay! Natapos mo na ang iyong Week 1: Breathing Exercises.\n\n'
            'Salamat sa pagbibigay ng oras para sa iyong sarili at sa iyong kapakanan habang ikaw ay nagbubuntis.\n\n'
            'Tandaan, maaari mong gawin ang pagsasanay na ito isang beses sa linggong ito sa araw at oras na pinakaangkop sa iyo.\n\n'
            'Hanggang sa susunod na mindfulness practice!',
      ),
    ],
  ),
  Activity(
    'body_scan',
    'Body Scan Exercise',
    'Tension-Release Exercises para sa mga Buntis',
    Icons.self_improvement_rounded,
    Color(0xFF7A3DB8),
    Color(0xFFEAD6FC),
    Color(0xFFF7F3FF),
    [
      Section(
        'Panimula',
        body:
            'Sa panahon ng pagbubuntis, maaaring makaranas ang mga ina ng pagkapagod, pananakit ng likod at balikat, tensiyon sa mga kalamnan, at pag-aalala tungkol sa kanilang pagbubuntis at panganganak. Ang Body Scan Exercise with Tension-Release Techniques ay isang simpleng paraan ng pagpapahinga kung saan binibigyang-pansin ang bawat bahagi ng katawan, kinikilala ang tensiyong nararamdaman, at dahan-dahang pinakakawalan ito sa pamamagitan ng mahinahong paghinga at pagrerelaks.\n\n'
            'Ang modyul na ito ay ginawa upang gabayan ang mga buntis sa ligtas at komportableng relaxation exercise na maaari nilang gawin sa bahay o sa ilalim ng paggabay ng isang midwife.',
      ),
      Section(
        'Mga Layunin',
        collapsed: true,
        body: 'Pagkatapos ng gawaing ito, ang mga ina ay inaasahang:',
        points: [
          (
            '',
            'Makikilala ang mga bahagi ng katawan na nakararanas ng tensiyon.',
          ),
          (
            '',
            'Maisasagawa ang body scan exercise sa pamamagitan ng mahinahong paghinga at pagpaparelaks.',
          ),
          ('', 'Matututuhan ang pagkakaiba ng tensiyon at relaks na kalamnan.'),
          (
            '',
            'Makakaramdam ng mas komportableng pakiramdam pagkatapos ng ehersisyo.',
          ),
          (
            '',
            'Magagamit ang natutuhan upang makatulong sa pang-araw-araw na pangangalaga sa sarili habang nagbubuntis.',
          ),
        ],
      ),
      Section(
        'Ano ang Body Scan at Tension-Release Exercise?',
        collapsed: true,
        body:
            "Ang body scan ay isang mindfulness exercise kung saan dahan-dahang itinutuon ang pansin sa iba't ibang bahagi ng katawan, mula ulo hanggang paa. Samantala, ang tension-release technique ay nakatuon sa pagpapakawala ng paninigas o tensiyon ng kalamnan.\n\n"
            'Para sa mga buntis, gagamit tayo ng gentle tension-release method. Hindi kailangang sadyang higpitan nang malakas ang mga kalamnan. Sa halip, pansinin kung saan may tensiyon at hayaang lumuwag ang bahaging iyon habang humihinga nang mahinahon.',
      ),
      // The module lists these after the exercise. They come first here so
      // they are read before starting.
      Section(
        'Mga Paalala sa mga Nanay',
        points: [
          (
            '',
            'Gawin lamang ang ehersisyo sa komportable at ligtas na posisyon.',
          ),
          (
            '',
            'Huwag higpitan nang malakas ang tiyan, pelvic area, o anumang kalamnan.',
          ),
          (
            '',
            'Huwag pigilan ang paghinga at iwasan ang paggalaw na nagdudulot ng sakit.',
          ),
          (
            '',
            'Itigil ang ehersisyo kung makaranas ng pagkahilo, hirap sa paghinga, pananakit, pagdurugo, o pagtagas ng likido, at humingi ng medikal na tulong kung kinakailangan.',
          ),
          (
            '',
            'Kumonsulta sa midwife o doktor kung may high-risk pregnancy o may partikular na tagubilin tungkol sa mga aktibidad.',
          ),
          (
            '',
            'Tandaan na ang ehersisyo ay pantulong sa pagpapahinga at hindi kapalit ng prenatal checkup o propesyonal na pangangalaga.',
          ),
        ],
      ),
      Section(
        'Pamamaraan ng Body Scan Exercise',
        numbered: true,
        points: [
          (
            'Paghahanda at Pagpapakalma (1 minuto)',
            'Umupo nang komportable na may suporta sa likod, o humiga nang patagilid na may unan. Ipikit ang mga mata kung komportable at hayaang maging kalmado ang katawan.\n\n'
                'Sabihin sa sarili: “Sa sandaling ito, bibigyan ko ng oras ang aking katawan upang magpahinga.”',
          ),
          (
            'Mahinahon at Malalim na Paghinga (1 minuto)',
            'Huminga nang banayad sa pamamagitan ng ilong at dahan-dahang ilabas ang hangin. Huwag pigilan ang paghinga o piliting huminga nang napakalalim.\n\n'
                'Sabihin sa sarili: “Sa bawat paghinga, binibigyan ko ng pagkakataon ang aking katawan na magrelaks.”',
          ),
          (
            'Pagpaparelaks ng Mukha at Panga (1 minuto)',
            'Pansinin ang noo, mga mata, pisngi, at panga. Kung napapansin mong nakakunot ang noo o mahigpit ang panga, dahan-dahan itong pakawalan. Hayaang lumambot ang mukha.\n\n'
                'Sabihin sa sarili: “Pinakakawalan ko ang tensiyon sa aking mukha.”',
          ),
          (
            'Tension-Release ng Balikat, Braso, at Kamay (1–2 minuto)',
            'Pansinin kung matigas o nakataas ang mga balikat. Dahan-dahang ibaba ang mga ito. Hayaang nakapatong ang mga kamay sa kandungan at lumuwag ang mga daliri. Huwag piliting higpitan ang mga kalamnan.\n\n'
                'Sabihin sa sarili: “Ang aking mga balikat at kamay ay maluwag at komportable.”',
          ),
          (
            'Pagpaparelaks ng Likod, Balakang, at Tiyan (1–2 minuto)',
            'Ituon ang pansin sa likod at balakang. Hayaang suportahan ng unan ang katawan. Panatilihing malambot at natural ang paghinga; huwag higpitan ang tiyan o piliting iunat ang likod.\n\n'
                'Sabihin sa sarili: “Hindi ko kailangang pilitin ang aking katawan. Maaari akong magpahinga.”',
          ),
          (
            'Pagpaparelaks ng mga Binti at Paa (1 minuto)',
            'Pansinin ang mga hita, binti, bukung-bukong, at paa. Hayaang nakasandal o nakapatong ang mga ito sa komportableng posisyon. Pakawalan ang anumang hindi kinakailangang paninigas.\n\n'
                'Sabihin sa sarili: “Hinahayaan kong magpahinga ang aking mga binti at paa.”',
          ),
          (
            'Buong Katawan at Pagtatapos (1 minuto)',
            'Ituon ang pansin sa buong katawan mula ulo hanggang paa. Pansinin kung may pagbabago sa pakiramdam. Huminga nang normal, dahan-dahang imulat ang mga mata, at bumalik sa gawain kapag handa na.\n\n'
                'Sabihin sa sarili: “Karapat-dapat akong magpahinga at alagaan ang aking sarili.”',
          ),
        ],
      ),
      Section(
        'Mga Benepisyo ng Ehersisyo',
        collapsed: true,
        points: [
          (
            'Pagbawas ng tensiyon sa katawan',
            'Nakakatulong ang mahinahong pagpaparelaks upang mabawasan ang pakiramdam ng paninigas sa mukha, balikat, braso, at iba pang bahagi ng katawan.',
          ),
          (
            'Pagpapakalma ng isip',
            'Ang pagtuon sa paghinga at sa kasalukuyang nararamdaman ay maaaring makatulong sa pagharap sa stress at pag-aalala.',
          ),
          (
            'Pagtulong sa pagpapahinga',
            'Maaari itong isama sa routine bago matulog o sa mga oras na nakakaramdam ng pagod.',
          ),
          (
            'Pagkilala sa sariling pangangailangan',
            'Natututuhan ng ina na mapansin ang mga palatandaan ng tensiyon at bigyan ang sarili ng sapat na oras para magpahinga.',
          ),
        ],
      ),
      Section(
        'Pangwakas na Mensahe',
        body:
            'Mahal na mga ina, hindi kailangang maglaan ng mahabang oras upang maalagaan ang inyong sarili. Kahit ilang minuto ng mahinahong paghinga at banayad na pagpaparelaks ay maaaring makatulong upang mas mapansin ninyo ang inyong pangangailangan sa pahinga at kaginhawaan.\n\n'
            '“Ang bawat sandali ng pagpapahinga ay isang paraan ng pagmamahal sa sarili at paghahanda sa pagiging ina.”',
      ),
    ],
  ),
  Activity(
    'stress_management',
    'Stress Management',
    'Aking Stress, Aking Hakbang',
    Icons.spa_rounded,
    Color(0xFF2A9D93),
    Color(0xFFD5F2EC),
    Color(0xFFF1FEFB),
    [
      Section(
        'Aking Stress, Aking Hakbang',
        body: 'Pagkilala sa Stress at Paghahanap ng Paraan upang Makayanan Ito',
      ),
      Section(
        '1. Suriin ang Iyong Antas ng Stress',
        label: 'Mga Hakbang sa Pagsasagawa ng Gawain',
        body:
            'I-rate ang iyong kasalukuyang antas ng stress gamit ang numero na 1-5.',
        questions: [
          Question(
            'level',
            'Paano mo ilalarawan ang antas ng stress na nararamdaman mo ngayon?',
            options: [
              '1 – Walang nararamdamang stress',
              '2 – Bahagyang stress',
              '3 – Katamtamang stress',
              '4 – Mataas na antas ng stress',
              '5 – Sobrang taas ng antas ng stress',
            ],
          ),
        ],
      ),
      Section(
        '2. Kilalanin ang mga Bagay na Nagdudulot sa Iyo ng Stress',
        body:
            'Piliin ang isa o higit pa sa mga sumusunod na sitwasyon o karanasan na nagdudulot sa iyo ng stress.',
        questions: [
          Question(
            'causes',
            'Alin sa mga ito ang nagdudulot sa iyo ng pinakamatinding stress sa kasalukuyan?',
            multiple: true,
            options: [
              'Pag-aalala tungkol sa pagbubuntis o kalusugan ng sanggol',
              'Mga pagbabago sa katawan o hindi komportableng pakiramdam',
              'Problema sa pera o gastusin',
              'Problema sa pamilya o karelasyon',
              'Mga responsibilidad sa bahay',
              'Mga responsibilidad sa trabaho o pag-aaral',
              'Takot o pag-aalala tungkol sa panganganak at pagiging ina',
              otherOption,
            ],
          ),
        ],
      ),
      Section(
        '3. Mga Bagay na Kaya Ko at Nahihirapan Akong Kontrolin',
        body:
            'Pag-isipan at tukuyin ang mga bagay na kaya mong kontrolin at ang mga bagay na nahihirapan akong kontrolin.',
        questions: [
          Question('can_control', 'Mga bagay na kaya kong kontrolin:'),
          Question(
            'hard_to_control',
            'Mga bagay na nahihirapan akong kontrolin:',
          ),
        ],
      ),
      Section(
        '4. Piliin ang Iyong Gusto na Paraan ng Pagharap sa Stress',
        body:
            'Pumili ng isa o higit pang paraan na maaari mong gawin upang makatulong na mapamahalaan ang iyong stress.',
        questions: [
          Question(
            'coping',
            'Aling paraan ang nais mong subukan kapag nakakaramdam ka ng stress?',
            multiple: true,
            options: [
              'Makipag-usap sa isang taong pinagkakatiwalaan.',
              'Magpahinga o magkaroon ng maikling break.',
              'Isulat ang iyong mga iniisip at nararamdaman.',
              'Makinig sa nakakarelaks na musika.',
              'Gumawa ng isang aktibidad na iyong kinagigiliwan.',
              'Ayusin at gawin ang mga gawain nang paisa-isa.',
              'Humingi ng payo o gabay sa midwife o health care provider.',
              otherOption,
            ],
          ),
        ],
      ),
      Section(
        '5. Ang Aking Maliit na Hakbang sa Pamamahala ng Stress',
        body:
            'Gumawa ng simpleng plano sa pamamagitan ng pagkumpleto sa mga sumusunod na pangungusap:',
        questions: [
          Question(
            'when_stressed',
            'Kapag nakakaramdam ako ng stress, ako ay…',
          ),
          Question(
            'to_rest',
            'Isang bagay na maaari kong gawin upang makapagpahinga ay…',
          ),
          Question(
            'support',
            'Ang taong maaari kong lapitan at makausap kapag kailangan ko ng suporta ay…',
          ),
        ],
      ),
      Section(
        'Pagninilay',
        body:
            'Ang bawat maliit na hakbang ay magandang simula upang matutunan kung paano harapin at pamahalaan ang stress.',
      ),
      Section(
        'Paalala',
        body:
            'Ang pagkakaroon ng stress habang nagbubuntis ay hindi nangangahulugang may ginagawa kang mali. Normal lamang na makaramdam ng pag-aalala, pagkapagod, o pagkabahala habang dumadaan sa pagbubuntis.\n\n'
            'Hindi mo kailangang harapin ang lahat nang mag-isa. Tandaan na gawin ang mga bagay nang paisa-isa, bigyan ang iyong sarili ng sapat na oras upang magpahinga, at humingi ng suporta kapag kinakailangan.',
      ),
    ],
  ),
  Activity(
    'mindful_eating_walking',
    'Mindful Eating and Mindful Walking',
    'Maingat na pagkain at paglalakad',
    Icons.directions_walk_rounded,
    Color(0xFF0B5C9C),
    Color(0xFFCFE5FC),
    Color(0xFFF0F8FF),
    [
      Section(
        'Mindful Eating para sa mga Buntis',
        body:
            'Gabay sa masustansiya, mura, at abot-kayang pagkain at meryenda habang nagbubuntis.\n\n'
            'Ang Mindful Eating ay ang maingat at may kamalayang pagkain. Ibig sabihin, binibigyang-pansin ng buntis ang pagkain, lasa, amoy, tekstura, gutom, at pagkabusog ng katawan habang kumakain. Layunin nitong matulungan siyang pumili ng masustansiyang pagkain, kumain nang dahan-dahan, at magkaroon ng mas mabuting ugnayan sa pagkain nang hindi kinakailangang gumastos nang malaki.',
      ),
      Section(
        'Mga layunin ng gawain',
        collapsed: true,
        points: [
          ('', 'Matutong kumain nang dahan-dahan at lasapin ang bawat subo.'),
          (
            '',
            'Makilala ang pagkakaiba ng gutom, pagkabusog, at pagkain dahil lamang sa pagkabagot o stress.',
          ),
          (
            '',
            'Matukoy ang masustansiya at hindi gaanong masustansiyang meryenda.',
          ),
          (
            '',
            'Mahikayat ang pagpili ng mura at madaling makuhang pagkain sa komunidad.',
          ),
        ],
      ),
      Section(
        'Mga mura at abot-kayang merienda',
        collapsed: true,
        points: [
          (
            'Nilagang saging na saba',
            'Abot-kaya at madaling ihanda. Nagbibigay ng enerhiya, carbohydrates, at ilang fiber. Kainin bilang merienda o kasama ng iba pang masustansyang pagkain.',
          ),
          (
            'Nilagang kamote',
            'Karaniwang mabibili sa palengke. May fiber, carbohydrates, at beta-carotene, na ginagawang bitamina A ng katawan. Mas mainam ang nilaga kaysa sa piniritong kamote na maraming mantika.',
          ),
          (
            'Nilagang itlog',
            'Praktikal na mapagkukunan ng protina. Nagbibigay ng protina at choline na mahalaga sa paglaki at pag-unlad ng sanggol. Siguraduhing lutong-luto ang itlog.',
          ),
          (
            'Hinog na papaya',
            'Pumili ng prutas na nasa panahon upang makatipid. May fiber at bitamina C. Hugasan nang mabuti ang balat bago hiwain at kainin lamang ang hinog na papaya.',
          ),
          (
            'Pandesal na may palaman',
            'Madaling bilhin sa panaderya. Puwedeng samahan ng nilagang itlog o kaunting peanut butter upang magkaroon ng protina. Piliin ang palamang hindi panis at ligtas kainin.',
          ),
        ],
      ),
      Section(
        'Mga meryendang hindi gaanong masustansya',
        collapsed: true,
        body:
            'Hindi ibig sabihin na bawal na ang mga ito habang nagbubuntis. Mas mainam lamang na limitahan ang madalas na pagkain ng mga meryendang mataas sa asukal, asin, o mantika at mababa sa mahahalagang sustansiya.',
        points: [
          (
            'Chips at chichirya',
            'Mataas sa asin at maaaring maraming mantika. Paminsan-minsan lamang at kaunti ang kainin; puwedeng ipalit ang nilagang kamote o saging.',
          ),
          (
            'Kendi at matatamis na tsokolate',
            'Madalas na mataas sa asukal. Mas mainam na pumili ng sariwang prutas kung nais ng matamis.',
          ),
          (
            'Soft drinks at matatamis na inumin',
            'May dagdag na asukal at kaunti o walang mahalagang sustansiya. Mas mainam ang malinis na tubig o pasteurized na gatas kung kaya ng badyet.',
          ),
          (
            'Fish ball, kwek-kwek, at iba pang pritong street food',
            'Maaaring mataas sa mantika at asin. May panganib din ng kontaminasyon kapag hindi malinis ang paghahanda o hindi lutong-luto. Kung kakain, pumili ng pagkaing bagong luto at mainit.',
          ),
          (
            'Instant noodles',
            'Madalas na mataas sa sodium at hindi sapat bilang nag-iisang masustansyang pagkain. Kung ito lamang ang abot-kaya, maaaring dagdagan ng lutong gulay at lutong-lutong itlog.',
          ),
        ],
      ),
      Section(
        'Mga paalala para sa buntis',
        points: [
          (
            'Pumili ng masustansyang pagkain ayon sa badyet.',
            'Hindi kailangang mamahalin ang pagkain. Maaaring pumili ng saging, kamote, itlog, monggo, munggo-based na meryenda, gulay, at prutas na nasa panahon.',
          ),
          (
            'Uminom ng sapat na malinis na tubig.',
            'Mas mainam ang tubig kaysa sa matatamis na inumin. Sundin ang payo ng healthcare provider kung may kondisyong nangangailangan ng limitasyon sa likido.',
          ),
          (
            'Panatilihing ligtas ang pagkain.',
            'Hugasan ang mga prutas at gulay, gumamit ng malinis na kagamitan, at tiyaking lutong-luto ang itlog, karne, at isda. Iwasan ang hindi pasteurized na gatas at pagkaing hilaw o kulang sa luto.',
          ),
          (
            'Huwag sisihin ang sarili sa pagpili ng pagkain.',
            'Hindi kailangang maging perpekto ang bawat pagkain. Ang mahalaga ay ang pangkalahatang balanse at kaligtasan ng pagkain. Hindi rin kailangang magutom o magpalipas ng pagkain upang makontrol ang timbang.',
          ),
          (
            'Kumunsulta sa midwife o doktor.',
            'Kung may gestational diabetes, anemia, matinding pagsusuka, allergy, o ibang kondisyong pangkalusugan, magtanong tungkol sa angkop na pagkain at meryenda.',
          ),
        ],
      ),
      Section(
        'Mindful Eating Exercise: Dahan-dahang Pagkain',
        numbered: true,
        body:
            'Tagal: 10–15 minuto\nKagamitan: maliit na plato, isang ligtas at abot-kayang meryenda, at malinis na tubig\n\n'
            'Layunin ng ehersisyong ito na tulungan ang buntis na maging mas mapagmasid sa pagkain at sa mga senyales ng kanyang katawan.',
        points: [
          (
            'Umupo at magrelaks (1–2 minuto)',
            'Umupo sa komportableng upuan. Ilayo muna ang cellphone at iba pang nakagagambala. Huminga nang natural at dahan-dahan.\n\n'
                'Paalala: Huwag pigilan ang paghinga o piliting huminga nang malalim kung hindi komportable.',
          ),
          (
            'Pagmasdan ang pagkain (1–2 minuto)',
            'Tingnan ang kulay, hugis, at tekstura ng meryenda. Amuyin ito at pansinin kung ano ang nararamdaman mo.\n\n'
                'Tanong: Ano ang napapansin mo sa pagkain? Ano ang nararamdaman mo habang tinitingnan ito?',
          ),
          (
            'Tikman nang dahan-dahan (3–4 minuto)',
            'Kumuha ng maliit na subo. Pansinin ang lasa, amoy, at tekstura. Nguyain nang maayos at lunukin bago kumuha ng susunod na subo.\n\n'
                'Tanong: Ano ang lasa ng pagkain? Mas nararamdaman mo ba ang lasa kapag hindi ka nagmamadali?',
          ),
          (
            'Pakinggan ang katawan (2 minuto)',
            'Pansinin kung ikaw ay gutom pa, komportable na, o busog na. Hindi kailangang ubusin ang pagkain kung busog na, ngunit huwag ding ipagkait ang pagkain kung gutom pa.\n\n'
                'Tanong: Ano ang nararamdaman ng iyong tiyan? May pagbabago ba sa iyong gutom o pagkabusog?',
          ),
          (
            'Magnilay pagkatapos kumain (2–3 minuto)',
            'Isipin kung paano ka kumain at kung ano ang natutunan mo. Uminom ng malinis na tubig ayon sa iyong pangangailangan.\n\n'
                'Tanong: Ano ang isang bagay na gagawin mo sa susunod upang mas alagaan ang iyong kalusugan sa pamamagitan ng pagkain?',
          ),
        ],
      ),
      Section(
        'Pagninilay: Mindful Eating',
        body: 'Sagutin pagkatapos ng mindful eating exercise.',
        questions: [
          Question('snack', 'Ano ang kinain mong meryenda sa gawaing ito?'),
          Question(
            'senses',
            'Ano ang napansin mo sa lasa, amoy, at tekstura ng pagkain?',
          ),
          Question(
            'eating_feeling',
            'Ano ang naramdaman mo bago, habang, at pagkatapos kumain?',
          ),
          Question(
            'affordable',
            'Alin sa mga abot-kayang masustansiyang meryenda ang kaya mong kainin sa bahay?',
          ),
          Question(
            'learned',
            'Ano ang natutuhan mo tungkol sa mindful eating?',
          ),
        ],
      ),
      Section(
        'Mindful Walking: Mahalagang Paalala',
        body:
            'Layunin: Tulungan ang ina na maging aware sa kanyang paghinga, katawan, mga hakbang, at paligid habang naglalakad nang komportable.\n\n'
            'Ang Mindful Walking ay isang optional activity. Gawin lamang ito kung pinapayagan ka ng iyong healthcare provider na maglakad o gumawa ng light physical activity.\n\n'
            'Kung ikaw ay pinayuhan na umiwas sa paglalakad o physical activity, huwag ipagpatuloy ang activity na ito. Maaari mong piliin ang Seated Mindfulness bilang alternatibo.',
      ),
      Section(
        'Maaari Akong Maglakad',
        collapsed: true,
        numbered: true,
        points: [
          (
            'Maghanda',
            'Maghanap ng ligtas at komportableng lugar. Maglakad lamang sa paraang komportable para sa iyo. Hindi kailangang magmadali o magtakda ng distance o bilang ng steps.',
          ),
          (
            'Pansinin ang Iyong mga Hakbang',
            'Simulan ang paglalakad nang dahan-dahan at komportable. Pansinin ang bawat hakbang.\n\n'
                'Hakbang… Hakbang… Hakbang…\n\n'
                'Hindi kailangang baguhin ang paraan ng iyong paglalakad. Pansinin lamang ang iyong galaw.',
          ),
          (
            'Pansinin ang Iyong Paghinga',
            'Ituon ang iyong pansin sa iyong natural na paghinga. Pansinin ang paghinga habang naglalakad.\n\n'
                'Kung mapunta ang iyong isip sa ibang bagay, ayos lang. Dahan-dahang ibalik ang iyong attention sa paghinga at mga hakbang.',
          ),
          (
            'Pansinin ang Iyong Paligid',
            'Habang naglalakad, pansinin ang iyong paligid. Ano ang nakikita mo? Ano ang naririnig mo? Ano ang nararamdaman mo? Ano ang naaamoy mo?',
          ),
          (
            'Huminto Sandali',
            'Huminto muna sa isang ligtas at komportableng lugar. Huminga nang mahinahon. Pansinin kung ano ang nararamdaman ng iyong katawan.',
          ),
        ],
      ),
      Section(
        'Piliin ang Seated Mindfulness',
        collapsed: true,
        body:
            'Hindi ka kailangang maglakad para magsanay ng mindfulness.\n\n'
            'Umupo sa komportableng posisyon. Pansinin ang iyong paghinga, katawan, at mga tunog sa paligid.\n\n'
            'Kapag naligaw ang iyong isip, dahan-dahang ibalik ang iyong attention sa iyong paghinga.',
      ),
      Section(
        'Pagninilay: Mindful Walking',
        body:
            'Ang mindfulness ay maaaring gawin habang naglalakad o habang nakaupo. Ang mahalaga ay ang pagiging present sa kasalukuyang sandali.',
        questions: [
          Question(
            'walking_noticed',
            'Ano ang napansin mo habang ginagawa ang activity?',
          ),
          Question(
            'walking_feeling',
            'Ano ang nararamdaman mo ngayon?',
            options: ['Kalmado', 'Relaxed', 'Pareho lang', otherOption],
          ),
        ],
      ),
    ],
  ),
  Activity(
    'music_therapy',
    'Music Therapy',
    'Musika ng Pagmamahal',
    Icons.music_note_rounded,
    Color(0xFF6B45BF),
    Color(0xFFE3D8FB),
    Color(0xFFF7F3FF),
    [
      Section(
        'Musika ng Pagmamahal: Pagpapahinga at Pagkakaugnay ng Ina at Sanggol',
        body:
            'Layunin: Ang aktibidad na ito ay naglalayong matulungan ang mga buntis na ina na makapagpahinga, magkaroon ng positibong damdamin, mabawasan ang stress, at magkaroon ng pagkakataong isipin at iparamdam ang kanilang pagmamahal sa sanggol na nasa kanilang sinapupunan sa pamamagitan ng pakikinig sa musika.',
      ),
      Section(
        'Music Playlist',
        body:
            'Ang mga musika ay inihanda upang mapakinggan nang offline. Hindi na kailangan ng internet habang isinasagawa ang aktibidad. Umupo nang komportable, hinaan ang volume, at magrelaks habang nakikinig sa musika. Enjoy, Mommy!',
        songs: [
          Song('Clair de Lune', 'Claude Debussy', 'clair_de_lune.mp3'),
          Song('A Thousand Years', 'Christina Perri', 'a_thousand_years.mp3'),
          Song("Brahms' Lullaby", 'Instrumental', 'brahms_lullaby.mp3'),
          Song('Canon in D', 'Pachelbel', 'canon_in_d.mp3'),
          Song(
            'Somewhere Over the Rainbow',
            'Israel Kamakawiwoʻole',
            'somewhere_over_the_rainbow.mp3',
          ),
          Song('Weightless', 'Marconi Union', 'weightless.mp3'),
          Song(
            'What a Wonderful World',
            'Louis Armstrong',
            'what_a_wonderful_world.mp3',
          ),
          Song(
            'You Are My Sunshine',
            'Christina Perri (malumanay na bersiyon)',
            'you_are_my_sunshine.mp3',
          ),
        ],
      ),
      Section(
        'Pagninilay: Pakikinig sa Musika Habang Nagbubuntis',
        questions: [
          Question(
            'felt',
            'Ano ang naramdaman mo habang nakikinig sa mga musika?',
          ),
          Question(
            'calm',
            'Nakatulong ba ang musika upang ikaw ay makapagpahinga at maging kalmado?',
          ),
          Question('favorite', 'Aling musika ang pinakanagustuhan mo? Bakit?'),
          Question(
            'baby',
            'Ano ang naiisip mo tungkol sa iyong sanggol habang nakikinig sa musika?',
          ),
          Question(
            'relief',
            'Nakatulong ba ang musika upang mabawasan ang iyong pagod, kaba, o pag-aalala?',
          ),
          Question(
            'change',
            'Ano ang naging pagbabago sa iyong damdamin pagkatapos makinig sa musika?',
          ),
          Question(
            'pregnancy',
            'Sa iyong palagay, paano makatutulong ang musika sa iyong pagbubuntis?',
          ),
          Question(
            'continue',
            'Nais mo bang patuloy na makinig sa musika habang nagbubuntis? Bakit?',
          ),
          Question(
            'learned',
            'Ano ang pinakamahalagang bagay na natutuhan mo mula sa aktibidad na ito?',
          ),
          Question(
            'song',
            'Kung mag-aalay ka ng isang kanta para sa iyong sanggol, anong kanta ang pipiliin mo at bakit?',
          ),
        ],
      ),
      Section(
        'Pakatandaan, Nanay!',
        body:
            '“Alagaan ang iyong sarili, pahalagahan ang bawat sandali ng iyong pagbubuntis, at hayaan ang musika na maghatid ng saya, kapayapaan, at pagmamahal sa iyong puso. Tandaan, nanay, ikaw ay matatag, mahalaga, at kahanga-hanga! Ang iyong kaligayahan at kalusugan ay mahalaga rin sa iyong munting anghel. Huminga nang malalim, magpahinga, ngumiti, at damhin ang espesyal na ugnayan ninyo ng iyong sanggol. Kaya mo ito, Nanay!”',
      ),
    ],
  ),
  Activity(
    'mindful_reading',
    'Mindfulness Application (Reading)',
    'Reading Journal: Isang Araw sa Bawat Hakbang',
    Icons.menu_book_rounded,
    Color(0xFF239C7C),
    Color(0xFFD3F0E2),
    Color(0xFFEFFBF5),
    [
      Section(
        'Panimulang Mensahe',
        body:
            "Ang bawat ina ay maaaring makaranas ng mga araw na puno ng pag-aalala, pagod, at iba't ibang hamon. Hindi kailangang malutas ang lahat nang sabay-sabay. Minsan, sapat nang huminto sandali, huminga, kilalanin ang nararamdaman, at harapin ang isang hakbang sa bawat pagkakataon.",
      ),
      Section(
        'Ang Kuwento',
        body:
            'Si Ana ay isang buntis na ina na maraming iniisip. Habang papalapit ang kanyang panganganak, mas madalas niyang naiisip ang mga bagay na maaaring mangyari. Iniisip niya ang kanyang kalusugan, ang kanyang sanggol, ang mga gastusin, at kung magiging maayos ba ang lahat.\n\n'
            'Isang umaga, habang naghahanda siya ng almusal, napansin niyang parang ang dami-daming pumapasok sa kanyang isip. Hindi niya alam kung alin ang dapat niyang isipin muna.\n\n'
            'Umupo muna siya nang tahimik.\n\n'
            'Huminga siya nang dahan-dahan.\n\n'
            'Sa halip na piliting mawala ang kanyang mga iniisip, sinabi niya sa sarili:\n\n'
            '“Marami akong iniisip ngayon, at okay lang na maramdaman ko ito.”\n\n'
            'Sandali niyang napansin ang kanyang paghinga. Napansin niya ang paggalaw ng kanyang katawan habang humihinga. Nang bumalik ang kanyang mga alalahanin, muli niyang ibinalik ang kanyang pansin sa kanyang paghinga.\n\n'
            'Hindi naman nawala agad ang kanyang mga problema. Ngunit napansin niyang mas naging malinaw ang kanyang isip.\n\n'
            'Naisip niya na hindi niya kailangang ayusin ang lahat sa isang araw.\n\n'
            'Kaya gumawa siya ng isang maliit na hakbang.\n\n'
            'Tinawagan niya ang isang taong pinagkakatiwalaan niya at sinabi ang kanyang mga alalahanin. Nakinig ito sa kanya at pinaalala sa kanya na hindi niya kailangang harapin ang lahat nang mag-isa.\n\n'
            'Nang gabing iyon, naisip ni Ana ang tatlong bagay na ipinagpapasalamat niya. Nagpasalamat siya sa mga taong sumusuporta sa kanya, sa pagkakataong makapagpahinga, at sa bawat araw na lumilipas habang inaalagaan niya ang kanyang sarili at ang kanyang sanggol.\n\n'
            'Bago siya matulog, sinabi niya sa sarili:\n\n'
            '“Hindi ko kailangang malaman ang lahat ngayon. Maaari kong harapin ang bawat araw, isang hakbang sa bawat pagkakataon.”\n\n'
            'Kinabukasan, may mga bagong hamon na naman. Ngunit alam na ni Ana na maaari siyang huminto, huminga, obserbahan ang kanyang nararamdaman, at pumili ng susunod na maliit na hakbang.\n\n'
            'Hindi ibig sabihin ng pagiging matatag na wala nang problema. Para kay Ana, ang pagiging matatag ay ang patuloy na pagharap sa bawat araw nang may paghinga, kamalayan, at kabaitan sa sarili.',
      ),
      Section(
        'Pagninilay',
        body: 'Pagkatapos basahin ang kuwento, pag-isipan ang mga sumusunod:',
        questions: [
          Question('problems', 'Ano ang mga problemang kinaharap ni Ana?'),
          Question('did', 'Ano ang ginawa niya nang marami siyang iniisip?'),
          Question(
            'helped',
            'Paano nakatulong sa kanya ang paghinto at paghinga?',
          ),
          Question(
            'experienced',
            'May pagkakataon ba na nakaranas ka rin ng maraming alalahanin?',
          ),
          Question(
            'help_self',
            'Kapag nakakaranas ka ng mahirap na sandali, ano ang isang bagay na maaari mong gawin upang matulungan ang iyong sarili?',
          ),
          Question(
            'support',
            'Sino ang isang taong maaari mong lapitan kapag kailangan mo ng suporta?',
          ),
        ],
      ),
      Section(
        'Para sa Akin',
        questions: [
          Question(
            'for_me',
            'Sa tingin mo, kaya mo rin bang malagpasan ang iyong mga problema tulad ni Ana, isang hakbang sa bawat pagkakataon?',
          ),
        ],
      ),
      Section(
        'Baunin Ko Ngayon',
        questions: [
          Question(
            'today',
            'Ano ang isang maliit na bagay na maaari mong gawin ngayon upang maalagaan ang iyong sarili?',
          ),
        ],
      ),
      Section(
        'Tandaan',
        body:
            'Hindi kailangang harapin ang lahat nang sabay-sabay. Isang hinga. Isang sandali. Isang hakbang sa bawat pagkakataon.',
      ),
    ],
  ),
  Activity(
    'love_kindness',
    'Love-Kindness (Motherhood Affirmation Cards)',
    'Mga Kard ng Pagpapatibay sa Sarili Bilang Ina',
    Icons.favorite_rounded,
    Color(0xFFD3264F),
    Color(0xFFFFD5D2),
    Color(0xFFFFF0EE),
    [
      Section(
        'Panimula',
        body:
            "Ngayong Week 7, magkakaroon tayo ng gawain tungkol sa pagmamahal sa sarili at pag-unawa sa ating mga damdamin habang nagbubuntis. Minsan, maaari tayong makaramdam ng takot, pag-aalala, lungkot, o pagod. Normal na makaranas ng iba't ibang damdamin, at hindi natin kailangang sisihin ang ating sarili dahil dito.\n\n"
            'Mayroong 10 affirmation cards na nakasulat sa simpleng Tagalog. Una, basahin ang lahat ng mga kard. Pagkatapos, pumili ng isang kard na pinakaangkop sa iyong nararamdaman o pinagdaraanan sa kasalukuyan. Basahin ang mensahe nito at sagutin ang tanong na nakasulat sa ibaba ng kard.\n\n'
            'Sa pamamagitan ng gawaing ito, magkakaroon ka ng pagkakataong mas maunawaan ang iyong damdamin, pag-isipan ang iyong mga karanasan, at matutong maging mas mabait at maunawain sa iyong sarili.',
      ),
      Section(
        'Ginagawa ko ang aking makakaya, at sapat na iyon.',
        label: 'Kard 1',
        collapsed: true,
        questions: [
          Question(
            'card_1',
            'Ano ang isang bagay na nagawa ko nang mabuti sa kabila ng mga pagsubok na nararanasan ko?',
          ),
        ],
      ),
      Section(
        'Karapat-dapat akong mahalin, unawain, at alagaan, kahit may mga araw na nahihirapan ako.',
        label: 'Kard 2',
        collapsed: true,
        questions: [
          Question(
            'card_2',
            'Ano ang isang bagay na maaari kong gawin upang maipakita ang pagmamahal at pag-aalaga sa aking sarili?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang harapin ang lahat nang mag-isa. Maaari akong humingi ng tulong at suporta.',
        label: 'Kard 3',
        collapsed: true,
        questions: [
          Question(
            'card_3',
            'Sino ang maaari kong lapitan kapag nakakaramdam ako ng pag-aalala o labis na pagkapagod?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang piliting maging masaya palagi. May puwang ang aking nararamdaman, at maaari kong tanggapin ito nang walang paghuhusga sa sarili.',
        label: 'Kard 4',
        collapsed: true,
        questions: [
          Question(
            'card_4',
            'Ano ang nararamdaman ko ngayon, at paano ko ito matatanggap nang hindi sinisisi ang aking sarili?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang solusyunan ang lahat ngayon. Maaari kong harapin ang mga problema nang paisa-isa.',
        label: 'Kard 5',
        collapsed: true,
        questions: [
          Question(
            'card_5',
            'Ano ang inaalala ko ngayon, at ano ang maliit na hakbang na maaari kong gawin?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang maging perpektong ina. Maaari akong matuto habang naglalakbay.',
        label: 'Kard 6',
        collapsed: true,
        questions: [
          Question(
            'card_6',
            'Ano ang inaasahan ko sa sarili ko na maaari kong bawasan o bitawan?',
          ),
        ],
      ),
      Section(
        'Mahalaga rin ang aking kalusugan at damdamin. Karapat-dapat akong magpahinga at alagaan ang sarili ko.',
        label: 'Kard 7',
        collapsed: true,
        questions: [
          Question(
            'card_7',
            'Ano ang isang bagay na maaari kong gawin ngayon para maalagaan ang sarili ko?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang gawin ang lahat nang sabay-sabay. Maaari akong magpahinga at magpatuloy nang dahan-dahan.',
        label: 'Kard 8',
        collapsed: true,
        questions: [
          Question(
            'card_8',
            'Ano ang isang maliit na bagay na kaya kong gawin ngayon?',
          ),
        ],
      ),
      Section(
        'Kahit nahihirapan ako ngayon, hindi nito binabawasan ang aking halaga. Maaari akong humingi ng tulong at magkaroon ng pag-asa.',
        label: 'Kard 9',
        collapsed: true,
        questions: [
          Question(
            'card_9',
            'Ano o sino ang nagbibigay sa akin ng lakas o pag-asa sa mga panahong nahihirapan ako?',
          ),
        ],
      ),
      Section(
        'Hindi ko kailangang malaman ang lahat tungkol sa pagiging ina. Maaari akong matuto at humingi ng gabay.',
        label: 'Kard 10',
        collapsed: true,
        questions: [
          Question(
            'card_10',
            'Ano ang magandang bagay na maaari kong ipaalala sa sarili ko kapag nagdududa ako sa aking kakayahan?',
          ),
        ],
      ),
      Section(
        'Tandaan',
        body:
            'Hindi mo kailangang maging masaya o positibo palagi. Ayos lang na mapagod, malungkot, o mag-alala. Mahalaga rin ang iyong damdamin at kalusugan. Kung hindi ka komportable sa isang mensahe o tanong, maaari kang pumili ng ibang kard. Walang tama o maling sagot. Ang mahalaga ay bigyan mo ang iyong sarili ng oras, pag-unawa, at pagmamahal.',
      ),
    ],
  ),
];

/// The reflection and plan from the module's week 8. It opens beside the
/// weekly choice and is not one of the activities to choose from.
const mindfulnessPlan = Activity(
  'mindfulness_plan',
  'My Mindfulness Plan',
  'Ang Aking Mindfulness Plan',
  Icons.edit_note_rounded,
  Color(0xFF2A7F74),
  Color(0xFFD5F2EC),
  Color(0xFFF1FEFB),
  [
    Section(
      'Congratulations! Nakarating ka na sa Week 8!',
      body:
          "Sa nakaraang pitong linggo, natutuhan mo ang iba't ibang paraan ng mindfulness para mapansin ang iyong thoughts, feelings, katawan, at kasalukuyang sandali.\n\n"
          'Ngayon, balikan natin ang mga activities na iyong natutuhan at piliin ang mga gusto mong ipagpatuloy.',
    ),
    Section(
      'Kumusta Ka Ngayon?',
      questions: [
        Question(
          'feeling',
          'Bago tayo magsimula, kumusta ang iyong pakiramdam ngayon?',
          options: [
            'Kalmado',
            'Okay',
            'Neutral',
            'Nag-aalala',
            'Malungkot',
            'Stressed',
          ],
        ),
      ],
    ),
    Section(
      'Pagkatapos ng Activity',
      body:
          'Pagkatapos mong gawin ang activity na pinili mo ngayong linggo, sandali kang huminto at pansinin ang iyong thoughts, feelings, at katawan.',
      questions: [
        Question('noticed', 'Ano ang napansin mo?'),
        Question(
          'after',
          'Ano ang nararamdaman mo ngayon?',
          options: [
            'Mas kalmado',
            'Mas relaxed',
            'Pareho lang',
            'Nag-aalala pa rin',
            otherOption,
          ],
        ),
        Question('helped', 'Ano ang nakatulong sa iyo?'),
      ],
    ),
    Section(
      'Ang Aking Paboritong Activity',
      body:
          'Sa lahat ng activities na iyong natutuhan, alin ang pinakaangkop sa iyo?',
      questions: [
        Question('favorite', 'Ang activity na pipiliin ko:'),
        Question('why', 'Bakit ito ang pinili ko?'),
        Question(
          'when_useful',
          'Kailan ko ito maaaring gamitin?',
          multiple: true,
          options: [
            'Kapag stressed',
            'Kapag nag-aalala',
            'Kapag malungkot',
            'Kapag kailangan kong kumalma',
            'Bilang bahagi ng aking daily routine',
            otherOption,
          ],
        ),
      ],
    ),
    Section(
      'Ang Aking Mindfulness Plan',
      body:
          'Ngayon, gumawa tayo ng simpleng plano para maipagpatuloy mo ang mindfulness pagkatapos ng Week 8.',
      questions: [
        Question('continue', 'Ang activity na ipagpapatuloy ko:'),
        Question(
          'how_often',
          'Gaano kadalas ko itong gagawin?',
          options: [
            'Araw-araw',
            'Ilang beses bawat linggo',
            'Kapag kailangan ko ito',
          ],
        ),
        Question(
          'when',
          'Kailan ko ito gagawin?',
          multiple: true,
          options: [
            'Umaga',
            'Hapon',
            'Gabi',
            'Kapag nakakaramdam ako ng stress o pag-aalala',
            otherOption,
          ],
        ),
        Question('where', 'Saan ko ito gagawin?'),
      ],
    ),
    Section(
      'Ang Aking Mindfulness Journey',
      questions: [
        Question(
          'learned',
          'Ano ang pinakamahalagang natutuhan mo sa 8-week program?',
        ),
        Question('best', 'Aling activity ang pinakaangkop sa iyo?'),
        Question(
          'keep',
          'Ano ang gusto mong ipagpatuloy pagkatapos ng program?',
        ),
      ],
    ),
    Section(
      'Pagpapatuloy ng Iyong Practice',
      body:
          'Maaari mong balikan ang iyong mga paboritong activities at gamitin ang iyong personal mindfulness plan bilang gabay sa pagpapatuloy ng iyong practice.',
    ),
  ],
);
