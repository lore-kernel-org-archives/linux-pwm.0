Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898102;
	b=EJqLhG7NeisQyxFvL9QDZ77c3UXwEI+uJgFqG4aQW1Ss9JgECbGvkBUPeFd0oV/qABkY
	 0mRHciAwwjN4/0ML+dkQXppTPhcMZ850vTiDBPJcUTxRdCEZfEhKGuesKHpXugyagdgP0
	 zGH2iZmoeU0c7XRpj6n8qJpQLmPaZ6J6HCbxJXunKXPlzzfcFH+eQqMW76aovZehEVtYT
	 QM/mk3B/Et6D3o86b66m7ax3+XSOZ6pDJ3azVPQMs2boCzWCLaDv1+o/YWupEsMryTbAD
	 Hcn7mKgM//59M6YO8c9Rcnr3JTRKUlJzV7lyfpFy4l4jKBZ9eBmEzJ8sKAY8QyAGHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WGdh/souxcqsbRRCnSXRQ/eqvaRpY5CI9/LuEBeDshQ=;
	b=aOpdsp3nYURRYnyHWNOJgm7YunfaXO4aEZrCSwtpqJTXXQ6ntEt3hYmNyRi1WQVxEGor
	 D6jMHftFWIxYY6ctbhrOlHZrOIloXM+/y2r+7KoFHZkSNTm3kqhwm9zvnexpo28B8VoMi
	 8a2/evZARwa2USj5U8cUUWiCEdxQdvdUZ8cHpw0RYnLi9NC7sc6IXAlUD6me+jw8O0F6R
	 RkjdXls55W94ViMrFtB2gtQgEQGh532nh7o/C15l9FaKz7Gf+dZ2AdTSZvRd5Q2bM9MZ6
	 mYZVvufGdk8IfhXWrXfHa5ShSTXT5QyOY2MEGacKGJXbyEvFqjR4b3k0kMpVCmFxS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otrdE7Ye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6863E606A31A;
	Thu, 10 Dec 2026 10:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otrdE7Ye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8111F0092B;
	Thu, 10 Dec 2026 10:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898102;
	bh=WGdh/souxcqsbRRCnSXRQ/eqvaRpY5CI9/LuEBeDshQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=otrdE7YeDSY6zo4OfXoXgsVUzwwUD/VbrtLvNf9gEycfIGffz/9EA1UXlC/bQI8oC
	 zhqVRd9CNGZzcKYnEo6y0XHbP0HrZ5sEK7FWxvwDX26fgsHHaFZSYeTWSINUkL9bIm
	 u5bO6bmcsuVUUxF27z+CchT6MS2IyoK6S5Jr0mG8Z2ENOWMNr03sHnpSTpESIEDBpi
	 Qh7Bf/t4/jeaWpMC68GZJoCYjzY4r4Jyk8Q+/NSKJHdwjxlHiIcKTIRfBySVcfRoIT
	 0UUnJ7zkiGl6DOQdvJ7hiyZWVjEaFx/H2btt20zK22JBUO7lQg7C28ij4HlsqxfXDg
	 SIl6BHQEZ+KQw==
Message-ID: <sashiko-outbox-260793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/5] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210100131.2726134-5-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-5-damon.ding@rock-chips.com>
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
Date: Thu, 10 Dec 2026 10:21:41 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] counter: rockchip-pwm-capture: IRQ freed before disabling
  capture on remove
- [Medium] counter: rockchip-pwm-capture: enable IRQ before setting
  pc->enabled
- [Medium] counter: rockchip-pwm-capture: unquiesced IRQ in probe and
  raw INTSTS check
- [Medium] counter: rockchip-pwm-capture: missing synchronize_irq() and
  INTSTS clear
- [Medium] counter: rockchip-pwm-capture: missing platform MODULE_ALIAS
  for autoloading
- [Medium] counter: rockchip-pwm-capture: unconditional IRQs without
  events_configure
- [Medium] counter: rockchip: missing PWMV4_CTRL_UPDATE_EN in
  rkpwmc_enable_write()
- [Low] counter: rkpwmc_enable_write() mixes guard(mutex) with goto
  error unwinding
--

commit a3adb2e5ce04f4d8550d145eff4964245b21b954
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a Generic Counter driver for the capture function of
Rockchip's PWMv4 hardware block, exposing low and high polarity cycle
counts and capture events to userspace.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..850f5f326c296
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c
> @@ -0,0 +1,362 @@

[ ... ]

