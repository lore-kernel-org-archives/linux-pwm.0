Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999718;
	b=g4kGiitSRyrUPhnhQUXs5YuV5KhfeY9iYpFe4tJZoYgv0xK29Hqmfaiz+3IFUuDe6ruW
	 WYJI/TeIUqQs7OhYuP79ksBHi0Wtq01NBjyp9Y2WgjP/IDuIfDphFeka5xFgkGO3uoLSA
	 D4XGfy/6azR7X/kgQbjG+nrKwpBev7tKcylBLp1odL+MwitLKxd97+L+ECRXxmCx7vzCO
	 DERZ5iPcu+ImcV2o1iB465O4jJsZHQY7PX43CmYulNRMIwBYVl+JCYOhifYtWizXhY5+Z
	 7SNfXRX7Fo6PCFK2ily1Tl+ApDPMEJmorUcdwpGM+t8YjZ9wn8H+4UGzNp5v0cfeRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p3EohJo2TM12nP8987FxNyAZA5oTtKC10IuP5zpMo5E=;
	b=ffQodf8z4zKGBTx7oifMAlqeFWdacWO8EddFOBv4p+X7Z+T//lR+j2dDUISlZwyth9oR
	 +l+1wrClztqE/RI7EBo8rAfdppmecY8Gm/kmBmayMqxJ+6BkwtCefgn5iuNz7k6HO7H9o
	 9eM7Cx99X+gfkLhLbm39uGcYri0O99EaGK1q3m1RfO+kfsUyALWq0KxZPTTsPEDOQRLRl
	 FMS1dRVnG629rKyZe9Z0PFCT2uugqhruTEnWWhwHe67TOr9fN8OVZPM1vitxB+O39AFT3
	 nyZkWOzJIS3ZtKr+7gl9s32DGrPWoBn3ojzlArJU2kTQ7Z/Sy+GP8a7+U8IYuLuXr/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvotLZu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D09606A31A;
	Wed, 23 Dec 2026 04:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvotLZu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABF71F000D9;
	Wed, 23 Dec 2026 04:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999718;
	bh=p3EohJo2TM12nP8987FxNyAZA5oTtKC10IuP5zpMo5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TvotLZu7iljAgGGzr/WGnXyZdX7uKliqSdRILgckmVRGis75xccOeOzEJooQz6u7Z
	 XUJqF9uzlvoZ8bwzm+JwIQiTYIS1OfZbmZEJ672FFqX3FoweC02qmhUAWTCQree76F
	 2mRndO5zAvUSk+6giGtVoRzOQ2oWiGNA+VbWDBYdsJCdQbA4Qyo8iA26r4k5pIxDUD
	 xr3XsB0m62iPcDTxVGzo3Dgkd36DG0giEN+Zpk5RzN9ydIhWoWetGXpv4k0uTgC+b4
	 7Z32NaoHEbv/+/HDMwsKIOXzjKxdKNpUD+iDIL2VgbJmSNrj70D0gPLZCyfZYOQ45F
	 VommatD2+OSmQ==
Message-ID: <sashiko-outbox-285476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/6] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261223035832.3903082-4-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
 <20261223035832.3903082-4-damon.ding@rock-chips.com>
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
Date: Wed, 23 Dec 2026 04:21:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: rockchip: unchecked regmap_write() calls in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: PWMv4 ignores CLK_CTRL dividers and
  GLOBAL_CTRL_EN
--

commit d1cb1cd3041677439fad51e4cfa239115ba32c14
Author: Damon Ding <damon.ding@rock-chips.com>

pwm: rockchip: Add support for PWMv4

