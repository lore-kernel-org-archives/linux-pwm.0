Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794620;
	b=E+r0t2KpjdVxYO1iNCYkQesA3ILblc2AsWnyylNX8YeJsUUHT/TJMIcztoRvaGVok6Mm
	 ZXdtCYskimgAmrIMUuXEmkUXSjAgVqMuqVGoZgrairzBvehrcDnAlB1hrxA1LbTNwHTUq
	 uQs/+3J5AVVQvt7x3XFJy5m1mXCReulcNxEo9+lEGANa1vQhTqLvs1L1eSXIgnTXGQy7/
	 SJi83lNmh8FHC5Jad2lihotZ9R9+7QRvWZNmmcjlRiMZ2ppjeRwoYzCKugvo/90GUr5yz
	 qRy9P94W+HfQAJDCng7sjbT90jIXIiz9MMZ8B/VcyvBeaN+g6m0M/O32fcpKiC4mspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ThJfR2pz5nLSsKvcuReG+uWSZxanQqwrSfdHFFNLulM=;
	b=AccgelG3m8hilVEVbRPVUU7r2R4WBN6xQhoG1a90CN9NeS8tHUS4KwTyR1gG/rHS5FaF
	 TehJArRlGhykXJnWMi2fvarzgKXZNhds4t60v5/3yo7hLM0ykDlMLmzfkfLYOw1+GkEIF
	 WCvqSLUsPjZN5DWny6BOHpSe11zMJpBdd0pnCyT03zn5YVH7MHNHYZFOnp6NJxpOC2YMa
	 MZp3F1YR5poPPAJ9csigSHALRouAZXnV2nRUQccZKp+4xFK6vLCp7oGt9YXpCdJja3OUF
	 dtBmPeCRmxBDeqZe7XFUYtuHkq9ZUg6kU/r9Fx2Hlg3eMNP4VUqfzNKLLWudxHKdBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyfaROVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F44606A31D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 05:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyfaROVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9AD1F00936;
	Wed,  9 Dec 2026 05:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796794619;
	bh=ThJfR2pz5nLSsKvcuReG+uWSZxanQqwrSfdHFFNLulM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NyfaROVU80KRzRbeEtgfTpwvuRv6Eb+U0PRBM6AEaGE/dlbSdN/KEM8clpEBcdvD/
	 VQMGMjoWTVfHKoKealxBH7/CGgRJrczNtEatZNv818HpjZ0zKnzENA2N837U2FlGZx
	 KGej2K+/um5gWOIZyi3463iBge9kPmbJHe/czS/emPYRGdKp5kPq2lrQZp/mHz664f
	 Hoktl4nscKxRHvxceqyeoZ2sp8F4TTjnN3idbXQzJY1mqLBdvdy95exKDaQcUcKTQI
	 2W07LTG+qsVFHBXyX3pTkVhhrea8CrfDBLZOJ6O/wnhIEA6cL+xrYtjwQXXwZ8vwyN
	 9DzqmvomUiDJQ==
Message-ID: <sashiko-outbox-258076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] pwm: cadence: Add TTC PWM driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Meher Thanmaiee" <meherthanmaiee.vanukuri@amd.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-cadence-ttc-pwm-v2-4-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
 <20261209-cadence-ttc-pwm-v2-4-824c712006e4@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 05:36:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pwm: cadence: off-by-one interval period and inverted duty in
  waveform ops
- [Medium] pwm: cadence: stale pre-lock clock rate and missing rate
  validation
- [Medium] pwm: cadence: missing select AUXILIARY_BUS in Kconfig breaks
  bisect build
- [Medium] pwm: cadence: stale TTC_CNT_CNTRL mode bits unhandled in
  write and read
- [Medium] pwm: cadence: devm_clk_rate_exclusive_get() locks Zynq-7000
  CPU clock
- [Medium] pwm: cadence: cdns_ttc_pwm_probe() uses clock rate cached
  before locking
--

