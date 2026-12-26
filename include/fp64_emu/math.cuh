#ifndef FP64_EMU_MATH_CUH
#define FP64_EMU_MATH_CUH

#include <cmath>
#include <cstdint>
#include <type_traits>

#include "detail/config.cuh"
#include "detail/ptx.cuh"
#include "ufp64.cuh"

// Elementary math functions for ufp64, ufp64_pure, and ufp64_fast:
// log, log2, log10, log1p, exp, exp2, expm1, pow, sin, cos, sincos, tan,
// atan, atan2, hypot, cbrt, sinh, cosh, tanh, erfc.
//
// Internal range reductions, polynomials, and refinements run in Q62/Q61 signed
// 64-bit fixed-point and 61-bit branch-free ufp64_fast arithmetic, rounding once
// at return via finish<T>. Zero CCCL dependency and zero FP64 instructions when
// instantiated with ufp64_pure (and ufp64 / ufp64_fast).

namespace fp64_emu::detail::math {

// --- Q62/Q61 constants and tables (generated with 80-digit Decimal arithmetic) ---

inline constexpr int64_t kQ62One = 1LL << 62;
inline constexpr int64_t kQ61One = 1LL << 61;

inline constexpr int64_t kLn2_64Q62 = 49946518145322874LL;
inline constexpr int64_t kLn2_64Rem32 = -1412832332LL;
inline constexpr int64_t kLn2Q62 = 3196577161300663915LL;
inline constexpr int64_t kInvLn2Q61 = 3326628274461080623LL;
inline constexpr int64_t kInvLn2Rem31 = -137297958LL;
inline constexpr int64_t kLog10EQ62 = 2002829790073392691LL;
inline constexpr int64_t kLog10_2Q62 = 1388255822130839283LL;
inline constexpr int64_t kPio2Q62 = 7244019458077122842LL;
inline constexpr int64_t kPio2Rem32 = 1650667846LL;
#if defined(__CUDACC__) || defined(__CUDA__)
    #define FP64_EMU_MATH_TABLE __device__ static constexpr
#else
    #define FP64_EMU_MATH_TABLE inline constexpr
#endif

FP64_EMU_MATH_TABLE int64_t kAtanAnchorQ62[4] = {
    2138197195906305897LL,  // atan(0.5)
    3622009729038561421LL,  // pi/4
    4532336072497903168LL,  // atan(1.5)
    7244019458077122842LL,  // pi/2
};

FP64_EMU_MATH_TABLE int64_t kExp2TabQ61[64] = {
    2305843009213693952LL, 2330951993331335645LL, 2356334396359501942LL, 2381993195634921490LL,
    2407931400915394245LL, 2434152054732833796LL, 2460658232750154058LL, 2487453044122042215LL,
    2514539631859660218LL, 2541921173199317625LL, 2569600879975159024LL, 2597581998995909751LL,
    2625867812425724110LL, 2654461638169180747LL, 2683366830260470360LL, 2712586779256821376LL,
    2742124912636209756LL, 2771984695199399577LL, 2802169629476361550LL, 2832683256137117140LL,
    2863529154407056491LL, 2894710942486778865LL, 2926232277976504838LL, 2958096858305110056LL,
    2990308421163830843LL, 3022870744944692570LL, 3055787649183712190LL, 3089062995008926926LL,
    3122700685593301682LL, 3156704666612568285LL, 3191078926708050276LL, 3225827497954527522LL,
    3260954456333195553LL, 3296463922209775076LL, 3332360060817827770LL, 3368647082747335039LL,
    3405329244438597040LL, 3442410848681509921LL, 3479896245120279830LL, 3517789830763632898LL,
    3556096050500581047LL, 3594819397621804119LL, 3633964414346709481LL, 3673535692356230935LL,
    3713537873331429433LL, 3753975649497958757LL, 3794853764176460055LL, 3836177012338949768LL,
    3877950241171266237LL, 3920178350641640941LL, 3962866294075461077LL, 4006019078736290889LL,
    4049641766413219908LL, 4093739474014606996LL, 4138317374168289834LL, 4183380695828330266LL,
    4228934724888366668LL, 4274984804801645281LL, 4321536337207803251LL, 4368594782566476878LL,
    4416165660797809419LL, 4464254551929933550LL, 4512867096753504463LL, 4562008997483360349LL,
};

FP64_EMU_MATH_TABLE int64_t kInvCQ62[65] = {
    4611686018427387904LL, 4540737002759274244LL, 4471937957262921604LL, 4405192614617206356LL,
    4340410370284600380LL, 4277505872164533708LL, 4216398645419326084LL, 4157012749004969378LL,
    4099276460824344804LL, 4043121988758257888LL, 3988485205126389539LL, 3935305402391371011LL,
    3883525068149379288LL, 3833089677653932803LL, 3783947502299395203LL, 3736049432650035770LL,
    3689348814741910323LL, 3643801298510528714LL, 3599364697309180803LL, 3555998857582564167LL,
    3513665537849438403LL, 3472328296227680304LL, 3431952385806428208LL, 3392504657233940527LL,
    3353953467947191203LL, 3316268597520818268LL, 3279421168659475843LL, 3243383573399481603LL,
    3208129404123400281LL, 3173633389025299203LL, 3139871331695242828LL, 3106820054519503430LL,
    3074457345618258603LL, 3042761909065493050LL, 3011713318156661488LL, 2981291971508614403LL,
    2951479051793528259LL, 2922256486924285405LL, 2893606913523066920LL, 2865513642517988601LL,
    2837960626724546402LL, 2810932430279550722LL, 2784414199805215338LL, 2758391637190213326LL,
    2732850973882896536LL, 2707778946599567210LL, 2683162774357752962LL, 2658990136750926359LL,
    2635249153387078802LL, 2611928364419051556LL, 2589016712099586192LL, 2566503523298720225LL,
    2544378492925455395LL, 2522631668199596802LL, 2501253433723329033LL, 2480234497305485932LL,
    2459565876494606882LL, 2439238885779775420LL, 2419245124420924802LL, 2399576464872787202LL,
    2380225041768974402LL, 2361183241434822607LL, 2342443691899625602LL, 2323999253380730912LL,
    2305843009213693952LL,
};

FP64_EMU_MATH_TABLE int64_t kLnCQ62[65] = {
    0LL,
    71500440275001118LL,
    141909228037287941LL,
    211259196826165129LL,
    279581720803300556LL,
    346906799979656229LL,
    413263139310326503LL,
    478678222179227866LL,
    543178378744478074LL,
    606788849569836212LL,
    669533844927058342LL,
    731436600117858100LL,
    792519427131828708LL,
    852803762927731854LL,
    912310214599596603LL,
    971058601665755501LL,
    1029067995697975510LL,
    1086356757488956149LL,
    1142942571939435847LL,
    1198842480830767967LL,
    1254072913634921988LL,
    1308649716501276067LL,
    1362588179548156060LL,
    1415903062576720327LL,
    1468608619315380861LL,
    1520718620294393098LL,
    1572246374442453584LL,
    1623204749490040516LL,
    1673606191257749149LL,
    1723462741901951844LL,
    1772786057184697014LL,
    1821587422829804218LL,
    1869877770022570994LL,
    1917667690106341773LL,
    1964967448525365901LL,
    2011786998059858935LL,
    2058135991395951019LL,
    2104023793070232929LL,
    2149459490825871551LL,
    2194451906414741475LL,
    2239009605877689524LL,
    2283140909332897498LL,
    2326853900300320142LL,
    2370156434588336284LL,
    2413056148767049069LL,
    2455560468251094523LL,
    2497676615013356372LL,
    2539411614949629337LL,
    2580772304913014908LL,
    2621765339435664646LL,
    2662397197154399702LL,
    2702674186955724659LL,
    2742602453854813248LL,
    2782187984622167598LL,
    2821436613170836307LL,
    2860354025716315463LL,
    2898945765720546505LL,
    2937217238630761723LL,
    2975173716423308804LL,
    3012820341962006842LL,
    3050162133180044765LL,
    3087203987093926530LL,
    3123950683657492982LL,
    3160406889463605986LL,
    3196577161300663915LL,
};

FP64_EMU_MATH_TABLE int64_t kLog2CQ62[65] = {
    0LL,
    103153330606121625LL,
    204731739545776358LL,
    304782595603293869LL,
    403351162126124448LL,
    500480719981309593LL,
    596212681665212875LL,
    690586697319517456LL,
    783640753332765647LL,
    875411264141121920LL,
    965933157783587319LL,
    1055239955714717669LL,
    1143363847331251473LL,
    1230335759627285964LL,
    1316185422355184003LL,
    1400941429035756762LL,
    1484631294131014399LL,
    1567281506665531296LL,
    1648917580557901400LL,
    1729564101901571123LL,
    1809244773414275253LL,
    1887982456257138846LL,
    1965799209408045219LL,
    2042716326758930047LL,
    2118754372093087486LL,
    2193933212086227468LL,
    2268272047463780046LL,
    2341789442436693607LL,
    2414503352528620721LL,
    2486431150898841404LL,
    2557589653257460680LL,
    2627995141462265872LL,
    2697663385880076775LL,
    2766609666589412753LL,
    2834848793495784858LL,
    2902395125425853133LL,
    2969262588262028796LL,
    3035464692174811579LL,
    3101014548006201223LL,
    3165924882853879153LL,
    3230208054902495131LL,
    3293876067545289652LL,
    3356940582836414350LL,
    3419412934311659539LL,
    3481304139212842423LL,
    3542624910148834944LL,
    3603385666224101885LL,
    3663596543663664096LL,
    3723267405961586382LL,
    3782407853578403234LL,
    3841027233211328249LL,
    3899134646659635119LL,
    3956738959306241175LL,
    4013848808235260779LL,
    4070472610004118118LL,
    4126618568087710827LL,
    4182294680011091175LL,
    4237508744186174973LL,
    4292268366467094717LL,
    4346580966437978176LL,
    4400453783446152532LL,
    4453893882393043194LL,
    4506908159294352029LL,
    4559503346620458694LL,
    4611686018427387904LL,
};

FP64_EMU_MATH_TABLE int64_t kLog10CQ62[65] = {
    0LL,
    31052246665086011LL,
    61630394667744384LL,
    91748703432916487LL,
    121420798585889019LL,
    150659708965879814LL,
    179477900976489632LL,
    207887310499697434LL,
    235899372577881400LL,
    263525049048602228LL,
    290774854299288954LL,
    317658879293261168LL,
    344186814004479488LL,
    370367968385842904LL,
    396211291984576298LL,
    421725392308125477LL,
    446918552034870055LL,
    471798745155762801LL,
    496373652125607422LL,
    520650674096007485LL,
    544636946295979919LL,
    568339350620759073LL,
    591764527484361514LL,
    614918886986984306LL,
    637808619444223326LL,
    660439705321381391LL,
    682817924612751455LL,
    704948865702674817LL,
    726837933742358755LL,
    748490358573866001LL,
    769911202230336557LL,
    791105366039349543LL,
    812077597354360341LL,
    832832495937339381LL,
    853374520014078439LL,
    873707992022104726LL,
    893837104069740109LL,
    913765923123551543LL,
    933498395940249360LL,
    953038353757993415LL,
    972389516761055240LL,
    991555498330849974LL,
    1010539809095488318LL,
    1029345860789200087LL,
    1047976969932241742LL,
    1066436361341215555LL,
    1084727171479093381LL,
    1102852451653649296LL,
    1120815171072458861LL,
    1138618219762115145LL,
    1156264411358839830LL,
    1173756485777228810LL,
    1191097111763463248LL,
    1208288889338936640LL,
    1225334352139893896LL,
    1242235969658347879LL,
    1258996149389230397LL,
    1275617238888446652LL,
    1292101527746233170LL,
    1308451249479967763LL,
    1324668583350344942LL,
    1340755656104610164LL,
    1356714543650340261LL,
    1372547272663064429LL,
    1388255822130839283LL,
};

FP64_EMU_MATH_TABLE int32_t kLog2CLoQ30[65] = {
    0,          -470594129, -31091758,  45915525,   -472219765, 15838280,   -497573150, 70666337,
    97964919,   -395370329, 282850202,  189785844,  116433995,  -429042132, -248802028, 164589354,
    -379566811, 130025134,  -238956688, -461972434, -227372236, -165315253, 384905077,  -372071944,
    69526193,   439146134,  -233193079, -241986009, 116456231,  -375128457, -47595514,  269364123,
    198582870,  -26149437,  327397183,  143286706,  -451184855, -302812896, 500904108,  -507584907,
    481130488,  22375518,   455171290,  265890700,  -2653032,   105131062,  367682760,  4053461,
    -522772731, -450115006, 15816043,   -133340603, 430473791,  -349419979, -34398827,  -194207656,
    -480184762, 323939692,  82662134,   -339574639, 475826091,  460829815,  -327990187, -143630794,
    0,
};

FP64_EMU_MATH_TABLE int64_t kExpTailQ62[5] = {
    2305843009213693952LL,
    768614336404564651LL,
    192153584101141163LL,
    38430716820228233LL,
    6405119470038039LL,
};

FP64_EMU_MATH_TABLE int64_t kExpm1TailQ62[9] = {
    2305843009213693952LL,
    768614336404564651LL,
    192153584101141163LL,
    38430716820228233LL,
    6405119470038039LL,
    915017067148291LL,
    114377133393536LL,
    12708570377060LL,
    1270857037706LL,
};

FP64_EMU_MATH_TABLE int64_t kLogTailQ62[8] = {
    -2305843009213693952LL,
    1537228672809129301LL,
    -1152921504606846976LL,
    922337203685477581LL,
    -768614336404564651LL,
    658812288346769701LL,
    -576460752303423488LL,
    512409557603043100LL,
};

FP64_EMU_MATH_TABLE int64_t kLog1pTailQ62[10] = {
    -2305843009213693952LL,
    1537228672809129301LL,
    -1152921504606846976LL,
    922337203685477581LL,
    -768614336404564651LL,
    658812288346769701LL,
    -576460752303423488LL,
    512409557603043100LL,
    -461168601842738790LL,
    419244183493398900LL,
};

FP64_EMU_MATH_TABLE int64_t kLogPowTailQ62[10] = {
    922337203685477581LL,
    -768614336404564651LL,
    658812288346769701LL,
    -576460752303423488LL,
    512409557603043100LL,
    -461168601842738790LL,
    419244183493398900LL,
    -384307168202282325LL,
    354745078340568300LL,
    -329406144173384850LL,
};

FP64_EMU_MATH_TABLE int64_t kSinTailQ62[8] = {
    -768614336404564651LL,
    38430716820228233LL,
    -915017067148291LL,
    12708570377060LL,
    -115532457973LL,
    740592679LL,
    -3526632LL,
    12966LL,
};

FP64_EMU_MATH_TABLE int64_t kCosTailQ62[8] = {
    192153584101141163LL,
    -6405119470038039LL,
    114377133393536LL,
    -1270857037706LL,
    9627704831LL,
    -52899477LL,
    220414LL,
    -720LL,
};

FP64_EMU_MATH_TABLE int64_t kSinhTailQ62[9] = {
    768614336404564651LL,
    38430716820228233LL,
    915017067148291LL,
    12708570377060LL,
    115532457973LL,
    740592679LL,
    3526632LL,
    12966LL,
    38LL,
};

FP64_EMU_MATH_TABLE int64_t kCoshTailQ62[10] = {
    2305843009213693952LL,
    192153584101141163LL,
    6405119470038039LL,
    114377133393536LL,
    1270857037706LL,
    9627704831LL,
    52899477LL,
    220414LL,
    720LL,
    2LL,
};

FP64_EMU_MATH_TABLE int64_t kTanhTailQ62[4] = {
    -1537228672809129301LL,
    614891469123651721LL,
    -248884642264335220LL,
    100855214512344991LL,
};

FP64_EMU_MATH_TABLE int64_t kAtanCQ62[12] = {
    -1537228672809129216LL,
    922337203685450368LL,
    -658812288339968384LL,
    512409556935913216LL,
    -419244149583371904LL,
    354744057432338816LL,
    -307426146734136448LL,
    271026318056636928LL,
    -240576890164062176LL,
    207168893735716832LL,
    -152776553565301504LL,
    68129288945790784LL,
};

FP64_EMU_MATH_TABLE int64_t kErfcP1Q62[14] = {
    592044409951728768LL,
    -1734576809459705600LL,
    520373042837911680LL,
    -123898343532835936LL,
    24091344575825952LL,
    -3942220021462250LL,
    555954105325323LL,
    -68832411730945LL,
    7591805618089LL,
    -754730019081LL,
    68266602247LL,
    -5644829647LL,
    416322379LL,
    -22266588LL,
};

FP64_EMU_MATH_TABLE int64_t kErfcP2Q62[14] = {
    639818744413092096LL,
    -1739205661886506752LL,
    1820730927287441920LL,
    -690983239040523136LL,
    -245223769912563072LL,
    309982425362896384LL,
    -42777944913161832LL,
    -61010150505722336LL,
    25134182449510184LL,
    6015898854920994LL,
    -5727154345006961LL,
    105579199703048LL,
    836577090005001LL,
    -147266567897017LL,
};

#undef FP64_EMU_MATH_TABLE

// --- 61-bit branch-free ufp64_fast wrappers and single-round finish<T> ---

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast to_fast(T x) noexcept {
    return ufp64_fast::from_raw(x.m, x.exp);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fadd(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::add_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fsub(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::add_fast(a, -b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fmul(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::mul_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fsqr(ufp64_fast a) noexcept {
    return detail::unpacked::sqr_fast(a);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
ffma(ufp64_fast a, ufp64_fast b, ufp64_fast c) noexcept {
    return detail::unpacked::fma_fast(a, b, c);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast frcp(ufp64_fast a) noexcept {
    return detail::unpacked::rcp_fast(a);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fdiv(ufp64_fast a, ufp64_fast b) noexcept {
    return detail::unpacked::div_fast(a, b);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fsqrt(ufp64_fast a) noexcept {
    return detail::unpacked::sqrt_fast(a);
}

// Exponent shift keeping full FP32 exponent range until finish<T> rounds once to binary64.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast fldexp(ufp64_fast x, int n) noexcept {
    return ufp64_fast::from_raw(x.m, __fadd_rn(x.exp, static_cast<float>(n)));
}

FP64_EMU_DEVICE void
two_sum_fast(ufp64_fast a, ufp64_fast b, ufp64_fast& s, ufp64_fast& e) noexcept {
    s = fadd(a, b);
    ufp64_fast v = fsub(s, a);
    e = fadd(fsub(a, fsub(s, v)), fsub(b, v));
}

// Exact 122-bit product split into (hi, lo) using one 4-IMAD mul_exact (no FMA).
FP64_EMU_DEVICE void
exact_mul_pair(ufp64_fast a, ufp64_fast b, ufp64_fast& hi, ufp64_fast& lo) noexcept {
    ptx::product p = ptx::mul_exact(a.m, b.m);
    uint32_t top_hi = ptx::hi(p.top);
    auto top_lo = static_cast<uint32_t>(p.top);
    bool big = (top_hi + 0x02000000u) >= 0x04000000u;
    uint32_t sh = big ? 3u : 4u;
    uint32_t lo_w = ptx::funnel_shl(p.mid, top_lo, sh);
    int64_t hi_m = ptx::make_i64(lo_w, ptx::funnel_shl(top_lo, top_hi, sh));
    float e_hi = __fadd_rn(a.exp, b.exp);
    if (big) e_hi = __fadd_rn(e_hi, 1.0f);
    hi = detail::unpacked::renorm(hi_m, e_hi, 3);
    uint32_t r_hi = ptx::funnel_shl(p.low, p.mid, sh);
    uint32_t r_lo = p.low << sh;
    uint64_t rem64 = (static_cast<uint64_t>(r_hi) << 32) | r_lo;
    if (rem64 == 0ULL) {
        lo = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    } else {
        int lz = ptx::clz64(rem64);
        uint64_t m_lo = (lz >= 3) ? (rem64 << (lz - 3)) : (rem64 >> (3 - lz));
        lo = ufp64_fast::from_raw(
            static_cast<int64_t>(m_lo), __fsub_rn(e_hi, ptx::small_to_float(61 + lz))
        );
    }
}

template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE T finish(ufp64_fast v) noexcept {
    if constexpr (std::is_same_v<T, ufp64_fast>) {
        return v;
    } else {
        if (FP64_EMU_LIKELY(v.exp > -1022.0f && v.exp < 1023.0f)) {
            int64_t s64 = v.m >> 63;
            auto su = static_cast<uint64_t>(s64);
            auto mag = static_cast<uint64_t>((v.m ^ s64) - s64);
            if (FP64_EMU_UNLIKELY(mag == 0ULL)) {
                return T::from_raw(
                    (s64 != 0LL) ? -detail::unpacked::kOne : detail::unpacked::kOne,
                    -detail::unpacked::kInf
                );
            }
            float e = v.exp;
            if (FP64_EMU_UNLIKELY(mag < (1ULL << 60))) {
                int sh = ptx::clz64(mag) - 3;
                mag <<= sh;
                e = __fsub_rn(e, ptx::small_to_float(sh));
            }
            uint64_t rounded = (mag + 0x7FULL + ((mag >> 8) & 1ULL)) & ~0xFFULL;
            if (FP64_EMU_UNLIKELY(rounded >= (1ULL << 61))) {
                rounded >>= 1;
                e = __fadd_rn(e, 1.0f);
            }
            if (FP64_EMU_LIKELY(e >= -1022.0f && e <= 1023.0f)) {
                return T::from_raw(static_cast<int64_t>((rounded ^ su) - su), e);
            }
        }
        return T{v};
    }
}

// --- Q62/Q61 signed 64-bit fixed-point arithmetic (3 IMAD.WIDE.S32 per multiply) ---

FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t mul_q62_pre(int64_t a, int32_t b0, int32_t b1) noexcept {
    auto a0 = static_cast<int32_t>(a);
    auto a1 = static_cast<int32_t>((a + 0x80000000LL) >> 32);
    int64_t mid;
    int64_t hi;
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(mid) : "r"(a1), "r"(b0));
    asm("mad.wide.s32 %0, %1, %2, %0;" : "+l"(mid) : "r"(a0), "r"(b1));
    asm("mul.wide.s32 %0, %1, %2;" : "=l"(hi) : "r"(a1), "r"(b1));
    return static_cast<int64_t>(
        (static_cast<uint64_t>(hi) << 2) + static_cast<uint64_t>(mid >> 30)
    );
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t mul_q62(int64_t a, int64_t b) noexcept {
    return mul_q62_pre(a, static_cast<int32_t>(b), static_cast<int32_t>((b + 0x80000000LL) >> 32));
}

template <int N>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t
eval_horner_q62(int64_t x, const int64_t (&c)[N]) noexcept {
    auto x0 = static_cast<int32_t>(x);
    auto x1 = static_cast<int32_t>((x + 0x80000000LL) >> 32);
    int64_t acc = c[N - 1];
    FP64_EMU_UNROLL
    for (int i = N - 2; i >= 0; --i) {
        acc = mul_q62_pre(acc, x0, x1) + c[i];
    }
    return acc;
}

template <int N>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
eval_horner_fast(ufp64_fast x, const double (&c)[N]) noexcept {
    ufp64_fast acc = ufp64_fast{c[N - 1]};
    FP64_EMU_UNROLL
    for (int i = N - 2; i >= 0; --i) {
        acc = ffma(acc, x, ufp64_fast{c[i]});
    }
    return acc;
}

// Converts finite |x| < 1 to signed Q62. Guards -kInf before float->int conversion.
FP64_EMU_NODISCARD FP64_EMU_DEVICE int64_t to_q62_lt1(ufp64_fast x) noexcept {
    if (!(x.exp > -64.0f)) return 0LL;
    auto rsh = static_cast<uint32_t>(-1 - static_cast<int32_t>(x.exp));
    return ptx::sar(static_cast<int64_t>(static_cast<uint64_t>(x.m) << 1), rsh);
}

// Converts finite x with x.exp <= 20 to x * 2^62 (mod 2^64).
FP64_EMU_NODISCARD FP64_EMU_DEVICE uint64_t to_mod62(ufp64_fast x) noexcept {
    if (!(x.exp > -64.0f)) return 0ULL;
    int32_t sh = static_cast<int32_t>(x.exp) + 2;
    if (sh >= 0) return static_cast<uint64_t>(x.m) << static_cast<uint32_t>(sh);
    return static_cast<uint64_t>(ptx::sar(x.m, static_cast<uint32_t>(-sh)));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
from_q62(int64_t raw, float exp_bias = 0.0f) noexcept {
    return detail::unpacked::renorm(raw, exp_bias, 1);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast
from_q61(int64_t raw, float exp_bias = 0.0f) noexcept {
    return detail::unpacked::renorm(raw, exp_bias, 2);
}

// --- Shared range-reduction and evaluation kernels ---

struct exp_parts {
    int64_t val_q61;
    int32_t k;
};

FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts exp_eval_r_q62(int64_t r_q62, int32_t n) noexcept {
    int32_t k = n >> 6;
    auto j = static_cast<uint32_t>(n) & 63u;
    int64_t r2 = mul_q62(r_q62, r_q62);
    int64_t p = eval_horner_q62(r_q62, kExpTailQ62);
    int64_t poly_r = r_q62 + mul_q62(r2, p);
    int64_t tab = kExp2TabQ61[j];
    return {tab + mul_q62(tab, poly_r), k};
}

// Evaluates 2^k * exp(r) in Q61 for x + lo_q62 * 2^-62.
FP64_EMU_NODISCARD FP64_EMU_DEVICE exp_parts
exp_core_q61(ufp64_fast x, int64_t lo_q62, int32_t extra_k) noexcept {
    int32_t n = __float2int_rn(static_cast<float>(x) * 92.332482616893657f);
    auto ni = static_cast<int64_t>(n);
    uint64_t red = to_mod62(x) - static_cast<uint64_t>(ni) * static_cast<uint64_t>(kLn2_64Q62) -
                   static_cast<uint64_t>((ni * kLn2_64Rem32) >> 32);
    exp_parts out = exp_eval_r_q62(static_cast<int64_t>(red) + lo_q62, n);
    out.k += extra_k;
    return out;
}

// Computes expm1(xf) in ufp64_fast for finite |xf| < 22.
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast expm1_core_fast(ufp64_fast xf) noexcept {
    if (xf.exp < -4.0f) {
        int64_t p = eval_horner_q62(to_q62_lt1(xf), kExpm1TailQ62);
        return ffma(fsqr(xf), from_q62(p), xf);
    }
    exp_parts ep = exp_core_q61(xf, 0LL, 0);
    if (ep.k >= 0) {
        return from_q61(ep.val_q61 - (kQ61One >> ep.k), ptx::small_to_float(ep.k));
    }
    return from_q61((ep.val_q61 >> (-ep.k)) - kQ61One, 0.0f);
}

enum class log_base {
    natural,
    base2,
    base10,
};

// Evaluates ln/log2/log10 of positive finite xf using a 65-entry table with zero divisions.
template <log_base Base>
FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast log_core_fast(ufp64_fast xf) noexcept {
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(xf, neg, mag, e);
    auto idx = ((static_cast<uint32_t>(mag >> 53) & 0x7Fu) + 1u) >> 1;

    // Exact Sterbenz path around 1.0 keeps full 61-bit relative accuracy on small |x - 1|.
    if ((e == 0 && idx <= 1u) || (e == -1 && idx >= 63u)) {
        ufp64_fast u = fsub(xf, ufp64_fast{1.0});
        int64_t p = eval_horner_q62(to_q62_lt1(u), kLog1pTailQ62);
        ufp64_fast ln_val = ffma(fsqr(u), from_q62(p), u);
        if constexpr (Base == log_base::natural) {
            return ln_val;
        } else if constexpr (Base == log_base::base2) {
            return fmul(ln_val, ufp64_fast{0x1.71547652b82fep+0});
        } else {
            return fmul(ln_val, ufp64_fast{0x1.bcb7b1526e50ep-2});
        }
    }

    auto rj = static_cast<uint64_t>(kInvCQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    int64_t p = eval_horner_q62(u_q62, kLogTailQ62);
    int64_t v = static_cast<int64_t>(static_cast<uint64_t>(u_q62) << 6);
    int64_t ln1p_u = u_q62 + (mul_q62(mul_q62(v, v), p) >> 12);

    if constexpr (Base == log_base::natural) {
        if (e == 0) return from_q62(kLnCQ62[idx] + ln1p_u);
        if (e == -1) return from_q62((kLnCQ62[idx] - kLn2Q62) + ln1p_u);
        return ffma(
            ufp64_fast{e}, ufp64_fast{0x1.62e42fefa39efp-1}, from_q62(kLnCQ62[idx] + ln1p_u)
        );
    } else if constexpr (Base == log_base::base2) {
        int64_t l2u =
            mul_q62(static_cast<int64_t>(static_cast<uint64_t>(ln1p_u) << 6), kInvLn2Q61) >> 5;
        if (e == 0) return from_q62(kLog2CQ62[idx] + l2u);
        if (e == -1) return from_q62((kLog2CQ62[idx] - kQ62One) + l2u);
        return fadd(ufp64_fast{e}, from_q62(kLog2CQ62[idx] + l2u));
    } else {
        int64_t l10u =
            mul_q62(static_cast<int64_t>(static_cast<uint64_t>(ln1p_u) << 6), kLog10EQ62) >> 6;
        if (e == 0) return from_q62(kLog10CQ62[idx] + l10u);
        if (e == -1) return from_q62((kLog10CQ62[idx] - kLog10_2Q62) + l10u);
        return ffma(
            ufp64_fast{e}, ufp64_fast{0x1.34413509f79ffp-2}, from_q62(kLog10CQ62[idx] + l10u)
        );
    }
}

struct dd_pair {
    ufp64_fast hi;
    ufp64_fast lo;
};

// Cold ~100-bit Sterbenz log2(x) path for |x - 1| < 0.0235, keeping pow hot path compact.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE dd_pair log2_dd_near1(ufp64_fast xf) noexcept {
    ufp64_fast u_hi = fsub(xf, ufp64_fast{1.0});
    ufp64_fast z_hi;
    ufp64_fast z_lo;
    exact_mul_pair(u_hi, u_hi, z_hi, z_lo);

    ufp64_fast c3_hi = ufp64_fast{0x1.5555555555555p-2};
    ufp64_fast c3_lo = ufp64_fast{0x1.5555555555555p-56};
    ufp64_fast u3_hi;
    ufp64_fast u3_lo;
    exact_mul_pair(u_hi, z_hi, u3_hi, u3_lo);
    u3_lo = ffma(u_hi, z_lo, u3_lo);
    ufp64_fast t3_hi;
    ufp64_fast t3_lo;
    exact_mul_pair(c3_hi, u3_hi, t3_hi, t3_lo);
    t3_lo = ffma(c3_hi, u3_lo, ffma(c3_lo, u3_hi, t3_lo));

    ufp64_fast tail_q = from_q62(eval_horner_q62(to_q62_lt1(u_hi), kLogPowTailQ62));
    ufp64_fast u5_tail = fmul(fmul(z_hi, u3_hi), tail_q);
    ufp64_fast h_hi = fldexp(z_hi, -1);
    ufp64_fast h_lo = fldexp(z_lo, -1);
    ufp64_fast q_hi = fldexp(fsqr(z_hi), -2);

    ufp64_fast s1_hi;
    ufp64_fast s1_e;
    two_sum_fast(u_hi, -h_hi, s1_hi, s1_e);
    ufp64_fast s2_hi;
    ufp64_fast s2_e;
    two_sum_fast(s1_hi, t3_hi, s2_hi, s2_e);
    ufp64_fast ln_hi;
    ufp64_fast ln_e;
    two_sum_fast(s2_hi, -q_hi, ln_hi, ln_e);
    ufp64_fast ln_lo = fadd(fadd(fadd(s1_e, s2_e), ln_e), fadd(-h_lo, fadd(t3_lo, u5_tail)));

    ufp64_fast inv_ln2_hi = ufp64_fast{0x1.71547652b82fep+0};
    ufp64_fast inv_ln2_lo = ufp64_fast{0x1.777d0ffda0d24p-56};
    ufp64_fast p_hi;
    ufp64_fast p_lo;
    exact_mul_pair(ln_hi, inv_ln2_hi, p_hi, p_lo);
    p_lo = ffma(ln_hi, inv_ln2_lo, ffma(ln_lo, inv_ln2_hi, p_lo));
    ufp64_fast l_hi;
    ufp64_fast l_lo;
    two_sum_fast(p_hi, p_lo, l_hi, l_lo);
    return {l_hi, l_lo};
}

// ~80-bit division-free Q62+Q30 log2(x) for positive finite x, powering pow(x, y) to <= 1 ULP.
FP64_EMU_NODISCARD FP64_EMU_DEVICE dd_pair log2_dd_fast(ufp64_fast xf) noexcept {
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(xf, neg, mag, e);
    auto idx = ((static_cast<uint32_t>(mag >> 53) & 0x7Fu) + 1u) >> 1;
    if (FP64_EMU_UNLIKELY((e == 0 && idx <= 1u) || (e == -1 && idx >= 63u))) {
        return log2_dd_near1(xf);
    }

    auto rj = static_cast<uint64_t>(kInvCQ62[idx]);
    uint64_t prod_lo = mag * rj;
    uint64_t prod_hi = __umul64hi(mag, rj);
    auto u_q62 =
        static_cast<int64_t>(((prod_hi << 4) | (prod_lo >> 60)) - static_cast<uint64_t>(kQ62One));
    auto u_rem30 = static_cast<int64_t>((prod_lo >> 30) & 0x3FFFFFFFULL);
    auto v = static_cast<int64_t>((static_cast<uint64_t>(u_q62) << 6) | (u_rem30 >> 24));
    int64_t p_q62 = eval_horner_q62(u_q62, kLogTailQ62);
    int64_t t74 = mul_q62(mul_q62(v, v), p_q62);
    int64_t ln_hi = u_q62 + (t74 >> 12);
    int64_t ln_lo = u_rem30 + ((t74 & 0xFFFLL) << 18);

    __int128 prod = static_cast<__int128>(ln_hi) * kInvLn2Q61;
    auto l2u_hi = static_cast<int64_t>(prod >> 61);
    int64_t l2u_lo = static_cast<int64_t>((static_cast<uint64_t>(prod) >> 31) & 0x3FFFFFFFULL) +
                     static_cast<int64_t>((static_cast<__int128>(ln_hi) * kInvLn2Rem31) >> 62) +
                     static_cast<int64_t>((static_cast<__int128>(ln_lo) * kInvLn2Q61) >> 61);

    int64_t frac_lo = static_cast<int64_t>(kLog2CLoQ30[idx]) + l2u_lo;
    int64_t frac_hi = kLog2CQ62[idx] + l2u_hi + (frac_lo >> 30);
    frac_lo &= 0x3FFFFFFFLL;

    int64_t l_hi_q50 = static_cast<int64_t>(static_cast<uint64_t>(static_cast<int64_t>(e)) << 50) +
                       (frac_hi >> 12);
    int64_t l_lo_q92 = ((frac_hi & 0xFFFLL) << 30) + frac_lo;
    return {
        detail::unpacked::renorm(l_hi_q50, 0.0f, 13), detail::unpacked::renorm(l_lo_q92, -30.0f, 1)
    };
}

// 0 = non-integer, 1 = odd integer, 2 = even integer (for finite y).
template <typename T>
FP64_EMU_NODISCARD FP64_EMU_DEVICE int int_parity(T y) noexcept {
    if (isnan(y) || isinf(y)) return 0;
    if (trunc(y) != y) return 0;
    T hy = ldexp(y, -1);
    return (trunc(hy) == hy) ? 2 : 1;
}

// --- Trigonometric range reduction (by value, zero local-memory spills) ---

struct trig_red {
    int64_t r_q62;
    ufp64_fast r_small;
    ufp64_fast y_small;
    uint32_t q;
    bool is_small;
    bool neg_x;
};

// Fixed-shift-190 Payne-Hanek range reduction for |x| >= 2^20, covering up to DBL_MAX.
FP64_EMU_NODISCARD FP64_EMU_DEVICE_NOINLINE trig_red payne_hanek(ufp64_fast x_abs) noexcept {
    static constexpr uint64_t kTwoOverPi[21] = {
        0x0000000000000000ULL, 0xa2f9836e4e441529ULL, 0xfc2757d1f534ddc0ULL, 0xdb6295993c439041ULL,
        0xfe5163abdebbc561ULL, 0xb7246e3a424dd2e0ULL, 0x06492eea09d1921cULL, 0xfe1deb1cb129a73eULL,
        0xe88235f52ebb4484ULL, 0xe99c7026b45f7e41ULL, 0x3991d639835339f4ULL, 0x9c845f8bbdf9283bULL,
        0x1ff897ffde05980fULL, 0xef2f118b5a0a6d1fULL, 0x6d367ecf27cb09b7ULL, 0x4f463f669e5fea2dULL,
        0x7527bac7ebe5f17bULL, 0x3d0739f78a5292eaULL, 0x6bfb5fb11f8d5d08ULL, 0x56033046fc7b6babULL,
        0xf0cfbc209af4361dULL,
    };

    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x_abs, neg, mag, e);
    uint64_t sig = mag >> 7;
    if (sig >= (1ULL << 54)) {
        sig >>= 1;
        ++e;
    } else if (sig >= (1ULL << 53)) {
        // Keep exact 53-bit significand when coming from ufp64/ufp64_pure.
        sig >>= 1;
    }

    int32_t start = e + 10;
    int32_t widx = start >> 6;
    auto boff = static_cast<uint32_t>(start & 63);
    uint64_t c0 = kTwoOverPi[widx];
    uint64_t c1 = kTwoOverPi[widx + 1];
    uint64_t c2 = kTwoOverPi[widx + 2];
    if (boff != 0u) {
        uint64_t c3 = kTwoOverPi[widx + 3];
        uint32_t rsh = 64u - boff;
        c0 = (c0 << boff) | (c1 >> rsh);
        c1 = (c1 << boff) | (c2 >> rsh);
        c2 = (c2 << boff) | (c3 >> rsh);
    }

    uint64_t p0 = sig * c2;
    uint64_t carry = __umul64hi(sig, c2);
    uint64_t m1 = sig * c1;
    uint64_t h1 = __umul64hi(sig, c1);
    uint64_t p1 = m1 + carry;
    carry = h1 + static_cast<uint64_t>(p1 < m1);
    uint64_t p2 = sig * c0 + carry;

    auto q = static_cast<uint32_t>(p2 >> 62) & 3u;
    uint64_t f2 = p2 & ((1ULL << 62) - 1ULL);
    uint64_t f1 = p1;
    uint64_t f0 = p0;
    bool neg_r = false;
    if ((f2 & (1ULL << 61)) != 0ULL) {
        q = (q + 1u) & 3u;
        neg_r = true;
        auto b0 = static_cast<uint64_t>(f0 != 0ULL);
        f0 = 0ULL - f0;
        uint64_t t = f1 + b0;
        auto b1 = static_cast<uint64_t>(t != 0ULL);
        f1 = 0ULL - t;
        f2 = (0ULL - (f2 + b1)) & ((1ULL << 62) - 1ULL);
    }

    trig_red out{};
    out.q = q;
    out.neg_x = false;
    if ((f2 | f1 | f0) == 0ULL) {
        out.r_q62 = 0LL;
        out.r_small = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        out.y_small = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
        out.is_small = true;
        return out;
    }

    uint64_t hi64 = 0ULL;
    uint64_t lo64 = 0ULL;
    int32_t exp_f = 0;
    if (f2 != 0ULL) {
        int lz = ptx::clz64(f2);
        if (lz > 0) {
            hi64 = (f2 << lz) | (f1 >> (64 - lz));
            lo64 = (f1 << lz) | (f0 >> (64 - lz));
        } else {
            hi64 = f2;
            lo64 = f1;
        }
        exp_f = 1 - lz;
    } else if (f1 != 0ULL) {
        int lz = ptx::clz64(f1);
        if (lz > 0) {
            hi64 = (f1 << lz) | (f0 >> (64 - lz));
            lo64 = f0 << lz;
        } else {
            hi64 = f1;
            lo64 = f0;
        }
        exp_f = -63 - lz;
    } else {
        int lz = ptx::clz64(f0);
        hi64 = f0 << lz;
        lo64 = 0ULL;
        exp_f = -127 - lz;
    }

    uint64_t top61 = hi64 >> 3;
    ufp64_fast f_hi = ufp64_fast::from_raw(
        static_cast<int64_t>(neg_r ? (0ULL - top61) : top61), ptx::small_to_float(exp_f)
    );
    uint64_t rem64 = ((hi64 & 7ULL) << 61) | (lo64 >> 3);
    ufp64_fast f_lo = ufp64_fast::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (rem64 != 0ULL) {
        int lz2 = ptx::clz64(rem64);
        uint64_t flo_m = (lz2 >= 3) ? (rem64 << (lz2 - 3)) : (rem64 >> (3 - lz2));
        f_lo = ufp64_fast::from_raw(
            static_cast<int64_t>(neg_r ? (0ULL - flo_m) : flo_m),
            ptx::small_to_float(exp_f - 61 - lz2)
        );
    }

    ufp64_fast pio2_hi = ufp64_fast{0x1.921fb54442d18p+0};
    ufp64_fast pio2_lo = ufp64_fast{0x1.1a62633145c07p-54};
    ufp64_fast r_hi;
    ufp64_fast r_e;
    exact_mul_pair(f_hi, pio2_hi, r_hi, r_e);
    ufp64_fast r_lo = fadd(r_e, ffma(f_hi, pio2_lo, fmul(f_lo, pio2_hi)));
    ufp64_fast r = fadd(r_hi, r_lo);
    ufp64_fast y = fadd(fsub(r_hi, r), r_lo);
    out.r_small = r;
    out.y_small = y;
    out.is_small = (r.exp < -4.0f);
    out.r_q62 = out.is_small ? 0LL : to_q62_lt1(r);
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE trig_red trig_reduce_fast(ufp64_fast xf) noexcept {
    if (FP64_EMU_LIKELY(xf.exp < 20.0f)) {
        int32_t k = __float2int_rn(static_cast<float>(xf) * 0.63661977236758138f);
        auto ki = static_cast<int64_t>(k);
        int64_t r_q62 = static_cast<int64_t>(
            to_mod62(xf) - static_cast<uint64_t>(ki) * static_cast<uint64_t>(kPio2Q62) -
            static_cast<uint64_t>((ki * kPio2Rem32) >> 32)
        );
        int64_t ar = (r_q62 < 0LL) ? -r_q62 : r_q62;
        if (FP64_EMU_LIKELY(ar >= (1LL << 58))) {
            return {r_q62, {}, {}, static_cast<uint32_t>(k) & 3u, false, false};
        }
        // Near k*pi/2 cancellation (|r| < 1/16): exact 4-part Cody-Waite in ufp64_fast.
        ufp64_fast kf = ufp64_fast{k};
        ufp64_fast r1 = ffma(kf, ufp64_fast{-0x1.921fb40000000p+0}, xf);
        ufp64_fast r2 = ffma(kf, ufp64_fast{-0x1.4442d00000000p-24}, r1);
        ufp64_fast r3 = ffma(kf, ufp64_fast{-0x1.8469880000000p-48}, r2);
        ufp64_fast neg_p4 = ufp64_fast{-0x1.8cc51701b839ap-72};
        ufp64_fast r = ffma(kf, neg_p4, r3);
        ufp64_fast y = ffma(kf, neg_p4, fsub(r3, r));
        return {0LL, r, y, static_cast<uint32_t>(k) & 3u, true, false};
    }
    trig_red out = payne_hanek(abs(xf));
    out.neg_x = (xf.m < 0LL);
    return out;
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_sin_q62(int64_t r, int64_t z) noexcept {
    int64_t p = eval_horner_q62(z, kSinTailQ62);
    return from_q62(r + mul_q62(mul_q62(r, z), p));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_cos_q62(int64_t z) noexcept {
    int64_t p = eval_horner_q62(z, kCosTailQ62);
    return from_q62(kQ62One - (z >> 1) + mul_q62(mul_q62(z, z), p));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_sin_small(ufp64_fast r, ufp64_fast y) noexcept {
    ufp64_fast z = fsqr(r);
    int64_t p = eval_horner_q62(to_q62_lt1(z), kSinTailQ62);
    return fadd(r, fadd(y, fmul(fmul(r, z), from_q62(p))));
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast eval_cos_small(ufp64_fast r) noexcept {
    int64_t z = to_q62_lt1(fsqr(r));
    return eval_cos_q62(z);
}

FP64_EMU_NODISCARD FP64_EMU_DEVICE ufp64_fast atan_pos_fast(ufp64_fast a) noexcept {
    if (a.exp > 60.0f) return from_q62(kAtanAnchorQ62[3]);

    int id = -1;
    ufp64_fast t;
    ufp64_fast one = ufp64_fast{1.0};
    if (a < ufp64_fast{0.4375}) {
        t = a;
    } else if (a < ufp64_fast{0.6875}) {
        id = 0;
        t = fdiv(fsub(a, ufp64_fast{0.5}), fadd(one, fldexp(a, -1)));
    } else if (a < ufp64_fast{1.1875}) {
        id = 1;
        t = fdiv(fsub(a, one), fadd(a, one));
    } else if (a < ufp64_fast{2.4375}) {
        id = 2;
        t = fdiv(fsub(a, ufp64_fast{1.5}), fadd(one, fadd(a, fldexp(a, -1))));
    } else {
        id = 3;
        t = fdiv(-one, a);
    }

    if (id < 0 && t.exp < -4.0f) {
        ufp64_fast z = fsqr(t);
        int64_t p = eval_horner_q62(to_q62_lt1(z), kAtanCQ62);
        return ffma(fmul(t, z), from_q62(p), t);
    }
    int64_t tq = to_q62_lt1(t);
    int64_t zq = mul_q62(tq, tq);
    int64_t p = eval_horner_q62(zq, kAtanCQ62);
    int64_t res_q = tq + mul_q62(mul_q62(tq, zq), p);
    if (id >= 0) res_q += kAtanAnchorQ62[id];
    return from_q62(res_q);
}

}  // namespace fp64_emu::detail::math

namespace fp64_emu {

template <ufp64_like T>
struct sincos_result {
    T sin;
    T cos;
};

// Natural logarithm using 65-entry Q62 table (zero divisions, <= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T log(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::natural>(detail::math::to_fast(x))
    );
#else
    return T{std::log(static_cast<double>(x))};
#endif
}

// Base-2 logarithm (<= 1 ULP, bit-exact on powers of 2).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T log2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::base2>(detail::math::to_fast(x))
    );
#else
    return T{std::log2(static_cast<double>(x))};
#endif
}

// Base-10 logarithm (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T log10(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x.m < 0LL) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x)) return x;
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::base10>(detail::math::to_fast(x))
    );
#else
    return T{std::log10(static_cast<double>(x))};
#endif
}

// log(1 + x) accurate near zero (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T log1p(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    T neg_one = T{-1.0};
    if (x == neg_one) return T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < neg_one) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    if (isinf(x) || iszero(x) || x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf.exp < -6.0f) {
        int64_t p = detail::math::eval_horner_q62(
            detail::math::to_q62_lt1(xf), detail::math::kLog1pTailQ62
        );
        return detail::math::finish<T>(
            detail::math::ffma(detail::math::fsqr(xf), detail::math::from_q62(p), xf)
        );
    }
    ufp64_fast arg = (xf.exp >= 60.0f) ? xf : detail::math::fadd(ufp64_fast{1.0}, xf);
    return detail::math::finish<T>(
        detail::math::log_core_fast<detail::math::log_base::natural>(arg)
    );
#else
    return T{std::log1p(static_cast<double>(x))};
#endif
}

// Natural exponential via 64-entry Q61 table + degree-5 Q62 polynomial (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T exp(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x > T{709.782712893384}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < T{-745.1332191019412}) {
        return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    }
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    detail::math::exp_parts ep = detail::math::exp_core_q61(detail::math::to_fast(x), 0LL, 0);
    return detail::math::finish<T>(detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k)));
#else
    return T{std::exp(static_cast<double>(x))};
#endif
}

// Base-2 exponential (<= 1 ULP, bit-exact on integer exponents).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T exp2(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (x >= T{1024.0}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x <= T{-1075.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (x.exp < -54.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    ufp64_fast xf = detail::math::to_fast(x);
    int32_t n = __float2int_rn(static_cast<float>(xf) * 64.0f);
    auto d_q62 = static_cast<int64_t>(
        detail::math::to_mod62(xf) - (static_cast<uint64_t>(static_cast<int64_t>(n)) << 56)
    );
    int64_t r_q62 = detail::math::mul_q62(d_q62, detail::math::kLn2Q62);
    detail::math::exp_parts ep = detail::math::exp_eval_r_q62(r_q62, n);
    return detail::math::finish<T>(detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k)));
#else
    return T{std::exp2(static_cast<double>(x))};
#endif
}

