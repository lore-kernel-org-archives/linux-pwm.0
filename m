Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254045;
	b=dvI7d/beE3SY6Hlqyu8Eoa8V2DK9J/lZ0NJSpfMibPfR32zxRKioWNI7+F6WFBQ51lL/
	 sR7vBkMPvwj4OOPwjvSEs0o6Drs/FE7dtqm8XYU7HZgaoHcpwfFSOK2xGuGwcdHtuPV4X
	 e8fQNFOn/cnZkzfDYS1bpi2ZRGAYo8sDgYvgyjEkjF0aBxsmmInYhuPASEr0c5mtACqNc
	 5cmDwpKMwjrsFYat/jl+EIrHDlaF0NuXvWilEUfdIo4QnI4dd2tOmbTMkC9yBExA1CZae
	 E/fcwTcXQo8nnyb3x7DTKXCnBBI9mHyBuVIa76cmuTtD+bXya2GAZR8HaP3mEEi7MAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sUQ9x3GzVF6z2WugcYMSWP9mrvTGnYKA2t9LcMJklmE=;
	b=xKsS1mRd6JYltf3mC8GJvNV4nP3/2og/k3rYNLs5EW/tahJlcjxrfmcZIXo+aZcK1twZ
	 1ZMOyl7+Hi2mwEqt2KqI5B2Y+yKpWhURHZ/b2Fx/6DtkiXnz6bSTS4xeggM98tdUFpZOq
	 tykuc64VRA1b78q8lPq8k25oXWCnKit4zs63vyjJCrQv5POAbhzH9A+Sfe1qYS6Qz1CZ6
	 EF8TqzUzGjAw5V05BevTtTXJiZvXDYMmkFcPrPVpNsjuagfjfATkcTvsHUI1M3KTXQfaC
	 mzooZfguFfwZ4jxbdcasCBR/pSgt7idoOoqCDwY4CjDgX/DpFpzXsdnUIs1Mi3kU9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3xRdtee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2694606A31D;
	Mon, 14 Dec 2026 13:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3xRdtee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAAE1F00936;
	Mon, 14 Dec 2026 13:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254045;
	bh=sUQ9x3GzVF6z2WugcYMSWP9mrvTGnYKA2t9LcMJklmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3xRdtee9ZCzNVDMnJAtvB7gyJAkIzxJqYUHL640Ih9hVOfag8RFWQxQfjExscda2
	 WZ+riMdeLTbeAK6RQbNwev5Xm2ECv6UtMghSAR7DjwKXyQmAs3YR7hAMgDTRt4bYqL
	 hZMKMJnUKmiWqBZ6i+pUu959qUQ+wzJ7TdqpxAdCuYlbC6iMRwh3o2EhtCXk0U+8dn
	 ls1EyPRvKx+6I+qGMHJO+b3+faGMEjMvgO5XXOJDvUiW2pjVVeW8rFnQ+sKNrbEl8r
	 gHP2o+D74oDirOi0/IkK02lk08aiDqDYCXMipgc11gVD1nFwac+MiZTWCj7ujSgszg
	 rh+crQSDsMFUQ==
Message-ID: <sashiko-outbox-268565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] pwm: atcpit100: Add ATCPIT100 PWM driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214130146.1575633-3-cl634@andestech.com>
References: <20261214130146.1575633-1-cl634@andestech.com>
 <20261214130146.1575633-3-cl634@andestech.com>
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
Date: Mon, 14 Dec 2026 13:14:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: atcpit100: atcpit_pwm_apply() may skip disabling active
  channel
- [Medium] pwm: atcpit100: register write order in atcpit_pwm_config()
  causes glitches
--

commit 2176840fdc9ae422d5bd5a76325a5b24f7231c62
Author: Ben Zong-You Xie <ben717@andestech.com>

pwm: atcpit100: Add ATCPIT100 PWM driver

This commit adds a PWM driver for the Andes ATCPIT100 controller, supporting
four normal-polarity channels with APB and optional external clock sources.

