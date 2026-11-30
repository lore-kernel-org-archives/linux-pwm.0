Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016666;
	b=eHgYYj9mvHQwEIiM32mS7gP6pqDJFu7KxlZ1ccv71yiRM0MTuujVGpdsbhwPdCb4UXhQ
	 c8JDHYtwhO4yAFyZKBoB/B4Fs3TuGMyxbte3d5uoXfU+ivNOeGFB8v2TCXp2jmhRzOXrF
	 PZfoic4h6jgLQ3/OUDNRI8PV8GE68z0C/yoIfuSbujpZNPfH01tdzsNt3v13iObLDw/AA
	 dhkRO0ukWtJQk6nb0bhvtX0DC3TfknmSr17cXLB0EZ8eLIlDJNh4gNj2c9L9xWZ4SZtsr
	 HQzRIjx+T+MxtaILwm13MMYNlj/im48UMki9wmILs0Djq9GA5tqstxNbnPffcM7Hctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rjSow22mVNPOsa/tNEHixEuaF9+mgx22M/hqEPWj6iQ=;
	b=ijDuL76xzfyV+Kn7E5Mb0VNSUrU39cgAWOj5nnv+FFz+5mYRoEmytRY+a9rav0+R8+/z
	 aQcm6tf7D2q7mcKU/f89roUCu0mqwrBgV5EljtQMFOqlSUZTIuioAFWHJEouD/eXfKtGh
	 9LU86ZySVWD54UcS6bCujqIHvcaFHrwG5K1UFz0U/N76+W0V4T0pR6lZJEmifqAynsyYo
	 IyEFXOONKaO1RbvtV1D2iHS4hQf2XvxKrS4Jh7TyzkWrzu68EKggP1XNX14XR7s22nhlr
	 s1sUj90WEj46ftJCQ+zBpT8f8HjxYRX2cERzitE2q5duKF4kduER0/6VA2NwCMDYkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3sca8Lo;
	arc=none smtp.remote-ip=95.215.58.32
Received: from mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A63E606A329
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 05:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A63E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3sca8Lo
X-Envelope-To: linux-pwm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eiSxxrjChrZ0u4MgjscQjchxLILqV4P6vhiwZIAqTDY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796016663; v=1; x=1796621463;
 b=A3sca8LoP1MdAbsgpEOWrPk73bqMch+BtAcri95PsRKa4xJCQxD1B1oWl2qB9rDgBtZ/MjZm
 YIUaQlIvjpoAkb+zJsOK8TqFD2F+6vF0tOihUUMM3wvyWJ5NhSK3JxmQ+EDUsAHnl4hCZghmr5j
 LixcBRHuXLezuksUoFY4aSmM=
X-Envelope-To: linux-pwm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fb892131f321d86;
	Mon, 30 Nov 2026 05:31:03 +0000
