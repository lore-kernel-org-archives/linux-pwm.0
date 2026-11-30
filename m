Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043445;
	b=lSS3CXhmOSyjFG6yV3fwbRBwKA76Lyc7MXYCDapndpghI58Wxyq3QYNJkWH4hZhbzTFy
	 81ufLtJ0MImb3wCvHm9EA6cHZTmTv1Sj2uCd4BI9DiV4/oWjLlQbEsSYp/SSNH5pysZub
	 G0lpM6ik9RNHOBM4Kdq99I/VtaKReaAgth3ExoNtTDJEyfYyYYEUtHVQbQW53nNRmddb8
	 +I0BnO4vNa2TxdK2XIYsUwRk5+3+Rd7I0UqSbDIN8hNMPpdh4wtT5Xk4oZl3F1HT9QReh
	 BhnnRSZ8EeTE6+cF4HrrFnLHlhzpkSv+izxFkPbsIYQhShDB7JR9AQnOdB/r+pqJKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
	b=0hK7dkb87RzJq0/dhc5GVQa6v9mkaFa4OVrX0LOSLpEJeC6+bXPk1m9qjj/I51yPChHj
	 ejhOEEEgiaV1PiNHmvf6hILCh2cHYqDhdujvaCImKyv+77x2ritTExwoRBITSdP9JiO0L
	 nu7nwYDlgbBXn0K4/8or71esLhOBctifu0v2iJJLZREgPAeVXRaTlRRoXtktaauna6Fzh
	 S5fnLFiqY8QLBWGcTZsQjHHxU18XIRkG86UFhc2jEyHn/pTPiKMAIOedpj4C8HxHObfVT
	 tHwdy+3R+W6RobfQvFgA81Kj22VOuq8OHm4mslfXnLoNL1CxlvjbL4Ev49JaTBPRBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DidmRR41;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90890606A33B
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 12:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90890606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DidmRR41
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eac6c5f927so4147441e0c.0
        for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 04:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796043442; x=1796648242; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
        b=DidmRR414GkXHuTe4k8zmvXGL4OOCzJet+3kFa7LoLX7t/CWy+YgjPe+xFj5T6ydYp
         n6UYxLGWGYOhfMMnYF5cz5ErFsr+8lL3NpGBYDyzO9dpk0H0Zvzvx7XuHowwxpMdp9gA
         WwKfzza9PaWIHdam1Q18Y9LiUVBYunCQL3bYMgyqByqdrZwZ7tbizjXml6sBmtzHvDxc
         Gql5C4faXfFEgYXkvHV616iEnm8strr9s2w+fN0vjXgf1wOoU3k7rZSCnochjlPwuZE0
         Mjsblh1uN9W6deraobkrw/bgs1tDZZURfJ4jbFhgh6JFlJqX2FOH70HMOQGKEIdoOlWC
         qIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043442; x=1796648242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCgKkewxZ16pulHdDsMUCO9XDjX4nlygh40Gibgm2ec=;
        b=gil5hrAsYEU3QPhnc1qTg1dGGDAmVVTiAk5Y5oxx5IKwyDLKdqiMkr/bgsRcwXDGSv
         XvDUacUM3mld41mNziZBvRTBUtGDQopSqkd05N33vWy/fqo8DJ5G6MkacnR79KYDNbpf
         ECuigCbXZif9ATj+4Y0L8KtPP59CeGE2S0eheYt/ooaLR2I40sxJNzu8qprUSKVJR6s8
         SfGXPukqGYRHR/e5iTC7FlsE9IEzRHaG2upYGAWJw6o8tbbnw4Oha9hV1edLB8q+Ds7g
         yvQEYorGwgsS1stzSF0wddQhSCmKimE3mcPxFYSPxce60peRKA2iw9KMHYK8fZMsnHzB
         Qc5w==
X-Forwarded-Encrypted: i=1; AL+hErE95FJUsZLpUErWFP9O/Hf23MO/L7hOnHlCo/EoZ7prVqS37lrtvgOZDxEqWmvQ1uuF7HzARVL2wSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z97u297dt2rCr49Zs9tTYojs8GHXSa024auHUEyCWW+/eryXBNs
	odt/eh/n7vuatdXBfy2rCRFdrI80wQzlcfXmGaopae+cQZYSMDm5Hr7WzVemrmhUSxo=
