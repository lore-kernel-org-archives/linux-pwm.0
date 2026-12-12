Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067587;
	b=VXONUN9v37LYdS9uj9Rx/DM5IDXehhZ+DLMbMZcfajGiO039G73HlbvWaxD9LylK5cr1
	 6uTVFCSJqxiGmwYNuSHR9F0SjkKSK68bVhCS1Kvq70GE5AaKA6br0kyHcHuOhK2Dn4yPE
	 wMFeWrw0vls+hNvfhOHzAsfMX7r7GjYk2o+SMnjnCDTNENps1/IxizXdd4v0t0fJfu7pv
	 PccShgl/gm1mV2fxsWQif4qGZ9Rh674mbd+DLzkD8bjZ36BMGyofMneffvubYtrSTln1S
	 hBCsfZ7UketL/atbstb/13b3+QAUNJ1/0jrpOSilOBJEdEjsB6DV5J/N+QWh0XxGPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6wmblVbtrjW4jj072XwXPVOXTbIiJsmrI8uDzi3Lwk=;
	b=ZZXKjdRrlxxwbihq+T/KV7hA9mAwQ0rpSioaFz4JIaFjWzmTRBEqBgncsBQwEb6X8sxG
	 URqVJt63/nSbp5dY06K4kum0nmBq0A8CmZOOvm2/DSqKrtWuPmrH659fro8fGM8Eq8R56
	 GujCh1tWbZOdUvFb88kc/GdTztGRuXcfb6EZTMgQu5oYQ9tFLZuXoZ1+utOBxn3ZLw4Sn
	 tfS2WSBTocY/nPgcomRpYQSC9KgcdNlZ2NA4Gew8LXXZsXOc1pZuLH/A9zUgZu63elvAk
	 OB8FbINrjjy2d9Fvc5LGDy+FUEQo7/r2VgE61C2iTC94D3wrrXVyGWyI82eK+m2Pw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2FWQox1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40AC606A33F;
	Sat, 12 Dec 2026 09:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2FWQox1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1388B1F00936;
	Sat, 12 Dec 2026 09:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067587;
	bh=I6wmblVbtrjW4jj072XwXPVOXTbIiJsmrI8uDzi3Lwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m2FWQox1W7pOaF3iSyy4/jdsYOTuqOZJCxhX62Dlg7AGjMatF77nCSwzXtHH6EaMP
	 WhPy4RgJYjwO+xAHK/NoUwbazv0Cj3LblP/dGQv/f0T8bKWEgDwaY9dTWH7dQT+UTN
	 /2ixmJ0ZRxZK0RMBWxsQysSxy6WbrFMc0xDKlHFePTisUgKx/DTWYtCNo8CjxLyYdm
	 DpFubnD0mN6irnZ7rybY3muCEpdIXInkD6CZfrXIn29wv5udUzjkGYprqjfmVOdceC
	 ODCIDI7i8LFOFJM5QCXHHmMDh4LFWR9qeF4vBEq+nwVOQoXWfvB4e2M9dETy+UkJ59
	 IxKOSB/lQ4btw==
Message-ID: <sashiko-outbox-265274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/5] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212091332.2885891-5-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
 <20261212091332.2885891-5-damon.ding@rock-chips.com>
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
Date: Sat, 12 Dec 2026 09:26:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] counter: rockchip-pwm-capture: sleeping mutex in
  rkpwmc_enable_read()
- [Medium] counter: rockchip-pwm-capture: sysfs enable race during
  remove()
- [Medium] counter: rockchip-pwm-capture: missing suspend/resume PM
  callbacks
- [Medium] counter: rockchip-pwm-capture: zeroed capture events when
  disabling
- [Medium] counter: rockchip-pwm-capture: unconditional IRQs without
  events_configure
- [Medium] counter: rockchip-pwm-capture: missing PWMV4_CTRL_UPDATE_EN
  in enable path
