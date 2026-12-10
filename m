Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897956;
	b=3kG2D4FRd15kJG/jsOgr4NtGSUhnhgbaP2uq2BtGWU//VJDlQZNiU6u9roEgkg2Jklbl
	 AvaC7LGtJrOls5TuZ9b1HHFRrJiyKzuFc3BD8jZEeS/u7bh2s8kNLapF1UD/M0FMpEv91
	 +PRMeforn3hLrtpM50kxBMapZj7HZzk2gKVMIyCi8YHbYewb0EQJTJhYNfgti/B3Mra/d
	 XUqIbBil5kTBw+vr3ycQXAjdqwmutQOBQm3N/wRbQ/lJL8XcU9nwmeOWThb/fDFPtBLP5
	 qz+BYuwQFi3kd9JqAEv0MRaskCVmRY1/eH9AJXFKOMN+e+YXoawIr1cgMrW37GEQdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iOVfhb/NdYXzwFm6cZoSJT2ymgGxiq7B8IP0g1Ej+q4=;
	b=dalTmyb2V7YmTvkCM12mw5UhiIC482FMt90daN70NhVooeJR2JNh4bQkg8bOAgXLVqa3
	 iyhWY1F6cqBtLtb8ohptUwVgt6c+WVX/BMr8oD1AYOXbX0CzWg3t0QgIH0ztonTPsFleO
	 T9hTMnSKDvdxtVOSq5RAo2qYC0wnkoDcYFLvQBT/HmBt0uY7KinSOAr/RoVWDkMM5pIVJ
	 BZSKS6DfIW2nJm+eVvtKesm7cQ8YhnLZiiW/WXt4ldEKJqmflVeYXwbJKwjS5hi+zU0BM
	 AbVRWx8Azz7jsJhoAR4u8+o9+7kVMIPCijwI1gGld3EHLRMXosEIaOjnntBPXnJkqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io0mjqGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F847606A33E;
	Thu, 10 Dec 2026 10:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io0mjqGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E9A1F0092B;
	Thu, 10 Dec 2026 10:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897955;
	bh=iOVfhb/NdYXzwFm6cZoSJT2ymgGxiq7B8IP0g1Ej+q4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Io0mjqGfgNx/MKHNcpn/7bEwKvUlkcVWmaI8FBb0dZNHGkRSDoRX5SFr0EcReRhwJ
	 0CoZCj6item3b7YK/WJg5hVl7a5fWVsA4RRzvjVQAjV/a9HZWDKtbokfGk52GIGcct
	 TCtOzsz9R4CpKTCz9cbZn4klCCORDpVN77OUchFMHv9yJWukOK6BcHGak+/Md7rXis
	 4B5eECGr9jeTgmSutdKGNlXNSDqdQua9t7Eg8ooWTA48y6SvkMOdr50OIEQHeh1mDZ
	 kuqy6Ut2cdnEgdhQikXAPdOXFp8ak8gENr7/gT+djfGGI88g4Scpg4IuyV1D54lm5c
	 ZfcDqmjlPadww==
Message-ID: <sashiko-outbox-260774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/5] mfd: Add Rockchip PWMv4 core driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210100131.2726134-3-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-3-damon.ding@rock-chips.com>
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
Date: Thu, 10 Dec 2026 10:19:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mfd: rockchip-pwm-v4: missing select MFD_CORE in Kconfig
- [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
  active PWM mux
- [Medium] mfd: rockchip-pwm-v4: PWMV4_REG_CLK_CTRL not restored on
  system resume
- [Medium] mfd: rockchip-pwm-v4: clock source mux not restored on system
  resume
- [Low] mfd: redundant dev_err_probe() after platform_get_irq() in
  rockchip_pwm_v4_probe()
--

commit 5cedfedce94445bf32920e7e1817617bb55ee314
Author: Damon Ding <damon.ding@rock-chips.com>

mfd: Add Rockchip PWMv4 core driver

This commit adds the core MFD driver and shared register header for
Rockchip's PWMv4 hardware block, owning the shared regmap, clocks and
interrupt and registering the function device selected by
"rockchip,pwm-mode".

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f03..5cc2429ec3492 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1433,6 +1433,22 @@ config MFD_RN5T618
>  	  additional drivers must be enabled in order to use the
>  	  functionality of the device.
> =20
> +config MFD_ROCKCHIP_PWM_V4
> +	tristate "Rockchip PWMv4 multi-function core"
> +	depends on ARCH_ROCKCHIP || COMPILE_TEST
> +	depends on OF
> +	depends on HAS_IOMEM
> +	depends on COMMON_CLK
> +	select REGMAP_MMIO

[Severity: Medium]
Does MFD_ROCKCHIP_PWM_V4 need "select MFD_CORE"?

rockchip_pwm_v4_probe() unconditionally calls devm_mfd_add_devices(),
which has no stub when CONFIG_MFD_CORE is disabled.  Building with
CONFIG_MFD_ROCKCHIP_PWM_V4=3Dy and CONFIG_MFD_CORE=3Dn (or =3Dm) fails to l=
ink
with an undefined reference to devm_mfd_add_devices.

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..1bc54bca7637d
> --- /dev/null
> +++ b/drivers/mfd/rockchip-pwm-v4.c

[ ... ]

> +	ret =3D regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, PWMV4_CLK_SRC(val)=
);
> +	if (ret)
> +		return ret;
> +
> +	ddata->core =3D core;
> +
> +	return 0;
> +}

