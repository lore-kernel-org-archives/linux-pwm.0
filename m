Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898044;
	b=iOsQZfM8nlj7qQgjjAd5NCEU/5qwgpgcg9/Q+sFIFePjf4VJQVsRUKh9i6dj1hXgdABo
	 Y8CRQTqDS3ym6Lsze+FLFvQVwIthVwWY25yMJ/0kCEVmyxX84xBJNNq2BCaKMts5l9XHE
	 c7iozlboAc4YlrrXWEadswHBzDEDHlkcHaJA1UcKV48ytT3WCtaQ7gkLIBs66mqAjLqEB
	 4X8H/53hipvPn6gOZbAAgoc7ralMncxaZTXCtip+AD+4K8Ih7+gSDcYO+QjT2zF2HHZI8
	 hlPtRF8obZrAIUTe/iwxt/VVhFaZkRVGt69J/nVk1c2IMUwUmRtOJuVwajFBxF2onzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pmljUMG+bzAZdKjpaN1H72IaDbOveVyzTXtuc8f1uQk=;
	b=5RvyCf6B/9xEOPkINsDP3zO3os6KyJx4Zaemyj1vd9l1crIeOu9UiN6z9qajUxW0xXku
	 EAFv3A/0HpQ5mE1oTEFPZSaZnb7SUUbEoe1bD5pf283GDxT84KznSpCCSeiSn0QVmvADj
	 Om2Hy9cZNW262pz8yIphqlz3zgg6S95U5o+3L1jO0vk0VuOM6UpoPoOAN4F5CAa9pSTIK
	 4GvX/LLIghnY5jUNHUh78SQp5+5O9gZMCT+RMW9uv5/PSwDMdacvZBpB5FAcOIoeBT1fb
	 R9FofMBv6vq3bZNSFlhjFuYLqEefLPe54IfnwdaBYs9vTTIKchymJDl2mXA32Rn61Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikEN4M9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EF4606A31A;
	Thu, 10 Dec 2026 10:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikEN4M9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52CE1F0092B;
	Thu, 10 Dec 2026 10:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898044;
	bh=pmljUMG+bzAZdKjpaN1H72IaDbOveVyzTXtuc8f1uQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikEN4M9ccL1NbuEN7OO0KruSN9Ylfv8MTdGTFyiiybKhHJaf3CL+T2Hr25ePeOYFp
	 Chda3yB1YzsxXTE/oHMltF/32ic1WdNgzofz9HdCcEN0RhiQE2i0BWDriajI7XO78v
	 4Mf8d25CiVg7Xsz/+mbJXddBv4BHB0T0XyYvELDVi3gNRYFwn63NOFcarwGiYIba4W
	 345pI5TrDOys8B8RNMyxLa8/G58r5GVU0W41xLmsJqy4azak1XczJRb87nK1gYLVD+
	 owzzHs/ckcCUAxV0GZvnIhymAz+gt63S9FNAYOpuyf/+1FYXPtqyrPc18/6ElqLY7O
	 zvZl8ix9hKKMA==
Message-ID: <sashiko-outbox-260791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/5] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261210100131.2726134-4-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-4-damon.ding@rock-chips.com>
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
Date: Thu, 10 Dec 2026 10:20:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] pwm: rockchip: missing parent OF node association in
  rockchip_pwm_probe_v4()
- [High] pwm: rockchip: sub-tick period rounds to 0 in
  rockchip_pwm_v4_round_wf_tohw()
- [Medium] pwm: rockchip: unbounded fsleep() and 32-bit delay truncation
  on v4 disable
- [Medium] pwm: rockchip: unchecked regmap_write() errors in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: rockchip_pwm_v4_read_wf() ignores CTRL and
  register bounds
- [Medium] pwm: rockchip: PWMv4 ignores PWMV4_REG_CLK_CTRL divider and
  global bits
- [Medium] pwm: rockchip: missing COMMON_CLK dependency for
  clk_set_rate_exclusive()
--

commit d7449ba5e7508d3eec7431680eb9de3b7b7265da
Author: Damon Ding <damon.ding@rock-chips.com>

pwm: rockchip: Add support for PWMv4

This commit adds Rockchip PWMv4 support to the existing pwm-rockchip
driver using the PWM waveform API and the regmap and clocks provided by
the parent PWMv4 MFD device.

> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 7297760868790..237936d8c1771 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -633,6 +633,7 @@ config PWM_ROCKCHIP
>  	tristate "Rockchip PWM support"
>  	depends on ARCH_ROCKCHIP || COMPILE_TEST
>  	depends on HAS_IOMEM
> +	select REGMAP
>  	help
>  	  Generic PWM framework driver for the PWM controller found on
>  	  Rockchip SoCs.

[Severity: Medium]
As reported by kernel test robot on v6 [1], does PWM_ROCKCHIP need a
"depends on COMMON_CLK" dependency?

rockchip_pwm_v4_write_wf() calls clk_set_rate_exclusive(), which is only
defined and exported when CONFIG_COMMON_CLK is enabled.  Under
COMPILE_TEST with CONFIG_HAVE_CLK=3Dy and CONFIG_COMMON_CLK=3Dn, building
pwm-rockchip fails at modpost with an undefined symbol error.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..1e45d692daf81 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> +static void rockchip_pwm_v4_round_params(unsigned long rate, const struc=
t pwm_waveform *wf,
> +					 struct rockchip_pwm_v4_wf *wfhw)
> +{
> +	wfhw->period =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->period_length_ns=
);
> +
> +	wfhw->duty =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_length_ns);
> +	if (wfhw->duty > wfhw->period)
> +		wfhw->duty =3D wfhw->period;
> +
> +	wfhw->offset =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_offset_ns);
> +	if (!wfhw->duty)
> +		wfhw->offset =3D 0;
> +	else if (wfhw->offset > wfhw->period - wfhw->duty)
> +		wfhw->offset =3D wfhw->period - wfhw->duty;
> +}
> +
> +static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct p=
wm_device *pwm,
> +					 const struct pwm_waveform *wf, void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	unsigned long rate;
> +
> +	if (wf->period_length_ns > 0) {
> +		rate =3D clk_get_rate(v4->core);
> +
> +		/*
> +		 * It's unlikely this code path is ever taken, as current
> +		 * hardware does not expose a clock that comes anywhere close
> +		 * to 1GHz. However, in order to avoid even a theoretical
> +		 * overflow in parameter rounding, error out if this ever
> +		 * happens to be the case.
> +		 */
> +		if (!rate || rate > NSEC_PER_SEC)
> +			return -EINVAL;
> +
> +		rockchip_pwm_v4_round_params(rate, wf, wfhw);
> +
> +		wfhw->rate =3D rate;
> +	} else {
> +		wfhw->period =3D 0;
> +		wfhw->duty =3D 0;
> +		wfhw->offset =3D 0;
> +		wfhw->rate =3D 0;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can rockchip_pwm_v4_round_wf_tohw() round a non-zero sub-tick period down
to wfhw->period =3D=3D 0 and still return 0?

When wf->period_length_ns is shorter than one clock tick,
rockchip_pwm_v4_ns_to_ticks() returns 0, so
rockchip_pwm_v4_round_wf_fromhw() reports period_length_ns =3D=3D 0 (disabl=
ed).
Under CONFIG_PWM_PROVIDE_GPIO, pwm_gpio_set() queries
pwm_round_waveform_might_sleep() with period_length_ns =3D 1 and ends up
disabling the PWM instead of driving the pin.  __pwm_apply() also relies on
round_waveform_tohw() returning > 0 to reject sub-minimum periods with
-EINVAL, so returning 0 lets it program PWMV4_REG_PERIOD =3D 0 and enable t=
he
channel.

Rounding sub-1-tick periods up to 1 tick (with duty and offset set to 0)
and returning 1 would match the waveform API contract.

[ ... ]

> +static int rockchip_pwm_v4_read_wf(struct pwm_chip *chip, struct pwm_dev=
ice *pwm,
> +				   void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	u32 val;
> +	int ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_PERIOD, &val);
> +	if (ret)
> +		return ret;
> +	wfhw->period =3D val;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_DUTY, &val);
> +	if (ret)
> +		return ret;
> +	wfhw->duty =3D val;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_OFFSET, &val);
> +	if (ret)
> +		return ret;
> +	wfhw->offset =3D val;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_ENABLE, &val);
> +	if (ret)
> +		return ret;
> +
> +	if (rockchip_pwm_v4_is_enabled(val))
> +		wfhw->rate =3D clk_get_rate(v4->core);
> +	else
> +		wfhw->rate =3D 0;
> +
> +	return 0;
> +}

