Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065275;
	b=HNyLiJDZdJl6JA+wblRIrUay6Uz/YPhzY5km8QN+3gAcs4QIvV6EN7KKyvJteiYlK4PR
	 2TRN6/Zd9Xv0m6REMMGhzr0mJHkK3qOSsKlzETYtIc/FBh0hUVxEQFeJYX5FKEUbdDRfB
	 E11i0bEaElkx/svgsmnVI8ccEfxCRlv5ezSBYuJtyUEMWaKk674sc1GoD6fdGZw1X9mOl
	 MsgUQasHC78SBBpylhzNVFiNZqArewwikhBKJc3kYnRjBpg8OjLGBgY/7RFeDaVLIgVAp
	 MitjoXsnf6WsisCOPHJOnOvKUkVN5VUeEUlcgieh7p7e1/HXizrTplqdlXUf3lBVdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mM7KzLsRiunX+ai2xUYtp42mg2jAVyKwCCfJTvN3z5o=;
	b=hI/j6W5SFlRsb3YCEHON08YwX88UH3BkoDuSLcsN2Xg7PqRSWfVfjqt2oN+4diR/ITf4
	 gTr12e2JSiucB+9q6egibstgqzeFeuerlGfDY5ky6WogMNXirJlG9B5R29lL/tDSNsLro
	 ly4nOQ75YIw+8/l0BZ2KDTQPb1qbGVaBN1OY8sfCiClHNDAPM4jJ4dQ7fCZ4gzQQYvAPe
	 rwSQTNw3TbCjJmDwG97VUuYzVXsRM63PMuW6+Xj6eLGMHfTyQPCwx6Avlh//27DF2RtJV
	 h40Z9g9KeAnNe4THqI6NUOestiBmmfHTnYlIR8BuPUddBE7QTwk1BV7VpkgEIgfbnDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lg5eWf/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D739606A31A;
	Wed, 23 Dec 2026 22:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg5eWf/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D506D1F000D9;
	Wed, 23 Dec 2026 22:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065275;
	bh=mM7KzLsRiunX+ai2xUYtp42mg2jAVyKwCCfJTvN3z5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lg5eWf/uAbXW5S+2vxH1G+z/8gDVNXR9SUdQDFmviv7OUoGuyx2QSWR0iA8Jbo2LZ
	 VcqeYk3iZy+rQ8LwttZq7YJceaF9DWPmwqTI2mnai//Q5Ujh1quD8gMnxUx698a+26
	 KkOULaeqFRD1SI9SH7ecWD8ZZFGr9OPAseLd8SyN7g5cPb5a5kXIVw4pX4r4OkmWVq
	 v8G+CbmBMPc9eHQOFSrrNKuF3br7Pp42Bo8r/eRtAv3vIasM3q2f50AfmBxfkoxj+W
	 BeHm6vhwSpW4ixuMZ+lJGwEnl7EUkXUWzPjm+8gNr6vLSSemQXNTQvI5sC4ZnPE3mM
	 hIg8NeilEUWFg==
Message-ID: <sashiko-outbox-286625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] gpio: mvebu: allow two PWM lines on one GPIO bank
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org
In-Reply-To: <20261223-mvebu-two-pwm-per-bank-v1-2-27da9b9166b0@iav.lv>
References: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
 <20261223-mvebu-two-pwm-per-bank-v1-2-27da9b9166b0@iav.lv>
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
Date: Wed, 23 Dec 2026 22:34:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: unlocked shared counter access in
  mvebu_pwm_suspend()/resume()
- [Low] gpio: mvebu: undocumented gpio0/gpio1 DT alias ABI for peer PWM
  counter
--

commit c10a0da734027a47848f922d7d6b1588b8e498dc
Author: Igor Velkov <iav@iav.lv>

gpio: mvebu: allow two PWM lines on one GPIO bank

