var pi, LAM1, rk, I, utilz,  omegabare, RK, NE, LAMZ, C, wN, 
L, K, R, PP, Wstar, Fp, Fpw, Y, AME,
nnup, muupsilon, ggg, muzstar, gamma, sigomee, zetc, zeti, kk, QK, 
credit_spreadV,
SUBLPDCISTQNQobs,	
gdpobs,
consumptionobs,	
investobs,	
creditspreadobs,
externobs,
govobs,		
netwobs,	
inflationobs, interestob;

varexo e1, e3, e4, e5, e6, e7 ,e8, e9, e10, e13, eps_survey; 


parameters pi_pSS, LAM1SS, rkSS, ISS, utilzSS, omegabareSS, RKSS, NESS, LAMZSS,CSS,wNSS,
LSS, KSS, RSS, PPSS, WstarSS, FpSS, FpwSS, YZSS, AMESS,  
nnup_pSS, pitarget_pSS, muupsilon_pSS, gggSS, muzstar_pSS, gamma_pSS, sigomeeSS, zetc_pSS, zeti_pSS, kk_pSS, gamnewSS, QKSS,
rhonnup, rhomuupsilon, rhoggg, rhomuzstar, rhogamma, rhosigomee, rhozetc, rhozeti, rhokk, rhogamnew,
std1_nnup, std1_muupsilon, std1_ggg, std1_muzstar, std1_gamma,  std1_sigomee, std1_zetc, std1_zeti, std1_kk, std1_gamnew, std1Nepsilonmonetary,
nnulSS, ssiglSS, bbetaSS, zetalSS, bbSS, 
psilSS, iota_muSS, iota_wSS, mueSS, sigaaSS, ssiiSS, 
uupsilonSS, aalphaSS, ddeltaSS, zetapSS, iota_pSS, nngSS, 
ttaucSS, ttaulSS, ttaukSS, ttaoutaxSS, alphpiSS, alphdeySS, rhopSS, PHISS, pitildepSS, weSS, bigthetaSS, 
beta_estimated, credit_spread;



load ss_model_RM.mat;

beta_estimated = 1;
aalphaSS= 0.400000000000000;
alphdeySS= 0.310000000000000;
alphpiSS= 1.817000000000000;
AMESS= 0.492226357816332;
bbetaSS= 0.996600000000000;
bbSS= 0.630000000000000;
bigthetaSS= 0.100000000000000;
CSS= 0.176545571751883;
ddeltaSS= 0.025000000000000;
FpSS= 5.675918219522266;
FpwSS= 2.053757293641260;
gamma_pSS= 1;
gamnewSS= 0.976200000000000;
gggSS= 0.062850714919478;
iota_muSS= 0.917000000000000;
iota_pSS= 0.159000000000000;
iota_wSS= 0.285000000000000;
ISS= 0.069714018867888;
kk_pSS= 1;
KSS= 2.186365065378946;
LAM1SS= 0.833333333333333;
LAMZSS= 5.425462266287110;
LSS= 0.121134195838056;
mueSS= 0.940000000000000;
muupsilon_pSS= 1;
muzstar_pSS= 1.003600000000000;
NESS= 1.689573308093868;
nngSS= 0.200000000000000;
nnulSS= 1.050000000000000;
nnup_pSS= 1.200000000000000;
omegabareSS= 0.224979135171224;
PHISS= 0.070000000000000;
pi_pSS= 1.005654643284177;
pitarget_pSS= 1.005654643284177;
pitildepSS= 1.005654643284177;
PPSS= 1;
psilSS= 51.418030802360790;
QKSS= 0.999984643329382;
rhogamma= 0.616000000000000;
rhogamnew= 0.798000000000000;
rhoggg= 0.730000000000000;
rhokk= 0.807000000000000;
rhomuupsilon= 0.783000000000000;
rhomuzstar= 0.266000000000000;
rhonnup= 0.427000000000000;
rhopSS= 0.877000000000000;
rhosigomee= 0.522000000000000;
rhozetc= 0.721000000000000;
rhozeti= 0.634000000000000;
rkSS= 0.059000000000000;
RKSS= 0.025299592915429;
RSS= 0.012718242022878;
sigaaSS= 1;
sigomeeSS= 0.489897948556636;
ssiglSS= 1;
ssiiSS= 5;
std1_gamma= 0.030000000000000;
std1_gamnew= 0.024000000000000;
std1_ggg= 0.021000000000000;
std1_kk= 0.090000000000000;
std1_muupsilon= 0.013000000000000;
std1_muzstar= 0.005000000000000;
std1_nnup= 0.042000000000000;
std1_sigomee= 0.060000000000000;
std1_zetc= 0.090000000000000;
std1_zeti= 0.090000000000000;
std1Nepsilonmonetary= 0.520000000000000;
ttaoutaxSS= 1;
ttaucSS= 0.050000000000000;
ttaukSS= 0.320000000000000;
ttaulSS= 0.240000000000000;
utilzSS= 1;
uupsilonSS= 1.003500000000000;
weSS= 0.009000000000000;
wNSS= 1.586065651977822;
WstarSS= 1;
YZSS= 0.314253574597392;
zetalSS= 0.771000000000000;
zetapSS= 0.702000000000000;
zetc_pSS= 1;
zeti_pSS= 1;
credit_spread = RKSS -RSS;  

model;

-LAM1+((1-aalphaSS)^(aalphaSS-1)*aalphaSS^(-aalphaSS))*((rk)^aalphaSS)*((wN)^(1-aalphaSS))/gamma;
rk/( aalphaSS*gamma*( (uupsilonSS*muzstar*( L*(Wstar^(nnulSS/(nnulSS-1)) ) )/(utilz*K(-1)))^(1-aalphaSS) ) )-LAM1;