X-Gm-Gg: AZFdTZf8QNIfegE2NDT2Dp8BmyzlAiFC7EjWyqvxK59CUjOkCVeqOlzHzvn6UViO4oR
	iazUvgY49G6Mcvvj28Xsayhm2ib2R2Urq5XZl9IzIzwm8EMmo6mtcY5INDhoVkjJXNkFlVqzOrl
	w4TTtaTYOy/tjkrlpZfxIJIzWDmiFL3uXGZ5s/9JdPf100gXJlL+Inm+8RWdOvrLoWHQAXik6R9
	PN40R4q/VCNxUvgh2TsBmSbcbEKmi0zarlDnTRmPs8gdMpefyIDVerpes3kUyf7jnfP59TO0Ce0
	cql8UcIzZ0jlrlxdHUnj57ZSpy4SD4494Bqij6RZptb7eZ5kKgH2uwQa717+UmavXQ15POfyTOi
	pRT7L7tMbsY7Tr6dgeXuT5oibd9ELahUsgH35qEi8zq+2xya128l1RnVbrtjPjIjklQPfLKCINm
	fTdz3msB8+4rVLWVQQaNuBJV/RvbMKTEbJqqZz1yg7wKlZkDzfkDwHY/BkNVr3dBkriHnf4yuPR
	IAAEwR7HBffLxXH+wxmNtrJ7mf1q44EzMr1r70gQnYu3lyqXtXL9phtUr1BjuaNF0VaIWGLt3B7
	/UA3leMeHhwspCc0PcE/rWurgG3jedTP5dg44rjG72gLor2bwPk3oKIxY1sJLVSyFHV7fxAqBUH
	zUP7no0TV
X-Received: by 2002:a05:6122:3295:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5ee8aeeea34mr19137650e0c.12.1796043442185;
        Mon, 30 Nov 2026 04:57:22 -0800 (PST)
Received: from localhost ([2804:14c:4c5:8bf0:ed2f:8706:26c4:46d9])
        by smtp.gmail.com with UTF8SMTPSA id 71dfb90a1353d-5ee8b653081sm32674713e0c.16.2026.11.30.04.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:57:21 -0800 (PST)
Date: Mon, 30 Nov 2026 09:57:19 -0300
From: Hiago De Franco <hfranco@baylibre.com>
To: Chen Wang <chen.wang@linux.dev>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/3] pwm: sophgo-sg2042: add support for CV1800B
Message-ID: <mojdxlx4qtvuus4aovisurzq47xlm23r6qbjgn5dlhgmyxtucj@3niteqgkaq54>
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
 <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>

Hi Chen,

