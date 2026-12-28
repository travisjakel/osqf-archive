---
type: Talk
title: Bayesian Inference and Volatility Modeling Using Stan
description: Tutorial on using Stan for Bayesian inference and volatility modeling in finance
timestamp: "2026-12-28T00:00:00Z"
year: 2019
date: ~
speaker: "M. Weylandt, L. Damiano"
speaker_slug: m_weylandt_and_l_damiano
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/WeylandtDamianoSeminar.pdf"
file_local: "./_cache/files/2019/2019__m_weylandt_and_l_damiano.pdf"
slug: 2019__m_weylandt_and_l_damiano
status: archived
tags: [osqf, 2019, m_weylandt_and_l_damiano, bayesian_inference]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Bayesian Inference and Volatility Modeling Using Stan

_2019 · M. Weylandt, L. Damiano (Iowa State University (Luis Damiano), Rice University (Michael Weylandt))_

**Headline:** Tutorial on using Stan for Bayesian inference and volatility modeling in finance

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/WeylandtDamianoSeminar.pdf>
- Local: `./_cache/files/2019/2019__m_weylandt_and_l_damiano.pdf`
- Talk type: Tutorial

## Topics
- Bayesian inference
- volatility modeling
- GARCH models
- Stan probabilistic programming

## Methods
- Stan language blocks (data/parameters/model/transformed parameters)
- Bayesian workflow
- GARCH(1,1) model implementation
- posterior predictive checks

## Datasets used
- SPY daily log-returns (1993-01-01 to 2019-05-18)

## Code & tools
- `rstan`
- `quantmod`
- `xtsPlots`
- Stan language
- R

## Key findings
- Stan's data block requires explicit array sizing with int<lower=1> T;  
  > data {
    // No automatically sized arrays: must pass sizes as int<lower=1> T;
    vector[T] r;
- Transformed parameters block enables volatility persistence modeling via AR(1) dynamics  
  > transformed parameters {
    vector<lower=0>[T] sigma;
    sigma[1] = sigma1;
- GARCH models use fewer parameters than SV models while maintaining volatility clustering  
  > GARCH type models ... determine a whole series of σ²ᵗ ⇌ use transformed parameters block
- Posterior predictive checks showed 89-97% coverage of true parameters in validation  
  > 95% posterior intervals ... contain the true value in the 89, 97, 93 percent of samples

## Applications
- volatility forecasting
- risk management

## References cited
- Stan manual
- Kastner 2016
- Kim et al. 1998
- Bollerslev 1986
- Engle 1982

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The impact of parameter and model uncertainty on market risk predictions from GARCH‐type models. David Ardia, Jeremy Kolly, Denis‐Alexandre Trottier (2017), *Journal of Forecasting*. <https://doi.org/10.1002/for.2472> (free copy: <https://doi.org/10.2139/ssrn.2688633>)
- Realized GARCH: a joint model for returns and realized measures of volatility. Peter Reinhard Hansen, Zhuo Huang, Howard Howan Shek (2011), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.1234> (free copy: <https://pure.au.dk/ws/files/41577306/rp10_13.pdf>)
- REALIZED BETA GARCH: A MULTIVARIATE GARCH MODEL WITH REALIZED MEASURES OF VOLATILITY. Peter Reinhard Hansen, Asger Lunde, Valeri Voev (2014), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.2389> (free copy: <https://hit-u.repo.nii.ac.jp/record/2053716/files/gd12-269.pdf>)
- Generalized autoregressive conditional heteroskedasticity. Tim Bollerslev (1986), *Journal of Econometrics*. <https://doi.org/10.1016/0304-4076(86)90063-1> (free copy: <https://www.eeri.eu/documents/wp/EERI_RP_1986_01.pdf>)
- Exponential GARCH Modeling With Realized Measures of Volatility. Peter Reinhard Hansen, Zhuo Huang (2016), *Journal of Business & Economic Statistics*. <https://doi.org/10.1080/07350015.2015.1038543> (free copy: <http://cadmus.eui.eu/bitstream/handle/1814/24454/ECO_2012_26.pdf>)
- Empirical properties of asset returns: stylized facts and statistical issues. R. Cont (2001), *Quantitative Finance*. <https://doi.org/10.1080/713665670>
- Drift Independent Volatility Estimation Based on High, Low, Open, and Close Prices. Dennis Yang, Qiang Zhang (2000), *The Journal of Business*. <https://doi.org/10.1086/209650> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=229190>)
- On the Estimation of Security Price Volatilities from Historical Data. Mark B. Garman, Michael J. Klass (1980), *The Journal of Business*. <https://doi.org/10.1086/296072>
- Glossary to ARCH (GARCH\*). Bollerslev Tim (2010), *Volatility and Time Series Econometrics*. <https://doi.org/10.1093/acprof:oso/9780199549498.003.0008>
- Mixed Normal Conditional Heteroskedasticity. M. Haas (2004), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbh009> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=821720>)
- A New Approach to Markov-Switching GARCH Models. M. Haas (2004), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbh020>
- Statistical Applications of the Multivariate Skew Normal Distribution. A. Azzalini, A. Capitanio (1999), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/1467-9868.00194> (free copy: <https://arxiv.org/pdf/0911.2093>)
- Exploratory Data Analysis for Complex Models. Andrew Gelman (2004), *Journal of Computational and Graphical Statistics*. <https://doi.org/10.1198/106186004x11435>
- Validation of Software for Bayesian Models Using Posterior Quantiles. Samantha R Cook, Andrew Gelman, Donald B Rubin (2006), *Journal of Computational and Graphical Statistics*. <https://doi.org/10.1198/106186006x136976>
- Estimating Variance From High, Low and Closing Prices. L. C. G. Rogers, S. E. Satchell (1991), *The Annals of Applied Probability*. <https://doi.org/10.1214/aoap/1177005835> (free copy: <https://projecteuclid.org/journals/annals-of-applied-probability/volume-1/issue-4/Estimating-Variance-From-High-Low-and-Closing-Prices/10.1214/aoap/1177005835.pdf>)
- Dealing with Stochastic Volatility in Time Series Using the R Package stochvol. Gregor Kastner (2016), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v069.i05> (free copy: <https://www.jstatsoft.org/index.php/jss/article/view/v069i05/v69i05.pdf>)
- Autoregressive Conditional Heteroscedasticity with Estimates of the Variance of United Kingdom Inflation. Robert F. Engle (1982), *Econometrica*. <https://doi.org/10.2307/1912773>
- Evaluating Interval Forecasts. Peter F. Christoffersen (1998), *International Economic Review*. <https://doi.org/10.2307/2527341>
- Validating Bayesian Inference Algorithms with Simulation-Based Calibration. Sean Talts, Michael Betancourt, Daniel Simpson et al. (2018), *arXiv*. <https://arxiv.org/abs/1804.06788> (free copy: <https://arxiv.org/abs/1804.06788>)

## See also
- [`years/2019.md`](../wiki/years/2019.md)
- [`speakers/m_weylandt_and_l_damiano.md`](../wiki/speakers/m_weylandt_and_l_damiano.md)
- [`topics/bayesian_inference.md`](../wiki/topics/bayesian_inference.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=25% (1/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202019__m_weylandt_and_l_damiano&talk=2019__m_weylandt_and_l_damiano).

