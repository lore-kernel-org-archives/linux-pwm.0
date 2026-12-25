Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187404;
	b=bP1EQ3RM6wfXixj/RYisEzxML0dtz0XCkkwOam19oJxEqxG4/D/PJhVqGvs0o3zq3WQi
	 0iDifJ0CPoJpQMumjjqJK0OL0xacIhinJH6r3NtHca/I/Msy19/mgOcqI5/perc2BYqSG
	 tAM3xz3t5DdWWhI6uigFJWWmxDZDXriNS6el6EaoVu6ti9zHFEH1IV5XTyHBbPDmTZjym
	 xvLJKFHZks7EYbfmahTmJtoluWjEHTPU4UG5ZAog+DOaDDXwi7cT1pWdj8PFREyElIW6a
	 2JcfvOJB3oo6wDMsPqohwGbCM42U6CWLCkTA4UYr+l57/k+urpHYJwG/IUn9uQ2c2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=84YLfodWn+/qRVBX9XWpgtqCrkZXD+mqemOl8Xa0RnQ=;
	b=rb6jF+t+3SOC/jNd6jvIJqOprov5su9UL1nVC0YGsX1cc9lAYsytxs3bNoLyinCB6ym9
	 5skavgxUjh+63D/GA+eWlviU7dwTi1fOs7QQYcuEj6uzE7DTXrlAV7SJI1Zp0YPwYs7Oc
	 usAPJcFUORV1wrqR7rHUyqtqTB/rnoc7AHM1OrLJkclA/XB3JxgSfDwDi8cbEpc2MxqcH
	 wprRNJ09v0u+watAAgxR/ZpevePSHEe6zU3lIC0j12a30dcT80QKw/PO/+hE4l/dIvaja
	 ad1ik6TOTwBocpdRM0ax+232AJ02td9HwOC/tznRjHiV2a6OZi73qEoWHw6h0Sh2Jog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1SVVNWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C416606A31A
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 08:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1SVVNWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8F11F000D9;
	Fri, 25 Dec 2026 08:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187404;
	bh=84YLfodWn+/qRVBX9XWpgtqCrkZXD+mqemOl8Xa0RnQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1SVVNWUn0prEeH6Pih9b86z/OjOrpsUCbzdtXqAR8Tz/x9/pqeL2MvCUX4a60MTl
	 9tqpYjEofsExz5ib0db0OPH5Ga2Qpew/rEH5neZWF7f1hRedrynZvzIg1vEGSe7mu6
	 mWBweaILMTeSoG3g0B8jSHNCX6tgxkDHFE+BRq6/3qW5yAI6YP5Q5Rfbx3YZyOeKQK
	 0wms3z1c0IZZya4urm7m7VDMtfFCXK2oNqOZSas+iT39pW00ig9ih0MaEBPpwsLR8C
	 Hq+gCdpy0QlWs8qcRog5eTG0/IExcs3zyaGFrVdzOrl/lq6anUnV6HS9KRhXQpN7o0
	 POyGHIm81yb0Q==
Message-ID: <sashiko-outbox-288067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: amlogic: Avoid changing clock rate of enabled PWM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuan Liu" <chuan.liu@amlogic.com>
Cc: linux-pwm@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261225-pwm_avoid_changing_clk_rate-v1-1-d762b8e29abb@amlogic.com>
References: <20261225-pwm_avoid_changing_clk_rate-v1-1-d762b8e29abb@amlogic.com>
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
Date: Fri, 25 Dec 2026 08:30:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pwm: meson: freezing clock on enabled channels breaks dynamic
  period changes
- [High] pwm: meson: re-enabling after inverted-disabled fails on
  non-polarity SoCs
- [Low] pwm: meson: signed fin_freq printed with %lu in meson_pwm_calc()
- [Low] pwm: meson: missing Fixes trailer for commit 329db102a26d
--

commit b67ea6cc8e14aa7dbf7cc40bdf4616109eada770
Author: Chuan Liu <chuan.liu@amlogic.com>

> pwm: amlogic: Avoid changing clock rate of enabled PWM
>
> The Amlogic PWM driver may change the input clock rate when configuring a
> channel that is already enabled.
>
> This can disturb a PWM output that was configured by the bootloader and
> is still driving a consumer, such as a pwm-regulator.
>
> Use the current input clock rate when calculating the parameters for an
> enabled channel, and avoid changing its clock rate when applying an
> enabled state. Preserve the clock-rate setup needed for the special
> inverted-disabled state.
>
> Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>

