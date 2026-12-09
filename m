Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794402;
	b=BvcxoQjEg0QtlH9apyNyxA9V+essmtDvfy14fedui2mS3IcIxpoavfclJ6FlGdH1sYQx
	 DOVxo96amje+S0xm6wiJfFuJpFQJAkQdeZjyacTtyGF4QxST9TGPGlZOvtEZfi9gBKiiT
	 j69EKTgJU0sxNkGjtIlM0YpqY5YohxrWBC5bm1hjfPXQEZwsNFf9Ev5eWzdfwjkOk6Zg5
	 HWeVKPcr8YVQaCGgYBD4XBWsqF7JqS7RX0+hkpFBRM0Lefa6fiWCn9n2nlnrC1nfdwY42
	 v9/NeZrM+C/rhnWixtz0DD4U4xoyFN4LXJFU6RlFbjJuolDy7a2y6NCGmc+PSJfdxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TPO5KAX7ih0WOD43Pd5t/GvWvCIe11pc/hNuIGL9CUc=;
	b=UjEjnQlFRYfyS59JuTC5Y1FMsrqkg2OtgI4qDgLrwseO3JgQLtoEaQXgxGwVMmpqpFjA
	 lxhv+a6yy/NiUbF7JfbImRGuF5YXDyE9xchdYfN/+c2eSYlZ5/sWv/5O+D/aLzvBarrcT
	 ffWpujdusjZbGqi2ivtIKJsVjIns1G+Vj4QgV18tim4YRn3JOpDX831QXzCvgp2MAA/A0
	 otjnl0NTo11Ym7TSmJ2TZPR/RcxVNkIYzW8uL96G/gFLqLsdIpUO9C6quslqiu0LT02BL
	 vZbXpwe6hZnAZMUCEs5JKWmBBP690V4QQFHqHZwxQCFBuBCpRCqhFai4AOFEtHLvsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iktygkny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23138606A31D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 05:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iktygkny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A5E1F0092B;
	Wed,  9 Dec 2026 05:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796794401;
	bh=TPO5KAX7ih0WOD43Pd5t/GvWvCIe11pc/hNuIGL9CUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iktygknyi7m6hkAs1yL9NcWioGEAYm0E6MU/2IGBnFzF/MPEfwYJwVfLTdJvrQ+w7
	 G+jyaH3uGcSuF9FKAbW3+is4iQue8+3NsZtzyUCheltyBNIz9+RhqJJUzXWxJeAUb6
	 MYsfKCMFrZ/rjdtBj+fdq0r/2gToqowuFWVnwxveKrZlqOE+ORF29OsFcq/yOzrzGV
	 q4U0TNm8ZNNP3CjShwpl1FUqpTmc5snpcmY0YSetDNQ3Nb9IWMQ3MTwF47wFBDwAGv
	 V3qCRvCWDMDi+JL1H6dznNzA5aSoC14JlQ3WneSH+vymDGiZ591NWPkTKettBzrTzH
	 JD0GXrvhmUzeA==
Message-ID: <sashiko-outbox-258074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] clocksource: timer-cadence-ttc: Refactor common
 TTC resource setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Meher Thanmaiee" <meherthanmaiee.vanukuri@amd.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-cadence-ttc-pwm-v2-3-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
 <20261209-cadence-ttc-pwm-v2-3-824c712006e4@amd.com>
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
Date: Wed, 09 Dec 2026 05:33:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clocksource: race on initialized flag and sched_clock in
  ttc_timer_probe()
- [Low] clocksource: duplicate dev_err_probe() on ttc_init_common()
  failure
--

commit 6c7d0cd52bb3aaebc7b243303798fa8e3143cb4c
Author: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

clocksource: timer-cadence-ttc: Refactor common TTC resource setup

This commit factors the TTC MMIO mapping and timer-width property
parsing out of ttc_timer_probe() into a ttc_init_common() helper,
switching from devm_of_iomap() to devm_platform_ioremap_resource() and
using shared width and channel-offset macros.

> diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksourc=
e/timer-cadence-ttc.c
> index aeee95b3d8766..5efcedd70af78 100644
> --- a/drivers/clocksource/timer-cadence-ttc.c
> +++ b/drivers/clocksource/timer-cadence-ttc.c

[ ... ]

> @@ -463,38 +463,46 @@ static int ttc_setup_clockevent(struct clk *clk,
>  	return err;
>  }
> =20
> +static int ttc_init_common(struct platform_device *pdev,
> +			   void __iomem **base, u32 *timer_width)
> +{
> +	*base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(*base))
> +		return PTR_ERR(*base);
> +
> +	*timer_width =3D TTC_DEFAULT_TIMER_WIDTH;
> +	device_property_read_u32(&pdev->dev, "timer-width", timer_width);
> +
> +	return 0;
> +}
> +
>  static int ttc_timer_probe(struct platform_device *pdev)
>  {
> -	unsigned int irq;
> +	struct device_node *timer =3D pdev->dev.of_node;
>  	void __iomem *timer_baseaddr;
>  	struct clk *clk_cs, *clk_ce;
>  	static int initialized;
> +	unsigned int irq;
> +	u32 timer_width;
>  	int clksel, ret;
> -	u32 timer_width =3D 16;
> -	struct device_node *timer =3D pdev->dev.of_node;
> =20
>  	if (initialized)
>  		return 0;

[Severity: Medium]
Can concurrent probes for multiple TTC devices race on initialized and
corrupt sched_clock state?

Commit "clocksource: timer-cadence-ttc: Allow deferred probing"
replaced builtin_platform_driver_probe() (which forces synchronous
probing) with builtin_platform_driver().  With driver_async_probe=3D* on
a SoC with multiple cdns,ttc nodes, two devices can probe concurrently.

Both probes observe initialized =3D=3D 0, overwrite ttc_sched_clock_val_reg,
and call sched_clock_register() concurrently while registering duplicate
timers.  Because sched_clock_register() only disables local IRQs,
concurrent calls corrupt global sched_clock state.

Serializing ttc_timer_probe() with a static mutex or setting
PROBE_FORCE_SYNCHRONOUS on ttc_timer_driver would prevent the race.

> =20
> +	ret =3D ttc_init_common(pdev, &timer_baseaddr, &timer_width);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to map timer registers\n");

[Severity: Low]
Does this log a duplicate error when devm_platform_ioremap_resource()
fails?

devm_platform_ioremap_resource() already calls dev_err_probe() on every
error path via __devm_ioremap_resource(), so wrapping the return value
here emits a second message and couples the caller log text to MMIO
mapping inside ttc_init_common().  Returning ret directly avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cadence-tt=
c-pwm-v2-0-824c712006e4@amd.com?part=3D3