PP - ((1-zetapSS)*( ( ( (1 - zetapSS*(( (pitarget_pSS^iota_pSS) * (pi(-1)^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi)^(1/(1-nnup)) ) / (1-zetapSS) ) ) ^nnup ) + zetapSS*(((( (pitarget_pSS^iota_pSS) * (pi(-1)^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi)* PP(-1))^( nnup / (1-nnup) )) )^(1/( nnup / (1-nnup) ));
LAMZ*( (PP^(nnup/(nnup-1))) * ( gamma * ( (utilz*K(-1)/(muzstar*uupsilonSS))^aalphaSS ) * ( ( L*(Wstar^(nnulSS/(nnulSS-1)) ) )^(1-aalphaSS) ) - PHISS ) ) + ( (( (pitarget_pSS^iota_pSS) * (pi^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi(+1)) ^ (1/(1-nnup(+1))) ) * bbetaSS * zetapSS * Fp(+1) - Fp;
nnup*LAMZ*( (PP^(nnup/(nnup-1))) * ( gamma * ( (utilz*K(-1)/(muzstar*uupsilonSS))^aalphaSS ) * ( ( L*(Wstar^(nnulSS/(nnulSS-1)) ) )^(1-aalphaSS) ) - PHISS ) )*LAM1 + bbetaSS * zetapSS *  ( (( (pitarget_pSS^iota_pSS) * (pi^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi(+1)) ^ (nnup(+1)/(1-nnup(+1))) ) * ( Fp(+1)* (( ( (1 - zetapSS*(( (pitarget_pSS^iota_pSS) * (pi^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi(+1))^(1/(1-nnup(+1))) ) / (1-zetapSS) ) )^(1-nnup(+1))) ) - ( Fp* (( ( (1 - zetapSS*(( (pitarget_pSS^iota_pSS) * (pi(-1)^(1-iota_pSS)) * pitildepSS^(1-iota_pSS-(1-iota_pSS)) )/pi)^(1/(1-nnup)) ) / (1-zetapSS) ) )^(1-nnup)) );


Y -(PP^(nnup/(nnup-1)))*(gamma*(utilz*K(-1)/(muzstar*uupsilonSS))^(aalphaSS)*(( L*(Wstar)^(nnulSS/(nnulSS-1)) )^(1-aalphaSS))-PHISS);


0 = LAMZ*QK*(1-((exp(sqrt(ssiiSS/2)*(zeti*muzstar*uupsilonSS*I/I(-1)-muzstar_pSS*uupsilonSS))   + exp(sqrt(ssiiSS/2)*(zeti*muzstar*uupsilonSS*I/I(-1)-muzstar_pSS*uupsilonSS))-2))-(zeti*uupsilonSS*muzstar*I/I(-1))*((sqrt(ssiiSS/2)*(exp(sqrt(ssiiSS/2)*(zeti*muzstar*uupsilonSS*I/I(-1)-muzstar_pSS*uupsilonSS)) - exp(-sqrt(ssiiSS/2)*(zeti*muzstar*uupsilonSS*I/I(-1)-muzstar_pSS*uupsilonSS))))) ) - (LAMZ/muupsilon) 
+(bbetaSS*LAMZ(+1)*QK(+1)*((exp(sqrt(ssiiSS/2)*(zeti(+1)*muzstar(+1)*uupsilonSS*I(+1)/I-muzstar_pSS*uupsilonSS))  - exp(-sqrt(ssiiSS/2)*(zeti(+1)*muzstar(+1)*uupsilonSS*I(+1)/I-muzstar_pSS*uupsilonSS))))*(zeti(+1)*muzstar(+1)*uupsilonSS*I(+1)/I)^(2))/(muzstar(+1)*uupsilonSS); 


K - (1-ddeltaSS)*(K(-1)/(muzstar*uupsilonSS))-(1 - (exp((sqrt(ssiiSS/2))*((zeti*I*muzstar*uupsilonSS/I(-1))-muzstar_pSS*uupsilonSS))   + exp(-(sqrt(ssiiSS/2))*((zeti*I*muzstar*uupsilonSS/I(-1))-muzstar_pSS*uupsilonSS))-2))*I;


rk - ttaoutaxSS*rkSS*exp(sigaaSS*(utilz-1)); 

RK - (( ((1-ttaukSS)*(utilz *rk)+(1-ddeltaSS)*QK)*pi )/(uupsilonSS*QK(-1))  +ttaukSS*ddeltaSS -1);


  (  1-  normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee )-sigomee) -  (  ( normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee )-sigomee)+omegabare(+1)*(1-normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee ))) ) -   normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee )-sigomee)    )  )  *( (1+RK(+1))/(1+R) )+ (    ( ( omegabare(+1)*( normpdf((log(omegabare(+1))+sigomee^2/2)/sigomee)/omegabare(+1)/sigomee ) + ( (1-( normcdf((log(omegabare(+1))+sigomee^2/2)/sigomee) )) - omegabare(+1)*( normpdf((log(omegabare(+1))+sigomee^2/2)/sigomee)/omegabare(+1)/sigomee )) )/(  (1-( normcdf((log(omegabare(+1))+sigomee^2/2)/sigomee) )-mueSS*omegabare(+1)*( normpdf((log(omegabare(+1))+sigomee^2/2)/sigomee)/omegabare(+1)/sigomee )))  )    )*(( (1+RK(+1))/(1+R) )*( (1-mueSS)*normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee )-sigomee)+omegabare(+1)*(1-normcdf(( (log(omegabare(+1))+sigomee^2/2)/sigomee ))) )-1);


(QK(-1)*K(-1)*(1+RK)*(kk(-1))*( (1-mueSS)*normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) )-sigomee(-1))+omegabare*(1-normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) ))) )/(NE(-1)*(1+R(-1))))-(QK(-1)*K(-1)/NE(-1))+1;