[Severity: Medium]
Should rockchip_pwm_v4_read_wf() also inspect PWMV4_REG_CTRL and clamp the
register values?

Unlike rockchip_pwm_v4_on_and_continuous(), this only checks
PWMV4_REG_ENABLE.  If firmware leaves a channel enabled in a non-continuous
mode, pwm_device_request() caches pwm->state.enabled =3D true from this
readback, so a matching __pwm_apply() returns early without reprogramming
the channel or enabling v4->core.

It also ignores inverted polarity and centre-aligned settings in
PWMV4_REG_CTRL, and passes raw PERIOD/DUTY/OFFSET values through unclamped;
if firmware left duty > period, pwm_wf2state() underflows u64 in
wf->period_length_ns - wf->duty_length_ns.

[ ... ]

> +	if (wfhw->rate) {
> +		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
> +		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
> +		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
> +	}
> +	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);

[Severity: Medium]
Should the return values of these regmap_write() calls be checked?

v4->map is initialized with devm_regmap_init_mmio_clk(), so each write
enables pclk and can fail.  Ignoring a failed write on enable returns 0 to
the PWM core without rolling back clk_enable() and
clk_set_rate_exclusive(), and a later disable will not release
pc->rate_exclusive because that cleanup is gated on was_enabled.
Conversely, a failed disable write still drops the rate lock and disables
v4->core while the hardware stays enabled.

[Severity: Medium]
Are the PWMV4_CLK_PRESCALE_F, PWMV4_CLK_SCALE_F, and PWMV4_CLK_GLOBAL bits
in PWMV4_REG_CLK_CTRL ever cleared or accounted for?

The parent driver only updates the write-masked PWMV4_CLK_SRC bits and
neither driver resets the block.  If firmware leaves a non-zero prescale,
scale, or global clock setting in PWMV4_REG_CLK_CTRL, both
rockchip_pwm_v4_read_wf() and rockchip_pwm_v4_write_wf() assume an
undivided v4->core rate, producing wrong output timing and an
underestimated disable delay.

> +	if (!wfhw->rate && was_enabled) {
> +		/*
> +		 * In continuous mode, disabling only takes effect at the end
> +		 * of the current period. Wait for it before gating the clock,
> +		 * so the output settles at the configured inactive polarity.
> +		 */
> +		if (delay_us)
> +			fsleep(delay_us);

[Severity: Medium]
Can fsleep(delay_us) block uninterruptibly for minutes or hours, and
truncate delay_us on 32-bit builds?

delay_us is a u64 computed from the 32-bit PWMV4_REG_PERIOD register, which
reaches ~179 s at 24 MHz and ~3 hours at 400 kHz.  fsleep() delegates large
delays to uninterruptible msleep() while chip->nonatomic_lock (and global
pwm_lock on /dev/pwmchip* ioctls) is held, stalling all PWM operations and
system suspend and risking hung-task warnings.

On 32-bit kernels, passing u64 delay_us to fsleep(unsigned long usecs) also
truncates values above ULONG_MAX (~4295 s), gating v4->core before the
current period finishes.

[ ... ]

> +static int rockchip_pwm_probe_v4(struct platform_device *pdev,
> +				 struct pwm_chip *chip)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D dev_get_drvdata(pdev->dev.parent);
> +	struct device *dev =3D &pdev->dev;
> +	bool running;
> +	int ret;

[ ... ]

> +	platform_set_drvdata(pdev, chip);
> +
> +	ret =3D pwmchip_add(chip);

[Severity: High]
Does rockchip_pwm_probe_v4() need to associate the parent OF node via
device_set_of_node_from_dev(dev, dev->parent) before calling pwmchip_add()?

The MFD cell is registered with MFD_CELL_NAME("rockchip-pwm-v4-output") and
no of_compatible, so &pdev->dev has dev->of_node and dev->fwnode set to
NULL.  Without inheriting the parent node, of_pwmchip_add() returns early
without initializing chip->of_xlate, and fwnode_to_pwmchip() never matches
the controller node, leaving all DT PWM consumers permanently deferred with
-EPROBE_DEFER.

[1] https://lore.kernel.org/r/20261209204812.UTEX10EL-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100131.2726=
134-1-damon.ding@rock-chips.com?part=3D3
