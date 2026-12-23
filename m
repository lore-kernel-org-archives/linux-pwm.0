Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000276;
	b=QSco+PB1D0d8urtG3iYleV/JgujBWfOk8ylLR/Eg1voeYi/+Xklw1wltadAguXvsieQO
	 e7vpWTjArD++TwZkUbklXQjwKWy87gE8sX2Zot2wOphGuIGD/h5kOXmhajRYC0qEIqYQG
	 5DGcG8D39RCO4H3DLfrqqn24XeSFkvjVz1QAtyvgkc6k3D7l1hH/KqUy4ChqXbLXC6ukN
	 eVNRFCuqUrongxN1OxTqaYRQ2HflixUUpSXXfAsefbY7LKDrr3cLgKjpSpiXQ1mX1E/bY
	 l3DWgWq9UiDGtsjAe7jM9yAiwrV9NyQdwFLG7GDSF0b+ZtvaYl+vVBDzBlzZSrvZXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2gjkdVPJUiw5dSYqvtbS5X93fpvVJdyu1wzgjQUgPM0=;
	b=zzqz3b63sxw/OWnTNTthdzBOUt9kJwFeQOBX6oXVhRdz8DwVf2X9sV/1RuJDJXzF/pmE
	 kd7rNvnJOcYWQLex6/DdYQTuyVfDn7Pxo8hHQ61MxB8PHyeCzeFlnzrDbeQgdCttWx7X1
	 One6AcQLfGUltA8d7qYlv9kz+4Zc62uIVLTbsVELFv8DjZZCLc7YnE+WtKIv7E2Hf/XZq
	 tArQC4IqHZXwV7MKDzA5wSsxYveXyBaKJqiSGpFQsU/yUfeMQk5pv0pxCZogbaHUlFpbI
	 YU5GhnGc1EvWt5V11mM++TAmO+R2g/Yn1tC6AkQrVHGGbyT9P35qPHDbiz25Hm0fo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2vY5nhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A8F606A31A;
	Wed, 23 Dec 2026 04:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2vY5nhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBEE31F000DA;
	Wed, 23 Dec 2026 04:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000276;
	bh=2gjkdVPJUiw5dSYqvtbS5X93fpvVJdyu1wzgjQUgPM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l2vY5nhLUpBY7h/PL74/YAVIhYgbfhiDE0VW+KWr2NTlfe1KNzkdsumvRfnms05m5
	 vdZqNRWEemksXbhLypgW2Qg/8T4EeGM4XnQTPTu4C3VN/v81JLdGr2HYrPIATvKwLo
	 NhE9snqGOeNN+Pvr1KPBa0DEmxgSwau7nlLaD/rN0nGd4VvAHi5fxm38bp/rVD8g1G
	 3gwcPLfd3qfzTKkjAwxMlr/aunKxmrCN8GD0iSKYVp49eg9ISCZVHTuZ3vnevZcRcD
	 MNCFoL8iYU8Ab/Fv/FQE0Y5TBj0+1dFUFU2V4cLa1nbjqjdp3ZQX9Hfo7hCEQw0S7D
	 9TOPGFbvynnSQ==
Message-ID: <sashiko-outbox-285493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 5/6] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261223035832.3903082-6-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
 <20261223035832.3903082-6-damon.ding@rock-chips.com>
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
Date: Wed, 23 Dec 2026 04:31:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] counter: rkpwmc_resume() skips INT_EN restore on
  rkpwmc_hw_enable() error
- [Medium] counter: rkpwmc_irq_handler() races with
  rkpwmc_events_configure() on INT_EN
- [Medium] counter: rockchip-pwm-capture: synchronize_irq() before
  clearing INTSTS
--

commit 9371e0d1f18a204d8089a4953dcc8959e3053404
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a generic counter driver for the PWM capture function of
Rockchip PWMv4 controllers, exposing high and low polarity capture counts
and capture events to userspace.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..d3b546fdd8c91
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +static void rkpwmc_hw_disable(struct rockchip_pwm_capture *pc)
> +{
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(=
false));
> +
> +	synchronize_irq(v4->irq);
> +	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
> +}

[Severity: Medium]
Can rkpwmc_irq_handler() still enter after synchronize_irq() returns
here?

Neither rkpwmc_enable_write() nor rkpwmc_suspend() masks
PWMV4_REG_INT_EN before calling rkpwmc_hw_disable().  If a capture edge
latches PWMV4_REG_INTSTS just before PWMV4_EN(false) takes effect, the
level-triggered interrupt stays asserted during synchronize_irq().