// exp(x) - 1 accurate near zero (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T expm1(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (x > T{709.782712893384}) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    if (x < T{-54.0}) return T{-1.0};
    if (x.exp < -54.0f) return x;
    ufp64_fast xf = detail::math::to_fast(x);
    if (xf.exp >= 5.0f && xf >= ufp64_fast{38.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(xf, 0LL, 0);
        return detail::math::finish<T>(
            detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k))
        );
    }
    return detail::math::finish<T>(detail::math::expm1_core_fast(xf));
#else
    return T{std::expm1(static_cast<double>(x))};
#endif
}

// Power x^y with C99 Annex F specials and ~95-bit division-free log2(x) * y (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T pow(T x, T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    T one = T{1.0};
    T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    T nzero = T::from_raw(-detail::unpacked::kOne, -detail::unpacked::kInf);
    T pinf = T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    T ninf = T::from_raw(-detail::unpacked::kOne, detail::unpacked::kInf);
    T nan_v = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);

    if (iszero(y)) return one;
    if (x == one && !signbit(x)) return one;
    if (isnan(x) || isnan(y)) return nan_v;

    if (iszero(x)) {
        int par = detail::math::int_parity(y);
        bool neg_res = signbit(x) && (par == 1);
        if (signbit(y)) return neg_res ? ninf : pinf;
        return neg_res ? nzero : pzero;
    }

    if (isinf(y)) {
        T ax = abs(x);
        if (ax == one) return one;
        if (ax < one) return signbit(y) ? pinf : pzero;
        return signbit(y) ? pzero : pinf;
    }

    if (isinf(x)) {
        int par = detail::math::int_parity(y);
        bool neg_res = signbit(x) && (par == 1);
        if (signbit(y)) return neg_res ? nzero : pzero;
        return neg_res ? ninf : pinf;
    }

    bool neg_res = false;
    if (signbit(x)) {
        int par = detail::math::int_parity(y);
        if (par == 0) return nan_v;
        neg_res = (par == 1);
    }

    if (y == one) return x;
    if (y == T{2.0}) return sqr(x);
    if (y == T{-1.0}) return div(one, x);
    if (y == T{0.5}) return sqrt(abs(x));

    ufp64_fast yf = detail::math::to_fast(y);
    detail::math::dd_pair lp = detail::math::log2_dd_fast(detail::math::to_fast(abs(x)));
    ufp64_fast l_hi = lp.hi;
    ufp64_fast l_lo = lp.lo;
    ufp64_fast p_hi;
    ufp64_fast p_e;
    detail::math::exact_mul_pair(yf, l_hi, p_hi, p_e);
    ufp64_fast p_lo = detail::math::ffma(yf, l_lo, p_e);
    if (p_hi > ufp64_fast{1025.0}) return neg_res ? ninf : pinf;
    if (p_hi < ufp64_fast{-1076.0}) return neg_res ? nzero : pzero;

    int32_t n = __float2int_rn(static_cast<float>(p_hi) * 64.0f);
    ufp64_fast d =
        detail::math::fadd(detail::math::fsub(p_hi, detail::math::fldexp(ufp64_fast{n}, -6)), p_lo);
    int64_t r_q62 = detail::math::mul_q62(detail::math::to_q62_lt1(d), detail::math::kLn2Q62);
    detail::math::exp_parts ep = detail::math::exp_eval_r_q62(r_q62, n);
    ufp64_fast res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    return detail::math::finish<T>(neg_res ? -res : res);