QK*K*(1+RK)*(kk) - (1+R)*AME;

-NE + (gamnewSS/(muzstar*pi))*(RK-R(-1)-( (normcdf(((log(omegabare) + sigomee(-1)^2 / 2) / sigomee(-1)) - sigomee(-1))+ omegabare*(1-normcdf(((log(omegabare) + sigomee(-1)^2 / 2) / sigomee(-1) ))) )-( (1-kk*mueSS)*normcdf(( (log(omegabare) + sigomee(-1)^2 / 2)/sigomee(-1))- sigomee(-1)) + omegabare*(1-normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) ))) ))*(1+RK))*QK(-1)*K(-1)+weSS+gamnewSS*(1+R(-1))*NE(-1)/(muzstar*pi);

 
(1+ttaucSS)* LAMZ-(zetc*muzstar/(C*muzstar-bbSS*C(-1)))+bbSS*bbetaSS*zetc(+1)/(C(+1)*muzstar(+1)-bbSS*C);


Wstar- ( ((1-zetalSS)*( ( (1 - zetalSS * ( ( (( (pitarget_pSS^iota_wSS) * (pi(-1)^(1-iota_wSS)) * (pitildepSS^(1-iota_wSS-(1-iota_wSS))) )/( pi*muzstar*wN/wN(-1) )) * (muzstar_pSS^(1-iota_muSS)) * (muzstar^iota_muSS) ) ^ (1/(1-nnulSS)) ) ) / (1-zetalSS) ) ^ nnulSS ) + zetalSS*( (( (( (pitarget_pSS^iota_wSS) * (pi(-1)^(1-iota_wSS)) * (pitildepSS^(1-iota_wSS-(1-iota_wSS))) )/( pi*muzstar*wN/wN(-1) )) * (muzstar_pSS^(1-iota_muSS)) * (muzstar^iota_muSS) )*Wstar(-1))^( nnulSS/(1-nnulSS) ) ) )^(1/( nnulSS/(1-nnulSS) )) );
((Wstar^(nnulSS/(nnulSS-1)))*L*(1-ttaulSS)*LAMZ/nnulSS) + bbetaSS * zetalSS * (muzstar_pSS^((1-iota_muSS)/(1-nnulSS))) * ( (( (pitarget_pSS^iota_muSS) * (pi^(1-iota_muSS)) * (pitildepSS^(1-iota_muSS-(1-iota_muSS))) )^(1/(1-nnulSS))) / pi(+1) ) * ( (1/( pi(+1)*muzstar(+1)*wN(+1)/wN )) ^ (nnulSS/(1-nnulSS)) ) * (muzstar(+1)^(iota_muSS/(1-nnulSS)-1)) * Fpw(+1) - Fpw;
zetc *((Wstar^(nnulSS/(nnulSS-1))*L)^(1+ssiglSS)) + bbetaSS*zetalSS * (( (( (pitarget_pSS^iota_wSS) * (pi^(1-iota_wSS)) * (pitildepSS^(1-iota_wSS-(1-iota_wSS))) )/( pi(+1)*muzstar(+1)*wN(+1)/wN )) * (muzstar_pSS^(1-iota_muSS)) * (muzstar(+1)^iota_muSS) )  ^ (nnulSS*(1+ssiglSS)/(1-nnulSS))) * ( ( ( (1 - zetalSS * ( ( (( (pitarget_pSS^iota_wSS) * (pi^(1-iota_wSS)) * (pitildepSS^(1-iota_wSS-(1-iota_wSS))) )/( pi(+1)*muzstar(+1)*wN(+1)/wN )) * (muzstar_pSS^(1-iota_muSS)) * (muzstar(+1)^iota_muSS) ) ^ (1/(1-nnulSS)) ) ) / (1-zetalSS) ) ^ (1-nnulSS*(1+ssiglSS)) ) * wN(+1) * Fpw(+1)/psilSS ) - ( ( ( (1 - zetalSS * ( ( (( (pitarget_pSS^iota_wSS) * (pi(-1)^(1-iota_wSS)) * (pitildepSS^(1-iota_wSS-(1-iota_wSS))) )/( pi*muzstar*wN/wN(-1) )) * (muzstar_pSS^(1-iota_muSS)) * (muzstar^iota_muSS) ) ^ (1/(1-nnulSS)) ) ) / (1-zetalSS) )   ^ (1-nnulSS*(1+ssiglSS)) ) * wN   * Fpw/psilSS );


-LAMZ + (bbetaSS*LAMZ(+1)/(muzstar(+1)*pi(+1)))*(1+R);

log(R)-log(RSS) - rhopSS*(log(R(-1)) -log(RSS)) -(1/RSS)*(1-rhopSS)*pi_pSS*( log(pitarget_pSS) -log(pi_pSS) ) - (1/RSS)*(1-rhopSS)*alphpiSS*pi_pSS*(log(pi(+1)) - log(pitarget_pSS)) - (1/(4*RSS))*(1-rhopSS)*alphdeySS*( CSS/( (CSS+ISS)/(1-nngSS) )*log(C)+ISS/( (CSS+ISS)/(1-nngSS) )*log(I)-ISS/( (CSS+ISS)/(1-nngSS) )*log(muupsilon)+gggSS/( (CSS+ISS)/(1-nngSS) )*log(ggg)  - (CSS/( (CSS+ISS)/(1-nngSS) )*log(CSS)+ISS/( (CSS+ISS)/(1-nngSS) )*log(ISS)+gggSS/( (CSS+ISS)/(1-nngSS) )*log(gggSS)) )  - (1/(400*RSS))*(e13) ;


