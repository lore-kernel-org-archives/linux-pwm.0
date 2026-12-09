Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794579;
	b=tlPnIAoCZiPZj6mpMiIYUmrQywqyXhvSf8I7m2i7xeeTyz8cZS93GF5TSRJcqD1ykZNm
	 tE44gSavD3rO9boevnjTVehIJfejeytm4n6af8x4R6aCnxutLSOrS2tyMwIbYfXyU8WlB
	 7QDLk8FPzvIsy2x5wwOfa/V3jrHsGVMnxwgkXUaS3VKZjr0KlMQj3MTPBirGfgN5l9ERU
	 q5JdVKcvIjDFzqt+lF15y2y5clEglCqCVv5Pm3o5DzChXFA/5lQlNj+0aBz5vYctoon7E
	 FrYQm2ALeCqPIlcVFrxly2R3HFkcImAKpIovDVWWobg4tD4CzbN5XLOd4oTQHdroiLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pdeEq5kORyFEmLAawvym+x6kt4fMT3g93hkonW6gzNk=;
	b=VKsdirvcl46GrxhY1kZ93MiAzycI+IWAJnyXN9kukIPCQEhBbj4iHBEko6+8weRjESnb
	 P5FGKjso0Hzs6ILv6eKDvl1vnwIxTFvAKyZdVF2vJpa5EBUzwh/MFQusW81GvYsZSigns
	 TPtBHZW1RC4IjEfNs0WJsaelkSTHSOegtewO/87dp7LZOv9cIwf4i+0awA2wL2Xcw1I+M
	 Q0T3HgFXMpAigBSCqMIQdOXiD84TV7mmu+d6vZWLUXyZhvPSn7lWgrrR9GGY5HcyjgVZY
	 1bnQy597epKWfgoSYDy5mcUXBmDs5D96QHIPL3/hVCPh3/B1/kYJ+cR/ax3xlxnI+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gktuIxRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC580606A31D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 05:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gktuIxRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8951F0092B;
	Wed,  9 Dec 2026 05:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796794578;
	bh=pdeEq5kORyFEmLAawvym+x6kt4fMT3g93hkonW6gzNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gktuIxRDsCcrwFrhacTHDiIyplLhtF9Tj0xIXS3akfEXBbdTGzquynvnk6qQ253lG
	 EMt0OzCDACbAoTKtcMwO9xSXYHi/7oDRTegDYlDLnVk6/rgDcEHBkMu0uUEFR7lg6t
	 pCWBw3Fn8iIuKx6piomjO04Jb+KV2dvrThnnH9GCmGMyukZJlzNXWY7pkUCdAk8Pxj
	 tirHVjZuwkG+EcNHD4KbDCRfYJ2taAidHqkHEeGiV6urJ1NeQJup+fZa1tvMiKC4zi
	 Y15EuRG5XXl1Y24vl6Moy8PnHEiuyxL6iVY9NPWRS6ZrKEI09rs40sCjfAlE/QxGPr
	 mG1CBn3s+wHxA==
Message-ID: <sashiko-outbox-258075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] clocksource: timer-cadence-ttc: Allow deferred
 probing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Meher Thanmaiee" <meherthanmaiee.vanukuri@amd.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-cadence-ttc-pwm-v2-2-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
 <20261209-cadence-ttc-pwm-v2-2-824c712006e4@amd.com>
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
Date: Wed, 09 Dec 2026 05:36:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clocksource: timer-cadence-ttc: concurrent probe race on
  initialized flag
- [Low] clocksource: timer-cadence-ttc: spurious pr_err() on deferred
  clock probe
- [Low] clocksource: timer-cadence-ttc: missing Fixes trailer for
  deferred probe fix
--

commit ccf5ab28f06384d73e9c4c7263aaf72bee8dac47
Author: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

> clocksource: timer-cadence-ttc: Allow deferred probing
>
> The TTC timer probe calls of_clk_get(), which can return -EPROBE_DEFER
> when the clock provider is not yet available. The existing
> builtin_platform_driver_probe() uses one-shot probing and cannot retry
> a deferred probe.
>
> Replace it with builtin_platform_driver() to retain the probe callback
> for deferred-probe retries. Remove the __init annotations from
> ttc_timer_probe(), ttc_setup_clocksource(), and ttc_setup_clockevent()
> so these functions remain available after initialization.
>
> Move the initialized flag assignment to after clocksource and
> clockevent registration succeeds so that a retried probe does not see
> initialized =3D true and return early before the timer is configured.
>
> platform_driver_probe() implicitly sets suppress_bind_attrs. Preserve
> this restriction explicitly because the driver has no remove callback,
> and unbinding could release the register mapping while the clocksource,
> clockevent, sched_clock, and IRQ handler still use it.
>
> Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

