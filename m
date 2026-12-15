Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337554;
	b=po/ogcibzZ5EiIN/s/MUzomv+kAhNnBF/sV2U+FXk0nrVzTzx1mXM+L9N0XiJpoojPQP
	 ln4sjDbFtwYzyZlqWZC80neBb+uSMVfBI+wLma3ME3jkTH6yaTxD5Rko3ekyWFUDLaSNe
	 Ce7GybmjPqW99v49r9btcS+o1Bd6x9vXKzECysa5/pfrWQ2MtOprjVVy+MlywhwkOAcGu
	 MVp+j8cAHlyT1KQHJ3jOr7APxMugtqVRFFB7az0Kz4e9zBkJOvIHSXOE0L/VukIqeFn41
	 CQZHB5CnJ/7SwCaE6GxErjaND+DvxeriWIHrZX+OEQGzkWBQGVSr8aB4p1pug4PXqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j0LHUNBOicYXsCd2qSvMKru8/j2aZzQZ1sD6cgzjvBg=;
	b=mFoxyaQP5/nJJ/ajNfR2ZGyS9GHVBvTCq/EbxgH06229sD5hf4S+aDQjTsh+ysgdJDCb
	 A3zhBaNskOLqTSzOsx+fSfRg/DNX/vNcD7ZcC2QyrYb8Bup+WTuYlQuo2mC2zhLtdS0uX
	 RRCm2NvoBTe3afxQ0p9j4ul7A9n7uZbFuzjJiXex1Daauf6Nd6cCKTYlbkQepJ61Qz7Fp
	 sYXSb/0Xwl62+Z7/1HfyKpLLwtX52vVZLHNtRgrfDv1R8FtsG6RRrbpJmSxD7T/mAMZRq
	 Be8FLwkDo6JuWR3UXuOZZKQtXUZ6uQaOG8s3PTer8jrnBgO3HZpztSsI0vnCqIOnhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYHtPYhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383CF606A31D;
	Tue, 15 Dec 2026 12:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYHtPYhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C413B1F00936;
	Tue, 15 Dec 2026 12:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337554;
	bh=j0LHUNBOicYXsCd2qSvMKru8/j2aZzQZ1sD6cgzjvBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VYHtPYhnRqwhiIyDRD6V0aTSl1t2faVTVEPMx6/LB5YtL+CZ9WnL8gmBujF2YNcKt
	 DP12cK43vjzm64q2qTL9786G/Ha73T1BTtO8B9fjosPfh+1jqbpHaUBKXgHrmin0H+
	 49CZKnsecp2aNWiV49vce+EaRCw0ctA3x8InuzxIZCrE1zP86rGmCdWjpgudMpkCMp
	 UNF8tXRVxDbgoSnGpewOeFHkGFfsb3hNYzDrw3fzqLpZTOpBg8KbP+4ENZDUu6iwKY
	 cz+BnXOSymHi1Bssj/WpGLKc4MqD9dbfULz95ZON+L4hBDfqSBRehiwrx3Ql/jfPPR
	 cBmIWHHDaSIDw==
Message-ID: <sashiko-outbox-270585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/5] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215121235.3176738-5-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-5-damon.ding@rock-chips.com>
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
Date: Tue, 15 Dec 2026 12:25:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] counter: rockchip-pwm-capture: uninitialized int_en and early
  IRQ unmask
- [Medium] counter: rockchip-pwm-capture: events_configure() races with
  remove()
- [Medium] counter: rockchip-pwm-capture: late INTSTS clear in
  rkpwmc_irq_handler()
--

commit a277c243112bdbb52e07b90405f845a6e20ccfb5
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a counter driver for the PWM capture function of Rockchip
PWMv4 controllers, exposing high and low polarity cycle counts and capture
events using the parent MFD device's shared regmap, clocks, and interrupt.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..615cf8e6453b1
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +	if (intsts & PWMV4_INT_LPC) {
> +		clr |=3D PWMV4_INT_LPC;
> +		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 0);
> +	}
> +
> +	if (intsts & PWMV4_INT_HPC) {
> +		clr |=3D PWMV4_INT_HPC;
> +		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 1);
> +	}
> +
> +	if (clr)
> +		regmap_write(pc->v4->map, PWMV4_REG_INTSTS, clr);

