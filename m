Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337463;
	b=d9XrHPpYJxq0zlgyD0UDuTsNdYKayc54nnCCapBzJl8JkQU/9WHxYzz0ksQQPD79VnHo
	 qnTpBPh1w3IL73QURNd2wmnbZ0Bu/MHoKKN+Iz+3e7MXGkxP70WxDDDsF4jKIiH6PSoeA
	 Iicc4DFfiFAbVZPeeHxNl0DuK1J/hfbw+mRZ/v5HUOz/cjTgixGcWukSVP0R4zphmLwMY
	 pfylvtFOcKEu7bihxyEicmgWP7KMoK1i2F63KNSx34P9JcsgTYNJWQWu5zC64cTvTiECv
	 yDDgQYPTLOPWFoeaFi+CnX0DnrRidt9kuYtAlQZDKcv7NZG/JNSWJzPg1tZ684vf0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fi3bMNGpgy3zaS0M3ntSMbPCH72HOAQohYrKv921/tY=;
	b=hFG89Ns+isOntQJ3+eTZ6H02vQqjPvIajzgUqB/qnIwNuGNtjxetRPrUuMoH72wjR6gp
	 gt1NwzGGSQ2cczBaZG+I+PgVtDtalPLeCZywOYS65OVQU5lDklfW0RxC5E8/evNGcX6NF
	 TroOfy0jq6h+rPOFuhlsscNXXxyp3/NRaXlGEIjQhwXaHvlJxmLethi1xxeSSR7yH1Ss+
	 gBbMYQxCdFqdoR2HqlCWNXv0AgNwnI65SqHi4V+0s3h8tYNRW+MOjGVp5plOfDuvuQhVq
	 SkmJhLbXmtTWlC+ANVXqDve8tGKZkCKRCS1k9AWtuWb9XATXseMIhzXY93/hOztSIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4lPwYlN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BA0606A327;
	Tue, 15 Dec 2026 12:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4lPwYlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2AB1F01564;
	Tue, 15 Dec 2026 12:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337463;
	bh=Fi3bMNGpgy3zaS0M3ntSMbPCH72HOAQohYrKv921/tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J4lPwYlNWZFUtKX0tigFQPBbfu/3BJpwCJxrW+O7G7s8WWMXtk57pZ+NsKfPbqgii
	 RcOYK/9wpEBlt62lPPESxqsF7EzRziL0PLpn3eOeUlzvgRhEOVS6pwkpDvPykh9C0C
	 jJG8L0WiQmFRbdGJ4TnI1iMZepAW5iRauz4TTmr5SUmU1tviEWEgx563RkS6twrrDD
	 GRYliU9XUvgDWJgRhip8lcEBu2JZBGuOXcpxhvjYqWh8no2lnkupAyzeq+ftotO4Xe
	 SZxtZ0EvdS73hoyzq3J0T9OpZg9S8f5lB8u0jV6SR2HdSM6tRaMGiBH3nFCg5Gt/Sn
	 Hn+dpegJF/4fA==
Message-ID: <sashiko-outbox-270581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/5] mfd: Add Rockchip PWMv4 core driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215121235.3176738-3-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-3-damon.ding@rock-chips.com>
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
Date: Tue, 15 Dec 2026 12:24:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mfd: rockchip-pwm-v4: ignored regmap_write() errors in probe
  and resume
- [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
  active clock mux
- [Low] mfd: rockchip-pwm-v4: rockchip_pwm_v4_probe() prepares
  unselected clocks
- [Low] mfd: rockchip-pwm-v4: commit subject omits driver prefix
--

commit e25640a3fa2ee0ab8638aae632b4cc95bbc4838e
Author: Damon Ding <damon.ding@rock-chips.com>

mfd: Add Rockchip PWMv4 core driver

This commit adds an MFD core driver for the Rockchip PWMv4 hardware block
that owns the shared registers, clocks, and interrupt, selects the clock
source from device tree, and registers the chosen function child device.

> mfd: Add Rockchip PWMv4 core driver

[Severity: Low]
MFD subsystem conventions expect commit subjects to include the driver
prefix in the form "mfd: <driver>: <Capitalized description>", such as
"mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver".

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..14978b0336980
> --- /dev/null
> +++ b/drivers/mfd/rockchip-pwm-v4.c

[ ... ]

> +static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
> +{
> +	struct device *dev =3D ddata->dev;
> +	const char *src;
> +
> +	if (device_property_read_string(dev, "rockchip,clk-src", &src))
> +		src =3D "pwm";
> +
> +	if (!strcmp(src, "pwm")) {
> +		ddata->core =3D ddata->pwm_clk;
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_PLL);
> +	} else if (!strcmp(src, "osc")) {
> +		ddata->core =3D ddata->osc_clk;
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_CRYSTAL);
> +	} else if (!strcmp(src, "rc")) {
> +		ddata->core =3D ddata->rc_clk;
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_RC);
> +	} else {
> +		return dev_err_probe(dev, -EINVAL, "invalid 'rockchip,clk-src' value '=
%s'\n", src);
> +	}
> +
> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
> +
> +	return 0;
> +}

[Severity: Medium]
Can rockchip_pwm_v4_set_clk_src() break glitch-free handoff of a
bootloader-enabled PWM channel?

rockchip_pwm_v4_probe() only prepares the working clocks with
devm_clk_get_prepared(), leaving the target CRU clock gate disabled
until the child PWM driver probes.

If firmware left the channel running on a different clock source than
rockchip,clk-src, writing PWMV4_REG_CLK_CTRL here switches the live mux
onto a potentially gated clock and changes the output frequency without
rescaling the active period, duty, and offset registers.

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
Should rockchip_pwm_v4_set_clk_src() and rockchip_pwm_v4_resume()
propagate errors from regmap_write()?

Because ddata->map is created with devm_regmap_init_mmio_clk(),
regmap_mmio_write() skips the MMIO write and returns an error if
clk_enable() on pclk fails.

Discarding the return value lets probe register the child device or
resume report success while PWMV4_REG_CLK_CTRL stays out of sync with
ddata->core, causing child drivers to use the wrong clock frequency.

[ ... ]

> +	clks[0] =3D &ddata->pclk;
> +	clks[1] =3D &ddata->pwm_clk;
> +	clks[2] =3D &ddata->osc_clk;
> +	clks[3] =3D &ddata->rc_clk;
> +	for (i =3D 0; i < ARRAY_SIZE(clk_names); i++) {
> +		*clks[i] =3D devm_clk_get_prepared(dev, clk_names[i]);
> +		if (IS_ERR(*clks[i]))
> +			return dev_err_probe(dev, PTR_ERR(*clks[i]),
> +					     "couldn't get and prepare '%s' clock\n", clk_names[i]);
> +	}

[Severity: Low]
Does rockchip_pwm_v4_probe() need to acquire and keep prepared all
three working clocks (pwm, osc, rc) when rockchip,clk-src statically
selects only one into ddata->core?

The other two clocks remain permanently prepared for the device's
lifetime and can fail probe if unavailable, and pwm_clk, osc_clk, and
rc_clk in struct rockchip_pwm_v4 are never used by child drivers.

Parsing rockchip,clk-src first and calling devm_clk_get_prepared() only
for pclk and the selected clock would avoid preparing unused clocks and
drop the three unused fields from struct rockchip_pwm_v4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121235.3176=
738-2-damon.ding@rock-chips.com?part=3D2
