Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855195;
	b=sSCta5GYJjmQyLmDPaLHs2HmQARxdveDS0/9f7ktW8Tos0RKDaZ9h/MdjTYJGADP0bkI
	 nlEyPUgvotzSgWuVulSDQS/dxDuMaQT4bUbV8PN8P/n/4xVERzrzBLhHYdPY1U/KqA/zo
	 RWg6ewl6J4/KVkCxsBlYVMPH9Dqw6dewsYNTSCZhgpXakkZnH4d7uigd2+ApZfrlpuRiN
	 5e6P3vfb4A9TNklJMSLJnGD04f7V2EpBt5J32craAAqGfMrhUP7fhQjlwFBlqLCmY2w3G
	 CEZrXR561h5lifCavIbAI46LO+Hsm9sBbo+8Xy7ZqUNMqiGL0M7ko3DLLiVBhZ9jTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855195;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ee8e6YgXEPm4IgWrhDqMIIeVYVgJlFqsGo0q5RWW0Cs=;
	b=ePns1SgoOjUJooSoPoSdvc6c2BKQ6lMm2HAvPph0MOZ+RX4mSMnsjM0Z1KIbtaHi9tj7
	 gJIokCPyoqnt055B6yH5+8X2I2y+YHjM/0TnDqxh/hTG0tbn0XBIvvHBjJbrE/KpW4Djq
	 JyY1zgAPCBI0ujVFfA394OGysdr00ZV6MESrW1+0tPrM8CW+VjF6t0lLwCfsfpmGXZcnE
	 NVcuFN7rBfULbuMm+6eI2t9cpcm1bIeY6vHL0OYrHABTQnZ7qjZXooj/vVW2kEF2dKDZu
	 A5/5PRJH2b9rgU4kX3Dv/qzL1qu9ix60uctZlVdSdIqEqt0aVP/7C6pkVtmzM8En6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=TnFdrTH6;
	arc=none smtp.remote-ip=210.79.60.243
Received: from mail-m60243.netease.com (mail-m60243.netease.com [210.79.60.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD847606A31A;
	Mon, 21 Dec 2026 12:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD847606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=TnFdrTH6
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b249511;
	Mon, 21 Dec 2026 20:13:02 +0800 (GMT+08:00)
Message-ID: <6f83f360-9c42-4c8a-9f82-3fc50c55b1d1@rock-chips.com>
Date: Mon, 21 Dec 2026 20:13:02 +0800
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
Subject: Re: [PATCH v10 3/5] pwm: rockchip: Add support for PWMv4
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-4-damon.ding@rock-chips.com>
 <sashiko-outbox-281378@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-281378@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa29884fdf203a8kunm0d385cd2215723
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSBodVkxOQk1JGklJSR1DS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=TnFdrTH68x2SlJH83Hl6zJ/u5RR8svW8Nbcs52vJ8/31XQfpughjw/ij1ocMr43y6qEwpNHqxSyeAZ6KOeWpdtLykx6EclOWlTcaB4srqLrCQyfO4ILJjOTDN4RO6YVIleJO+mWnUSCE/nnEpgizp7FLaC4/z6s3AKW5QMDCODc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ee8e6YgXEPm4IgWrhDqMIIeVYVgJlFqsGo0q5RWW0Cs=;
	h=date:mime-version:subject:message-id:from;

On 12/21/2026 5:52 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] pwm: rockchip: unchecked regmap_write() calls in
>    rockchip_pwm_v4_write_wf()
> - [Medium] pwm: rockchip: missing system suspend/resume handling for
>    PWMv4 channels
> - [Medium] pwm: rockchip: PWMv4 ignores CLK_CTRL dividers and
>    GLOBAL_CTRL_EN
> - [Medium] pwm: rockchip: 100 ms fsleep() in rockchip_pwm_v4_write_wf()
>    stalls pwm_lock
> --
> 
> commit 4e360c4bce98616636f4f4ad888c876b23eedb47
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
> pwm: rockchip: Add support for PWMv4
> 
> This commit adds support for the Rockchip RK3576 PWMv4 IP to the
> pwm-rockchip driver using the PWM core waveform API, obtaining its regmap
> and clocks from the parent PWMv4 MFD device.
> 
>> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
>> index 050ca8aad0cad..e9a0ed232893f 100644
>> --- a/drivers/pwm/pwm-rockchip.c
>> +++ b/drivers/pwm/pwm-rockchip.c
> 
> [ ... ]
> 
>> @@ -236,6 +250,276 @@ static const struct pwm_ops rockchip_pwm_ops = {
>>   	.apply = rockchip_pwm_apply,
>>   };
>>   
> 
> [ ... ]
> 
>> +static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct pwm_device *pwm,
>> +					 const struct pwm_waveform *wf, void *_wfhw)
>> +{
>> +	struct rockchip_pwm_chip *pc = to_rockchip_pwm_chip(chip);
>> +	struct rockchip_pwm_v4 *v4 = pc->v4;
>> +	struct rockchip_pwm_v4_wf *wfhw = _wfhw;
>> +	unsigned long rate;
>> +	int ret = 0;
>> +
>> +	if (wf->period_length_ns > 0) {
>> +		rate = clk_get_rate(v4->core);
> 
> [Severity: Medium]
> Can PWMV4_REG_CLK_CTRL dividers or PWMV4_GLOBAL_CTRL_EN be left set from
> firmware and break the PWM timing calculations here?
> 
> rockchip_pwm_v4_set_clk_src() in drivers/mfd/rockchip-pwm-v4.c writes only
> the WM16-masked PWMV4_CLK_SRC bits, preserving any firmware-configured
> prescale, scale, or global clock bits, and PWMV4_GLOBAL_CTRL_EN is never
> cleared.
> 
> Because rockchip_pwm_v4_round_wf_tohw(), rockchip_pwm_v4_read_wf(), and
> rockchip_pwm_v4_write_wf() all assume an undivided local v4->core rate,
> output timing and readback values will be wrong and the disable delay can
> gate v4->core early.
> 

We don't consider values left by an earlier bootloader stage here;
the driver assumes the block's reset defaults (undivided clock and
GLOBAL_CTRL_EN cleared).

> [ ... ]
> 
>> +	if (wfhw->rate) {
>> +		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
>> +		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
>> +		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
>> +	}
>> +	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
>> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
>> +	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);
> 
> [Severity: Medium]
> Should the return values of these regmap_write() calls be checked?
> 
> The parent MFD initializes v4->map with devm_regmap_init_mmio_clk(), so
> regmap_mmio_write() enables pclk on each access and can fail before
> writing the register.  Ignoring errors here returns 0 to the PWM core and
> leaves v4->core enabled and rate-locked on a failed enable, or releases
> v4->core while the channel is still enabled on a failed disable.
> 