[Severity: Medium]
Can clearing PWMV4_REG_INTSTS after counter_push_event() silently drop
capture events?

PWMV4_REG_INTSTS is write-1-to-clear, while counter_push_event() reads
PWMV4_REG_LPC or PWMV4_REG_HPC via rkpwmc_count_read() and wakes waiters.
If a new edge arrives after the count read and before the trailing write,
this clears the newly asserted status bit and drops the event.

Writing intsts to PWMV4_REG_INTSTS before calling counter_push_event()
would allow an edge completing during or after the read to re-assert it.

[ ... ]

> +static int rkpwmc_resume(struct device *dev)
> +{
> +	struct rockchip_pwm_capture *pc =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&pc->lock);
> +
> +	regmap_write(pc->v4->map, PWMV4_REG_INT_EN, READ_ONCE(pc->int_en));
> +
> +	if (!pc->enabled)
> +		return 0;
> +
> +	return rkpwmc_hw_enable(pc);
> +}

[Severity: Medium]
Does rkpwmc_resume() write a no-op mask or unmask capture interrupts too
early?

rockchip_pwm_capture_probe() disables capture interrupts in hardware but
leaves pc->int_en at 0.  Because PWMV4_REG_INT_EN uses 16-bit write-enable
masks via FIELD_PREP_WM16(), writing 0 on resume before
rkpwmc_events_configure() has run is ignored by hardware.

When watches are active, writing PWMV4_REG_INT_EN before clearing
PWMV4_REG_INTSTS and calling rkpwmc_hw_enable() can fire spurious
interrupts from stale status bits, leaves interrupts unmasked if
rkpwmc_hw_enable() fails, and skips clearing INTSTS if !pc->enabled.

Initializing pc->int_en to PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false)
in probe and restoring PWMV4_REG_INT_EN after clearing PWMV4_REG_INTSTS
and enabling hardware would avoid both issues.

[ ... ]

> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
> +{
> +	struct rockchip_pwm_capture *pc =3D platform_get_drvdata(pdev);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	bool was_enabled =3D false;
> +
> +	mutex_lock(&pc->lock);
> +
> +	pc->removing =3D true;
> +
> +	if (rkpwmc_hw_is_enabled(pc, &was_enabled))
> +		dev_warn(&pdev->dev, "failed to read enable state\n");
> +
> +	/* Deassert the shared interrupt line before freeing the IRQ. */
> +	regmap_write(v4->map, PWMV4_REG_INT_EN,
> +		     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
> +
> +	rkpwmc_hw_disable(pc);
> +
> +	mutex_unlock(&pc->lock);
> +
> +	devm_free_irq(&pdev->dev, v4->irq, pc);
> +	counter_unregister(pc->counter);
> +
> +	if (was_enabled)
> +		rkpwmc_hw_put_clocks(pc);
> +}

[Severity: Medium]
Can rkpwmc_events_configure() race with rockchip_pwm_capture_remove() and
leave capture interrupts permanently unmasked?

Until counter_unregister() sets counter->ops to NULL, an open counter fd
can still run COUNTER_ENABLE_EVENTS_IOCTL.  rkpwmc_events_configure() runs
under counter->events_list_lock, does not check pc->removing, and shares no
lock with remove():

CPU0                                CPU1
rockchip_pwm_capture_remove()
  mutex_lock(&pc->lock)
  pc->removing =3D true
  regmap_write(..., INT_EN, ...)
  rkpwmc_hw_disable(pc)
  mutex_unlock(&pc->lock)
  devm_free_irq(...)
                                    counter_enable_events()
                                      rkpwmc_events_configure()
                                        regmap_write(..., INT_EN, int_en)
                                          <-- unmasks after IRQ freed
  counter_unregister(pc->counter)

Once counter_unregister() clears counter->ops, closing the fd in
counter_chrdev_release() skips counter_disable_events(), so those capture
interrupt bits remain enabled in hardware after removal completes.

Guarding pc->removing and PWMV4_REG_INT_EN updates with a spinlock_t so
rkpwmc_events_configure() checks pc->removing and returns -ENODEV would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215121235.3176=
738-2-damon.ding@rock-chips.com?part=3D4