((PP^(nnup/(nnup-1))) * ( gamma * ( (utilz(-1)*K(-1)/(muzstar*uupsilonSS))^aalphaSS ) * ( ( L*(Wstar ^ (nnulSS/(nnulSS-1)) ) )^(1-aalphaSS) ) - PHISS ) )-ggg-C-I/muupsilon-ttaoutaxSS*( rkSS*(exp(sigaaSS*(utilz-1))-1)/sigaaSS )*K(-1)/(muzstar*uupsilonSS)-( ( ( normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) )-sigomee(-1))+omegabare*(1-normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) ))) )-( (1-kk*mueSS)*normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) )-sigomee(-1))+omegabare*(1-normcdf(( (log(omegabare)+sigomee(-1)^2/2)/sigomee(-1) ))) ) )*(1+RK)*QK(-1)*K(-1)/(muzstar*pi) )- bigthetaSS*(1-gamnewSS)*(NE-weSS)/gamnewSS;


credit_spreadV = RK-RSS;



nnup  =  nnup_pSS*(1+e1) + rhonnup*(nnup(-1)-nnup_pSS);

muupsilon = muupsilon_pSS*(1+e3) + rhomuupsilon*(muupsilon(-1)-muupsilon_pSS);
ggg   =  gggSS*(1+e4) + rhoggg*(ggg(-1)- gggSS);
muzstar = muzstar_pSS*(1+e5)+ rhomuzstar*(muzstar(-1) -muzstar_pSS);
gamma =  gamma_pSS*(1+e6)+ rhogamma*(gamma(-1)- gamma_pSS);
sigomee = sigomeeSS*(1+e7) + rhosigomee*(sigomee(-1)-sigomeeSS);

zetc = zetc_pSS*(1+e8) + rhozetc*(zetc(-1)-zetc_pSS); 
zeti = zeti_pSS*(1+e9) + rhozeti*(zeti(-1)-zeti_pSS) ;
kk   = kk_pSS*(1+e10) + rhokk*(kk(-1)-kk_pSS);



gdpobs         = (C + I / muupsilon + ggg) / (C(-1) + I(-1) / muupsilon(-1) + ggg(-1)) * muzstar / muzstar_pSS -1;

consumptionobs = C / C(-1) * muzstar / muzstar_pSS -1;

investobs  =  I / I(-1) * muzstar / muzstar_pSS -1;


externobs = (QK*K - NE)/(QK(-1)*K(-1)-NE(-1))*muzstar/muzstar_pSS -1 ; 

netwobs = NE / NE(-1) - 1;

creditspreadobs = 4*(RK - R) ;   

govobs=  ggg / ggg(-1) - 1; 

SUBLPDCISTQNQobs =    beta_estimated * (kk - kk(-1)) + eps_survey; 


inflationobs = log(pi) ;   

interestob = log(R) ;         
end;


shocks;
var e1;   stderr std1_nnup ; 
var e3;   stderr std1_muupsilon  ;   
var e4;   stderr std1_ggg  ; 
var e5;   stderr std1_muzstar ; 
var e6;   stderr std1_gamma ; 
var e7;   stderr std1_sigomee ; 
var e8;   stderr std1_zetc ; 
var e9;   stderr std1_zeti ; 
var e10;  stderr std1_kk ; 
var e13;  stderr std1Nepsilonmonetary; 
var eps_survey; stderr 0.005;   
end;


initval;

pi =pi_pSS;
LAM1 =LAM1SS;
rk =rkSS;
I =ISS;
utilz=utilzSS; 
omegabare =omegabareSS;
RK =RKSS;
NE =NESS;
LAMZ =LAMZSS;
C =CSS;
wN = wNSS;
L=LSS; 
K =KSS;
R =RSS;
PP =PPSS;
Wstar =WstarSS;
Fp =FpSS;
Fpw =FpwSS;
AME =AMESS;
Y= YZSS;
nnup= nnup_pSS;
muupsilon = muupsilon_pSS;
ggg = gggSS;
muzstar =muzstar_pSS;
gamma = gamma_pSS;
sigomee =sigomeeSS;
zetc =zetc_pSS;
zeti =zeti_pSS;
kk =kk_pSS;
QK = QKSS;
credit_spreadV = credit_spread;
end;





options_.solve_algo = 0;
options_.solve_tolf  = 1e-6;
options_.solve_tolx  = 1e-6;

steady(solve_algo=4, maxit=200);

check;
model_diagnostics;
resid(1);



steady;
check;
model_diagnostics;



varobs gdpobs, consumptionobs, investobs, externobs, 
netwobs, govobs, creditspreadobs, SUBLPDCISTQNQobs,inflationobs, interestob;








estimated_params_init(use_calibration);
end;




estimated_params;
rhonnup, BETA_PDF,0.5,0.03;       
rhomuupsilon, BETA_PDF, 0.85, 0.05;
rhoggg, BETA_PDF, 0.5, 0.15;
rhomuzstar, BETA_PDF, 0.5, 0.05; 
rhogamma, BETA_PDF, 0.6, 0.15; 
rhosigomee, BETA_PDF, 0.5, 0.05;
rhozetc, BETA_PDF, 0.7, 0.05; 
rhozeti, BETA_PDF, 0.6, 0.10; 
rhokk, BETA_PDF, 0.5, 0.05;
rhopSS, BETA_PDF, 0.75, 0.1;      
stderr e1,INV_GAMMA2_PDF , 0.015, 0.010; 
stderr e3,INV_GAMMA2_PDF, 0.010, 0.007;
stderr e4,INV_GAMMA2_PDF,0.00233333333333,0.00329983164554;  
stderr e5,INV_GAMMA2_PDF,0.00233333333333,0.00329983164554;  
stderr e6,INV_GAMMA2_PDF,0.030, 0.020; 
stderr e7,INV_GAMMA2_PDF, 0.08, 0.02; 
stderr e8,INV_GAMMA2_PDF, 0.040, 0.030;   
stderr e9,INV_GAMMA2_PDF,  0.020, 0.015; 
stderr e10,INV_GAMMA2_PDF,  0.08, 0.02;  
stderr e13,INV_GAMMA2_PDF, 0.58, 0.82; 
beta_estimated, normal_pdf, 0.5, 0.2;
stderr eps_survey, inv_gamma_pdf, 0.02, 0.01;
end;