#else
    return T{std::pow(static_cast<double>(x), static_cast<double>(y))};
#endif
}

// Simultaneous sine and cosine, bit-identical to sin(x) and cos(x).
template <ufp64_like T>
FP64_EMU_HD void sincos(T x, T& s, T& c) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        s = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        c = T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
        return;
    }
    if (x.exp < -27.0f) {
        s = x;
        c = T::from_raw(detail::unpacked::kOne, 0.0f);
        return;
    }

    detail::math::trig_red tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast sr;
    ufp64_fast cr;
    if (FP64_EMU_LIKELY(!tr.is_small)) {
        int64_t z = detail::math::mul_q62(tr.r_q62, tr.r_q62);
        sr = detail::math::eval_sin_q62(tr.r_q62, z);
        cr = detail::math::eval_cos_q62(z);
    } else {
        sr = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        cr = detail::math::eval_cos_small(tr.r_small);
    }

    ufp64_fast sf;
    ufp64_fast cf;
    switch (tr.q) {
        case 0u:
            sf = sr;
            cf = cr;
            break;
        case 1u:
            sf = cr;
            cf = -sr;
            break;
        case 2u:
            sf = -sr;
            cf = -cr;
            break;
        default:
            sf = -cr;
            cf = sr;
            break;
    }
    if (tr.neg_x) sf = -sf;
    s = detail::math::finish<T>(sf);
    c = detail::math::finish<T>(cf);
