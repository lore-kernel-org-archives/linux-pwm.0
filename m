Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971976;
	b=Sc0vgrcAJ60UB4hKtrcwblxM81O0J4PHvWgClBvyzbzSceh856/Ij3P+353gCkxkiU7P
	 oBWE3BHjSs0ls6YIZcKIajIs4ygLKq0AtmlxbvjaKRnLumH3ta6WjeLh0gI04Cqj5xB94
	 fWOEItoJcEYNSnH4NgxiyzVHFvJ7uP7SlBHLYruNMYo2kcFttS1d3UU16CeHp3v72wjUk
	 /13fCGOKuKr5VU1u19jXjcIeGe4TV9V9Bysd2DI1bLAdLHqyf68Ru7dIX4CQ0s7nbq46t
	 Pq2skRczRSf62xj9NBg0FeNjFlBZ6G4sf9Mp+pTu4OcPcixkIV1LKP1kWGOZRNW0fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mio9Jg7HMWRCjhGTmFGQoFqAA7islq0MkVDWLSOrOXw=;
	b=5F/s9Vrmi8odE1sh9ShPfcLM9qcXdEPcG+RxHBGHb0ER6Y/4Hxe0VZ6xKDo5RS8lex19
	 CCHhq1q5dV9swFoqrvzbSFwnjyUofqlb95YG+z3buhA7GWFCGAVPxA0abFYux9Pez3K+9
	 sDVr0i1rS42fNq448NZ/odrfT/IbcxTCXHa98rXrAikByNyLwX01jGKLZwmvO3yw85AzS
	 NhD8bQhpsAQeCListV0S7v+roxBaKosNfaWpSGU8Dl4hMfCnPuHqoY8LyyT/Bu4s4Z8oi
	 ARkYkktggBeE6ZZIjGNymSOmFuoJTMaTs6ziPf0gw9pKRG25vBs58+/crNCzDuhQz2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HeY7/By9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10048606A325;
	Fri, 11 Dec 2026 06:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeY7/By9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCC21F0092B;
	Fri, 11 Dec 2026 06:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971975;
	bh=mio9Jg7HMWRCjhGTmFGQoFqAA7islq0MkVDWLSOrOXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HeY7/By9PYJceO3UutgKW5AyRLtd06guXmhcIwokhmZincG5hvJ1hf1TEViR1xJz6
	 KW6Axo1ToeVzMRYJY/zhAGdiAAApUk/rFDBsaXS1ocJG/LIGpBej/gPPRsW+4qOdXi
	 jtH3pDq7WfRmKsaNDqJskXmUOVSd5CzgvdqaDgSOQcub5SWS3iZmwKE+ye05gOjebk
	 ZUGTVoo5FREuhghp2oJCJw8pOR1PdS+1d3J/yN/wc77L4ieZpzdQOnW8NzOuKWfSM4
	 Sd5ZhBcvBmAOBCojIK79+QSNW9pyJ5FvGCT6A/npOEUodtpCBJ1FWNDwki2G573xwH
	 rmfZu4SbpTE0A==
Message-ID: <sashiko-outbox-262719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 06:52:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] leds: qcom-lpg: 50% duty FM gating breaks PWM monotonicity
  and PWM_DEBUG
- [Medium] leds: qcom-lpg: lpg_apply() clears PWM_FM_ENABLE without
  disabling output
- [Low] leds: qcom-lpg: lpg_pwm_apply() rollback skips
  bootloader-enabled channel
--

commit 1c3b9f8f27552f16d5adbf76ef209c8c5d27114c
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

leds: rgb: leds-qcom-lpg: Add PWM frequency mode support

This commit adds Frequency Mode support to the Qualcomm LPG driver for
capable PWM channels when a 50% duty cycle is requested, comparing timing
accuracy against standard PWM mode to select the better configuration.

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 8cfc9a3044712..dd97216166d82 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c

[ ... ]

> @@ -574,6 +696,112 @@ static void lpg_calc_duty(struct lpg_channel *chan,=
 uint64_t duty)

[ ... ]