estimated_params_init(use_calibration);
end;


options_.prior_trunc=0;

identification(advanced=1, max_dim_cova_group=3);

initial_date = dates('2000Q1');
estimation(datafile=macrodata2026, mh_nblocks=4,mh_replic=100000,mh_jscale=0.15 ,mh_init_scale=0.2,mode_compute=6) pi, LAM1, rk, I, utilz,  omegabare, RK, NE, LAMZ, C, wN, 
L, K, R, PP, Wstar, Fp, Fpw, Y, AME, nnup, muupsilon, ggg, muzstar, gamma, sigomee, zetc, zeti, kk, QK, 
credit_spreadV, gdpobs, consumptionobs, investobs, externobs,  netwobs, 
govobs, creditspreadobs, SUBLPDCISTQNQobs, inflationobs, interestob;

  


%% ------------------------------------------------------------------
%% EXPORT: Prior vs Posterior table (parameters + shock std devs)
%% ------------------------------------------------------------------

shape_names = {'Normal','Beta','Gamma','InvGamma','Uniform','InvGamma2'};
% bayestopt_.pshape codes: 1=Beta,2=Gamma,3=Normal,4=InvGamma,5=Uniform,6=InvGamma2
shape_map = containers.Map([1 2 3 4 5 6], ...
    {'Beta','Gamma','Normal','InvGamma','Uniform','InvGamma2'});

n_est = length(bayestopt_.name);

param_name_col = cell(n_est,1);
dist_col       = cell(n_est,1);
prior_mean_col = NaN(n_est,1);
prior_std_col  = NaN(n_est,1);
post_mean_col  = NaN(n_est,1);
post_std_col   = NaN(n_est,1);

for i = 1:n_est
    pname = bayestopt_.name{i};
    param_name_col{i} = pname;

    % --- prior info (always available from bayestopt_) ---
    shape_code = bayestopt_.pshape(i);
    if isKey(shape_map, shape_code)
        dist_col{i} = shape_map(shape_code);
    else
        dist_col{i} = 'n/a';
    end
    prior_mean_col(i) = bayestopt_.p1(i);
    prior_std_col(i)  = bayestopt_.p2(i);

    % --- posterior info: could be a structural parameter or a shock std ---
    if isfield(oo_.posterior_mean, 'parameters') && isfield(oo_.posterior_mean.parameters, pname)
        post_mean_col(i) = oo_.posterior_mean.parameters.(pname);
        post_std_col(i)  = oo_.posterior_std.parameters.(pname);
    elseif isfield(oo_.posterior_mean, 'shocks_std') && isfield(oo_.posterior_mean.shocks_std, pname)
        post_mean_col(i) = oo_.posterior_mean.shocks_std.(pname);
        post_std_col(i)  = oo_.posterior_std.shocks_std.(pname);
    else
        post_mean_col(i) = NaN;
        post_std_col(i)  = NaN;
    end
end

%% ------------------------------------------------------------------
%% Write LaTeX table
%% ------------------------------------------------------------------

fid = fopen('prior_posterior_table.tex','w');

fprintf(fid,'%% Auto-generated by Dynare/MATLAB\n');
fprintf(fid,'%% Requires: \\usepackage{booktabs}\n\n');

fprintf(fid,'\\begin{table}[!htbp]\n');
fprintf(fid,'\\centering\n');
fprintf(fid,'\\caption{Prior and posterior distributions of estimated parameters}\n');
fprintf(fid,'\\label{tab:prior_posterior}\n');
fprintf(fid,'\\small\n');
fprintf(fid,'\\begin{tabular}{lccccc}\n');
fprintf(fid,'\\toprule\n');
fprintf(fid,'Parameter & Distribution & Prior Mean & Prior SD & Posterior Mean & Posterior SD \\\\\n');
fprintf(fid,'\\midrule\n');

for i = 1:n_est
    fprintf(fid,'%s & %s & %.4f & %.4f & %.4f & %.4f \\\\\n', ...
        strrep(param_name_col{i},'_','\_'), ...
        dist_col{i}, ...
        prior_mean_col(i), prior_std_col(i), ...
        post_mean_col(i), post_std_col(i));
end

fprintf(fid,'\\bottomrule\n');
fprintf(fid,'\\end{tabular}\n');
fprintf(fid,'\\end{table}\n');

fclose(fid);

disp('LaTeX table exported to prior_posterior_table.tex');





//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
// VARIANCE DECOMPOSITION TABLES: UNCONDITIONAL AND CONDITIONAL
// This block exports LaTeX tables after estimation.
// Output file: variance_decomposition_tables.tex
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp(' ');
disp('====================================================');
disp('Computing variance decompositions at posterior mean');
disp('====================================================');

% Diagnostic only (no longer load-bearing for the computation below,
% since we no longer rely on the Lyapunov-based internal fields).
rho_names = {'rhonnup','rhomuupsilon','rhoggg','rhomuzstar','rhogamma', ...
             'rhosigomee','rhozetc','rhozeti','rhokk','rhopSS'};
for rr = 1:length(rho_names)
    pid = find(strcmp(M_.param_names,rho_names{rr}),1);
    if ~isempty(pid) && M_.params(pid) >= 0.995
        fprintf('NOTE: %s = %.4f is near-unit-root; its long-horizon share may dominate.\n', ...
                rho_names{rr}, M_.params(pid));
    end
end

steady;
check;

% -------------------------------------------------------------------------

VD_HORIZON_MAX = 1000;

VD_HORIZON_MAX = 1000;

