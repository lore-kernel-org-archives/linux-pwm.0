Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067675;
	b=ldEuLE1w9Mk/RE5eoiBZF5bonRmqeuBowSfD8T6b0fKb7XL+WKfslV0CsOfUqKtu5Gya
	 TUq2FRBGsAcWRCK6Lzre9pzXpjF82lkJKX2X9vw9T/H7vgRjgTQOrqWR6/w7v0t1BBK4H
	 2HIZiBXn6TAjoSfARh2UKCyjMXH9QwCrxIDlPzm3vDjFXoFIUv6pqzuIEeCcJN29VWYPD
	 SlaWZSRKJWBBLUFoY6YMnRRCv7JoQXwT+SCHImU/a+u8MsrcTZOeNJVNcD95uAsMCd7on
	 uV5czg0DQ9mniNXtv+s1xjWqksHQTMdYD6X7jDtA0OAtyk5M86hED1saliRnuGRPbHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v8IPgHxHb2EPd2F74cKoWvgytMMY8qv60bQTxHyoFm0=;
	b=WWxMGKqXd16Ez4FFILiVhx1LXIz1nK1uUDxu+f10lewgjY3od0pMJnjGQ9nnLSDdlO98
	 4QTsCzfsgDRhUFIjNKzjMbXrDbS9/Zs3sgmWv/Qhif6dprxlDCkWwNpaVAkgBjZRvIN8S
	 SrTpkrZE7o3eO8orw/R4+zmhRqw+Q8m8B86J7OSnrZ0/LZ4qPYKbuNrWRqF5Z5uPySAZ+
	 yNOEOx9yh9JBs2HoqqpYbE8VcOzs+5L/tAytRSSwv+X8rKbylqxJcyp+Wz5gqJmFjFDG+
	 sYBCdi4OVKFm+oarMHBaJScknC08Xg14FyrWgrWfutCq554AR05ChCzcvCSmfkXDv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN2Yg6es;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F2A606A327;
	Sat, 12 Dec 2026 09:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN2Yg6es
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778841F00936;
	Sat, 12 Dec 2026 09:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067674;
	bh=v8IPgHxHb2EPd2F74cKoWvgytMMY8qv60bQTxHyoFm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dN2Yg6es3v+3fYXOQbfKv1L6SdKnaM3RcI0QYsOi38UCR4wH/agZNoqqI3Q4axbn6
	 wZjRrk6wo+u5VSVFOfkbpHNLQMVoOw5RdFt4XDLnXsnzIIWpLQ/Oyp4HgUo5DcK6Tx
	 YZNCG2vkID2K8+cNgg13UIcXFD7oYRlfKB/YjGmQ67R9rlVZowHYsTGcCUqaewN14q
	 U6fiwGcSo6FTUZ0dmyrTW4hJqY6xjWqWjl3QYFZtEiacsmmJyU06ZcHqhsjBegRk6I
	 V5UYfCKQqaoWxrjiayqpMqtI7Fkw1M3DMuTxoPhtLnYkeu39V8+EG0ZtiDGybkpgD+
	 8qtMcpEnKR0Jw==
Message-ID: <sashiko-outbox-265276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/5] mfd: Add Rockchip PWMv4 core driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212091332.2885891-3-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
 <20261212091332.2885891-3-damon.ding@rock-chips.com>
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
Date: Sat, 12 Dec 2026 09:27:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: rockchip-pwm-v4: ignored regmap_write() errors in probe
  and resume
- [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
  active PWM mux
- [Low] mfd: rockchip-pwm-v4: missing pm_sleep_ptr() wrapper on driver
  pm ops
--

commit 5f7550e3439ae8572e107ace2b3c412f5abea1d2
Author: Damon Ding <damon.ding@rock-chips.com>

mfd: Add Rockchip PWMv4 core driver

This commit adds the core MFD driver for Rockchip's PWMv4 hardware block,
owning its shared MMIO regmap, clocks, and interrupt.  It selects the worki=
ng
clock source from device tree and registers the function device chosen by
rockchip,pwm-mode.

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..889fc67ffd698
> --- /dev/null
> +++ b/drivers/mfd/rockchip-pwm-v4.c
> @@ -0,0 +1,183 @@

[ ... ]

> +static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
> +{

[ ... ]

> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
> +
> +	return 0;
> +}

[Severity: Medium]
Can switching PWMV4_REG_CLK_CTRL here disrupt a PWM channel left running by
the bootloader?

rockchip_pwm_v4_probe() only calls devm_clk_get_prepared() and does not ena=
ble
ddata->core.  If firmware left the channel enabled on another clock source,
this switches the live mux onto a potentially gated clock and shifts the
output frequency without rescaling period, duty, or offset.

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
errors from regmap_write()?

ddata->map uses devm_regmap_init_mmio_clk(), so regmap_mmio_write() skips t=
he
write and returns an error if clk_enable() on pclk fails.  Ignoring it leav=
es
PWMV4_REG_CLK_CTRL out of sync with ddata->core, causing child drivers to u=
se
the wrong clock rate.  Both functions can return regmap_write() directly.

[ ... ]

> +static struct platform_driver rockchip_pwm_v4_driver =3D {
> +	.probe =3D rockchip_pwm_v4_probe,
> +	.driver =3D {
> +		.name =3D "rockchip-pwm-v4",
> +		.of_match_table =3D rockchip_pwm_v4_of_match,
> +		.pm =3D &rockchip_pwm_v4_pm_ops,
> +	},
> +};

[Severity: Low]
Should this use pm_sleep_ptr(&rockchip_pwm_v4_pm_ops)?

rockchip_pwm_v4_pm_ops is defined with DEFINE_SIMPLE_DEV_PM_OPS(), so taking
its address directly keeps the empty struct dev_pm_ops in .rodata when
CONFIG_PM_SLEEP is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091332.2885=
891-1-damon.ding@rock-chips.com?part=3D2