> diff --git a/drivers/pwm/pwm-atcpit100.c b/drivers/pwm/pwm-atcpit100.c
> new file mode 100644
> index 0000000000000..9df662dffe609
> --- /dev/null
> +++ b/drivers/pwm/pwm-atcpit100.c
> @@ -0,0 +1,439 @@

[ ... ]

> +	if (!low_cycles) {
> +		high_cycles =3D min_t(u64, period_cycles, ATCPIT_PWM_CYCLE_MAX);
> +		low_cycles =3D period_cycles - high_cycles + 1;
> +	}
> +
> +	/*
> +	 * With PARK set, a stopped channel outputs high and an enabled one
> +	 * counts the high phase first, so every period starts high as required
> +	 * for normal polarity.
> +	 */
> +	ctrl |=3D use_pclk ? ATCPIT_PWM_CH_CTRL_CLK : 0;
> +	ret =3D regmap_update_bits(ap->regmap, ATCPIT_PWM_CH_CTRL(channel),
> +				 ATCPIT_PWM_CH_CTRL_MASK, ctrl);
> +	if (ret)
> +		return ret;
> +
> +	reload =3D FIELD_PREP(ATCPIT_PWM_CH_RELOAD_HIGH, high_cycles - 1) |
> +		 FIELD_PREP(ATCPIT_PWM_CH_RELOAD_LOW, low_cycles - 1);
> +	ret =3D regmap_write(ap->regmap, ATCPIT_PWM_CH_RELOAD(channel), reload);
> +	if (ret)
> +		return ret;
> +
> +	return atcpit_pwm_enable(chip, channel, duty_cycles < period_cycles);
> +}

[Severity: Medium]
Can this write order produce glitches on 100% duty transitions and when
enabling a stopped channel?

When transitioning a running channel to 100% duty (!low_cycles), this
writes ATCPIT_PWM_CH_CTRL and the synthetic ATCPIT_PWM_CH_RELOAD value
(for example, a 50% duty reload when period_cycles is 1) while
ATCPIT_PWM_CH_ENABLE_PWM is still set.

Because chip->atomic uses spin_lock() without disabling interrupts, a
phase rollover or interrupt before disabling the channel lets hardware
latch the synthetic reload and emit a spurious low pulse.

Similarly, when starting a stopped channel, setting
ATCPIT_PWM_CH_CTRL_PARK before writing ATCPIT_PWM_CH_RELOAD and enabling
the channel drives the output high immediately while stopped, stretching
the first high pulse.

Disabling the channel first on 100% duty transitions, and writing
ATCPIT_PWM_CH_RELOAD before setting ATCPIT_PWM_CH_CTRL_PARK when starting
a stopped channel, would avoid both glitches.

> +
> +static int atcpit_pwm_apply(struct pwm_chip *chip, struct pwm_device *pw=
m,
> +			    const struct pwm_state *state)
> +{
> +	unsigned int channel =3D pwm->hwpwm;
> +
> +	if (!state->enabled) {
> +		if (pwm->state.enabled)
> +			return atcpit_pwm_disable(chip, channel);
> +
> +		return 0;
> +	}

[Severity: Medium]
Can this skip disabling a channel that hardware left active or parked high?

When a channel's selected clock has a zero cached rate (for example, an
omitted optional extclk or a clock above NSEC_PER_SEC clamped to 0),
atcpit_pwm_get_state() reports it as disabled without checking
ATCPIT_PWM_CH_CTRL_PARK or ATCPIT_PWM_CH_ENABLE.

If firmware left that channel parked high, applying a disabled state
returns 0 without clearing ATCPIT_PWM_CH_CTRL_PARK because
pwm->state.enabled is false.

Since atcpit_pwm_disable() only clears register bits with no per-channel
refcounting, could it be called unconditionally when !state->enabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130146.1575=
633-1-cl634@andestech.com?part=3D2