try
    stoch_simul(order=1,irf=1000,nograph,nodisplay,nomoments,nocorr,nofunctions);
    IRF_oo = oo_;
catch ME
    error(['stoch_simul failed while computing IRFs for variance decomposition. ' ...
           'Underlying error: ' ME.message]);
end


if iscell(M_.endo_names)
    endo_names_cell = M_.endo_names;
else
    endo_names_cell = cellstr(M_.endo_names);
end

if iscell(M_.exo_names)
    exo_names_cell = M_.exo_names;
else
    exo_names_cell = cellstr(M_.exo_names);
end

table_vars = {'gdpobs','consumptionobs', 'investobs','externobs','netwobs','govobs','creditspreadobs','inflationobs','R','SUBLPDCISTQNQobs'};
table_var_labels = {'Y','C','I','M','N','G','CreditSpread','inflation','interestrate','CollTight',};

table_shocks = {'e1','e3','e4','e5','e6','e7','e8','e9','e10','e13','eps_survey'};
table_shock_labels = {'Price markup','ISTC','Government spending','Technology trend','Stationary technology','Entrepreneur risk','Consumption preference','MEI','Collateral requirement','Monetary policy','Survey measurement error'};

horizon_values = [1 4 8 20 1000];
horizon_labels = {'Q1','Q4','Q8','Q20','Q1000'};
nH = length(horizon_values);
nVarsTab = length(table_vars);
nShocksTab = length(table_shocks);

.

CVD_raw = NaN(nVarsTab, nShocksTab, nH);
VD_table = NaN(nVarsTab, nShocksTab);  
captured_share = NaN(nVarsTab, nH);      

for vv = 1:nVarsTab
    vname = table_vars{vv};

    total_cumsq = zeros(1,VD_HORIZON_MAX);
    for ss_all = 1:length(exo_names_cell)
        sname_all = exo_names_cell{ss_all};
        fname = [vname '_' sname_all];
        if isfield(IRF_oo.irfs, fname)
            irf_vec = IRF_oo.irfs.(fname);
            nT = numel(irf_vec);
            if nT < VD_HORIZON_MAX
                error(['IRF for ' fname ' is shorter than VD_HORIZON_MAX. ' ...
                       'Increase irf= in the stoch_simul call above.']);
            end
            total_cumsq = total_cumsq + cumsum(irf_vec(1:VD_HORIZON_MAX).^2);
        end
    end

    table_cumsq_by_h = zeros(nShocksTab, nH);

    for ss = 1:nShocksTab
        sname = table_shocks{ss};
        fname = [vname '_' sname];
        if ~isfield(IRF_oo.irfs, fname)
            error(['IRF field not found: oo_.irfs.' fname '. Check that ' ...
                   vname ' and ' sname ' are both valid variable/shock names.']);
        end
        irf_vec = IRF_oo.irfs.(fname);
        cumsq = cumsum(irf_vec(1:VD_HORIZON_MAX).^2);

        for hh = 1:nH
            H = horizon_values(hh);
            if total_cumsq(H) > 0
                CVD_raw(vv,ss,hh) = 100 * cumsq(H) / total_cumsq(H);
            else
                CVD_raw(vv,ss,hh) = 0;
            end
            table_cumsq_by_h(ss,hh) = cumsq(H);
        end
    end

    VD_table(vv,:) = CVD_raw(vv,:,nH);   

    for hh = 1:nH
        H = horizon_values(hh);
        if total_cumsq(H) > 0
            captured_share(vv,hh) = 100 * sum(table_cumsq_by_h(:,hh)) / total_cumsq(H);
        else
            captured_share(vv,hh) = 0;
        end
    end
end

CVD_layout = 1;  % (var, shock, horizon), matching this section's own construction

save('variance_decomposition_for_table.mat', ...
     'VD_table', ...
     'CVD_raw', ...
     'CVD_layout', ...
     'table_vars', ...
     'table_shocks', ...
     'horizon_values');


% -------------------------------------------------------------------------
% Print tables in MATLAB / Dynare window
% -------------------------------------------------------------------------

disp(' ');
disp('====================================================');
disp('Panel A: Variance decomposition (Q1000 horizon, proxy for unconditional)');
disp('====================================================');

fprintf('%28s', 'Shock');
for i = 1:length(table_var_labels)
    fprintf('%10s', table_var_labels{i});
end
fprintf('\n');

for j = 1:nShocksTab
    fprintf('%28s', table_shock_labels{j});
    for i = 1:nVarsTab
        fprintf('%10.2f', VD_table(i,j));
    end
    fprintf('\n');
end

disp(' ');
disp('Row sums vs. 100%% (shortfall = share held by shocks not in table_shocks, e.g. e_me_extern):');
fprintf('%28s', 'Variable');
fprintf('%10s\n', 'Captured%');
for i = 1:nVarsTab
    fprintf('%28s%10.2f\n', table_var_labels{i}, captured_share(i,nH));
end


disp(' ');
disp('====================================================');
disp('Panel B: Conditional variance decomposition: e10');
disp('====================================================');

collateral_id = find(strcmp(table_shocks,'e10'),1);
if isempty(collateral_id)
    error('Collateral shock e10 not found in table_shocks.');
end

fprintf('%28s', 'Horizon');
for i = 1:length(table_var_labels)
    fprintf('%10s', table_var_labels{i});
end
fprintf('\n');

for h = 1:4
    fprintf('%28s', horizon_labels{h});
    for i = 1:nVarsTab
        fprintf('%10.2f', CVD_raw(i,collateral_id,h));
    end
    fprintf('\n');
end


% -------------------------------------------------------------------------
% Export LaTeX tables
% -------------------------------------------------------------------------

fid = fopen('variance_decomposition_tables.tex','w');