commit 3502e10965943cd326aec8d2d92daabd9e14611d
Author: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

pwm: cadence: Add TTC PWM driver

This patch adds a PWM waveform driver for the Cadence Triple Timer Counter
(TTC) binding to auxiliary devices created by the TTC timer driver, along
with shared register definitions and helpers in timer-cadence-ttc.h.

> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 7297760868790..a267a15a9685d 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -196,6 +196,19 @@ config PWM_BRCMSTB
>  	  To compile this driver as a module, choose M Here: the module
>  	  will be called pwm-brcmstb.c.
> =20
> +config PWM_CADENCE
> +	tristate "Cadence TTC PWM support"
> +	depends on CADENCE_TTC_TIMER

[Severity: Medium]
Should PWM_CADENCE select AUXILIARY_BUS?

pwm-cadence.c uses module_auxiliary_driver(), which expands to
__auxiliary_driver_register() and auxiliary_driver_unregister() without
stubs when CONFIG_AUXILIARY_BUS=3Dn.  At this commit neither PWM_CADENCE nor
CADENCE_TTC_TIMER selects AUXILIARY_BUS, so building with
CONFIG_PWM_CADENCE=3Dy or m and CONFIG_AUXILIARY_BUS=3Dn fails at link/modp=
ost
time and breaks bisectability (even though commit "clocksource:
timer-cadence-ttc: Add PWM auxiliary-device support" later adds the select
to CADENCE_TTC_TIMER).

[ ... ]

> diff --git a/drivers/pwm/pwm-cadence.c b/drivers/pwm/pwm-cadence.c
> new file mode 100644
> index 0000000000000..7889bc79df908
> --- /dev/null
> +++ b/drivers/pwm/pwm-cadence.c

[ ... ]

> +	wfhw->interval =3D min_t(u64, period_cycles >> shift, priv->max_count);
> +
> +	duty_cycles =3D mul_u64_u64_div_u64(wf->duty_length_ns, rate,
> +					  NSEC_PER_SEC) >> shift;
> +	duty_cycles =3D min_t(u64, duty_cycles, wfhw->interval);
> +
> +	offset_cycles =3D mul_u64_u64_div_u64(wf->duty_offset_ns, rate,
> +					    NSEC_PER_SEC) >> shift;
> +
> +	/*
> +	 * The rising edge occurs at the start of the period (WAVE_POL set)
> +	 * or at interval - duty_cycles (WAVE_POL cleared). Select the latter
> +	 * only if it does not exceed the requested offset.
> +	 *
> +	 * Use match =3D 0 for constant outputs to avoid a one-tick pulse
> +	 * at the period boundary.
> +	 */
> +	if (duty_cycles && offset_cycles >=3D wfhw->interval - duty_cycles) {
> +		wfhw->inverted =3D true;
> +		wfhw->match =3D wfhw->interval - duty_cycles;
> +	} else {
> +		wfhw->match =3D duty_cycles;
> +	}

[Severity: Medium]
Is wfhw->interval off by one for Cadence TTC interval mode?

In interval mode, the counter counts 0 through interval inclusive before
wrapping, giving (interval + 1) prescaled ticks per period.  Programming
period_cycles >> shift without subtracting 1 causes the actual period to
exceed period_length_ns (violating the downward-rounding contract), and
cdns_ttc_pwm_round_waveform_fromhw() omits the + 1 when converting back
(also misreporting an active channel with interval =3D=3D 0 as disabled).

For inverted waveforms (WAVE_POL cleared), wfhw->match =3D wfhw->interval -
duty_cycles likewise makes the high pulse (interval + 1 - match) =3D
duty_cycles + 1 prescaled ticks wide instead of duty_cycles.

In cdns_ttc_pwm_read_waveform(), clamping wfhw->match > wfhw->interval to
wfhw->interval also conflates an unreached match (constant output) with
match =3D=3D interval (a one-tick pulse at the period boundary).

[ ... ]

