Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999248;
	b=1/rLcmoWDr+h3mQ1al63zQz7M6qDEwx+det+Zag7mO+20Zw0N0FE6666sFhYxo9zT0gI
	 d/eTO6bKTbTMNPO1IpNKhG4aCJzeX/WT5CyY58w3Zi8T3X49vSfp5EHEQnEbSrT3SHhcl
	 G73CYnBMe2rrwgZRbwOQLrFDafKoddFGcBmU48hbS8rpT/6jYegulg1GrGrzKF94kE8re
	 S8+qojLGFJqcgZzv99tKXgGBP2YHwT+839A4I6CmVip9mxskByT2ud5Weq4LiGR/KHZUj
	 1I1NRhJXSgCyVB3NhZyjhFF9MgLp/RXj0n7JJtgLsvFLTfpAPEUCYNyROZ6N6eJloJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GtSPDVNwC0VYihsd17y0/DsrCXsCrtDbenHVY4I7HI=;
	b=ZoKkOnOATVr5Yl7SPFQM7WqnwL9n3zKpfO3/0CYkR5fw2J+xIOQuZrV2JrAw1EJwZgKR
	 oIhABeXZTZmGyVTHgAexP9dF6jxFdyIfCEXhZfbEgVNNALLEgu3l4mPTgwOjv5ksqCHrX
	 YULxFMfjysHCqh3Zi90PIb4SBThC8GYhPPFrmV4JcOc2HbEUyCGNJAFU4utoDpTLfmx76
	 3V5vxI5gtZCsAc3y6fso/JafXOysO/PDeDVvmJ7eziUwxUHnxlGbgUr87CBj3l4TnBSU5
	 ah/LkADB2rWlKYwAur4yPMAFLMOS8AdkDPkpYTbLoDPB1OIaaBIM5FmyviMwtazYkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ArN/m119";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1071606A336;
	Wed, 23 Dec 2026 04:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArN/m119
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348311F000DA;
	Wed, 23 Dec 2026 04:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999248;
	bh=2GtSPDVNwC0VYihsd17y0/DsrCXsCrtDbenHVY4I7HI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ArN/m119su07Fl2dC3mJvEjYiKfw3YKrkIsaZla0JT8qLUzjZuNbBUcYTBLIT4dsL
	 tQldYzayJF8NemEL5GZX86Pfq9VY6KJYG21cPbVhu0zI96HSPNPcbCdNuFmhzh0oZg
	 EdDaAysCDXMLU8pyDCYEk7rtbg2FEHbC31FaohBRrG9X+lM21dTAngRpu2R24Fi1Es
	 MpH4Ko6b9c6j2RavipZsHUbf/0R9L1aR0ZSei8H6PHE809595H+e7PRIlbq8e32ShM
	 x0j4E3+7hGXcQ44G58OsN6A2HeDzXkZDrPxm3SbP7CCoCAtX8NbSmDf76SV2thq0Mj
	 QxO2RxW9iHEjA==
Message-ID: <sashiko-outbox-285457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/6] mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261223035832.3903082-3-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
 <20261223035832.3903082-3-damon.ding@rock-chips.com>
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
Date: Wed, 23 Dec 2026 04:14:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
  live clock mux
--

commit e6192671177bb854a25a95d5b40ee1941e3b3605
Author: Damon Ding <damon.ding@rock-chips.com>

mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver

This commit adds the core MFD driver for Rockchip's PWMv4 hardware block,
which owns the shared registers, clocks, and interrupt, selects the
working clock source from the device tree, and registers the configured
function device.

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..82c80194a1ed1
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
> +	if (!strcmp(src, "pwm"))
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_PLL);
> +	else if (!strcmp(src, "osc"))
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_CRYSTAL);
> +	else if (!strcmp(src, "rc"))
> +		ddata->clk_ctrl =3D PWMV4_CLK_SRC(PWMV4_CLK_SRC_RC);
> +	else
> +		return dev_err_probe(dev, -EINVAL, "invalid 'rockchip,clk-src' value '=
%s'\n", src);
> +
> +	ddata->core =3D devm_clk_get_prepared(dev, src);
> +	if (IS_ERR(ddata->core))
> +		return dev_err_probe(dev, PTR_ERR(ddata->core),
> +				     "couldn't get and prepare '%s' clock\n", src);
> +
> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this regmap_write() stall an already-running PWM channel during
probe?

If firmware left a channel active (such as a display backlight) on a
different clock source than rockchip,clk-src, writing PWMV4_REG_CLK_CTRL
switches the live channel onto ddata->core while its CRU clock gate is
still disabled, since devm_clk_get_prepared() only prepares the clock.

That stalls the counter and freezes the output pin until the child
driver probes and enables the clock.  Once enabled, the existing
hardware period and duty counts remain scaled for the bootloader's
clock rate, distorting the output frequency and later state readout.

Should rockchip_pwm_v4_set_clk_src() check PWMV4_REG_ENABLE and avoid
switching PWMV4_REG_CLK_CTRL while the channel is running?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223035832.3903=
082-1-damon.ding@rock-chips.com?part=3D2