fprintf(fid,'%% Auto-generated by Dynare/MATLAB\n');
fprintf(fid,'%% Requires: \\usepackage{booktabs}\n\n');

fprintf(fid,'\\begin{table}[!htbp]\n');
fprintf(fid,'\\centering\n');
fprintf(fid,'\\caption{Variance decomposition (Q1000 horizon)}\n');
fprintf(fid,'\\label{tab:unconditional_variance_decomposition}\n');
fprintf(fid,'\\scriptsize\n');
fprintf(fid,'\\begin{tabular}{lrrrrrrrrr}\n');
fprintf(fid,'\\toprule\n');
fprintf(fid,'Shock');
for i = 1:length(table_var_labels)
    fprintf(fid,' & %s', table_var_labels{i});
end
fprintf(fid,' \\\\\n');
fprintf(fid,'\\midrule\n');

for j = 1:nShocksTab
    fprintf(fid,'%s', table_shock_labels{j});
    for i = 1:nVarsTab
        fprintf(fid,' & %.2f', VD_table(i,j));
    end
    fprintf(fid,' \\\\\n');
end

fprintf(fid,'\\bottomrule\n');
fprintf(fid,'\\end{tabular}\n');
fprintf(fid,'\\end{table}\n\n');


fprintf(fid,'\\begin{table}[!htbp]\n');
fprintf(fid,'\\centering\n');
fprintf(fid,'\\caption{Conditional variance decomposition: collateral requirement shock}\n');
fprintf(fid,'\\label{tab:conditional_variance_decomposition_collateral}\n');
fprintf(fid,'\\scriptsize\n');
fprintf(fid,'\\begin{tabular}{lrrrrrrrrr}\n');
fprintf(fid,'\\toprule\n');
fprintf(fid,'Horizon');
for i = 1:length(table_var_labels)
    fprintf(fid,' & %s', table_var_labels{i});
end
fprintf(fid,' \\\\\n');
fprintf(fid,'\\midrule\n');

for h = 1:4
    fprintf(fid,'%s', horizon_labels{h});
    for i = 1:nVarsTab
        fprintf(fid,' & %.2f', CVD_raw(i,collateral_id,h));
    end
    fprintf(fid,' \\\\\n');
end

fprintf(fid,'\\bottomrule\n');
fprintf(fid,'\\end{tabular}\n');
fprintf(fid,'\\end{table}\n');

fclose(fid);

disp(' ');
disp('LaTeX tables exported to variance_decomposition_tables.tex');

//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
// END VARIANCE DECOMPOSITION TABLES
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

stoch_simul(order=1,irf=104,conditional_variance_decomposition=[1,4,8,20,1000],nocorr,nofunctions, hp_filter =1600); 

save('results_with_speculation.mat','oo_','M_','options_','bayestopt_');







if iscell(M_.param_names)
    param_names_cell = M_.param_names;
else
    param_names_cell = cellstr(M_.param_names);
end
getparam = @(pname) M_.params(strcmp(param_names_cell,pname));













stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_basline_model=oo_.irfs;

save('results_baseline_sensitive.mat','oo_','M_','options_','bayestopt_');

base_zetalSS_true = getparam('zetalSS');
base_zetapSS_true = getparam('zetapSS');
base_bbSS_true    = getparam('bbSS');

set_param_value('zetalSS',0) 
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_flex_wages=oo_.irfs;
save('results_flexiblewage_sensitive.mat','oo_','M_','options_','bayestopt_');


set_param_value('zetapSS',0) 
getparam('zetalSS');


stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_flex_prices=oo_.irfs;
save('results_flexibleprices_sensitive.mat','oo_','M_','options_','bayestopt_');



set_param_value('bbSS',0) 
getparam('zetapSS');
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_nohabit_consumption=oo_.irfs;
save('results_nohabit_sensitive.mat','oo_','M_','options_','bayestopt_');


getparam('bbSS');
set_param_value('zetapSS',0) 
set_param_value('zetalSS',0) 
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_flex_priceswagesandhabit=oo_.irfs;
save('results_flexiblewageandprices_sensitive.mat','oo_','M_','options_','bayestopt_');


set_param_value('bbSS',0) 
getparam('zetapSS');
set_param_value('zetalSS',0) 
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],irf_plot_threshold=0,nograph,noprint, hp_filter =1600) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK; 
irf_0_flex_wages_stickyprices_nohabit=oo_.irfs;




set_param_value('zetapSS', base_zetapSS_true);
set_param_value('zetalSS', base_zetalSS_true);
set_param_value('bbSS',    base_bbSS_true);
steady;
check;

base_zetalSS = getparam('zetalSS');   
base_zetapSS = getparam('zetapSS');
base_bbSS    = getparam('bbSS');



dynare_sensitivity(prior_range=0,stab=1,nsam=5000);












base_ssiiSS = getparam('ssiiSS') ;
base_mueSS  =  getparam('mueSS'); 




%% ── Define High / Low bounds ───────────────────────────────────────
ssii_low  = 0.99 * base_ssiiSS;   
ssii_high = 1.0001 * base_ssiiSS;

mue_low   = 0.9997 * base_mueSS;   
mue_high  = 1.0005 * base_mueSS;  

% Baseline
set_param_value('ssiiSS',base_ssiiSS);
set_param_value('mueSS',base_mueSS);
steady; check;
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],  irf_plot_threshold=0,nograph,noprint, hp_filter =1600,nomoments,nocorr,nofunctions);
irf_0_baseline_adjcost_bankruptcy = oo_.irfs;

% Low capital adjustment cost
set_param_value('ssiiSS',ssii_low);
set_param_value('mueSS',base_mueSS);
steady; check;
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],     irf_plot_threshold=0,nograph,noprint, hp_filter =1600,nomoments,nocorr,nofunctions);
irf_0_low_adjcost = oo_.irfs;