--

commit e6997ae337754af4bcf22cf0eadef5670867539a
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a Generic Counter driver for the capture function of
Rockchip PWMv4 controllers, exposing high and low polarity cycle counts
and capture events using the parent MFD device's shared regmap, clocks,
and interrupt.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..7ef6ce062fd2e
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +static int rkpwmc_enable_read(struct counter_device *counter,
> +			      struct counter_count *count,
> +			      u8 *enable)
> +{
> +	struct rockchip_pwm_capture *pc =3D counter_priv(counter);
> +
> +	guard(mutex)(&pc->lock);
> +	*enable =3D pc->enabled;
> +
> +	return 0;
> +}

[Severity: High]
Can rkpwmc_enable_read() sleep in atomic context when called from the
interrupt handler?

rkpwmc_watch_validate() accepts watches on COUNTER_COMPONENT_EXTENSION
(the count enable attribute).  When a capture interrupt fires,
rkpwmc_irq_handler() -> counter_push_event() -> counter_get_data() ->
rkpwmc_enable_read() runs in hardirq context while holding
counter->events_list_lock with IRQs disabled.

Acquiring the sleeping mutex pc->lock there also creates an ABBA deadlock
with rkpwmc_enable_write(), which holds pc->lock across
synchronize_irq(v4->irq).  Since pc->enabled is already updated with
WRITE_ONCE() and read locklessly in rkpwmc_count_read(), reading
READ_ONCE(pc->enabled) here without taking pc->lock would avoid both
issues.

[ ... ]

> +		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
> +		regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);
> +		regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
> +
> +		WRITE_ONCE(pc->enabled, true);
> +
> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(true) | PWMV4_INT_HPC_W(true));
> +		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(true) | PWMV4_CLK_EN(=
true));

[Severity: Medium]
Does PWMV4_REG_CTRL need PWMV4_CTRL_UPDATE_EN pulsed in PWMV4_REG_ENABLE
to latch PWMV4_CTRL_CAP_FLAGS?

The sibling PWMv4 output driver unconditionally writes
PWMV4_CTRL_UPDATE_EN immediately after writing PWMV4_REG_CTRL, even when
starting from a disabled state:

drivers/pwm/pwm-rockchip.c:rockchip_pwm_v4_write_wf() {
	...
	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);
	...
}

If the hardware requires that update strobe to commit PWMV4_MODE_CAPTURE,
capture mode will silently fail to take effect and produce no counts or
interrupts.

[ ... ]

> +	WRITE_ONCE(pc->enabled, false);
> +
> +	regmap_write(v4->map, PWMV4_REG_INT_EN, PWMV4_INT_LPC_W(false) | PWMV4_=
INT_HPC_W(false));
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(=
false));
> +
> +	synchronize_irq(v4->irq);

[Severity: Medium]
Can clearing pc->enabled before synchronize_irq() push bogus 0 counts to
userspace?

CPU0                                CPU1
rkpwmc_enable_write(0)              rkpwmc_irq_handler()
  WRITE_ONCE(pc->enabled, false)      counter_push_event()
  regmap_write(..., INT_EN, 0)          rkpwmc_count_read()
  synchronize_irq(v4->irq)                if (!READ_ONCE(pc->enabled))
                                            *value =3D 0; <-- bogus 0 count

The same ordering occurs in rockchip_pwm_capture_remove() before
devm_free_irq().  Because the clocks remain enabled until after IRQ
synchronization, clearing pc->enabled after synchronize_irq() (and after
devm_free_irq() in remove) lets in-flight capture events read their real
hardware register values.

[ ... ]

> +static const struct counter_ops rkpwmc_ops =3D {
> +	.function_read =3D rkpwmc_function_read,
> +	.action_read =3D rkpwmc_action_read,
> +	.count_read =3D rkpwmc_count_read,
> +	.watch_validate =3D rkpwmc_watch_validate,
> +};

