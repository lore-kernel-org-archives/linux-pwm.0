Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846326;
	b=TIIgAe4MgakSSOSc4wHEAZYGKqhuZ6wWIldnYb7GlN/rHjLLw9QPsQMH5wk8JaRjve8W
	 45CpcztrgLx3R4xOnUpEUGaxpgVVMXndtpAlYsTmeJIxaDCD+o1JlmLDd0FpFGMR8hVQC
	 PbQAIZVoh77G35mG2EE+CrC7OFkvq9A/E4INKw96gcUvC8KRFDIz4GItqARi2PtLJGEf5
	 PotRToauMXLYRDthLW9nTmrhgi7/TgXpTi+HvI4TWKhXbI/Fsruthuq7J+CFI8bD4if00
	 jD0nEkkG2J7S1TEHwqgsF8f++0+9bCjVSd5YmjmBOxKfSs6FoddQhR/WUSf6UOC0u8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PXQNYQ+TPqA8jVjFv8F8h86WRCiv2VmZySNYMvk715k=;
	b=sv01XKHfMQH11pkXbhAqqeKChTzr1/R+BjzsbMLd8PIAB6pD0nzy9rA5uH4HOYGXG/Sr
	 MpeF77TXn8GILSwM1f6/e7yUo5KWXUia/Cm2IWAdg3OBceMbd7j1TdpUCdelbz1DaoDlF
	 DgD+iyod1VkJ/HJdchviYVzY3gCmSxwbfl5Byd3WSzbRWZzp+R0eX5o1OhQ+mrX9DdrTF
	 gvCm5H92GQ3JIYk+MgNxmuSLRvv5uoVi7qnSJUcQ9r1NB9ZcKw/1moiPoWRDPe9MUNh/9
	 PZM2OU54IGeSJVF3E5s5g5WHI7OhLNgTWU7agYrlWKp1XaGy42psgT1zF7yctMRPgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmO1cxAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1793606A335;
	Mon, 21 Dec 2026 09:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmO1cxAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB1E1F000DA;
	Mon, 21 Dec 2026 09:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846326;
	bh=PXQNYQ+TPqA8jVjFv8F8h86WRCiv2VmZySNYMvk715k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmO1cxAmvm2R5vsAbkKJV7myG4GZZiXlboPYgxh1pYAP60mAA+6AjxFM9wzPfthqs
	 IWNTUmAR/J6gzsa0M7URTOmkFMX+VCplZJIRpqtN7Do39IXFdevaMgWYqG9yjaKKRI
	 WRL9CyesvSRrSot6R1u2PlTm/CxTgi60jCh/qYoTtf/XndWGkhi9OwkOTNS5v8/TsY
	 V7u54u+YwXWqJfBWOiyp5ZYUhe4DkZgQrLy2Quf7OoN1vRNjxkP6N38N8IB7SBt1fy
	 j/RlY5fawWYHmJfXpFrwNK2KAyn8kzvJB7avlB0R4oL1dvDvCyVwZM+eeTOZd0at+S
	 S+8VZYP6Inh8g==
Message-ID: <sashiko-outbox-281362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/5] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221093424.3662272-5-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-5-damon.ding@rock-chips.com>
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
Date: Mon, 21 Dec 2026 09:45:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] counter: rockchip-pwm-capture: leak counter ref on close
  during remove()
- [Medium] counter: rockchip-pwm-capture: rkpwmc_events_configure()
  remove/resume races
--

commit d0f60d1010db0093121b5a4a36b84a3a9b3bd42c
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a Generic Counter driver for the PWM capture function
of Rockchip PWMv4 controllers, exposing high and low polarity cycle
counts and capture events via the parent MFD device's shared regmap,
clocks, and interrupt.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..a63f5d544a14f
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +static int rkpwmc_events_configure(struct counter_device *counter)
> +{
> +	struct rockchip_pwm_capture *pc =3D counter_priv(counter);
> +	struct counter_event_node *event_node;
> +	u32 int_en =3D PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false);
> +	bool requested =3D false;
> +
> +	if (READ_ONCE(pc->removing))
> +		return -ENODEV;

[Severity: Medium]
Can returning -ENODEV here leak the counter->dev reference?

During rockchip_pwm_capture_remove(), pc->removing is set before sleeping
in synchronize_irq() and devm_free_irq(), while counter->ops remains
non-NULL until counter_unregister() runs.  If userspace closes
/dev/counterX during that window, counter_chrdev_release() calls
counter_disable_events() -> rkpwmc_events_configure() and skips
put_device() on error:

drivers/counter/counter-chrdev.c:counter_chrdev_release() {
	...
	ret =3D counter_disable_events(counter);
	if (ret < 0) {
		mutex_unlock(&counter->ops_exist_lock);
		return ret;
	}

out_unlock:
	mutex_unlock(&counter->ops_exist_lock);

	put_device(&counter->dev);
	...
}

Because VFS ignores the return value of release(), put_device() is never
called for that file descriptor, permanently leaking the counter_device
and its associated resources.  Returning 0 when counter->events_list is
empty, or unregistering the counter before hardware teardown, avoids
triggering this leak.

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
Can a concurrent rkpwmc_events_configure() race with
rockchip_pwm_capture_remove() and leave capture interrupts unmasked in
PWMV4_REG_INT_EN?

CPU0                              CPU1
COUNTER_ENABLE_EVENTS_IOCTL
  rkpwmc_events_configure()
    READ_ONCE(pc->removing) =3D=3D 0
                                  rockchip_pwm_capture_remove()
                                    pc->removing =3D true
                                    mask PWMV4_REG_INT_EN
                                    rkpwmc_hw_disable(pc)
                                    devm_free_irq(...)
                                    counter_unregister(...)
                                      [waits on ops_exist_lock]
    WRITE_ONCE(pc->int_en, ...)
    regmap_write(...,
      PWMV4_REG_INT_EN, int_en)   <-- re-enables capture IRQs

Because rkpwmc_events_configure() runs under counter->events_list_lock
without holding pc->lock (and pc->removing =3D true is an unmarked store),
it can pass the pc->removing check before remove() sets it and then
re-enable capture interrupts after remove() masks them and frees the
shared IRQ.  Once counter_unregister() clears counter->ops,
counter_chrdev_release() skips counter_disable_events(), leaving
PWMV4_REG_INT_EN unmasked permanently.

Similarly, rkpwmc_resume() restores PWMV4_REG_INT_EN from
READ_ONCE(pc->int_en) without sharing a spinlock with
rkpwmc_events_configure(), so a concurrent close via delayed_fput_work
can race with resume and have a stale enabled mask written back.

Calling counter_unregister() first in rockchip_pwm_capture_remove()
drains active counter callbacks and removes the need for pc->removing,
and a spinlock shared between rkpwmc_events_configure() and
rkpwmc_resume() would serialize updates to pc->int_en and
PWMV4_REG_INT_EN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093424.3662=
272-1-damon.ding@rock-chips.com?part=3D4