> +static int rkpwmc_enable_write(struct counter_device *counter,
> +			       struct counter_count *count,
> +			       u8 enable)
> +{
> +	struct rockchip_pwm_capture *pc =3D counter_priv(counter);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	int ret;
> +
> +	guard(mutex)(&pc->lock);
> +
> +	if (enable =3D=3D pc->enabled)
> +		return 0;
> +
> +	if (enable) {
> +		/*
> +		 * Capture interrupts require the APB clock to stay enabled, so
> +		 * keep a reference for as long as capture is running.
> +		 */
> +		ret =3D clk_enable(v4->pclk);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_enable(v4->core);
> +		if (ret)
> +			goto err_disable_pclk;
> +
> +		ret =3D clk_rate_exclusive_get(v4->core);
> +		if (ret)
> +			goto err_disable_core;
> +
> +		regmap_write(v4->map, PWMV4_REG_INTSTS, RKPWMC_INT_MASK);
> +		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
> +		regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);

[Severity: Medium]
Does PWMv4 hardware require pulsing PWMV4_CTRL_UPDATE_EN in PWMV4_REG_ENABLE
to latch PWMV4_REG_CTRL here?

In commit "pwm: rockchip: Add support for PWMv4", rockchip_pwm_v4_write_wf()
unconditionally writes PWMV4_CTRL_UPDATE_EN right after PWMV4_REG_CTRL even
when starting from a disabled state.  If capture mode has the same latching
requirement, omitting it prevents PWMV4_CTRL_CAP_FLAGS from taking effect,
producing no counts or capture interrupts.

> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(true) | PWMV4_INT_HPC_W(true));
> +		regmap_write(v4->map, PWMV4_REG_ENABLE,
> +			     PWMV4_EN(true) | PWMV4_CLK_EN(true));
> +
> +		pc->enabled =3D true;
> +
> +		return 0;
> +	}

[Severity: Medium]
Can unmasking interrupts and enabling capture before setting pc->enabled =3D
true cause initial capture events to report 0?

CPU0                                CPU1
rkpwmc_enable_write(1)
  regmap_write(..., PWMV4_REG_INT_EN, ...)
  regmap_write(..., PWMV4_REG_ENABLE, ...)
                                    rkpwmc_irq_handler()
                                      counter_push_event()
                                        ...
                                          rkpwmc_count_read()
                                            if (!pc->enabled) <-- returns 0
  pc->enabled =3D true

pc->enabled is also read without locking or READ_ONCE() in rkpwmc_count_rea=
d()
and rkpwmc_enable_read(), creating a data race with rkpwmc_enable_write().

In addition, PWMV4_REG_INTSTS is cleared before PWMV4_EN(false) stops the
channel, so an edge arriving in between can latch a stale status bit that
fires as soon as PWMV4_REG_INT_EN is unmasked.  Stopping the channel first,
configuring PWMV4_REG_CTRL, clearing PWMV4_REG_INTSTS, publishing
pc->enabled =3D true with proper ordering, and then unmasking interrupts and
enabling capture avoids both startup races.

> +	regmap_write(v4->map, PWMV4_REG_INT_EN,
> +		     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(=
false));
> +
> +	clk_rate_exclusive_put(v4->core);
> +	clk_disable(v4->core);
> +	clk_disable(v4->pclk);
> +	pc->enabled =3D false;
> +
> +	return 0;

[Severity: Medium]
Can disabling capture without synchronize_irq(v4->irq) and without clearing
PWMV4_REG_INTSTS race with an in-flight rkpwmc_irq_handler()?

CPU0                                CPU1
                                    rkpwmc_irq_handler()
                                      regmap_read(..., PWMV4_REG_INTSTS, ..=
.)
rkpwmc_enable_write(0)
  regmap_write(..., PWMV4_REG_INT_EN, ...)
  regmap_write(..., PWMV4_REG_ENABLE, ...)
  clk_disable(v4->core)
  clk_disable(v4->pclk)
  pc->enabled =3D false
rkpwmc_enable_write(1)
                                      counter_push_event()
                                      regmap_write(..., PWMV4_REG_INTSTS, c=
lr)
                                        <-- clears new capture IRQ

Any capture edge latched in PWMV4_REG_INTSTS just before PWMV4_EN(false)
also remains pending and can trigger a spurious 0-valued event on a later
shared interrupt.  Clearing pc->enabled only after stopping capture and
disabling v4->core also allows a concurrent rkpwmc_count_read() to read
hardware registers after capture is stopped.  Clearing pc->enabled first,
masking interrupts and stopping capture, calling synchronize_irq(v4->irq),
clearing PWMV4_REG_INTSTS, and only then releasing the clocks avoids these
races.

> +err_disable_core:
> +	clk_disable(v4->core);
> +err_disable_pclk:
> +	clk_disable(v4->pclk);
> +
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but rkpwmc_enable_write() mixes scope-based
guard(mutex)(&pc->lock) with goto-based error unwinding.  Per
include/linux/cleanup.h, a routine should either use scope-based cleanup (or
inline error returns) throughout or use explicit mutex_lock()/mutex_unlock()
with goto.

