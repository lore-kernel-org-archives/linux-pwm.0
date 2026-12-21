Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846726;
	b=2jMkNcReRvtw3f63XXiadv+aV4dqREVJBYwRjfLyv37DXKkBo3/7iOWu5LTDM35IvHGO
	 1AYO+TkM2rsjqdRwuIdX4Tp0nDEtpU4hFf+8fe+8nDEJQdJkoDYm1rXNpp8KcqQg388PQ
	 iStwlKX9XyhYRkBaslWjJ/VRQXDgPyyv0m+52H7xu0LLOawmMJf+eTcAl0/H2EgbJvKRN
	 HvZOm8S288075+FxlF4J0MIHMSI5++ArA4Z6j7jlr2McPP8CIAxTa+mqalD67fBgn511Y
	 ntSJC6HZpqnLA+T9BWOzdur/pGCBT8+W8/7AfGQVbktRTUUN2XVVshW0DbMUoFMA0jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G7AufG//e25fHdz2YdAbHJMMLOhV12nUO/xfaftxjYM=;
	b=jVmlqZu1CqAWr9E34quGLCUGSU9NrjGyS2vvRQnpfg5yYryfoqPHN48Nh83Lx/JNQvAp
	 vMfI4dNrZW0Nvbftlmr64KYnB2X2J+bf6jWk+DbTo+WT9cZ8WaI4nd8Wpfz3qIqZujPVn
	 5MdOZeL+pkMqX15AOmQrU73j9sVt0jJigUSxa1EtDOLkWcsjVVt2yTuA9LTeD4obsCSdd
	 8UJK5fFbOv+r7MCGI3WRLbp69LI7uC+4cAogvAhL/GGGoJBxbIbzi95rAPET9qZvDE6Tn
	 gfPWJsOv5RCrQq4lnhV+6zOJFaBwzDzZ7Gzkc/FFCIQEpIsYeyIIBgBaQyX8bxMipHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fI9z5XiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877C9606A31A;
	Mon, 21 Dec 2026 09:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fI9z5XiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7ED1F000D9;
	Mon, 21 Dec 2026 09:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846726;
	bh=G7AufG//e25fHdz2YdAbHJMMLOhV12nUO/xfaftxjYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fI9z5XiHifGxRnBIpSUS3F//dcyR+OP/NOZ3+pI5K5CtA+AbVB0JXgvbzv4K8IBOk
	 Ttir9zNLILFU2CE6ckbqZhKEjQ60K83OekJ8B2ILBqow1/DnbyiCc6EH8c4esCAlxY
	 bOc2YGujrm2DTxEUS3ykBNZL1prDEOkUy4VFyVm5EnAzOYQXh0XidmqeHjkekmtP2V
	 Q1pDMgT/5zHy2xDs2BFfj2hNd969WxTGln3s5TuWcsKVh7hbaLOlxfI0+YyBSAOS8I
	 4GUNtMdj4iZlJnxrzY1UOsySxNlQwV08f8O7mQuBTZjT/SXqd6nzk7iuHKDbOmHAuS
	 /HTcAEFVbQ7ng==
Message-ID: <sashiko-outbox-281378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/5] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221093424.3662272-4-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-4-damon.ding@rock-chips.com>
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
Date: Mon, 21 Dec 2026 09:52:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pwm: rockchip: unchecked regmap_write() calls in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: missing system suspend/resume handling for
  PWMv4 channels
- [Medium] pwm: rockchip: PWMv4 ignores CLK_CTRL dividers and
  GLOBAL_CTRL_EN
- [Medium] pwm: rockchip: 100 ms fsleep() in rockchip_pwm_v4_write_wf()
  stalls pwm_lock
--

commit 4e360c4bce98616636f4f4ad888c876b23eedb47
Author: Damon Ding <damon.ding@rock-chips.com>

pwm: rockchip: Add support for PWMv4

This commit adds support for the Rockchip RK3576 PWMv4 IP to the
pwm-rockchip driver using the PWM core waveform API, obtaining its regmap
and clocks from the parent PWMv4 MFD device.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..e9a0ed232893f 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> @@ -236,6 +250,276 @@ static const struct pwm_ops rockchip_pwm_ops =3D {
>  	.apply =3D rockchip_pwm_apply,
>  };
> =20

[ ... ]

> +static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct p=
wm_device *pwm,
> +					 const struct pwm_waveform *wf, void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	unsigned long rate;
> +	int ret =3D 0;
> +
> +	if (wf->period_length_ns > 0) {
> +		rate =3D clk_get_rate(v4->core);

[Severity: Medium]
Can PWMV4_REG_CLK_CTRL dividers or PWMV4_GLOBAL_CTRL_EN be left set from
firmware and break the PWM timing calculations here?

rockchip_pwm_v4_set_clk_src() in drivers/mfd/rockchip-pwm-v4.c writes only
the WM16-masked PWMV4_CLK_SRC bits, preserving any firmware-configured
prescale, scale, or global clock bits, and PWMV4_GLOBAL_CTRL_EN is never
cleared.

Because rockchip_pwm_v4_round_wf_tohw(), rockchip_pwm_v4_read_wf(), and
rockchip_pwm_v4_write_wf() all assume an undivided local v4->core rate,
output timing and readback values will be wrong and the disable delay can
gate v4->core early.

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

The parent MFD initializes v4->map with devm_regmap_init_mmio_clk(), so
regmap_mmio_write() enables pclk on each access and can fail before
writing the register.  Ignoring errors here returns 0 to the PWM core and
leaves v4->core enabled and rate-locked on a failed enable, or releases
v4->core while the channel is still enabled on a failed disable.

> +
> +	if (!wfhw->rate && was_enabled) {
> +		/*
> +		 * In continuous mode, disabling only takes effect at the end
> +		 * of the current period. Wait for it before gating the clock,
> +		 * so the output settles at the configured inactive polarity.
> +		 * Cap the wait so a very low frequency cannot stall the PWM
> +		 * subsystem for minutes.
> +		 */
> +		delay_us =3D min(delay_us, 100000ULL);
> +		if (delay_us)
> +			fsleep(delay_us);
> +	}

[Severity: Medium]
Does sleeping up to 100 ms here stall the global pwm_lock mutex?

pwm_cdev_ioctl() holds pwm_lock across pwm_set_waveform_might_sleep(), so
disabling a low-frequency channel through /dev/pwmchip* blocks all other
PWM controllers and consumers for up to 100 ms in uninterruptible msleep().

pwm_class_suspend() also disables exported channels sequentially, adding up
to 100 ms of suspend latency per active low-frequency channel.  Deferring
the clock disable and rate-exclusivity release to cancellable delayed work
would avoid sleeping under pwm_lock.

[ ... ]

> @@ -394,6 +763,7 @@ static struct platform_driver rockchip_pwm_driver =3D=
 {
>  	},
>  	.probe =3D rockchip_pwm_probe,
>  	.remove =3D rockchip_pwm_remove,
> +	.id_table =3D rockchip_pwm_driver_ids,
>  };

[Severity: Medium]
Does rockchip_pwm_driver need system suspend/resume callbacks for PWMv4?

The parent MFD's rockchip_pwm_v4_resume() restores only PWMV4_REG_CLK_CTRL,
and pwm_class_suspend() only handles sysfs-exported channels.

Across suspend/resume, an active channel used via /dev/pwmchip* loses its
period, duty, offset, ctrl, and enable registers, leaving the output
stopped while pc->rate_exclusive and pwm->state.enabled remain true and
v4->core stays enabled and rate-locked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093424.3662=
272-1-damon.ding@rock-chips.com?part=3D3