The errors are ignored on purpose as [PATCH v10 2/5].

>> +
>> +	if (!wfhw->rate && was_enabled) {
>> +		/*
>> +		 * In continuous mode, disabling only takes effect at the end
>> +		 * of the current period. Wait for it before gating the clock,
>> +		 * so the output settles at the configured inactive polarity.
>> +		 * Cap the wait so a very low frequency cannot stall the PWM
>> +		 * subsystem for minutes.
>> +		 */
>> +		delay_us = min(delay_us, 100000ULL);
>> +		if (delay_us)
>> +			fsleep(delay_us);
>> +	}
> 
> [Severity: Medium]
> Does sleeping up to 100 ms here stall the global pwm_lock mutex?
> 
> pwm_cdev_ioctl() holds pwm_lock across pwm_set_waveform_might_sleep(), so
> disabling a low-frequency channel through /dev/pwmchip* blocks all other
> PWM controllers and consumers for up to 100 ms in uninterruptible msleep().
> 
> pwm_class_suspend() also disables exported channels sequentially, adding up
> to 100 ms of suspend latency per active low-frequency channel.  Deferring
> the clock disable and rate-exclusivity release to cancellable delayed work
> would avoid sleeping under pwm_lock.

The wait only happens on disable of a running channel and is capped
at 100 ms. Deferring the clock release to work would add
cancellation and lifetime handling for a rare bounded case; holding
pwm_lock over sleeping callbacks is a chardev layer property.

> 
> [ ... ]
> 
>> @@ -394,6 +763,7 @@ static struct platform_driver rockchip_pwm_driver = {
>>   	},
>>   	.probe = rockchip_pwm_probe,
>>   	.remove = rockchip_pwm_remove,
>> +	.id_table = rockchip_pwm_driver_ids,
>>   };
> 
> [Severity: Medium]
> Does rockchip_pwm_driver need system suspend/resume callbacks for PWMv4?
> 
> The parent MFD's rockchip_pwm_v4_resume() restores only PWMV4_REG_CLK_CTRL,
> and pwm_class_suspend() only handles sysfs-exported channels.
> 
> Across suspend/resume, an active channel used via /dev/pwmchip* loses its
> period, duty, offset, ctrl, and enable registers, leaving the output
> stopped while pc->rate_exclusive and pwm->state.enabled remain true and
> v4->core stays enabled and rate-locked.
> 

Suspend/resume has never been implemented for any pwm-rockchip
generation, and PWM state is left to consumers (e.g. pwm-backlight)
and pwm_class_suspend(). The MFD core only restores CLK_CTRL
because the clock source is a static DT property with no PWM API
to change. A PM solution should cover the whole driver as a
separate change.

Best regards,
Damon