#else
    double d = static_cast<double>(x);
    s = T{std::sin(d)};
    c = T{std::cos(d)};
#endif
}

template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD sincos_result<T> sincos(T x) noexcept {
    sincos_result<T> out{};
    sincos(x, out.sin, out.cos);
    return out;
}

// Sine evaluating only the needed quadrant kernel (bit-identical to sincos(x).sin).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T sin(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

    detail::math::trig_red tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast res;
    if ((tr.q & 1u) == 0u) {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_sin_q62(tr.r_q62, detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        }
    } else {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_cos_q62(detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_cos_small(tr.r_small);
        }
    }
    if ((tr.q & 2u) != 0u) res = -res;
    if (tr.neg_x) res = -res;
    return detail::math::finish<T>(res);
#else
    return T{std::sin(static_cast<double>(x))};
#endif
}

// Cosine evaluating only the needed quadrant kernel (bit-identical to sincos(x).cos).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T cos(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);

    detail::math::trig_red tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast res;
    if ((tr.q & 1u) == 0u) {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_cos_q62(detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_cos_small(tr.r_small);
        }
    } else {
        if (FP64_EMU_LIKELY(!tr.is_small)) {
            res = detail::math::eval_sin_q62(tr.r_q62, detail::math::mul_q62(tr.r_q62, tr.r_q62));
        } else {
            res = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        }
    }
    if (tr.q == 1u || tr.q == 2u) res = -res;
    return detail::math::finish<T>(res);
