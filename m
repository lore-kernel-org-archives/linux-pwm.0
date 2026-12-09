Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794353;
	b=HG50fZjjiANiRhUMjVG09DtmX9f6alVSdwkV0s/W7HQXtnOyY4R2yxoap/5AMa/o7XJ1
	 ttmj57wNhcZKk2RW1r+z1lMO3A2s+MVTRDqWFgHanUW747pxTuuV9gbg5Rqqd0CDjRg9h
	 ay7sIWfAdoQENCKHU+5uGUOYRVW7aff33ek6x5t1Ob0qvUD4QoGBkc8+gEHeXxR5ZPm1L
	 LSNCXd5fXI9OkXBa98iPQ1lVWO1ehFZP6uyLyAzZ8m+2YatIUvWE0SFrMJLzEzOrvqLiA
	 JDNEE1Q4GsL0MEZu6afVaoCiL3i1O9g/9sjUoztIR4s+P6+5HhVLV2TiM73l6zwk/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mv4+D5VTXK3LBgkpkPEi7b8t5mARyYIoXqoD85SJmYs=;
	b=X3H7coCNDo4hmJhEp7tribKPxzNLJVqK1YAwEUbFT+Q1jfAa1wSBmqnAMAiiiZw05igo
	 jdGTpQKyREaGCjpaGmxF25wWoguDdAlMKy458HPc2KCHEzVhNvfpo9heShhTVHEN0hnFm
	 vSnamS3IFZYCjBmwlgXDfF/r/dFJxp7mE9EVeZpwQ3MPtlkhl8PxRXNszpU9YxwyidRKR
	 4jeIZU1u/tFhB1nww38peNWqFwlUMKzUQpVSVTHlyTL2Gx6NKoWdGipg7hFl6IsyFi016
	 H6+innKg/o23p6XG9/zg105CXVJo2PBgn/YSIP7o26iTUTEFcUR+acEsuCNIszr2vQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpbbeqSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB7D606A320
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 05:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpbbeqSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C881F0092B;
	Wed,  9 Dec 2026 05:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796794353;
	bh=Mv4+D5VTXK3LBgkpkPEi7b8t5mARyYIoXqoD85SJmYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LpbbeqSJm2k8oJI1y277zMm1yoG5ezpcUe9WiKKlCGPAnUUAUP1HVu4Qop8QcyldT
	 okPkSj6WuI86h45qw7htPT3NRN0tnBEAxums5mots9Tzq+m1ADIMKU8j/88uBtjcET
	 G5EP6oIpnledryt3SZpzFZZMkwRS9s4N8RdzxQwSS4nCvxPbXyycy49ycy/m09zKVn
	 krneFjVWlPJvDAsUYBzK/awwRTCIIgKHd6S/qGU5nqmEX/Md4NIiak+fyAkXFQPqXu
	 S6DwaGq5m4IHphItxde+0JsqLSzR1nM2SVNGjB2qh0F5TpUVxIqAwvWA+CExohLvNp
	 LOm1rJoPbYieQ==
Message-ID: <sashiko-outbox-258073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] clocksource: timer-cadence-ttc: Add PWM
 auxiliary-device support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Meher Thanmaiee" <meherthanmaiee.vanukuri@amd.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-cadence-ttc-pwm-v2-5-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
 <20261209-cadence-ttc-pwm-v2-5-824c712006e4@amd.com>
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
Date: Wed, 09 Dec 2026 05:32:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clocksource: timer-cadence-ttc: CADENCE_TTC_TIMER unselectable
  on arm64
- [High] clocksource: ttc_probe_auxbus() reads MMIO before enabling
  clock
- [Medium] clocksource: ttc_probe_auxbus() snapshots clock rate before
  rate lock
- [Medium] clocksource: unsynchronized static initialized flag in
  ttc_timer_probe()
--

commit cc9323d30625c34eda7ed657c54624a3aea42aaf
Author: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>

clocksource: timer-cadence-ttc: Add PWM auxiliary-device support

This commit creates an auxiliary-bus child device for Cadence TTC nodes
that specify #pwm-cells so the Cadence TTC PWM driver can bind to them,
and selects AUXILIARY_BUS in Kconfig.

> diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
> index d9c76dd443f8a..098cc40f68b0b 100644
> --- a/drivers/clocksource/Kconfig
> +++ b/drivers/clocksource/Kconfig
> @@ -201,9 +201,14 @@ config NPCM7XX_TIMER
>  config CADENCE_TTC_TIMER
>  	bool "Cadence TTC timer driver" if COMPILE_TEST
>  	depends on COMMON_CLK
> +	select AUXILIARY_BUS
>  	help
>  	  Enables support for the Cadence TTC driver.