[Severity: Medium]
Should rkpwmc_ops implement .events_configure instead of unmasking both
capture interrupts unconditionally in rkpwmc_enable_write()?

rkpwmc_count_read() reads PWMV4_REG_LPC and PWMV4_REG_HPC directly and
rkpwmc_irq_handler() keeps no software state, so when no chrdev watch is
active every PWM period still triggers two hard IRQs whose events are
immediately dropped.  Because v4->map is created with
devm_regmap_init_mmio_clk(), each regmap access in hardirq context also
takes the regmap spinlock and toggles pclk under the global clock
enable_lock, risking unnecessary CPU overhead or IRQ storms on fast input
waveforms.

[ ... ]

> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
> +{
> +	struct rockchip_pwm_capture *pc =3D platform_get_drvdata(pdev);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	bool was_enabled;
> +
> +	mutex_lock(&pc->lock);
> +
> +	was_enabled =3D pc->enabled;
> +	WRITE_ONCE(pc->enabled, false);
> +
> +	/* Deassert the shared interrupt line before freeing the IRQ. */
> +	regmap_write(v4->map, PWMV4_REG_INT_EN, PWMV4_INT_LPC_W(false) | PWMV4_=
INT_HPC_W(false));
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(=
false));
> +	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
> +
> +	mutex_unlock(&pc->lock);
> +
> +	devm_free_irq(&pdev->dev, v4->irq, pc);
> +	counter_unregister(pc->counter);
> +
> +	if (was_enabled) {
> +		clk_rate_exclusive_put(v4->core);
> +		clk_disable(v4->core);
> +		clk_disable(v4->pclk);
> +	}
> +}

[Severity: Medium]
Can a concurrent sysfs write to enable re-enable capture after
rockchip_pwm_capture_remove() releases pc->lock?

CPU0                                CPU1
rockchip_pwm_capture_remove()
  mutex_lock(&pc->lock)
  was_enabled =3D pc->enabled
  WRITE_ONCE(pc->enabled, false)
  ... quiesce hardware ...
  mutex_unlock(&pc->lock)
                                    rkpwmc_enable_write(1)
                                      mutex_lock(&pc->lock)
                                      clk_enable(v4->pclk / v4->core)
                                      clk_rate_exclusive_get(v4->core)
                                      unmask INT_EN & enable capture
                                      mutex_unlock(&pc->lock)
  devm_free_irq(...)                <-- shared IRQ left unmasked
  counter_unregister(pc->counter)
  if (was_enabled) ...              <-- leaked clk & rate-lock refs

Until counter_unregister() removes the sysfs attributes,
rkpwmc_enable_write() has no teardown check under pc->lock.  Setting a
removing flag under pc->lock in remove() and returning -ENODEV from
rkpwmc_enable_write() when set would prevent leaking clock references and
leaving the shared interrupt line unmasked without a handler.

> +static struct platform_driver rockchip_pwm_capture_driver =3D {
> +	.probe =3D rockchip_pwm_capture_probe,
> +	.remove =3D rockchip_pwm_capture_remove,
> +	.driver =3D {
> +		.name =3D "rockchip-pwm-v4-capture",
> +	},
> +};

[Severity: Medium]
Does this driver need suspend and resume PM callbacks to preserve active
capture across system suspend?

The parent MFD driver restores PWMV4_REG_CLK_CTRL in
rockchip_pwm_v4_resume() because the PWMv4 block loses register state
during suspend, but nothing disables v4->pclk and v4->core on suspend or
restores PWMV4_REG_CTRL, PWMV4_REG_INT_EN, and PWMV4_REG_ENABLE on resume.
On resume, pc->enabled remains true while the hardware is reset, so
capture silently stops producing counts and events and writing 1 to enable
returns 0 without reprogramming the hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091332.2885=
891-1-damon.ding@rock-chips.com?part=3D4
