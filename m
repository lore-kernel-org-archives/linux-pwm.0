Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846280;
	b=e3K/E9IM34BvEcCE9AOq5QikwQuJwQ6Pmvjfg7tg9LMSdg6hloMNCzZtD3XwyRX9yQC2
	 vJO+bqmiUZWwrX+EQsLgXG8LVRRLo9SA45QYBDKVqTWdJQ67ASAv8j+q0BUs0B2L6H54m
	 s5eXfzSNzHibMP1TopfZYOzeBWp9TieIiahNy59215TJ3W8Puce+qYRPfDsFxAiJi1h/v
	 9m0RS0+CNU1EQL6OThom2tYCH8gUKPjKl4nSPgBETNn8j2NH9mEZrufSWyVDN1gppEJCO
	 gJI6+LA018BRloVcDbYsZmR/oXaS4lDfAJtfb8snYENX3hHkTMV1eWXuVSkRbLXZpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vpse6A5Jdf5o4vfUlpFROMlGNQj9F8XogQO+Tv1wXNY=;
	b=SSH6dkU3Sxx6zcUVH9KrqaMnwP0qHsQAJSmiB2j/U+lF1lcVcugKktkDLh5P+6nkzI9n
	 CUp1n2NDc1kWH5zF9BkHvNWkh4/OBZdTISXH4C8c3yPaIWxeRcPHManGLihG3TkNuKOz+
	 igD+ZEbj//5sUrTxBDCyzQwQ5dkj2Mwn/Tac0adDSAyrsIb9QRZS2heaRxphIEiJj3A7x
	 7NK/QELNwxjxydfvLWoddxtuw9uLqfoe7OnuiMPnXG1+qPMerPoq9KsSUXZ8CD3y7+xeJ
	 6oA8IuX/l9GL2lntZvL6STpMotvaQa9xnMZgOE8VIC6EOOWi4ga9O+t4BxTX1DA63CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmRyxLHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2742606A33A;
	Mon, 21 Dec 2026 09:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmRyxLHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DFA1F000DB;
	Mon, 21 Dec 2026 09:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846279;
	bh=vpse6A5Jdf5o4vfUlpFROMlGNQj9F8XogQO+Tv1wXNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VmRyxLHXif3iKusLcPEqJ+9XKMvOdfrHyyiREIciJvC+ldi/V0YxCxUHd/E6cVZHW
	 Pt+fApd4qTEpWvgQSQxA+1ICfGiaG8ifyAdMe9F2iHNHDP7VvYdGm1Gp4OT3GM7yyH
	 7bM+GSeZwy+OGTC19UNK73WAThvcOx89p0/TzkE4S85LbxMaiQnF6HQ9EHnrZZN65N
	 1Ov5aKPSlE675gH7x1LYLofbZJ5mrRbQ3ffi7wSx0je/gjNb5H/VuFpOI5AGizudY6
	 6M30i9FSFQU7hHVvvv3cj60X4ZBu5kmxd5bUKLM95wEYjGdLKF4mCxBkFOq+vQPtws
	 bpjhj43iuMfrQ==
Message-ID: <sashiko-outbox-281360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/5] mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221093424.3662272-3-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-3-damon.ding@rock-chips.com>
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
Date: Mon, 21 Dec 2026 09:44:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: rockchip-pwm-v4: ignored regmap_write() errors in probe
  and resume
- [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
  live mux
--

commit deeacbb4b35bb8cbfc05cf51d95e89e409e2945d
Author: Damon Ding <damon.ding@rock-chips.com>

mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver

This commit adds the Rockchip PWMv4 MFD core driver, which owns the shared
MMIO registers, clocks, and interrupt for a PWMv4 channel and registers the
child function device selected by the "rockchip,pwm-mode" device-tree
property.

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..82c80194a1ed1
> --- /dev/null
> +++ b/drivers/mfd/rockchip-pwm-v4.c
> @@ -0,0 +1,176 @@

[ ... ]

> +static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
> +{

[ ... ]

> +	ddata->core =3D devm_clk_get_prepared(dev, src);
> +	if (IS_ERR(ddata->core))
> +		return dev_err_probe(dev, PTR_ERR(ddata->core),
> +				     "couldn't get and prepare '%s' clock\n", src);
> +
> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);

[Severity: Medium]
Can writing PWMV4_REG_CLK_CTRL here break glitch-free handoff of a channel
that firmware already left running?

devm_clk_get_prepared() only prepares ddata->core without enabling its
hardware gate, and RK3576 PWMv4 working clocks are gated CRU clocks.  If
firmware left a backlight or regulator channel active on a different clock
source, switching the mux here onto a gated clock stalls the running counter
and freezes the output until the child driver probes and enables the clock.

> +
> +	return 0;
> +}
> +
> +static int rockchip_pwm_v4_resume(struct device *dev)
> +{
> +	struct rockchip_pwm_v4 *ddata =3D dev_get_drvdata(dev);
> +
> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
> +
> +	return 0;
> +}

[Severity: Medium]
Should rockchip_pwm_v4_set_clk_src() and rockchip_pwm_v4_resume() propagate
the return value of regmap_write()?

Because ddata->map is backed by pclk via devm_regmap_init_mmio_clk(),
regmap_mmio_write() returns early without writing the register if
clk_enable() fails.  Ignoring that error leaves the hardware clock mux at
its default PLL source instead of matching ddata->core, so child drivers
would compute timing against the wrong clock rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093424.3662=
272-1-damon.ding@rock-chips.com?part=3D2
