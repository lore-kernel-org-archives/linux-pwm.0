Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192900;
	b=fQ74PCdWBw3CuXEj38OkY429sDEScouZracoyAsFWXIMDr9aG7L53Q4aU2D4Ve6LTF22
	 6d7lByLd9BtYXXzO9+YA55wMqtsZ98pSIw2ZtV8+buXSy8tKKEc8q8Dy3h9z0j0W+K/i4
	 r7fiXWHZYUoBXpOCdkxerzixly3vLVoaspsH4LpXIJSrZQSEbi20yMA/ugE1i5eQ3I9d0
	 zIWHWgltyPSo13j/un93v/0czqgR16W3u9XcaLCVFOoNztkNhMxMKgRa/IsP68len12kH
	 rY4P0/mQTMHOVbywujGEEFsjPweK5ZzWvmwlG77KZ5Vq48wYqmFDBxSuoAyEXb1v3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hz4Rmzz0js4W2U1aJw0zm/8l8wrMdfn79z9GDGAg8Jw=;
	b=fqdXD+wTMvZR2Xd2AIxtP69nTmgDgyvZ3oDApX2dyVcUdUkRQ4LyoTP1JpjNsSXAoFuY
	 zqd0OE5MTtmJO/GAIKBeSe4VYi5Ktb9EP72SbSoxQVQ7JwjtVUlRQyxZnJ1zrVUqYJmli
	 Z11zv6g5OYuXdWsp/RuYGwGXTG1IHTda0zcVsHLZ43bMIlGLNQH1zhr68DyQjjuNQ6+O/
	 GSOwPVIQDXzDXejgAZMZtaJqv5jjP4SnRpADm1Vdg8BnGUbta2J3UJK3CzbdXfHePTmlq
	 DfBVRR0Z8gCxaz8k8Et5PinVqNOczLhQQbMUplHYIf6V/r3yuoijthtaO3teTko/gCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2hwrCo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106DC606A31A;
	Fri, 25 Dec 2026 10:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2hwrCo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C1A1F000D9;
	Fri, 25 Dec 2026 10:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192899;
	bh=Hz4Rmzz0js4W2U1aJw0zm/8l8wrMdfn79z9GDGAg8Jw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o2hwrCo1R9RP0Ie4sp6QB1qbT6aXbfVfPtcwbzeciir3Z46fCf1/WoR9yKKyjhcei
	 U2ZV7DMh8esXzcT0sKBtj7cyWgykX7qeiFKlY/8sgC3FPN//Hp+PVO0EBSbmaGWwrm
	 OKpPaix06zlkTdjNiZeH/A9yLDt2J7w9fpc60yEUOm5ArtYQALt0lqNHOe/aXjJuSD
	 5YGhfq9L7BUp8bjwrdFYJX9Q42Ao2zEDh2XkyfJLriHojAmrkqR42iDwgkSNE+5FAX
	 8QFxexcWESGrd16V+BAubQup3zPFlMFHbptPhIIx9/NroY3K5zmcA+14D2pTHyn0/L
	 i9pFx8SrmRemA==
Message-ID: <sashiko-outbox-288151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 8/8] pwm: dwc: Add of/platform support
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225094419.420-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094419.420-1-dongxuyang@eswincomputing.com>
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
Date: Fri, 25 Dec 2026 10:01:38 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pwm: dwc: dwc_pwm_plat_probe() fails with -ENOTSUPP on
  level-only resets
- [Medium] pwm: dwc: leaked runtime PM refs and clocks on remove resume
  error
- [Medium] pwm: dwc: clocks gated while channels enabled in
  dwc_pwm_runtime_suspend()
- [Medium] pwm: dwc: out-of-bounds chip->pwms access in PCI
  dwc_pwm_suspend()/resume()
- [Low] pwm: dwc: missing reset_control_assert() on probe error paths
- [Low] pwm: dwc: missing reset_control_assert() in
  dwc_pwm_plat_remove()
--

commit 03acb577cdc3c5307806db4054344b633768d03c
Author: Xuyang Dong <dongxuyang@eswincomputing.com>

pwm: dwc: Add of/platform support

This commit adds an OF/platform driver for the DesignWare PWM controller on
top of pwm-dwc-core, managing the bus and timer clocks, optional resets, and
runtime and system power management.

> diff --git a/drivers/pwm/pwm-dwc-of.c b/drivers/pwm/pwm-dwc-of.c
> new file mode 100644
> index 0000000000000..eb673da7503a7
> --- /dev/null
> +++ b/drivers/pwm/pwm-dwc-of.c

[ ... ]

> +	/*
> +	 * Only reset the IP when no channel is running, so a PWM channel
> +	 * left enabled by the firmware isn't disturbed.
> +	 */
> +	if (!enabled) {
> +		ret =3D reset_control_reset(dwc->rst);
> +		if (ret) {
> +			ret =3D dev_err_probe(dev, ret,
> +					    "Failed to reset device\n");
> +			goto err_disable_clks;
> +		}
> +	}

[Severity: Medium]
Will reset_control_reset() fail probe with -ENOTSUPP on platforms with
level-only reset controllers?

This driver binds to the generic snps,dw-apb-timers-pwm2 compatible, and
reset controllers that do not implement .reset (including reset-simple,
which handles snps,dw-high-reset and snps,dw-low-reset) return -ENOTSUPP
from __reset_control_reset().  On a cold boot with no channels pre-enabled
by firmware, probe will fail and leave the PWM controller unusable.

