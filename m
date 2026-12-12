Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067975;
	b=UnDsn54+fV2kywRvt5F4n1jxgMyy06yylJcb1ad0JmMhiNCeh9/1mRRP6orNFw3aC9t/
	 k6KfoBtR3T0Ups6HzGnnyDmvIjNqqQyiKWn9VP3RQxTu6C7p02oRbnMP616ET45FDzYyj
	 QV4cPW5hZLoaiVjkyeQRkEX/fpBXa93Fwmf7yllyQ0fM4c3Em/C0znQoctm/ub/snVueA
	 c3EMitXKkdBXs0hMyqvg7C8NNdP1MCzI3LUZ7YFCYKNLJv0SeEeWk4FZcetcdfTY88PIA
	 P2fIq+A8CizZsG+kQEMkH7YCs1YNbH+IrPfBCY8tm1UJNkFDpOlFEMwQYBnQxLqZz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DBtrYxux/6U2UZfpjA7gTqRvH08VrL1QmRJmaOhQGp8=;
	b=o1WwSVuOmn39TwbA5IpwSHj68FZGBFsF2nk2+nkt9gIx/9QHpPgk8TJm1aE7SOZpdEiB
	 gds4pfkB3JyGxdcK17p0nNbuJirk52E6J7QdXoLPiKvT5/8Gs7xSqo4iGYdQ9AXpP84SE
	 fHkw94zISD/qEJuQ0qRwFB/MBP5TAb7yQSjx15spJssCLLPDRJyjMmv5xk0d1BrTzQcop
	 BVp4JltP+WZ9mM6EPgF4smAORWtGtnnTj5ZLCic3NzVISEDmF+B9Qe7RdA3EAno+ayVKc
	 okpnQcVdASImY47bBMerMcMphAFCx1bL7MPUlcOuvZFNRl/bfv0DvGeI78i6aW5NIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJKyqphr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F60606A331;
	Sat, 12 Dec 2026 09:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJKyqphr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602051F01564;
	Sat, 12 Dec 2026 09:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067974;
	bh=DBtrYxux/6U2UZfpjA7gTqRvH08VrL1QmRJmaOhQGp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJKyqphrGZNXugltSqN0dIPRJ+Mf6YmSP3xvOQnJU8jNi5ioYny8Quqb5wtAoYUdZ
	 q6tmxA7amMImqvNuE7hW4RjEoxBQNToVV3s6FjOnmJlAcJOvDnteX22NWOKRk/BRUL
	 lOWWKAuxU1aH6gZjpVwV5l7ZPUr5nY1eNtCtEouAr2pkp9kHz46FHnI3NpqcdCIvO+
	 PRcDYnpMCLGLEoYR8LFIU8Q6yIGoF2UCFbu/RaVqilyX7VAEiRexd1WWx385BPHFbr
	 93VPO1IJR7sni9lQC015u6Lk98GkTAKNH6VIJmuOTy5VnvfISjCW87N048Rurshizn
	 Y4fIiB0y0u48w==
Message-ID: <sashiko-outbox-265278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/5] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212091332.2885891-4-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
 <20261212091332.2885891-4-damon.ding@rock-chips.com>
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
Date: Sat, 12 Dec 2026 09:32:53 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pwm: rockchip: clock/rate-lock leak in
  rockchip_pwm_v4_write_wf() on disable
- [Medium] pwm: rockchip: unchecked regmap_write() calls in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: rockchip_pwm_v4_read_wf() ignores CTRL
  polarity and alignment
- [Medium] pwm: rockchip: PWMv4 ignores PWMV4_REG_CLK_CTRL divider and
  global bits
- [Medium] pwm: rockchip: of_node refcount leak in
  rockchip_pwm_probe_v4()
- [Medium] pwm: rockchip: OF node refcount leak from
  device_set_of_node_from_dev()
--

commit e2586b3bdae5d6db25f06dfd320e406f1a67a191
Author: Damon Ding <damon.ding@rock-chips.com>

pwm: rockchip: Add support for PWMv4

This commit adds Rockchip PWMv4 support to the existing pwm-rockchip driver
by binding to the rockchip-pwm-v4-output MFD child device and implementing
the PWM core waveform API using the parent device's regmap and core clock.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..7c943ba15f2bd 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> @@ -236,6 +250,278 @@ static const struct pwm_ops rockchip_pwm_ops =3D {
>  	.apply =3D rockchip_pwm_apply,
>  };
> =20

[ ... ]