This commit adds Rockchip PWMv4 support to the existing pwm-rockchip
driver using the PWM core waveform API and the parent MFD's shared regmap
and core clock.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..e9a0ed232893f 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> @@ -236,6 +250,276 @@ static const struct pwm_ops rockchip_pwm_ops =3D {

[ ... ]

> +static int rockchip_pwm_v4_is_enabled(struct rockchip_pwm_chip *pc, bool=
 *enabled)
> +{
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	u32 val;
> +	u32 ctrl;
> +	int ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_ENABLE, &val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_CTRL, &ctrl);
> +	if (ret)
> +		return ret;
> +
> +	*enabled =3D (val & PWMV4_EN_BOTH_MASK) =3D=3D PWMV4_EN_BOTH_MASK &&
> +		   (ctrl & PWMV4_CTRL_COM_MASK) =3D=3D PWMV4_CTRL_CONT_CONF;
> +
> +	return 0;
> +}
> +
> +static int rockchip_pwm_v4_read_wf(struct pwm_chip *chip, struct pwm_dev=
ice *pwm,
> +				   void *_wfhw)
> +{

[ ... ]

> +	if (enabled) {
> +		if (wfhw->duty > wfhw->period)
> +			wfhw->duty =3D wfhw->period;
> +		if (!wfhw->duty)
> +			wfhw->offset =3D 0;
> +		else if (wfhw->offset > wfhw->period - wfhw->duty)
> +			wfhw->offset =3D wfhw->period - wfhw->duty;
> +
> +		wfhw->rate =3D clk_get_rate(v4->core);
> +	} else {
> +		wfhw->rate =3D 0;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can this miscompute PWMv4 timing or miss local updates if
PWMV4_REG_CLK_CTRL dividers or PWMV4_GLOBAL_CTRL_EN are left set?

rockchip_pwm_v4_set_clk_src() writes only PWMV4_CLK_SRC via WM16, and no
hardware reset is asserted.  If firmware leaves PWMV4_CLK_PRESCALE_F,
PWMV4_CLK_SCALE_F, PWMV4_CLK_GLOBAL, or PWMV4_GLOBAL_CTRL_EN set while
rockchip_pwm_probe_v4() adopts an enabled channel, those bits persist.

Because the waveform callbacks assume an undivided local v4->core clock
and never inspect or clear those fields, reported and programmed timing
uses the wrong rate, local updates can be ignored under global control,
and the disable settle delay underestimates the active period.

> +static int rockchip_pwm_v4_write_wf(struct pwm_chip *chip, struct pwm_de=
vice *pwm,
> +				    const void *_wfhw)
> +{

[ ... ]

> +	if (wfhw->rate && !pc->rate_exclusive) {
> +		ret =3D clk_rate_exclusive_get(v4->core);
> +		if (ret)
> +			return ret;
> +
> +		if (clk_get_rate(v4->core) !=3D wfhw->rate) {
> +			clk_rate_exclusive_put(v4->core);
> +			return -EAGAIN;
> +		}
> +
> +		ret =3D clk_enable(v4->core);
> +		if (ret) {
> +			clk_rate_exclusive_put(v4->core);
> +			return ret;
> +		}
> +
> +		pc->rate_exclusive =3D true;
> +	}
> +
> +	if (wfhw->rate)
> +		enable =3D FIELD_PREP_WM16(PWMV4_EN_BOTH_MASK, PWMV4_EN_BOTH_MASK);
> +	else
> +		enable =3D FIELD_PREP_WM16(PWMV4_EN_BOTH_MASK, 0);
> +
> +	if (wfhw->rate) {
> +		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
> +		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
> +		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
> +	}
> +	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);
> +
> +	if (!wfhw->rate && was_enabled) {
> +		/*
> +		 * In continuous mode, disabling only takes effect at the end
> +		 * of the current period. Wait for it before gating the clock,
> +		 * so the output settles at the configured inactive polarity.
> +		 * Cap the wait so a very low frequency cannot stall the PWM
> +		 * subsystem for minutes.
> +		 */
> +		delay_us =3D min(delay_us, 100000ULL);
> +		if (delay_us)
> +			fsleep(delay_us);
> +	}
> +
> +	if (!wfhw->rate && pc->rate_exclusive) {
> +		clk_rate_exclusive_put(v4->core);
> +		clk_disable(v4->core);
> +		pc->rate_exclusive =3D false;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should these six regmap_write() calls check their return values?

rockchip_pwm_v4_probe() initializes v4->map with
devm_regmap_init_mmio_clk(), so regmap_mmio_write() enables pclk on each
write and can return a negative error without updating the register.

If a write fails when enabling, v4->core stays enabled and rate-locked
with pc->rate_exclusive set while the PWM core records the new state
anyway.  If a write fails when disabling, v4->core is disabled and
unlocked and the function returns 0 while the hardware stays active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223035832.3903=
082-1-damon.ding@rock-chips.com?part=3D3