[Severity: Low]
This fixes the unconditional clock rate changes introduced by
329db102a26d ("pwm: meson: make full use of common clock framework").
Should it include:

  Fixes: 329db102a26d ("pwm: meson: make full use of common clock framework=
")

> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
> index 20e6cd07127c4..8b673caea8c1a 100644
> --- a/drivers/pwm/pwm-meson.c
> +++ b/drivers/pwm/pwm-meson.c

[ ... ]

> @@ -177,14 +193,19 @@ static int meson_pwm_calc(struct pwm_chip *chip, st=
ruct pwm_device *pwm,
>  	if (state->polarity =3D=3D PWM_POLARITY_INVERSED && !meson->data->has_p=
olarity)
>  		duty =3D period - duty;
> =20
> -	freq =3D div64_u64(NSEC_PER_SEC * 0xffffULL, period);
> -	if (freq > ULONG_MAX)
> -		freq =3D ULONG_MAX;
> +	if (meson_pwm_is_enabled(chip, pwm)) {
> +		fin_freq =3D clk_get_rate(channel->clk);
> +	} else {
> +		freq =3D div64_u64(NSEC_PER_SEC * 0xffffULL, period);
> +		if (freq > ULONG_MAX)
> +			freq =3D ULONG_MAX;
> +
> +		fin_freq =3D clk_round_rate(channel->clk, freq);
> +	}

[Severity: High]
Does keeping the existing clock rate whenever a channel is enabled break
dynamic period changes?

Consumers such as pwm-beeper, pwm_adjust_config(), and sysfs period_store()
update state->period without disabling the channel first.  If the channel is
running on a fast clock and switches to a longer period whose tick count
exceeds 0xffff, meson_pwm_calc() fails with -EINVAL even though the mux and
divider can support it.

Conversely, moving from a slow divided clock to a shorter period degrades
duty-cycle resolution or truncates cnt to 0, programming hi =3D 0 and lo =
=3D 0
so meson_pwm_get_state() reports an enabled channel with period =3D 0.

> -	fin_freq =3D clk_round_rate(channel->clk, freq);
>  	if (fin_freq <=3D 0) {
>  		dev_err(pwmchip_parent(chip),
> -			"invalid source clock frequency %llu\n", freq);
> +			"invalid source clock frequency %lu\n", fin_freq);
>  		return fin_freq ? fin_freq : -EINVAL;
>  	}

[Severity: Low]
fin_freq is a signed long that can hold a negative errno from
clk_round_rate(), so %lu prints it as a large unsigned value instead of a
negative error code.  Should this use %ld like the dev_dbg() below?

[ ... ]

> @@ -316,7 +341,7 @@ static int meson_pwm_apply(struct pwm_chip *chip, str=
uct pwm_device *pwm,
>  			channel->lo =3D 0;
>  			channel->constant =3D true;
> =20
> -			meson_pwm_enable(chip, pwm);
> +			meson_pwm_enable(chip, pwm, true);
>  		} else {
>  			meson_pwm_disable(chip, pwm);
>  		}
> @@ -325,7 +350,7 @@ static int meson_pwm_apply(struct pwm_chip *chip, str=
uct pwm_device *pwm,
>  		if (err < 0)
>  			return err;
> =20
> -		meson_pwm_enable(chip, pwm);
> +		meson_pwm_enable(chip, pwm, false);
>  	}

[Severity: High]
Can an inverted PWM channel on a SoC without hardware polarity support be
re-enabled cleanly after being disabled?

When meson->data->has_polarity is false, disabling an inverted channel sets
channel->rate to ULONG_MAX and leaves pwm_en_mask set in REG_MISC_AB.  On
the next enable, meson_pwm_is_enabled() still returns true, so
meson_pwm_calc() keeps that maximum clock rate and
meson_pwm_enable(..., false) skips clk_set_rate().

Any period whose tick count exceeds 0xffff at the maximum rate then fails
with -EINVAL, and shorter periods stay stuck at the maximum rate because
disabling the inverted channel again never clears pwm_en_mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-pwm_avoid_=
changing_clk_rate-v1-1-d762b8e29abb@amlogic.com?part=3D1