#else
    return T{std::cos(static_cast<double>(x))};
#endif
}

// Tangent via shared Q62 sin/cos reduction and one 61-bit division (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T tan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isinf(x)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    if (x.exp < -27.0f) return x;

    detail::math::trig_red tr = detail::math::trig_reduce_fast(detail::math::to_fast(x));
    ufp64_fast sr;
    ufp64_fast cr;
    if (FP64_EMU_LIKELY(!tr.is_small)) {
        int64_t z = detail::math::mul_q62(tr.r_q62, tr.r_q62);
        sr = detail::math::eval_sin_q62(tr.r_q62, z);
        cr = detail::math::eval_cos_q62(z);
    } else {
        sr = detail::math::eval_sin_small(tr.r_small, tr.y_small);
        cr = detail::math::eval_cos_small(tr.r_small);
    }
    ufp64_fast res = ((tr.q & 1u) == 0u) ? detail::math::fdiv(sr, cr) : detail::math::fdiv(-cr, sr);
    return detail::math::finish<T>(tr.neg_x ? -res : res);
#else
    return T{std::tan(static_cast<double>(x))};
#endif
}

// Arctangent using 4 anchor intervals and degree-11 Q62 minimax polynomial (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T atan(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    if (isinf(x)) {
        ufp64_fast pio2 = detail::math::from_q62(detail::math::kAtanAnchorQ62[3]);
        return detail::math::finish<T>(signbit(x) ? -pio2 : pio2);
    }
    if (x.exp < -27.0f) return x;
    ufp64_fast res = detail::math::atan_pos_fast(detail::math::to_fast(abs(x)));
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::atan(static_cast<double>(x))};
#endif
}