% High capital adjustment cost
set_param_value('ssiiSS',ssii_high);
set_param_value('mueSS',base_mueSS);
steady; check;
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],    irf_plot_threshold=0,nograph,noprint, hp_filter =1600,nomoments,nocorr,nofunctions);
irf_0_high_adjcost = oo_.irfs;

% Low bankruptcy loss
set_param_value('ssiiSS',base_ssiiSS);
set_param_value('mueSS',mue_low);     
steady; check;
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],     irf_plot_threshold=0,nograph,noprint, hp_filter =1600,nomoments,nocorr,nofunctions);
irf_0_low_bankruptcy_loss = oo_.irfs;

% High bankruptcy loss
set_param_value('ssiiSS',base_ssiiSS);
set_param_value('mueSS',mue_high);
steady; check;
stoch_simul(irf=40,order=1,conditional_variance_decomposition=[1,4,8,20,1000],  irf_plot_threshold=0,nograph,noprint, hp_filter =1600,nomoments,nocorr,nofunctions);
irf_0_high_bankruptcy_loss = oo_.irfs;

% 

set_param_value('ssiiSS', base_ssiiSS);
set_param_value('mueSS', base_mueSS);
steady; check;

steady; check;

save('results_adjcost_bankruptcy_sensitive.mat',   'irf_0_baseline_adjcost_bankruptcy', 'irf_0_low_adjcost',  'irf_0_high_adjcost', 'irf_0_low_bankruptcy_loss', 'irf_0_high_bankruptcy_loss','base_ssiiSS','base_mueSS', 'ssii_low','ssii_high','mue_low','mue_high');



%% 
tt = 40;

if iscell(M_.param_names)
    param_names_cell = M_.param_names;
else
    param_names_cell = cellstr(M_.param_names);
end

id_kk_pSS = find(strcmp(param_names_cell,'kk_pSS'),1);
id_rhokk  = find(strcmp(param_names_cell,'rhokk'),1);

base_kk_pSS = M_.params(id_kk_pSS);
base_rhokk  = M_.params(id_rhokk);

fixed_kk_monetary_irfs = struct;



% ------------------------------------------------------------------------

set_param_value('rhokk',0);

steady;
check;

stoch_simul( irf=40,order=1, conditional_variance_decomposition=[1,4,8,20,1000], irf_plot_threshold=0, nograph,  noprint,  nomoments,  nocorr,  nofunctions ) pi LAM1 rk I utilz omegabare RK NE LAMZ C wN L K R PP Wstar Fp Fpw Y AME   nnup muupsilon ggg muzstar gamma sigomee zetc zeti kk QK credit_spreadV;

fixed_kk_monetary_irfs.fixed_kk = oo_.irfs;



kk_case_names  = {'fixed_kk'};
kk_case_labels = {'Fixed collateral constraint'};

save('fixed_kk_monetary_policy_irfs.mat',   'fixed_kk_monetary_irfs',   'kk_case_names', 'kk_case_labels',  'base_kk_pSS',  'base_rhokk');





set_param_value('rhokk', oo_.posterior_mean.parameters.rhokk);








innovations = oo_.SmoothedShocks.Mean;
n_points=104;


set_param_value('rhokk',0.85); 
stoch_simul(order=1,irf=104,conditional_variance_decomposition=[1,4,8,20,1000],nograph,nomoments,nocorr,nofunctions);



initial_condition_states = repmat(oo_.dr.ys,1,M_.maximum_lag);
shock_matrix = zeros(n_points,M_.exo_nbr);      

shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = zeros(1,n_points); 
y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_prod_nofric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);    
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13; 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_fin_nofric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);         
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13; 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_both_nofric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);




set_param_value('rhokk',0.25); 
stoch_simul(order=1,irf=104,conditional_variance_decomposition=[1,4,8,20,1000],nograph,nomoments,nocorr,nofunctions);

initial_condition_states = repmat(oo_.dr.ys,1,M_.maximum_lag);
shock_matrix = zeros(n_points,M_.exo_nbr);                
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = zeros(1,n_points);

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_prod_fric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);               
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13; 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_fin_fric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);                    
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13;

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_both_fric = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);

set_param_value('rhokk',0.5); 
stoch_simul(order=1,irf=104,conditional_variance_decomposition=[1,4,8,20,1000],nograph,nomoments,nocorr,nofunctions);


initial_condition_states = repmat(oo_.dr.ys,1,M_.maximum_lag);
shock_matrix = zeros(n_points,M_.exo_nbr);     

shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = zeros(1,n_points); 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = zeros(1,n_points); 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_prod_baseline = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);    
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = zeros(1,n_points);
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13; 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_fin_baseline = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);         
        
shock_matrix(:,strmatch('e1',M_.exo_names,'exact')) = innovations.e1;
shock_matrix(:,strmatch('e3',M_.exo_names,'exact')) = innovations.e3; 
shock_matrix(:,strmatch('e4',M_.exo_names,'exact')) = innovations.e4;
shock_matrix(:,strmatch('e5',M_.exo_names,'exact')) = innovations.e5;
shock_matrix(:,strmatch('e6',M_.exo_names,'exact')) = innovations.e6;
shock_matrix(:,strmatch('e7',M_.exo_names,'exact')) = innovations.e7; 
shock_matrix(:,strmatch('e8',M_.exo_names,'exact')) = innovations.e8;
shock_matrix(:,strmatch('e9',M_.exo_names,'exact')) = innovations.e9; 
shock_matrix(:,strmatch('e10',M_.exo_names,'exact')) = innovations.e10; 
shock_matrix(:,strmatch('e13',M_.exo_names,'exact')) = innovations.e13; 

y2 = simult_(initial_condition_states,oo_.dr,shock_matrix,1);
y_IRF_both_baseline = y2(:,M_.maximum_lag+1:end)-repmat(oo_.dr.ys,1,n_points);