X-Mizu-Trace-ID: 4fb892131f321d86
X-Migadu-Flow: FLOW_OUT
Message-ID: <a89cc221-c555-4690-be71-a755cfb4d27b@linux.dev>
Date: Mon, 30 Nov 2026 13:30:55 +0800
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] pwm: sophgo-sg2042: add support for CV1800B
To: Hiago De Franco <hfranco@baylibre.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, sophgo@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261117-milkv-duo-pwm-v1-2-3f1786ea57b7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> The CV1800B SoC embeds four instances of a PWM controller derived from
> the one found on the SG2042 and SG2044 SoCs. The register layout is
> mostly the same, but there are some differences handled by this patch:
>
> - PERIOD and HLPERIOD are 30 bits wide and PERIOD must be strictly
>    greater than HLPERIOD. As a consequence, a 100% duty cycle cannot be
>    represented and the period must be at least two input clock cycles.
> - The meaning of the POLARITY bit is inverted compared to the SG2044:
>    0 selects a low default level and 1 a high default level.
> - A polarity change takes effect immediately, even while the channel is
>    running.
> - New values written to HLPERIOD/PERIOD while the channel is running are
>    only latched after a 0 -> 1 -> 0 sequence on the PWMUPDATE bit.
> - When the counter is stopped, the pin is parked at the level selected by
>    POLARITY. Emitting the inactive level would require changing POLARITY,
>    which would make the polarity read back from the hardware differ from the
>    requested one, so the driver disables the output instead.
>
> Add a dedicated set of pwm_ops for the CV1800B to take these differences
> into account, and update the module description accordingly. Update the
> Kconfig entry to describe all the SoCs supported by the driver,
> including the already supported SG2044.
>
> This was tested on Milk-V Duo with a logic analyzer (GP4/pwm1 ch1).
>
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
>   drivers/pwm/Kconfig             |   7 +-
>   drivers/pwm/pwm-sophgo-sg2042.c | 201 ++++++++++++++++++++++++++++++++++++++--
>   2 files changed, 199 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 729776086879..877d5bfa0bb0 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -671,11 +671,12 @@ config PWM_SL28CPLD
>   	  will be called pwm-sl28cpld.
>   
>   config PWM_SOPHGO_SG2042
> -	tristate "Sophgo SG2042 PWM support"
> +	tristate "Sophgo SG2042/SG2044/CV1800B PWM support"
>   	depends on ARCH_SOPHGO || COMPILE_TEST
>   	help
> -	  PWM driver for the PWM controller on Sophgo SG2042 SoC. The PWM
> -	  controller supports outputing 4 channels of PWM waveforms.
> +	  PWM driver for the PWM controller on Sophgo SG2042, SG2044 and
> +	  CV1800B SoCs. Each controller supports 4 channels of PWM
> +	  waveforms.
>   
>   	  To compile this driver as a module, choose M here: the module
>   	  will be called pwm_sophgo_sg2042.
> diff --git a/drivers/pwm/pwm-sophgo-sg2042.c b/drivers/pwm/pwm-sophgo-sg2042.c
> index 0b6461172e6a..45eb1871a127 100644
> --- a/drivers/pwm/pwm-sophgo-sg2042.c
> +++ b/drivers/pwm/pwm-sophgo-sg2042.c
> @@ -1,21 +1,30 @@
>   // SPDX-License-Identifier: GPL-2.0
>   /*
> - * Sophgo SG2042 PWM Controller Driver
> + * Sophgo SG2042/SG2044/CV1800B PWM Controller Driver
>    *
>    * Copyright (C) 2024 Sophgo Technology Inc.
>    * Copyright (C) 2024 Chen Wang <unicorn_wang@outlook.com>
>    *
>    * Limitations:
> - * - After reset, the output of the PWM channel is always high.
> + * - After reset, the output of the SG2042 PWM channel is always high.
>    *   The value of HLPERIOD/PERIOD is 0.
>    * - When HLPERIOD or PERIOD is reconfigured, PWM will start to
>    *   output waveforms with the new configuration after completing
>    *   the running period.
> - * - When PERIOD and HLPERIOD is set to 0, the PWM wave output will
> + * - When PERIOD and HLPERIOD is set to 0, the SG2042 PWM wave output will
>    *   be stopped and the output is pulled to high.
> - * - SG2044 supports both polarities, SG2042 only normal polarity.
> - * See the datasheet [1] for more details.
> + * - SG2044 and CV1800B support both polarities, SG2042 only normal polarity.
> + * - On CV1800B the pin is parked at the level selected by POLARITY while the
> + *   counter is stopped. Emitting the inactive level would require changing
> + *   POLARITY, so the driver disables the output (input mode) instead.
> + * - On CV1800B a polarity change takes effect immediately, even while the
> + *   channel is running.
> + * - On CV1800B a 100% duty cycle is not representable. It is rounded down to
> + *   one input clock cycle less than the period.
> + * - On CV1800B the period must be at least 2 input clock cycles.
> + * See the datasheets [1] and [2] for more details.
>    * [1]:https://github.com/sophgo/sophgo-doc/tree/main/SG2042/TRM
> + * [2]:https://github.com/sophgo/sophgo-doc/tree/main/SG200X/TRM
>    */
>   
>   #include <linux/clk.h>
> @@ -44,10 +53,14 @@
>   
>   #define SG2044_PWM_POLARITY		0x40
>   #define SG2044_PWM_PWMSTART		0x44
> +#define SG2044_PWM_PWMUPDATE		0x4c
`SG2044_PWM_PWMUPDATE` is only called within 
`pwm_cv1800b_set_pwmupdate`; why is `CV1800B_PWM_PWMUPDATE` not used 
instead?
>   #define SG2044_PWM_OE			0xd0
>   
>   #define SG2042_PWM_CHANNELNUM	4
>   
> +#define CV1800B_PWM_MAX_PERIOD	GENMASK(29, 0)
> +#define CV1800B_PWM_MIN_PERIOD	2
> +
>   /**
>    * struct sg2042_pwm_ddata - private driver data
>    * @base:		base address of mapped PWM registers
> @@ -155,6 +168,14 @@ static void pwm_sg2044_set_outputen(struct sg2042_pwm_ddata *ddata, struct pwm_d
>   	writel(pwmstart, ddata->base + SG2044_PWM_PWMSTART);
>   }
>   
> +static bool pwm_sg2044_get_outputen(struct sg2042_pwm_ddata *ddata,
> +				    struct pwm_device *pwm)
> +{
> +	u32 pwmstart = readl(ddata->base + SG2044_PWM_PWMSTART);
> +
> +	return !!(pwmstart & BIT(pwm->hwpwm));
> +}
> +
`pwm_sg2044_get_outputen` is only called in pwm_cv1800b_xxx, why not 
name it as pwm_cv1800b_get_outputen and put it together wtih 
pwm_cv1800b_xxx functions?
>   static void pwm_sg2044_set_outputdir(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
>   				     bool enabled)
>   {
> @@ -208,6 +229,171 @@ static int pwm_sg2044_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>   	return 0;
>   }
>   
> +static int pwm_cv1800b_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
> +				 struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	unsigned int chan = pwm->hwpwm;
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u32 pwm_polarity;
> +
> +	/* PWMSTART is set to 1 while the channel is running. */
> +	state->enabled = pwm_sg2044_get_outputen(ddata, pwm);
> +
> +	period_ticks = readl(ddata->base + SG2042_PWM_PERIOD(chan));
> +	hlperiod_ticks = readl(ddata->base + SG2042_PWM_HLPERIOD(chan));
> +
> +	if (!period_ticks) {
> +		/*
> +		 * No waveform is configured, so don't report a duty_cycle
> +		 * larger than the period.
> +		 */
> +		state->enabled = false;
> +		state->period = 0;
> +		state->duty_cycle = 0;
> +	} else {
> +		if (hlperiod_ticks >= period_ticks)
> +			hlperiod_ticks = period_ticks - 1;
> +
> +		state->period = DIV_ROUND_UP_ULL((u64)period_ticks * NSEC_PER_SEC,
> +						 ddata->clk_rate_hz);
> +		state->duty_cycle = DIV_ROUND_UP_ULL((u64)hlperiod_ticks * NSEC_PER_SEC,
> +						     ddata->clk_rate_hz);
> +	}
> +
> +	pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * Without a configured waveform POLARITY has no meaning, so report the
> +	 * neutral default instead of the register's reset value.
> +	 */
> +	if (period_ticks && !(pwm_polarity & BIT(chan)))
> +		state->polarity = PWM_POLARITY_INVERSED;
> +	else
> +		state->polarity = PWM_POLARITY_NORMAL;
> +
> +	return 0;
> +}
> +
> +static void pwm_cv1800b_set_pwmupdate(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				      bool enable)
> +{
> +	u32 pwm_update = readl(ddata->base + SG2044_PWM_PWMUPDATE);
> +
> +	if (enable)
> +		pwm_update |= BIT(pwm->hwpwm);
> +	else
> +		pwm_update &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_update, ddata->base + SG2044_PWM_PWMUPDATE);
> +}
> +
> +static void pwm_cv1800b_set_polarity(struct sg2042_pwm_ddata *ddata, struct pwm_device *pwm,
> +				     bool high)
> +{
> +	u32 pwm_polarity = readl(ddata->base + SG2044_PWM_POLARITY);
> +
> +	/*
> +	 * POLARITY on CV1800B is the opposite of SG2044: 0 selects a low
> +	 * default level (HLPERIOD counts low cycles), 1 selects a high
> +	 * default level (HLPERIOD counts high cycles).
> +	 */
> +	if (high)
> +		pwm_polarity |= BIT(pwm->hwpwm);
> +	else
> +		pwm_polarity &= ~BIT(pwm->hwpwm);
> +
> +	writel(pwm_polarity, ddata->base + SG2044_PWM_POLARITY);
> +}
> +
> +static int pwm_cv1800b_set_dutycycle(struct pwm_chip *chip, struct pwm_device *pwm,
> +				     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	u32 hlperiod_ticks;
> +	u32 period_ticks;
> +	u64 ticks;
> +
> +	/*
> +	 * Duration of High level (duty_cycle) = HLPERIOD x Period_of_input_clk
> +	 * Duration of One Cycle (period) = PERIOD x Period_of_input_clk
> +	 *
> +	 * Different from sg2042, cv1800b has max of 30 bits and PERIOD must be
> +	 * strictly greater than HLPERIOD. The shortest representable period is
> +	 * two input clock cycles; reject anything shorter instead of rounding
> +	 * it up.
> +	 */
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->period, NSEC_PER_SEC);
> +	period_ticks = min_t(u64, ticks, CV1800B_PWM_MAX_PERIOD);
> +	if (period_ticks < CV1800B_PWM_MIN_PERIOD)
> +		return -EINVAL;
> +
> +	ticks = mul_u64_u64_div_u64(ddata->clk_rate_hz, state->duty_cycle, NSEC_PER_SEC);
> +	hlperiod_ticks = min_t(u64, ticks, period_ticks - 1);
> +
> +	dev_dbg(pwmchip_parent(chip), "chan[%u]: ENABLE=%u, PERIOD=%u, HLPERIOD=%u, POLARITY=%u\n",
> +		pwm->hwpwm, state->enabled, period_ticks, hlperiod_ticks, state->polarity);
> +
> +	pwm_sg2042_config(ddata, pwm->hwpwm, period_ticks, hlperiod_ticks);
> +
> +	return 0;
> +}
> +
> +static int pwm_cv1800b_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> +			     const struct pwm_state *state)
> +{
> +	struct sg2042_pwm_ddata *ddata = pwmchip_get_drvdata(chip);
> +	bool high = state->polarity == PWM_POLARITY_NORMAL;
> +	bool running = pwm_sg2044_get_outputen(ddata, pwm);
> +	int ret;
> +
> +	if (!state->enabled) {
> +		/*
> +		 * While the counter is stopped the pin is parked at the level
> +		 * selected by POLARITY, i.e. at the level the waveform starts
> +		 * with. Emitting the inactive level would require changing
> +		 * POLARITY, which would make the polarity read back from the
> +		 * hardware differ from the requested one. Disable the output
> +		 * instead.
> +		 */
> +		pwm_sg2044_set_outputen(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, false);
> +
> +		return 0;
> +	}
> +
> +	ret = pwm_cv1800b_set_dutycycle(chip, pwm, state);
> +	if (ret)
> +		return ret;
> +
> +	pwm_cv1800b_set_polarity(ddata, pwm, high);
> +
> +	if (!running) {
> +		pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +		pwm_sg2044_set_outputdir(ddata, pwm, true);
> +		pwm_sg2044_set_outputen(ddata, pwm, true);
> +
> +		return 0;
> +	}
> +
> +	/*
> +	 * Write 1 and then 0 to PWMUPDATE[n] to latch new HLPERIOD/PERIOD
> +	 * values while the channel is running.
> +	 */
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, true);
> +	pwm_cv1800b_set_pwmupdate(ddata, pwm, false);
> +
> +	return 0;
> +}
> +
> +static const struct sg2042_chip_data cv1800b_chip_data = {
> +	.ops = {
> +		.apply = pwm_cv1800b_apply,
> +		.get_state = pwm_cv1800b_get_state,
> +	},
> +};
> +
>   static const struct sg2042_chip_data sg2042_chip_data = {
>   	.ops = {
>   		.apply = pwm_sg2042_apply,
> @@ -224,6 +410,9 @@ static const struct sg2042_chip_data sg2044_chip_data = {
>   
>   static const struct of_device_id sg2042_pwm_ids[] = {
>   	{
> +		.compatible = "sophgo,cv1800b-pwm",
> +		.data = &cv1800b_chip_data,
> +	}, {
>   		.compatible = "sophgo,sg2042-pwm",
>   		.data = &sg2042_chip_data,
>   	}, {
> @@ -296,5 +485,5 @@ module_platform_driver(pwm_sg2042_driver);
>   
>   MODULE_AUTHOR("Chen Wang");
>   MODULE_AUTHOR("Longbin Li <looong.bin@gmail.com>");
You can add your name as author here.
> -MODULE_DESCRIPTION("Sophgo SG2042 PWM driver");
> +MODULE_DESCRIPTION("Sophgo SG2042/SG2044/CV1800B PWM driver");
>   MODULE_LICENSE("GPL");

Others LGTM

Reviewed-by: Chen Wang <chen.wang@linux.dev>