This commit lets the first two GPIO banks on Armada 370, XP and 38x share
both blink counters by mapping the peer bank's PWM counter registers and
tracking counter ownership in a shared pool, allowing up to two PWM lines
on a single bank.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index b5eeb362dfe69..48bf260f3debe 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -804,27 +898,92 @@ static const struct pwm_ops mvebu_pwm_ops =3D {
>  static void __maybe_unused mvebu_pwm_suspend(struct mvebu_gpio_chip *mvc=
hip)
>  {
>  	struct mvebu_pwm *mvpwm =3D mvchip->mvpwm;
> -	struct mvebu_pwm_counter *counter =3D &mvpwm->counter;
> +	struct mvebu_pwm_counter *counter;
> +	int i;
> =20
>  	regmap_read(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
>  		    &mvpwm->blink_select);
> -	regmap_read(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
> -		    &counter->blink_on_duration);
> -	regmap_read(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
> -		    &counter->blink_off_duration);
> +
> +	for (i =3D 0; i < MVEBU_PWM_NUM_COUNTERS; i++) {
> +		counter =3D &mvpwm->counter[i];
> +		if (!counter->regs)
> +			continue;
> +
> +		regmap_read(counter->regs,
> +			    mvebu_pwmreg_blink_on_duration(counter),
> +			    &counter->blink_on_duration);
> +		regmap_read(counter->regs,
> +			    mvebu_pwmreg_blink_off_duration(counter),
> +			    &counter->blink_off_duration);
> +	}
>  }
> =20
>  static void __maybe_unused mvebu_pwm_resume(struct mvebu_gpio_chip *mvch=
ip)
>  {
>  	struct mvebu_pwm *mvpwm =3D mvchip->mvpwm;
> -	struct mvebu_pwm_counter *counter =3D &mvpwm->counter;
> +	struct mvebu_pwm_counter *counter;
> +	int i;
> =20
>  	regmap_write(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
>  		     mvpwm->blink_select);
> -	regmap_write(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
> -		     counter->blink_on_duration);
> -	regmap_write(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
> -		     counter->blink_off_duration);
> +
> +	/*
> +	 * Restore every counter the bank can use, so that its lines don't
> +	 * depend on the resume of the bank whose node describes the counter.
> +	 */
> +	for (i =3D 0; i < MVEBU_PWM_NUM_COUNTERS; i++) {
> +		counter =3D &mvpwm->counter[i];
> +		if (!counter->regs)
> +			continue;
> +
> +		regmap_write(counter->regs,
> +			     mvebu_pwmreg_blink_on_duration(counter),
> +			     counter->blink_on_duration);
> +		regmap_write(counter->regs,
> +			     mvebu_pwmreg_blink_off_duration(counter),
> +			     counter->blink_off_duration);
> +	}
> +}

[Severity: Medium]
Should mvebu_pwm_suspend() and mvebu_pwm_resume() hold mvpwm->pool->lock
around the blink counter register accesses?

gpio0 and gpio1 map the same physical counters through separate regmaps,
and pwm_device_link_add() only orders a PWM consumer against its own GPIO
bank.  A mvebu_pwm_apply() call from a consumer on the peer bank between
the two noirq suspend callbacks can interleave with mvebu_pwm_suspend():

CPU0 (gpio0 noirq suspend)        CPU1 (gpio1 consumer)
mvebu_pwm_suspend()
  regmap_read(..., on_duration)
                                  mvebu_pwm_apply()
                                    spin_lock_irqsave(&pool->lock)
                                    regmap_write(..., on_duration)
                                    regmap_write(..., off_duration)
                                    spin_unlock_irqrestore(&pool->lock)
  regmap_read(..., off_duration)  <-- torn on/off snapshot

Because each bank saves its own copy in mvpwm->counter[], the two banks
can also record different values, letting the later-resuming bank
overwrite the counter with stale durations.  When async PM is enabled on
the platform devices, gpio0 and gpio1 can also run mvebu_pwm_suspend() or
mvebu_pwm_resume() concurrently on different CPUs without pool->lock.

Taking mvpwm->pool->lock in both callbacks and keeping a single saved
copy per counter in the pool would avoid both issues.

> +
> +/*
> + * Map the counter that the DT describes in the node of the other bank w=
ith
> + * PWM support, so that a second line of this bank can use it.
> + */
> +static int mvebu_pwm_map_peer_counter(struct device *dev,
> +				      struct mvebu_pwm *mvpwm)
> +{
> +	bool peer_is_a =3D mvpwm->own =3D=3D MVEBU_PWM_COUNTER_B;
> +	struct device_node *np __free(device_node) =3D
> +		of_find_node_by_path(peer_is_a ? "gpio0" : "gpio1");
> +	struct resource res;
> +	struct regmap *regs;
> +	void __iomem *base;
> +	int index, ret;
> +
> +	if (!np || !of_device_is_available(np))
> +		return 0;
> +
> +	index =3D of_property_match_string(np, "reg-names", "pwm");
> +	if (index < 0)
> +		return 0;
> +
> +	ret =3D of_address_to_resource(np, index, &res);
> +	if (ret)
> +		return ret;
> +
> +	/* The peer bank requests this range, so only map it here */
> +	base =3D devm_ioremap(dev, res.start, resource_size(&res));
> +	if (!base)
> +		return -ENOMEM;
> +
> +	regs =3D devm_regmap_init_mmio(dev, base, &mvebu_pwm_peer_regmap_config=
);
> +	if (IS_ERR(regs))
> +		return PTR_ERR(regs);
> +
> +	mvpwm->counter[peer_is_a ? MVEBU_PWM_COUNTER_A :
> +				   MVEBU_PWM_COUNTER_B].regs =3D regs;
> +
> +	return 0;
>  }

[Severity: Low]
Does this reliance on the gpio0 and gpio1 aliases need to be documented
in Documentation/devicetree/bindings/gpio/gpio-mvebu.yaml?

of_find_node_by_path() without a leading slash resolves /aliases/gpio0
and /aliases/gpio1, turning those aliases into driver ABI, which is not
currently documented in the binding.

Also, mvebu_pwm_map_peer_counter() does not verify that the resolved node
matches mvebu_gpio_of_match (and is not dev->of_node), so a misconfigured
alias pointing to an unrelated node with a "pwm" reg-name would map the
wrong MMIO range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mvebu-two-=
pwm-per-bank-v1-0-27da9b9166b0@iav.lv?part=3D2
