Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847484;
	b=V0CcrwSlTsi6KobCwXwWPHwZHBFjD8rxSxkK8KW+v9+Yhu7Borr2JkmMp1dgfjxv9t+Z
	 0Mlb0k6us3nCqM96DKqZ+l8Do4f9QtzIeyXjNKXX9OAOenR/RsHXpLDhvID/6lsQgnJ+F
	 DXIq2VhhlEMqZHXH3Ptp4zNcq2NiJvEt2uABdBjPk2rJsjElmVVmE+bsk27fVeyGektVL
	 w+x5pKRcBfIeDSNCbe1lDJZW8NIbfa2M5NCSSHP8+DPdK2bys+EPi71ZmBpGNjFVsA6zi
	 rVNKkfM4360Yg/PUOBbZzxrA5kMqywgCrYZQIrC6q6DmVr60MNN7tP+NgHpPJcNSGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847484;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=23b8dLVZO/BMTO5gc5pB1v7NAbzWIO0Layq1yBm+N0A=;
	b=vGWPBG0Fj0rvnuc3ZtsISudNm6a/K59zeFd/d8lc2R7gGTiV+wwPjp+AO1vmpSro38iC
	 xg+T23sCaKQ2tKNuAzfUTfk+n5Rdsm3p5QTZfwF7Oj2NpL1zanb+3JmIYUy575sM/YWMB
	 +HvjU31bwUR4NmA3VZbClc0VpwJTAXPeV9O+QikeEXyqiSNRjTtxBLzzcy0AwEBsE+nx8
	 SwIe2WeRRW3nk9GmMcoi02QBNpyZSt/sDtzlCC/fwQjjtXBWV3L3d6kUuBDvlswt8YA39
	 DNjXlnmSHbhc9WGSPtSBeSPjG5eV7ScivcCVEKcEXOpjozS2U8uZtmGdE5fURMF1bBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=h5SrkMp8;
	arc=none smtp.remote-ip=103.209.128.49
Received: from mail-m12849.netease.com (mail-m12849.netease.com [103.209.128.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D3C606A31A;
	Mon, 21 Dec 2026 10:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=h5SrkMp8
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71aed64bc;
	Mon, 21 Dec 2026 18:04:31 +0800 (GMT+08:00)
Message-ID: <072c47af-0a05-4a40-a408-760697a1cbfe@rock-chips.com>
Date: Mon, 21 Dec 2026 18:04:31 +0800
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
Subject: Re: [PATCH v10 2/5] mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core
 driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-3-damon.ding@rock-chips.com>
 <sashiko-outbox-281360@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-281360@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2980f571d03a8kunm046a1344207f14
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHU5CVkIYSh5IGBhLSUoeGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=h5SrkMp886oAo0KfYHZZa5jWpXCUKkLuLRF//zytHDeB0VBDUqzEe5wV0JHRtHy7Vl+6pmlqaV8O6Yzj0n80p92e6fzThjdARdagDdy9XNZ68cqVOr34Ve8wEvH5ksxPwF4bIl8BJcJud5BeosHZjYk4uaH+EWyD7hKOvu/J9z0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=23b8dLVZO/BMTO5gc5pB1v7NAbzWIO0Layq1yBm+N0A=;
	h=date:mime-version:subject:message-id:from;

On 12/21/2026 5:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mfd: rockchip-pwm-v4: ignored regmap_write() errors in probe
>    and resume
> - [Medium] mfd: rockchip-pwm-v4: rockchip_pwm_v4_set_clk_src() switches
>    live mux
> --
> 
> commit deeacbb4b35bb8cbfc05cf51d95e89e409e2945d
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
> mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver
> 
> This commit adds the Rockchip PWMv4 MFD core driver, which owns the shared
> MMIO registers, clocks, and interrupt for a PWMv4 channel and registers the
> child function device selected by the "rockchip,pwm-mode" device-tree
> property.
> 
>> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
>> new file mode 100644
>> index 0000000000000..82c80194a1ed1
>> --- /dev/null
>> +++ b/drivers/mfd/rockchip-pwm-v4.c
>> @@ -0,0 +1,176 @@
> 
> [ ... ]
> 
>> +static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
>> +{
> 
> [ ... ]
> 
>> +	ddata->core = devm_clk_get_prepared(dev, src);
>> +	if (IS_ERR(ddata->core))
>> +		return dev_err_probe(dev, PTR_ERR(ddata->core),
>> +				     "couldn't get and prepare '%s' clock\n", src);
>> +
>> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
> 
> [Severity: Medium]
> Can writing PWMV4_REG_CLK_CTRL here break glitch-free handoff of a channel
> that firmware already left running?
> 
> devm_clk_get_prepared() only prepares ddata->core without enabling its
> hardware gate, and RK3576 PWMv4 working clocks are gated CRU clocks.  If
> firmware left a backlight or regulator channel active on a different clock
> source, switching the mux here onto a gated clock stalls the running counter
> and freezes the output until the child driver probes and enables the clock.
> 

rockchip,clk-src is a static board property written before any child
driver exists; the function driver recomputes period/duty for the
selected rate on first apply. If a bootloader leaves a channel
running, it has to honor rockchip,clk-src as downstream U-Boot does.

>> +
>> +	return 0;
>> +}
>> +
>> +static int rockchip_pwm_v4_resume(struct device *dev)
>> +{
>> +	struct rockchip_pwm_v4 *ddata = dev_get_drvdata(dev);
>> +
>> +	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should rockchip_pwm_v4_set_clk_src() and rockchip_pwm_v4_resume() propagate
> the return value of regmap_write()?
> 
> Because ddata->map is backed by pclk via devm_regmap_init_mmio_clk(),
> regmap_mmio_write() returns early without writing the register if
> clk_enable() fails.  Ignoring that error leaves the hardware clock mux at
> its default PLL source instead of matching ddata->core, so child drivers
> would compute timing against the wrong clock rate.
> 

The errors are ignored on purpose: pclk stays prepared for the
device's lifetime and cannot fail to enable in practice; if it ever
did, every later register access would fail loudly anyway.

Best regards,
Damon