// Two-argument arctangent with full C99 Annex F special table (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T atan2(T y, T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || isnan(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    T pzero = T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    T nzero = T::from_raw(-detail::unpacked::kOne, -detail::unpacked::kInf);
    ufp64_fast pi = detail::math::from_q62(detail::math::kAtanAnchorQ62[3], 1.0f);
    ufp64_fast pio2 = detail::math::from_q62(detail::math::kAtanAnchorQ62[3]);
    ufp64_fast pio4 = detail::math::from_q62(detail::math::kAtanAnchorQ62[1]);
    ufp64_fast three_pio4 = detail::math::fadd(pio2, pio4);

    bool ny = signbit(y);
    bool nx = signbit(x);
    if (iszero(y)) {
        if (nx) return detail::math::finish<T>(ny ? -pi : pi);
        return ny ? nzero : pzero;
    }
    if (iszero(x)) return detail::math::finish<T>(ny ? -pio2 : pio2);
    if (isinf(x)) {
        if (isinf(y)) {
            ufp64_fast ang = nx ? three_pio4 : pio4;
            return detail::math::finish<T>(ny ? -ang : ang);
        }
        if (nx) return detail::math::finish<T>(ny ? -pi : pi);
        return ny ? nzero : pzero;
    }
    if (isinf(y)) return detail::math::finish<T>(ny ? -pio2 : pio2);

    ufp64_fast ay = detail::math::to_fast(abs(y));
    ufp64_fast ax = detail::math::to_fast(abs(x));
    float diff_e = ay.exp - ax.exp;
    if (diff_e > 60.0f) return detail::math::finish<T>(ny ? -pio2 : pio2);
    if (diff_e < -60.0f) {
        if (!nx) {
            ufp64_fast ratio = detail::math::fdiv(ay, ax);
            return detail::math::finish<T>(ny ? -ratio : ratio);
        }
        return detail::math::finish<T>(ny ? -pi : pi);
    }

    ufp64_fast z = detail::math::atan_pos_fast(detail::math::fdiv(ay, ax));
    if (nx) z = detail::math::fsub(pi, z);
    return detail::math::finish<T>(ny ? -z : z);