On Mon, Nov 30, 2026 at 01:30:55PM +0800, Chen Wang wrote:
> 
> On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> > The CV1800B SoC embeds four instances of a PWM controller derived from
> > the one found on the SG2042 and SG2044 SoCs. The register layout is
> > mostly the same, but there are some differences handled by this patch:
> > 
> > - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
> >    greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
> >    represented and the period must be at least two input clock cycles.
> > - The meaning of the POLARITY bit is inverted compared to the SG2044:
> >    0 selects a low default level and 1 a high default level.
> > - A polarity change takes effect immediately, even while the channel is
> >    running.
> > - New values written to HLPERIOD/PERIOD while the channel is running are
> >    only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> > - When the counter is stopped, the pin is parked at the level selected by
> >    POLARITY. Emitting the inactive level would require changing POLARITY,
> >    which would make the polarity read back from the hardware differ from the
> >    requested one, so the driver disables the output instead.
> > 
> > Add a dedicated set of pwm_ops for the CV1800B to take these differences
> > into account, and update the module description accordingly. Update the
> > Kconfig entry to describe all the SoCs supported by the driver,
> > including the already supported SG2044.
> > 
> > This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
> > 
> > Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> > ---
> >   drivers/pwm/Kconfig             |   7 +-
> >   drivers/pwm/pwm-sophgo-sg2042.c | 201 ++++++++++++++++++++++++++++++++++++++--
> >   2 files changed, 199 insertions(+), 9 deletions(-)
> > 
> > diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> > index 729776086879..877d5bfa0bb0 100644
> > --- a/drivers/pwm/Kconfig
> > +++ b/drivers/pwm/Kconfig
> > @@ -671,11 +671,12 @@ config PWM_SL28CPLD
> >   	  will be called pwm-sl28cpld.
> >   config PWM_SOPHGO_SG2042
> > -	tristate "Sophgo SG2042 PWM support"
> > +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
> >   	depends on ARCH_SOPHGO || COMPILE_TEST
> >   	help
> > -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> > -	  controller supports outputing 4 channels of PWM waveforms.
> > +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> > +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> > +	  waveforms.
> >   	  To compile this driver as a module, choose M here: the module
> >   	  will be called pwm_sophgo_sg2042.
> > diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> > index 0b6461172e6a..45eb1871a127 100644
> > --- a/drivers/pwm/pwm-sophgo-sg2042.c
> > +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> > @@ -1,21 +1,30 @@
> >   // SPDX-License-Identifier: GPL-2.0
> >   /*
> > - * Sophgo SG2042 PWM Controller Driver
> > + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
> >    *
> >    * Copyright (C) 2024 Sophgo Technology Inc.
> >    * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
> >    *
> >    * Limitations:
> > - * - After reset, the output of the PWM channel is always high.
> > + * - After reset, the output of the SG2042 PWM channel is always high.
> >    *   The value of HLPERIOD/PERIOD is 0.
> >    * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
> >    *   output waveforms with the new configuration after completing
> >    *   the running period.
> > - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> > + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
> >    *   be stopped and the output is pulled to high.
> > - * - SG2044 supports both polarities, SG2042 only normal polarity.
> > - * See the datasheet [1] for more details.
> > + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> > + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> > + *   counter is stopped. Emitting the inactive level would require changing
> > + *   POLARITY, so the driver disables the output (input mode) instead.
> > + * - On CV1800B a polarity change takes effect immediately, even while the
> > + *   channel is running.
> > + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> > + *   one input clock cycle less than the period.
> > + * - On CV1800B the period must be at least 2 input clock cycles.
> > + * See the datasheets [1] and [2] for more details.
> >    * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> > + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
> >    */
> >   #include <linux/clk.h>
> > @@ -44,10 +53,14 @@
> >   #define SG2044_PWM_POLARITY		0x40
> >   #define SG2044_PWM_PWMSTART		0x44
> > +#define SG2044_PWM_PWMUPDATE		0x4c
> `SG2044_PWM_PWMUPDATE` is only called within `pwm_cv1800b_set_pwmupdate`;
> why is `CV1800B_PWM_PWMUPDATE` not used instead?

Will add this on v2, thanks.