[ ... ]

> +static const struct counter_ops rkpwmc_ops =3D {
> +	.function_read =3D rkpwmc_function_read,
> +	.action_read =3D rkpwmc_action_read,
> +	.count_read =3D rkpwmc_count_read,
> +	.watch_validate =3D rkpwmc_watch_validate,
> +};

[Severity: Medium]
Should rkpwmc_ops implement .events_configure instead of unmasking both
PWMV4_INT_LPC and PWMV4_INT_HPC unconditionally in rkpwmc_enable_write()?

rkpwmc_count_read() reads the hardware registers directly and
rkpwmc_irq_handler() keeps no software state, so enabling capture without
active /dev/counterX watches (for example when polling sysfs) triggers two
wasted hard IRQs on every input period.  Because the parent MFD creates
v4->map via devm_regmap_init_mmio_clk(), each regmap_read() and
regmap_write() in hardirq context also calls clk_enable()/clk_disable() and
contends on the global clock enable_lock spinlock.

[ ... ]

> +	ret =3D devm_request_irq(dev, v4->irq, rkpwmc_irq_handler, IRQF_SHARED,=
 pdev->name, pc);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can rkpwmc_irq_handler() fire immediately on capture state left active or
pending by firmware or kexec?

Neither rockchip_pwm_v4_probe() nor rockchip_pwm_capture_probe() masks
PWMV4_REG_INT_EN, stops PWMV4_REG_ENABLE, or clears PWMV4_REG_INTSTS before
requesting the shared IRQ, while pc->enabled starts as false.  Because
rkpwmc_irq_handler() checks raw PWMV4_REG_INTSTS without checking
PWMV4_REG_INT_EN or pc->enabled, any pre-existing or stale bit immediately
pushes spurious 0-valued events without clock references held, cannot be
stopped via sysfs (since enable =3D=3D pc->enabled returns early), and can
falsely return IRQ_HANDLED on another device's shared interrupt.  Quiescing
capture before devm_request_irq() and checking enabled interrupt state in
rkpwmc_irq_handler() avoids this.

[ ... ]

> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
> +{
> +	struct rockchip_pwm_capture *pc =3D platform_get_drvdata(pdev);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +
> +	devm_free_irq(&pdev->dev, v4->irq, pc);
> +	counter_unregister(pc->counter);
> +
> +	if (pc->enabled) {
> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
> +		regmap_write(v4->map, PWMV4_REG_ENABLE,
> +			     PWMV4_EN(false) | PWMV4_CLK_EN(false));
> +
> +		clk_rate_exclusive_put(v4->core);
> +		clk_disable(v4->core);
> +		clk_disable(v4->pclk);
> +		pc->enabled =3D false;
> +	}
> +}

[Severity: Medium]
Does freeing the shared IRQ before disabling capture and unregistering the
counter leave hardware interrupts unhandled during remove?

If pc->enabled is true when rockchip_pwm_capture_remove() starts,
devm_free_irq() detaches the handler while level-triggered
PWMV4_INT_LPC/PWMV4_INT_HPC interrupts remain unmasked across blocking
counter_unregister(), risking an unhandled interrupt storm on a shared line.
Even if pc->enabled is false, sysfs remains live until counter_unregister()
completes, so a concurrent rkpwmc_enable_write(1) can unmask interrupts and
start capture after devm_free_irq().

Because counter_chrdev_release() frees counter->events_list without
events_list_lock once counter_unregister() clears counter->ops, remove
should serialize under pc->lock to block further enables, mask
PWMV4_REG_INT_EN, stop PWMV4_REG_ENABLE, and clear PWMV4_REG_INTSTS before
devm_free_irq(), then call counter_unregister() and release the clocks.

> +static struct platform_driver rockchip_pwm_capture_driver =3D {
> +	.probe =3D rockchip_pwm_capture_probe,
> +	.remove =3D rockchip_pwm_capture_remove,
> +	.driver =3D {
> +		.name =3D "rockchip-pwm-v4-capture",
> +	},
> +};
> +module_platform_driver(rockchip_pwm_capture_driver);

[Severity: Medium]
Will rockchip-pwm-capture fail to autoload when built as a module?

The parent MFD registers this child via
MFD_CELL_NAME("rockchip-pwm-v4-capture") without an OF compatible string, so
platform_uevent() emits MODALIAS=3Dplatform:rockchip-pwm-v4-capture, but th=
is
driver provides neither MODULE_ALIAS("platform:rockchip-pwm-v4-capture") nor
a platform_device_id table exported with MODULE_DEVICE_TABLE(platform, ...).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100131.2726=
134-1-damon.ding@rock-chips.com?part=3D4