#else
    return T{std::atan2(static_cast<double>(y), static_cast<double>(x))};
#endif
}

// Overflow/underflow-free Euclidean hypotenuse via 128-bit integer sum of squares (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T hypot(T x, T y) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isinf(x) || isinf(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    }
    if (isnan(x) || isnan(y)) {
        return T::from_raw(detail::unpacked::kOne, detail::unpacked::kNaN);
    }
    T a = abs(x);
    T b = abs(y);
    if (a < b) {
        T tmp = a;
        a = b;
        b = tmp;
    }
    if (iszero(a)) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);
    if (iszero(b)) return a;
    if ((a.exp - b.exp) > 60.0f) return a;

    bool neg = false;
    uint64_t ma = 0ULL;
    uint64_t mb = 0ULL;
    int32_t ea = 0;
    int32_t eb = 0;
    detail::unpacked::normalize_60(a, neg, ma, ea);
    detail::unpacked::normalize_60(b, neg, mb, eb);
    uint64_t ua2 = ma << 2;
    uint64_t ub2 = (mb << 2) >> static_cast<uint32_t>(ea - eb);
    uint64_t s = __umul64hi(ua2, ua2) + __umul64hi(ub2, ub2);
    ufp64_fast r = detail::math::fsqrt(detail::unpacked::renorm(static_cast<int64_t>(s), 0.0f, 3));
    return detail::math::finish<T>(detail::math::fldexp(r, ea));
#else
    return T{std::hypot(static_cast<double>(x), static_cast<double>(y))};
#endif
}

// Cube root via FP32 seed and one 61-bit Halley step (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T cbrt(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    bool neg = false;
    uint64_t mag = 0ULL;
    int32_t e = 0;
    detail::unpacked::normalize_60(x, neg, mag, e);
    int32_t q = e / 3;
    int32_t rem = e - 3 * q;
    if (rem < 0) {
        --q;
        rem += 3;
    }
    ufp64_fast u = ufp64_fast::from_raw(static_cast<int64_t>(mag), static_cast<float>(rem));
    uint32_t uf_bits =
        (static_cast<uint32_t>(127 + rem) << 23) | (static_cast<uint32_t>(mag >> 37) & 0x7FFFFFu);
    ufp64_fast y = ufp64_fast{detail::ptx::ex2_approx_f32(
        detail::ptx::lg2_approx_f32(__uint_as_float(uf_bits)) * 0.3333333432674408f
    )};
    ufp64_fast y3 = detail::math::fmul(detail::math::fsqr(y), y);
    y = detail::math::fmul(
        y,
        detail::math::fdiv(
            detail::math::fadd(y3, detail::math::fldexp(u, 1)),
            detail::math::fadd(detail::math::fldexp(y3, 1), u)
        )
    );
    ufp64_fast res = detail::math::fldexp(y, q);
    return detail::math::finish<T>(neg ? -res : res);
#else
    return T{std::cbrt(static_cast<double>(x))};
#endif
}