> >   #define SG2044_PWM_OE			0xd0
> >   #define SG2042_PWM_CHANNELNUM	4
> > +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> > +#define CV1800B_PWM_MIN_PERIOD	2
> > +
> >   /**
> >    * struct sg2042_pwm_ddata - private driver data
> >    * @base:		base address of mapped PWM registers
> > @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
> >   	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
> >   }
> > +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> > +				    struct pwm_device *pwm)
> > +{
> > +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> > +
> > +	return !!(pwmstart & BIT(pwm->hwpwm));
> > +}
> > +
> `pwm_sg2044_get_outputen` is only called in pwm_cv1800b_xxx, why not name it
> as pwm_cv1800b_get_outputen and put it together wtih pwm_cv1800b_xxx
> functions?

In this case I was not entirely sure and got confused with the names. I
agree with you, but pwm_sg2044_set_outputen already exists and
pwm_sg2044_get_outputen is just the a get function for
SG2044_PWM_PWMSTART. So for this specific case I believe keeping it as
pwm_sg2044_get_outputen would be more accurate, what do you think?

> >   static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> >   				     bool enabled)
> >   {
> > @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> >   	return 0;
> >   }
> > +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> > +				 struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	unsigned int chan = pwm->hwpwm;
> > +	u32 hlperiod_ticks;
> > +	u32 period_ticks;
> > +	u32 pwm_polarity;
> > +
> > +	/* PWMSTART is set to 1 while the channel is running. */
> > +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> > +
> > +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> > +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> > +
> > +	if (!period_ticks) {
> > +		/*
> > +		 * No waveform is configured, so don't report a duty_cycle
> > +		 * larger than the period.
> > +		 */
> > +		state->enabled = false;
> > +		state->period = 0;
> > +		state->duty_cycle = 0;
> > +	} else {
> > +		if (hlperiod_ticks >= period_ticks)
> > +			hlperiod_ticks = period_ticks - 1;
> > +
> > +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> > +						 ddata->clk_rate_hz);
> > +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> > +						     ddata->clk_rate_hz);
> > +	}
> > +
> > +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > +
> > +	/*
> > +	 * Without a configured waveform POLARITY has no meaning, so report the
> > +	 * neutral default instead of the register's reset value.
> > +	 */
> > +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> > +		state->polarity = PWM_POLARITY_INVERSED;
> > +	else
> > +		state->polarity = PWM_POLARITY_NORMAL;
> > +
> > +	return 0;
> > +}
> > +
> > +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > +				      bool enable)
> > +{
> > +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> > +
> > +	if (enable)
> > +		pwm_update |= BIT(pwm->hwpwm);
> > +	else
> > +		pwm_update &= ~BIT(pwm->hwpwm);
> > +
> > +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> > +}
> > +
> > +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> > +				     bool high)
> > +{
> > +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> > +
> > +	/*
> > +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> > +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> > +	 * default level (HLPERIOD counts high cycles).
> > +	 */
> > +	if (high)
> > +		pwm_polarity |= BIT(pwm->hwpwm);
> > +	else
> > +		pwm_polarity &= ~BIT(pwm->hwpwm);
> > +
> > +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> > +}
> > +
> > +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> > +				     const struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	u32 hlperiod_ticks;
> > +	u32 period_ticks;
> > +	u64 ticks;
> > +
> > +	/*
> > +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> > +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> > +	 *
> > +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> > +	 * strictly greater than HLPERIOD. The shortest representable period is
> > +	 * two input clock cycles; reject anything shorter instead of rounding
> > +	 * it up.
> > +	 */
> > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> > +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> > +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> > +		return -EINVAL;
> > +
> > +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> > +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> > +
> > +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> > +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> > +
> > +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> > +
> > +	return 0;
> > +}
> > +
> > +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> > +			     const struct pwm_state *state)
> > +{
> > +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> > +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> > +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> > +	int ret;
> > +
> > +	if (!state->enabled) {
> > +		/*
> > +		 * While the counter is stopped the pin is parked at the level
> > +		 * selected by POLARITY, i.e. at the level the waveform starts
> > +		 * with. Emitting the inactive level would require changing
> > +		 * POLARITY, which would make the polarity read back from the
> > +		 * hardware differ from the requested one. Disable the output
> > +		 * instead.
> > +		 */
> > +		pwm_sg2044_set_outputen(ddata, pwm, false);
> > +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> > +
> > +		return 0;
> > +	}
> > +
> > +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> > +	if (ret)
> > +		return ret;
> > +
> > +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> > +
> > +	if (!running) {
> > +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> > +		pwm_sg2044_set_outputen(ddata, pwm, true);
> > +
> > +		return 0;
> > +	}
> > +
> > +	/*
> > +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> > +	 * values while the channel is running.
> > +	 */
> > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> > +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct sg2042_chip_data cv1800b_chip_data = {
> > +	.ops = {
> > +		.apply = pwm_cv1800b_apply,
> > +		.get_state = pwm_cv1800b_get_state,
> > +	},
> > +};
> > +
> >   static const struct sg2042_chip_data sg2042_chip_data = {
> >   	.ops = {
> >   		.apply = pwm_sg2042_apply,
> > @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
> >   static const struct of_device_id sg2042_pwm_ids[] = {
> >   	{
> > +		.compatible = "sophgo,cv1800b-pwm",
> > +		.data = &cv1800b_chip_data,
> > +	}, {
> >   		.compatible = "sophgo,sg2042-pwm",
> >   		.data = &sg2042_chip_data,
> >   	}, {
> > @@ -296,5 +485,5 @@ module_platform_driver(pwm_sg2042_driver);
> >   MODULE_AUTHOR("Chen Wang");
> >   MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
> You can add your name as author here.

Will do on V2, thanks!

> > -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> > +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
> >   MODULE_LICENSE("GPL");
> 
> Others LGTM
> 
> Reviewed-by: Chen Wang <chen.wang@linux.dev>
> 
> 

Best regards,
-- 
Hiago