> +static int lpg_calc_pwm_state(struct lpg_channel *chan,
> +			      const struct pwm_state *state)
> +{
> +	struct lpg_channel standard =3D *chan;
> +	struct lpg_channel frequency =3D *chan;
> +	u64 half_period_ns =3D state->period / 2;
> +	int ret;
> +
> +	standard.enable_freq_mode =3D false;
> +	ret =3D lpg_calc_freq(&standard, state->period);
> +	if (!ret)
> +		lpg_calc_duty(&standard, state->duty_cycle);
> +
> +	if (chan->freq_mode_capable &&
> +	    (state->duty_cycle =3D=3D half_period_ns ||
> +	     state->duty_cycle =3D=3D half_period_ns + (state->period & 1)) &&
> +	    !lpg_calc_freq_in_freq_mode(&frequency, state->period,
> +					 state->duty_cycle)) {

[Severity: Medium]
Does gating Frequency Mode on an exact 50% duty cycle break the PWM core's
rounding monotonicity invariants?

On PM8350C PWM4 at a 50000 ns period, applying a 25000 ns duty cycle selects
Frequency Mode with a 50000 ns period, whereas a subsequent 30000 ns duty
cycle falls back to standard mode with a 39375 ns period.  With
CONFIG_PWM_DEBUG enabled, pwm_apply_debug() warns that .apply did not pick
the best available period, and at a 6563 ns period stepping duty cycle from
3282 ns to 3283 ns triggers the same warning for duty cycle.

Variable-duty consumers sweeping across 50% also see non-monotonic period
and duty-ratio jumps along with momentary output-disable glitches in
__lpg_apply() whenever PWM_FM_ENABLE toggles.

[ ... ]

> @@ -814,11 +1042,46 @@ static void lpg_apply_dtest(struct lpg_channel *ch=
an)

[ ... ]

> +static int __lpg_apply(struct lpg_channel *chan, bool check_freq_mode)
> +{
> +	bool enable_freq_mode =3D chan->enable_freq_mode && chan->enabled;
> +	unsigned int val;
> +	int ret;
> +
>  	lpg_disable_glitch(chan);
> +
> +	if (check_freq_mode && chan->freq_mode_capable) {
> +		ret =3D regmap_read(chan->lpg->map,
> +				  chan->base + PWM_FM_MODE_REG, &val);
> +		if (ret)
> +			goto out_glitch;
> +
> +		if (!!(val & PWM_FM_ENABLE) !=3D enable_freq_mode) {
> +			ret =3D regmap_update_bits(chan->lpg->map,
> +						 chan->base + PWM_ENABLE_CONTROL_REG,
> +						 LPG_ENABLE_CONTROL_OUTPUT, 0);
> +			if (ret)
> +				goto out_glitch;
> +		}
> +	}
> +
>  	lpg_apply_freq(chan);
>  	lpg_apply_pwm_value(chan);
> +	ret =3D lpg_apply_freq_mode(chan);
> +	if (ret && check_freq_mode)
> +		goto out_glitch;

[ ... ]

> +static void lpg_apply(struct lpg_channel *chan)
> +{
> +	__lpg_apply(chan, false);
> +}

[Severity: Medium]
Can lpg_apply() clear PWM_FM_ENABLE while the channel output is still
enabled?

The output-disable check in __lpg_apply() is gated on check_freq_mode, but
lpg_apply_freq_mode() still writes PWM_FM_MODE_REG when check_freq_mode is
false.  If an FM-capable channel (such as PM8350C channel 4) was left in
Frequency Mode by the bootloader and is configured as an LED with
default-state =3D on, lpg_brightness_set() calls lpg_apply() and clears
PWM_FM_ENABLE while LPG_ENABLE_CONTROL_OUTPUT remains asserted, risking
output glitches or an invalid mode transition.

[ ... ]

> @@ -1475,28 +1749,39 @@ static int lpg_pwm_apply(struct pwm_chip *chip, s=
truct pwm_device *pwm,

[ ... ]

> +	config.enabled =3D state->enabled;
> +	ret =3D __lpg_apply(&config, true);
> +	if (ret) {
> +		/*
> +		 * A failed apply may have disabled the output and already
> +		 * written the new timing registers. Program the still-cached
> +		 * configuration back, best effort, so the hardware keeps
> +		 * matching what the PWM core believes is applied.
> +		 */
> +		if (chan->period)
> +			__lpg_apply(chan, false);
> +		return ret;
> +	}

[Severity: Low]
Will this rollback be skipped on a bootloader-enabled channel?

lpg_pwm_get_state() reads the hardware state into pwm->state during
pwm_device_request() without populating chan->period.  If the first
lpg_pwm_apply() switches mode and lpg_apply_freq_mode() fails after
__lpg_apply() has already cleared LPG_ENABLE_CONTROL_OUTPUT and overwritten
the timing registers, chan->period is still 0, leaving the channel disabled
with modified registers while the PWM core assumes the bootloader state is
still active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com?pa=
rt=3D4