// Hyperbolic sine via direct Q62 odd polynomial on |x| < 1 and table exp for |x| >= 1 (<= 1 ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T sinh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x) || isinf(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    ufp64_fast res;
    if (ax.exp < 0.0f) {
        if (ax.exp < -4.0f) {
            ufp64_fast z = detail::math::fsqr(ax);
            int64_t p = detail::math::eval_horner_q62(
                detail::math::to_q62_lt1(z), detail::math::kSinhTailQ62
            );
            res = detail::math::ffma(detail::math::fmul(ax, z), detail::math::from_q62(p), ax);
        } else {
            int64_t xq = detail::math::to_q62_lt1(ax);
            int64_t zq = detail::math::mul_q62(xq, xq);
            int64_t p = detail::math::eval_horner_q62(zq, detail::math::kSinhTailQ62);
            res = detail::math::from_q62(
                xq + detail::math::mul_q62(detail::math::mul_q62(xq, zq), p)
            );
        }
    } else if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        res = detail::math::fldexp(detail::math::fsub(e, detail::math::frcp(e)), -1);
    } else if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        res = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
    } else {
        return T::from_raw(
            signbit(x) ? -detail::unpacked::kOne : detail::unpacked::kOne, detail::unpacked::kInf
        );
    }
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::sinh(static_cast<double>(x))};
#endif
}

// Hyperbolic cosine via direct Q62 even polynomial on |x| < 1 and table exp for |x| >= 1 (<= 1
// ULP).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T cosh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x)) return x;
    if (isinf(x)) return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (ax.exp < 0.0f) {
        int64_t zq = detail::math::to_q62_lt1(detail::math::fsqr(ax));
        int64_t p = detail::math::eval_horner_q62(zq, detail::math::kCoshTailQ62);
        return detail::math::finish<T>(
            detail::math::from_q62(detail::math::kQ62One + detail::math::mul_q62(zq, p))
        );
    }
    if (ax < ufp64_fast{22.0}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, 0);
        ufp64_fast e = detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k));
        return detail::math::finish<T>(
            detail::math::fldexp(detail::math::fadd(e, detail::math::frcp(e)), -1)
        );
    }
    if (ax <= ufp64_fast{710.4758600739439}) {
        detail::math::exp_parts ep = detail::math::exp_core_q61(ax, 0LL, -1);
        return detail::math::finish<T>(
            detail::math::from_q61(ep.val_q61, static_cast<float>(ep.k))
        );
    }
    return T::from_raw(detail::unpacked::kOne, detail::unpacked::kInf);
#else
    return T{std::cosh(static_cast<double>(x))};
#endif
}

// Hyperbolic tangent via Q62 small-|x| polynomial or single-division expm1(2|x|)/(expm1(2|x|)+2).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T tanh(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    if (isnan(x) || iszero(x)) return x;
    ufp64_fast ax = detail::math::to_fast(abs(x));
    if (ax.exp < -27.0f) return x;
    ufp64_fast res;
    if (isinf(x) || ax >= ufp64_fast{22.0}) {
        res = ufp64_fast::from_raw(detail::unpacked::kOne, 0.0f);
    } else if (ax.exp < -6.0f) {
        ufp64_fast z = detail::math::fsqr(ax);
        int64_t p =
            detail::math::eval_horner_q62(detail::math::to_q62_lt1(z), detail::math::kTanhTailQ62);
        res = detail::math::ffma(detail::math::fmul(ax, z), detail::math::from_q62(p), ax);
    } else {
        ufp64_fast t = detail::math::expm1_core_fast(detail::math::fldexp(ax, 1));
        res = detail::math::fdiv(t, detail::math::fadd(t, ufp64_fast{2.0}));
    }
    return detail::math::finish<T>(signbit(x) ? -res : res);
#else
    return T{std::tanh(static_cast<double>(x))};
#endif
}

// Complementary error function across 5 minimax regions (<= 1 ULP including subnormal tail).
template <ufp64_like T>
FP64_EMU_NODISCARD FP64_EMU_HD T erfc(T x) noexcept {
#if FP64_EMU_IS_DEVICE_CODE
    static constexpr double kP3[8] = {
        -0x1.20dd738389183p-2,
        -0x1.48795f428cb63p+2,
        -0x1.fe9186baff1a3p+4,
        -0x1.507a5c291db09p+6,
        -0x1.7d35775b4e83bp+6,
        -0x1.4dc883a936e35p+5,
        -0x1.4810356b9efa1p+2,
        -0x1.2e866ded2c806p-6,
    };
    static constexpr double kQ3[8] = {
        1.0,
        0x1.3b1a3ddb9ea9cp+4,
        0x1.15d26930c9862p+7,
        0x1.bdd45d26f6573p+8,
        0x1.56992d68bd4afp+9,
        0x1.e6d7ab85e7544p+8,
        0x1.192c686cce4f3p+7,
        0x1.75c15a165b0c4p+3,
    };
    static constexpr double kP4[7] = {
        -0x1.20dd750415058p-2,
        -0x1.c8f21a7eb43a1p+2,
        -0x1.ed38315dddf9fp+5,
        -0x1.b7bfa26c913b4p+7,
        -0x1.34ee487124888p+8,
        -0x1.00c52c90d6b4dp+7,
        -0x1.4cf850f3a56aap+1,
    };
    static constexpr double kQ4[7] = {
        1.0,
        0x1.acf5251e1ad43p+4,
        0x1.fe08b13b65286p+7,
        0x1.0ca30b1396bbbp+10,
        0x1.fedd3e0baae1fp+10,
        0x1.8acbab5517942p+10,
        0x1.6373bfa5f67e9p+8,
    };
    static constexpr double kP5[6] = {
        -0x1.20dd750429b6dp-2,
        -0x1.ea7ee0a2a36dap+2,
        -0x1.0d064931a3e3fp+6,
        -0x1.b5d6c0c4ae4fdp+7,
        -0x1.ae418d8a8a67bp+7,
        -0x1.cf696cf839000p+3,
    };
    static constexpr double kQ5[6] = {
        1.0,
        0x1.cab0bf6dceb64p+4,
        0x1.15ab45978cd93p+8,
        0x1.128b0516811aep+10,
        0x1.a5742fdcb8f5bp+10,
        0x1.70f9a6a2fca25p+9,
    };

    if (isnan(x)) return x;
    if (iszero(x)) return T::from_raw(detail::unpacked::kOne, 0.0f);
    if (x <= T{-6.0}) return T{2.0};
    if (x >= T{28.0}) return T::from_raw(detail::unpacked::kOne, -detail::unpacked::kInf);

    ufp64_fast xf = detail::math::to_fast(x);
    ufp64_fast af = abs(xf);
    if (af <= ufp64_fast{0.84375}) {
        int64_t xq = detail::math::to_q62_lt1(xf);
        int64_t zq = detail::math::mul_q62(xq, xq);
        int64_t rq = detail::math::eval_horner_q62(zq, detail::math::kErfcP1Q62);
        return detail::math::finish<T>(
            detail::math::from_q62(detail::math::kQ62One - xq - detail::math::mul_q62(xq, rq))
        );
    }
    if (af <= ufp64_fast{1.25}) {
        int64_t dq =
            detail::math::to_q62_lt1(detail::math::fsub(af, ufp64_fast{0x1.0c00000000000p+0}));
        ufp64_fast val =
            detail::math::from_q62(detail::math::eval_horner_q62(dq, detail::math::kErfcP2Q62));
        return detail::math::finish<T>(signbit(x) ? detail::math::fsub(ufp64_fast{2.0}, val) : val);
    }

    ufp64_fast s = detail::math::frcp(detail::math::fsqr(af));
    ufp64_fast corr;
    if (af <= ufp64_fast{2.5}) {
        corr = detail::math::fmul(
            s,
            detail::math::fdiv(
                detail::math::eval_horner_fast(s, kP3), detail::math::eval_horner_fast(s, kQ3)
            )
        );
    } else if (af <= ufp64_fast{6.0}) {
        corr = detail::math::fmul(
            s,
            detail::math::fdiv(
                detail::math::eval_horner_fast(s, kP4), detail::math::eval_horner_fast(s, kQ4)
            )
        );
    } else {
        corr = detail::math::fmul(
            s,
            detail::math::fdiv(
                detail::math::eval_horner_fast(s, kP5), detail::math::eval_horner_fast(s, kQ5)
            )
        );
    }
    ufp64_fast g = detail::math::fadd(ufp64_fast{0x1.20dd750429b6dp-1}, corr);
    ufp64_fast a2_hi;
    ufp64_fast a2_lo;
    detail::math::exact_mul_pair(af, af, a2_hi, a2_lo);
    int64_t lo_q62 = detail::math::to_q62_lt1(-a2_lo);
    detail::math::exp_parts ep = detail::math::exp_core_q61(-a2_hi, lo_q62, 0);
    ufp64_fast y = detail::math::from_q61(ep.val_q61);
    ufp64_fast val = detail::math::fldexp(detail::math::fdiv(detail::math::fmul(g, y), af), ep.k);
    return detail::math::finish<T>(signbit(x) ? detail::math::fsub(ufp64_fast{2.0}, val) : val);
#else
    return T{std::erfc(static_cast<double>(x))};
#endif
}

}  // namespace fp64_emu

#ifndef FP64_EMU_DETAIL_MATH_CR_CUH
    #include "detail/math/cr.cuh"
#endif
#ifndef FP64_EMU_DETAIL_MATH_EXTRA_CUH
    #include "detail/math/extra.cuh"
#endif

#endif  // FP64_EMU_MATH_CUH