[Severity: Low]
This looks like a bug fix for deferred probing of the TTC timer.  Should th=
is
include:

  Fixes: f5ac896b6a23 ("clocksource/drivers/cadence-ttc: Use ttc driver as =
platform driver")

> diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksourc=
e/timer-cadence-ttc.c
> index 8be13d344007f..aeee95b3d8766 100644
> --- a/drivers/clocksource/timer-cadence-ttc.c
> +++ b/drivers/clocksource/timer-cadence-ttc.c

[ ... ]

> @@ -463,7 +463,7 @@ static int __init ttc_setup_clockevent(struct clk *cl=
k,
>  	return err;
>  }
> =20
> -static int __init ttc_timer_probe(struct platform_device *pdev)
> +static int ttc_timer_probe(struct platform_device *pdev)
>  {
>  	unsigned int irq;
>  	void __iomem *timer_baseaddr;
> @@ -476,8 +476,6 @@ static int __init ttc_timer_probe(struct platform_dev=
ice *pdev)
>  	if (initialized)
>  		return 0;
> =20
> -	initialized =3D 1;
> -
>  	/*
>  	 * Get the 1st Triple Timer Counter (TTC) block from the device tree
>  	 * and use it. Note that the event timer uses the interrupt and it's the

[Severity: Low]
Now that ttc_timer_probe() supports deferred probing, will the of_clk_get()
error paths log spurious errors whenever the clock provider is not ready ye=
t?

Both IS_ERR(clk_cs) and IS_ERR(clk_ce) paths call pr_err() unconditionally
even on -EPROBE_DEFER.  Switching them to dev_err_probe() avoids the log no=
ise
and records the deferral reason.

Similarly, irq_of_parse_and_map() returns 0 on failure and is turned into
-EINVAL, so a deferred interrupt controller will fail permanently instead of
propagating -EPROBE_DEFER as platform_get_irq() would.

[ ... ]

> @@ -522,6 +520,8 @@ static int __init ttc_timer_probe(struct platform_dev=
ice *pdev)
>  	if (ret)
>  		goto put_clk_ce;
> =20
> +	initialized =3D 1;
> +
>  	pr_info("%pOFn #0 at %p, irq=3D%d\n", timer, timer_baseaddr, irq);
> =20
>  	return 0;
> @@ -541,9 +541,11 @@ static const struct of_device_id ttc_timer_of_match[=
] =3D {
>  MODULE_DEVICE_TABLE(of, ttc_timer_of_match);
> =20
>  static struct platform_driver ttc_timer_driver =3D {
> +	.probe =3D ttc_timer_probe,
>  	.driver =3D {
>  		.name	=3D "cdns_ttc_timer",
>  		.of_match_table =3D ttc_timer_of_match,
> +		.suppress_bind_attrs =3D true,
>  	},
>  };
> -builtin_platform_driver_probe(ttc_timer_driver, ttc_timer_probe);
> +builtin_platform_driver(ttc_timer_driver);

[Severity: Medium]
Can concurrent probes now race on the static initialized flag and global
sched_clock state?

builtin_platform_driver_probe() forced PROBE_FORCE_SYNCHRONOUS, serializing
probes.  Switching to builtin_platform_driver() drops that guarantee, and
moving initialized =3D 1 to the end of ttc_timer_probe() widens the race wi=
ndow
across blocking setup calls.

On multi-TTC SoCs booted with driver_async_probe=3D* or
driver_async_probe=3Dcdns_ttc_timer, two TTC devices can probe in parallel:

CPU0                          CPU1
ttc_timer_probe(ttc0)         ttc_timer_probe(ttc1)
  if (initialized) /* 0 */      if (initialized) /* 0 */
  ttc_setup_clocksource()       ttc_setup_clocksource()
    sched_clock_register()        sched_clock_register()  <-- races on cd.s=
eq

Both probes see initialized =3D=3D 0, register duplicate timers, race on
ttc_sched_clock_val_reg, and call sched_clock_register() concurrently across
CPUs.  Because update_clock_read_data() only disables local IRQs, this can
corrupt the cd.seq latch state.

Serializing ttc_timer_probe() with a mutex or setting
.probe_type =3D PROBE_FORCE_SYNCHRONOUS on ttc_timer_driver.driver would cl=
ose
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cadence-tt=
c-pwm-v2-0-824c712006e4@amd.com?part=3D2