On GICv3, synchronize_irq() checks GICD_ISACTIVER rather than
GICD_ISPENDR, so a pending interrupt that has not yet been acknowledged
does not block it:

CPU0                              CPU1
rkpwmc_enable_write(0)
  rkpwmc_hw_disable()
    write ENABLE (false)
    /* INTSTS still latched */
    synchronize_irq()
                                  rkpwmc_irq_handler()
                                    read INTSTS & INT_EN
    write INTSTS (clear)
  rkpwmc_hw_put_clocks()
                                    counter_push_event()  <-- after disable

The handler can then run concurrently with rkpwmc_hw_put_clocks() and
push stale capture events after disable or suspend returns.  Clearing
PWMV4_REG_INTSTS (and masking PWMV4_REG_INT_EN under pc->int_lock in
rkpwmc_suspend()) before synchronize_irq() deasserts the line first.

[ ... ]

> +static irqreturn_t rkpwmc_irq_handler(int irq, void *data)
> +{
> +	struct rockchip_pwm_capture *pc =3D data;
> +	u32 intsts;
> +	u32 inten;
> +	int ret;
> +
> +	ret =3D regmap_read(pc->v4->map, PWMV4_REG_INTSTS, &intsts);
> +	if (ret)
> +		return IRQ_NONE;
> +
> +	ret =3D regmap_read(pc->v4->map, PWMV4_REG_INT_EN, &inten);
> +	if (ret)
> +		return IRQ_NONE;
> +
> +	intsts &=3D inten & PWMV4_CAPTURE_INT_MASK;
> +	if (!intsts)
> +		return IRQ_NONE;
> +
> +	regmap_write(pc->v4->map, PWMV4_REG_INTSTS, intsts);
> +
> +	if (intsts & PWMV4_INT_LPC)
> +		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 0);
> +
> +	if (intsts & PWMV4_INT_HPC)
> +		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 1);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Is rkpwmc_irq_handler() missing pc->int_lock around the INTSTS/INT_EN
reads and INTSTS clear?

rkpwmc_events_configure() holds pc->int_lock while clearing stale
PWMV4_REG_INTSTS bits and enabling the watched channel in
PWMV4_REG_INT_EN.  Because rkpwmc_irq_handler() does not take
pc->int_lock, a shared or other-channel IRQ can race with it:

CPU0                              CPU1
rkpwmc_irq_handler()
  read INTSTS (stale bit set)
                                  rkpwmc_events_configure()
                                    spin_lock(&pc->int_lock)
                                    write INTSTS (clear stale)
                                    write INT_EN (enable ch)
                                    spin_unlock(&pc->int_lock)
  read INT_EN (sees new bit)
  write INTSTS  <-- may clear a new event
  counter_push_event()  <-- delivers stale event

Holding pc->int_lock across the INTSTS/INT_EN reads and INTSTS clear in
rkpwmc_irq_handler(), and releasing it before counter_push_event(),
would close this race without inverting the events_list_lock ordering.

[ ... ]

> +static int rkpwmc_resume(struct device *dev)
> +{
> +	struct rockchip_pwm_capture *pc =3D dev_get_drvdata(dev);
> +	unsigned long flags;
> +
> +	guard(mutex)(&pc->lock);
> +
> +	if (pc->enabled) {
> +		int ret =3D rkpwmc_hw_enable(pc);
> +
> +		if (ret)
> +			return ret;
> +	}
> +
> +	spin_lock_irqsave(&pc->int_lock, flags);
> +	regmap_write(pc->v4->map, PWMV4_REG_INT_EN, READ_ONCE(pc->int_en));
> +	spin_unlock_irqrestore(&pc->int_lock, flags);
> +
> +	return 0;
> +}

[Severity: Medium]
Should rkpwmc_resume() still restore PWMV4_REG_INT_EN when
rkpwmc_hw_enable() fails?

If the PWMv4 block loses power during suspend and rkpwmc_hw_enable()
fails on resume, the PM core still continues resuming the system with
PWMV4_REG_INT_EN left cleared while software watches remain active.

Because rkpwmc_hw_enable() does not write PWMV4_REG_INT_EN, re-enabling
capture via sysfs later will silently drop events until userspace
re-runs COUNTER_ENABLE_EVENTS_IOCTL.  Restoring PWMV4_REG_INT_EN before
returning on error (or in rkpwmc_hw_enable()) avoids this divergence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223035832.3903=
082-1-damon.ding@rock-chips.com?part=3D5