When reset_control_reset() returns -ENOTSUPP, falling back to an
assert/delay/deassert sequence would avoid breaking those platforms.

[ ... ]

> +err_pm_disable:
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +err_release_refs:
> +	pm_runtime_put_noidle(dev);
> +	for (i =3D 0; i < enabled; i++)
> +		pm_runtime_put_noidle(dev);
> +err_disable_clks:
> +	clk_disable_unprepare(dwc->clk);
> +err_disable_bus_clk:
> +	clk_disable_unprepare(dwc->bus_clk);
> +
> +	return ret;
> +}

[Severity: Low]
Should these probe error paths assert dwc->rst after
reset_control_deassert() succeeded?

If reset_control_reset(), pm_runtime_set_active(), or pwmchip_add() fails
when no channel was pre-enabled by firmware, unwinding through
err_disable_clks leaves the controller out of reset in hardware.

> +
> +static void dwc_pwm_plat_remove(struct platform_device *pdev)
> +{
> +	struct pwm_chip *chip =3D platform_get_drvdata(pdev);
> +	struct dwc_pwm *dwc =3D to_dwc_pwm(chip);
> +	struct device *dev =3D &pdev->dev;
> +	unsigned int i;
> +	u32 ctrl;
> +	int ret;
> +
> +	pwmchip_remove(chip);
> +
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	pm_runtime_disable(dev);
> +	if (ret < 0)
> +		/* The device is suspended and so its clocks are off already */
> +		return;

[Severity: Medium]
Can returning early here leak per-channel runtime PM references and clocks?

If dwc_pwm_runtime_resume() fails during pm_runtime_force_resume() with an
enabled channel, the device is left RPM_SUSPENDED while usage_count still
holds the per-channel references.

On unbind, returning early skips releasing those references and clearing
runtime_error.  Since pm_runtime_reinit() does not reset usage_count, those
references persist across unbind/rebind and prevent future runtime suspend.

Also, if dev->power.runtime_error is set while the device is still
RPM_ACTIVE, rpm_resume() returns -EINVAL before checking RPM_ACTIVE, so
this path also leaves active channels running and both clocks enabled.

[ ... ]

> +	pm_runtime_set_suspended(dev);
> +	pm_runtime_put_noidle(dev);
> +
> +	clk_disable_unprepare(dwc->clk);
> +	clk_disable_unprepare(dwc->bus_clk);
> +}

[Severity: Low]
Should dwc_pwm_plat_remove() assert dwc->rst after disabling the channels
and clocks?

Otherwise the controller is left out of reset after driver removal, and
dwc->rst in struct dwc_pwm is never used outside probe.

> +
> +static int dwc_pwm_runtime_suspend(struct device *dev)
> +{
> +	struct pwm_chip *chip =3D dev_get_drvdata(dev);
> +	struct dwc_pwm *dwc =3D to_dwc_pwm(chip);
> +	unsigned int i;
> +
> +	for (i =3D 0; i < chip->npwm; i++) {
> +		dwc->ctx[i].cnt =3D dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(i));
> +		dwc->ctx[i].cnt2 =3D dwc_pwm_readl(dwc, DWC_TIM_LD_CNT2(i));
> +		dwc->ctx[i].ctrl =3D dwc_pwm_readl(dwc, DWC_TIM_CTRL(i));
> +	}
> +
> +	clk_disable_unprepare(dwc->clk);
> +	clk_disable_unprepare(dwc->bus_clk);
> +
> +	return 0;
> +}

[Severity: Medium]
Should dwc_pwm_runtime_suspend() clear DWC_TIM_CTRL_EN before disabling the
clocks?

Because dwc_pwm_pm_ops uses pm_runtime_force_suspend(), this callback runs
on system suspend even when channels are active.  Stopping the timer clock
while DWC_TIM_CTRL_EN is set freezes the PWM output at an indeterminate
high or low level during sleep.

If registers are retained across sleep, the timer also briefly runs with
stale state when clocks are re-enabled in dwc_pwm_runtime_resume() before
DWC_TIM_CTRL_EN is cleared.

> +
> +static int dwc_pwm_runtime_resume(struct device *dev)
> +{

[ ... ]

> +	for (i =3D 0; i < chip->npwm; i++) {

[Severity: Medium]
While this driver bounds its loops by chip->npwm, does the PCI driver in
drivers/pwm/pwm-dwc.c now read chip->pwms[] out of bounds in
dwc_pwm_suspend()?

Earlier in this series, commit "pwm: dwc: Read the channel count from the
npwm property" changed dwc_pwm_alloc() to allocate npwm channels instead of
DWC_TIMERS_TOTAL, but dwc_pwm_suspend() and dwc_pwm_resume() still loop up
to DWC_TIMERS_TOTAL:

drivers/pwm/pwm-dwc.c:dwc_pwm_suspend() {
	...
		for (i =3D 0; i < DWC_TIMERS_TOTAL; i++) {
			if (chip->pwms[i].state.enabled) {
				dev_err(dev, "PWM %u in use by consumer (%s)\n",
					i, chip->pwms[i].label);
				return -EBUSY;
			}
	...
}

When a PCI device provides an npwm property smaller than DWC_TIMERS_TOTAL,
system suspend reads past chip->pwms[], risking a crash when formatting
chip->pwms[i].label, and both suspend and resume access unimplemented timer
registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094204.281-=
1-dongxuyang@eswincomputing.com?part=3D8