> +	ctrl =3D ttc_ch_readl(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET);
> +	ctrl |=3D TTC_CNT_CNTRL_INT | TTC_CNT_CNTRL_MATCH | TTC_CNT_CNTRL_RST;
> +	ctrl &=3D ~(TTC_CNT_CNTRL_DISABLE_MASK | TTC_CNT_CNTRL_WAVE_EN);
> +	ttc_ch_writel(priv->sd, hwpwm, TTC_CNT_CNTRL_OFFSET, ctrl);

[Severity: Medium]
Can stale TTC_CNT_CNTRL_OFFSET mode bits left by firmware or prior use
corrupt PWM operation here?

This read-modify-write preserves BIT(2) (decrement mode, DECR), so if DECR
was previously set the counter keeps counting down instead of up on every
subsequent configuration, inverting duty cycle and breaking offset
positioning.  Writing a clean control value (or explicitly clearing DECR)
avoids inheriting stale mode bits.

In cdns_ttc_pwm_read_waveform(), gating only on TTC_CNT_CNTRL_DISABLE_MASK
| TTC_CNT_CNTRL_WAVE_EN also ignores INT, DECR, and MATCH, so an active
channel in overflow or decrement mode is decoded as an up-counting
interval/match waveform.

[ ... ]

> +	ret =3D devm_clk_rate_exclusive_get(dev, sd->clk);

[Severity: Medium]
Does acquiring clock rate exclusivity unconditionally in
cdns_ttc_pwm_probe() disable CPU frequency scaling on Zynq-7000?

On Zynq-7000, ttc0 and ttc1 use cpu_1x (clkc 6), which shares the cpu_div
divider ancestor with cpu_6or4x (clkc 3) used by cpufreq-dt.  Calling
devm_clk_rate_exclusive_get() at probe time protects cpu_div for the
entire lifetime of the bound driver, causing cpufreq-dt clk_set_rate()
calls to clamp to the current rate and silently return 0 even when all PWM
channels are disabled.  Acquiring exclusivity only while channels are
enabled or adapting via a clock rate notifier would avoid freezing
cpufreq-dt while idle.

> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to lock clock rate\n");

[Severity: Medium]
Won't priv->sd->rate be stale if the clock rate changes before
devm_clk_rate_exclusive_get() locks it?

CONFIG_PWM_CADENCE is tristate while CADENCE_TTC_TIMER is built-in, so
sd->clk is unlocked between parent probe and module load (or driver
rebind).  If cpu_1x scales with cpufreq-dt in that window,
devm_clk_rate_exclusive_get() locks the new frequency while
cdns_ttc_pwm_round_waveform_tohw() and cdns_ttc_pwm_round_waveform_fromhw()
permanently compute waveforms using the stale pre-lock priv->sd->rate.

[ ... ]

> diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cade=
nce-ttc.h
> index 37ac775d6d50b..05b7edd88626b 100644
> --- a/include/linux/timer-cadence-ttc.h
> +++ b/include/linux/timer-cadence-ttc.h

[ ... ]

> +struct ttc_shared_data {
> +	void __iomem		*base;
> +	struct clk		*clk;
> +	unsigned long		rate;
> +	u32			timer_width;
> +};

[Severity: Medium]
Should rate be dropped from struct ttc_shared_data and instead queried and
validated in cdns_ttc_pwm_probe() after locking sd->clk?

Passing a pre-lock rate leaves it stale if the clock scales before probe,
and nothing checks rate <=3D NSEC_PER_SEC (or rate !=3D 0 after re-reading).
When rate > NSEC_PER_SEC, mul_u64_u64_div_u64(wf->period_length_ns, rate,
NSEC_PER_SEC) in cdns_ttc_pwm_round_waveform_tohw() can overflow u64 for
large periods, and cdns_ttc_pwm_round_waveform_fromhw() loses round-trip
idempotency and can return duty_offset_ns =3D=3D period_length_ns, violating
pwm_wf_valid().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cadence-tt=
c-pwm-v2-0-824c712006e4@amd.com?part=3D4