> +static int rockchip_pwm_v4_read_wf(struct pwm_chip *chip, struct pwm_dev=
ice *pwm,
> +				   void *_wfhw)
> +{

[ ... ]

> +	ret =3D regmap_read(v4->map, PWMV4_REG_CTRL, &ctrl);
> +	if (ret)
> +		return ret;
> +
> +	if (rockchip_pwm_v4_is_enabled(val) &&
> +	    (ctrl & PWMV4_MODE_MASK) =3D=3D PWMV4_MODE_CONT) {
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

[Severity: Medium]
Should rockchip_pwm_v4_read_wf() also check PWMV4_DUTY_POL,
PWMV4_CTRL_OUT_MODE, and PWMV4_CTRL_UNALIGNED in PWMV4_REG_CTRL?

If firmware leaves a continuous-mode channel configured with active-low duty
polarity, centre-aligned output, or aligned offset mode, reporting the raw
PERIOD, DUTY, and OFFSET registers misrepresents the active waveform.

Because pwm_device_request() caches that readback in pwm->state, a later
pwm_apply_might_sleep() requesting the same normal-polarity state matches
the cached state in __pwm_apply() and returns 0 without calling
rockchip_pwm_v4_write_wf().

[ ... ]

> +static int rockchip_pwm_v4_write_wf(struct pwm_chip *chip, struct pwm_de=
vice *pwm,
> +				    const void *_wfhw)
> +{

[ ... ]

> +	if (wfhw->rate && !pc->rate_exclusive) {
> +		ret =3D clk_enable(v4->core);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_set_rate_exclusive(v4->core, wfhw->rate);
> +		if (ret) {
> +			clk_disable(v4->core);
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

[Severity: Medium]
Can these regmap_write() calls fail and leave the clock state out of sync
with hardware?

The parent MFD driver initializes v4->map with devm_regmap_init_mmio_clk(),
so regmap_mmio_write() calls clk_enable() on pclk and can return an error
without writing the register.

Ignoring those errors returns 0 to the PWM core while leaving newly acquired
v4->core enable and exclusive rate locks unreleased on an enable failure, or
gating v4->core while the hardware enable bit is still set on a disable
failure.

[Severity: Medium]
Does PWMV4_REG_CLK_CTRL need its prescale, scale, and global clock bits
cleared or accounted for?

rockchip_pwm_v4_set_clk_src() in drivers/mfd/rockchip-pwm-v4.c only updates
the write-masked PWMV4_CLK_SRC bits, leaving PWMV4_CLK_PRESCALE_F,
PWMV4_CLK_SCALE_F, and PWMV4_CLK_GLOBAL untouched.

If firmware or kexec leaves any of those bits set, rockchip_pwm_v4_write_wf=
()
programs PERIOD, DUTY, and OFFSET assuming an undivided v4->core clock,
producing the wrong output timing; rockchip_pwm_v4_read_wf() and the disable
settle delay also miscalculate timing for the same reason.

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
> +
> +		if (pc->rate_exclusive) {
> +			clk_rate_exclusive_put(v4->core);
> +			clk_disable(v4->core);
> +			pc->rate_exclusive =3D false;
> +		}
> +	}

[Severity: Medium]
Can nesting the pc->rate_exclusive cleanup inside the was_enabled check leak
the v4->core clock enable count and exclusive rate lock?

PWMv4 loses register context across suspend (rockchip_pwm_v4_resume() only
restores PWMV4_REG_CLK_CTRL), and pwm_class_suspend() skips non-sysfs
channels.  After resume, PWMV4_REG_ENABLE reads 0 while pc->rate_exclusive
is still true, so disabling skips clk_rate_exclusive_put() and clk_disable(=
).

That keeps v4->core enabled and blocks rate changes on sibling PWMv4
channels sharing the clock.  Only the settle delay depends on was_enabled;
the rate_exclusive cleanup should run whenever !wfhw->rate &&
pc->rate_exclusive.

[ ... ]

> @@ -300,10 +594,67 @@ static const struct of_device_id rockchip_pwm_dt_id=
s[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, rockchip_pwm_dt_ids);
> =20

[ ... ]

> +static int rockchip_pwm_probe_v4(struct platform_device *pdev,
> +				 struct pwm_chip *chip)
> +{

[ ... ]

> +	device_set_of_node_from_dev(dev, dev->parent);

[Severity: Medium]
Does device_set_of_node_from_dev() leak a reference on dev->parent->of_node
when the MFD child platform device is released?

device_set_of_node_from_dev() calls of_node_get() and sets dev->of_node, but
leaves pdev->dev.fwnode NULL.  When the child device is destroyed (after
normal probe or a failed pwmchip_add()), platform_device_release() only puts
pa->pdev.dev.fwnode, leaking the parent node reference.

Using platform_device_set_of_node_from_dev(pdev, dev->parent) instead also
sets pdev->dev.fwnode so platform_device_release() balances the refcount.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091332.2885=
891-1-damon.ding@rock-chips.com?part=3D3
