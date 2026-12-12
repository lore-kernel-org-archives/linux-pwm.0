Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064458;
	b=BJZZe+CNtpNuUlE+VGUjgPfSaYctsbDLNW/CVKfmNICjt0jUjRRmBzSn+cBf9N5YqK3a
	 C/zppkaf2lXbfARtPgnE//ozULxwQrDNQZPauBeREIflgML81G0FmG93gD2eosA2HkuB3
	 z0IN/2F4bryiu4llXO1rBFCenwv3PFDXJQ4aMtQ4cVogF2LsjU6fWVzByONUPw5vnNZN0
	 0ske4DANHMnXWjibuNdysd8hOEKwyo0umQ32K/+Xu4GCeldG7SOT0bDzaxCW4CaoVhyav
	 uxAi900T26OmCWqBlwbEWqWIb0+Mej37l2/SDgs2PIJWIgtywOAnOHL9NKmHordofyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yo8klh3gUP872ILRQBPToXaaInqPuN/aQyZqQ6ip6cI=;
	b=K8AeXaPgPJPxnSqgIbutANsIoGVfgpNLiDpVNZACEUuSDRgCPqQPq53Oj1pz6RBwLa0y
	 Cg29VP0LNzbf1ksN5SjAiO8V4DM/in/vip5ugwjoOc9EnedYT/H4tqEWcPSKWLkiTaLff
	 31PCeofAMItnd4/U5iAtPGf508TNUo3c1Aeu2cMMb003XiE0CAD1g0AHvW9g46WxSJxNE
	 Hj+LcAIpi4UgQmEAj7U8gNMsWMMVz5LvNbORC8E18pilK9fIi4Tju1Amm6qh0VwZrMRrp
	 wiq313D85/333T+440LL3vUtUI9pOf07m54miQHAe/KidB30dKdI+bYd7TP3j6p+J1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFBQEKwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0D7606A31A;
	Sat, 12 Dec 2026 08:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFBQEKwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81FE1F00936;
	Sat, 12 Dec 2026 08:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064457;
	bh=Yo8klh3gUP872ILRQBPToXaaInqPuN/aQyZqQ6ip6cI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFBQEKwXpENbm3EUZf6G9KEF7di5+X1cz+c3K9YRFYwL9t4IVnSw44wprWWg4DNS+
	 I7tVEQQPUSzs1PV9DtGNO/GYS0Ht/8TyH5inOLQffn+HSY4bUign2u3oXSx8ma0axT
	 zUBdLIEoNvhCADcNi91XskQgFI10wpgd0VevevBfhIWKxQw2NE0gCx4efSXVJN7CwC
	 6N7Oln4g+n1I3xLZoEcQAO2f/uDM+8WK6qbgfUm3k9T/Z9egWyyOkUrWJXyHZHI8ju
	 4Z2CPN6lQYNfLhZih3M2TGloO8KgId7yTaSktoQbCu35uO5QMva4UARSR0cNJ6K+jK
	 v0mpLuTzw7eRQ==
Message-ID: <sashiko-outbox-265224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] pwm: adp5585: Clamp on/off counters to the 16
 bit register range
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-pwm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261212161902018XXrcJyH1qdPnOABF3LXkb@zte.com.cn>
References: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
 <20261212161902018XXrcJyH1qdPnOABF3LXkb@zte.com.cn>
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
Date: Sat, 12 Dec 2026 08:34:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwm: adp5585: pwm_adp5585_apply() clamping violates PWM
  period rounding
--

commit 2eee412d404ba8659d9d42a00fa1124f8e587770
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

pwm: adp5585: Clamp on/off counters to the 16 bit register range

This commit clamps the computed on and off counter values in
pwm_adp5585_apply() to 0xffff before writing them to the 16-bit hardware
registers with cpu_to_le16().

> diff --git a/drivers/pwm/pwm-adp5585.c b/drivers/pwm/pwm-adp5585.c
> index 9a1dbba75bc14..da83fcd35e1d7 100644
> --- a/drivers/pwm/pwm-adp5585.c
> +++ b/drivers/pwm/pwm-adp5585.c
> @@ -96,6 +96,13 @@ static int pwm_adp5585_apply(struct pwm_chip *chip,
>  	on =3D div_u64(duty_cycle, NSEC_PER_SEC / ADP5585_PWM_OSC_FREQ_HZ);
>  	off =3D div_u64(period, NSEC_PER_SEC / ADP5585_PWM_OSC_FREQ_HZ) - on;
> =20
> +	/*
> +	 * The on/off registers are 16 bits wide, clamp the counter values so
> +	 * that cpu_to_le16() below can't silently truncate them.
> +	 */
> +	on =3D min_t(u32, on, 0xffff);
> +	off =3D min_t(u32, off, 0xffff);

[Severity: Medium]
Does clamping on and off independently here violate the PWM period-first
rounding contract when period exceeds 65,535,000 ns?

ADP5585_PWM_MAX_PERIOD_NS allows periods up to 2 * 0xffff ticks, while
pwm_adp5585_get_state() reports period as (on + off) * 1000 ns.  With
period =3D 100,000,000 ns and duty_cycle =3D 90,000,000 ns, off is computed
before clamping on, programming 75,535,000 ns instead of 100,000,000 ns.

Clamping off for small duty cycles (such as 10,000,000 ns in a 100,000,000 =
ns
period) likewise shortens the period to 75,535,000 ns and raises the duty
ratio.  Under CONFIG_PWM_DEBUG, transitioning from a 50,000,000 /
100,000,000 ns state to either case triggers dev_warn() in pwm_apply_debug(=
).

Capping ADP5585_PWM_MAX_PERIOD_NS to 0xffff ticks (65,535,000 ns) would
ensure every duty cycle up to period is representable without violating
PWM rounding rules.

Also, the commit message only mentions on exceeding 0xffff for large duty
cycles, whereas off also exceeds 0xffff for small duty cycles and shortens
the period when clamped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612121618573235B=
lUtLoTVRlI-1A9g_Rlx@zte.com.cn?part=3D2