[Severity: Medium]
Can rockchip_pwm_v4_set_clk_src() switch the clock mux of an already
running PWM channel onto a gated clock?

rockchip_pwm_v4_probe() only prepares the working clocks with
devm_clk_get_prepared(), without enabling them, and
rockchip_pwm_v4_set_clk_src() writes PWMV4_REG_CLK_CTRL without checking
PWMV4_REG_ENABLE.  If the bootloader left a channel running on one clock
source (such as a display backlight or PWM regulator) while the device
tree selects a different "rockchip,clk-src", switching the live mux stalls
the output until the child driver enables ddata->core and changes the
output frequency without rescaling PERIOD, DUTY and OFFSET.

[ ... ]

> +	ddata->irq =3D platform_get_irq(pdev, 0);
> +	if (ddata->irq < 0)
> +		return dev_err_probe(dev, ddata->irq, "couldn't get irq\n");

[Severity: Low]
Is this dev_err_probe() redundant?  platform_get_irq() already reports
errors via dev_err_probe(), so calling it again logs a duplicate error
and overwrites the deferred probe reason on -EPROBE_DEFER; returning
ddata->irq directly avoids this.

[ ... ]

> +static struct platform_driver rockchip_pwm_v4_driver =3D {
> +	.probe =3D rockchip_pwm_v4_probe,
> +	.driver =3D {
> +		.name =3D "rockchip-pwm-v4",
> +		.of_match_table =3D rockchip_pwm_v4_of_match,
> +	},
> +};

[Severity: Medium]
Will PWMV4_REG_CLK_CTRL lose its configured clock source across system
suspend and resume?

rockchip_pwm_v4_set_clk_src() programs PWMV4_REG_CLK_CTRL only once in
probe, neither child driver ever writes it, and rockchip_pwm_v4_driver
has no dev_pm_ops resume callback.  When a non-PMU channel on RK3576
(pwm1 or pwm2) configured with "osc" or "rc" loses register state during
deep suspend, PWMV4_REG_CLK_CTRL resets to PWMV4_CLK_SRC_PLL while
ddata->core still points to osc_clk or rc_clk, leaving the resumed
channel stalled on a gated pwm_clk or running at the wrong frequency.

> diff --git a/include/linux/mfd/rockchip-pwm-v4.h b/include/linux/mfd/rock=
chip-pwm-v4.h
> new file mode 100644
> index 0000000000000..e6cb208466d01
> --- /dev/null
> +++ b/include/linux/mfd/rockchip-pwm-v4.h

[ ... ]

> +struct rockchip_pwm_v4 {
> +	struct device *dev;
> +	void __iomem *base;
> +	struct regmap *map;
> +	struct clk *pwm_clk;
> +	struct clk *osc_clk;
> +	struct clk *rc_clk;
> +	struct clk *pclk;
> +	struct clk *core;
> +	int irq;
> +};

[Severity: Medium]
Should struct rockchip_pwm_v4 save the selected clock-source mux value so
the driver can reprogram PWMV4_REG_CLK_CTRL on resume?

Right now rockchip_pwm_v4_set_clk_src() discards the selector after probe
and the regmap has no cache.  If a non-PMU channel loses register state
during suspend, PWMV4_REG_CLK_CTRL reverts to PWMV4_CLK_SRC_PLL while
software still enables ddata->core and computes ticks from its rate, so
both PWM output and capture break after resume unless the saved selector
is restored in a system sleep resume callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100131.2726=
134-1-damon.ding@rock-chips.com?part=3D2