[Severity: High]
Can CADENCE_TTC_TIMER be enabled on arm64 without COMPILE_TEST?

Only 32-bit ARCH_ZYNQ selects CADENCE_TTC_TIMER; ARCH_ZYNQMP in
arch/arm64/Kconfig.platforms does not.  Since PWM_CADENCE depends on
CADENCE_TTC_TIMER, it cannot be built for ZynqMP or Versal boards (such
as zynqmp-sm-k26-revA.dts) unless COMPILE_TEST is enabled.

Should the prompt also be visible under ARCH_ZYNQMP, or selected there?

> diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksourc=
e/timer-cadence-ttc.c
> index 5efcedd70af78..65a3c58cd3613 100644
> --- a/drivers/clocksource/timer-cadence-ttc.c
> +++ b/drivers/clocksource/timer-cadence-ttc.c

[ ... ]

> +	/*
> +	 * PWM support is limited to the shared internal/reference clock on
> +	 * all channels. Supporting the alternate external clock source
> +	 * would require per-channel clock and rate handling.
> +	 */
> +	for (i =3D 0; i < TTC_NUM_CHANNELS; i++) {
> +		val =3D ttc_ch_readl(&sd, i, TTC_CLK_CNTRL_OFFSET);
> +		if (val & TTC_CLK_CNTRL_CSRC_MASK)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "external clock source not supported for PWM\n");
> +	}
> +
> +	clk =3D devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk),
> +				     "failed to get timer input clock\n");

[Severity: High]
Is it safe to read TTC_CLK_CNTRL_OFFSET before enabling the input clock?

On platforms with firmware-gated per-TTC clocks such as Versal-Net
(arch/arm64/boot/dts/xilinx/versal-net-clk.dtsi), reading MMIO before
devm_clk_get_enabled() can cause a bus abort, hang boot, or read back
0xffffffff and fail permanently with -EINVAL instead of deferring probe.

Calling devm_clk_get_enabled() before this loop avoids unclocked MMIO
access, and devres will clean up the clock if the check fails.

> +
> +	sd.clk =3D clk;
> +	sd.rate =3D clk_get_rate(clk);
> +	if (!sd.rate)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "failed to get clock rate\n");
> +
> +	ret =3D ttc_create_aux(dev, "pwm", &sd);

[Severity: Medium]
Can sd.rate go stale before cdns_ttc_pwm_probe() locks the clock rate?

CADENCE_TTC_TIMER is built-in while PWM_CADENCE can be a loadable module.
On Zynq-7000, TTC uses cpu_1x, so cpufreq can change the clock rate
between ttc_probe_auxbus() and cdns_ttc_pwm_probe().

Because cdns_ttc_pwm_probe() calls devm_clk_rate_exclusive_get() without
re-reading clk_get_rate(sd->clk), it locks the new rate while computing
wrong periods and duty cycles from the stale sd->rate.  Should
cdns_ttc_pwm_probe() query clk_get_rate(sd->clk) after locking the rate?

[ ... ]

> @@ -486,6 +606,13 @@ static int ttc_timer_probe(struct platform_device *p=
dev)
>  	u32 timer_width;
>  	int clksel, ret;
> =20
> +	/*
> +	 * If #pwm-cells is present, this TTC is used for PWM.
> +	 * Create an auxiliary-bus child device for the PWM driver.
> +	 */
> +	if (device_property_present(&pdev->dev, "#pwm-cells"))
> +		return ttc_probe_auxbus(pdev);
> +
>  	if (initialized)
>  		return 0;

[Severity: Medium]
Can concurrent probes of sibling TTC instances race on initialized?

Commit "clocksource: timer-cadence-ttc: Allow deferred probing" switched
to builtin_platform_driver(), which only holds per-device locks during
probe.  With driver_async_probe=3Dcdns_ttc_timer on SoCs with multiple
non-PWM TTC nodes, two CPUs can both observe initialized =3D=3D 0.

Both CPUs then run ttc_setup_clocksource() and ttc_setup_clockevent(),
racing on ttc_sched_clock_val_reg and registering duplicate clocksource,
sched_clock, and clockevent devices.  Synchronizing initialized or
setting PROBE_FORCE_SYNCHRONOUS on ttc_timer_driver would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cadence-tt=
c-pwm-v2-0-824c712006e4@amd.com?part=3D5
