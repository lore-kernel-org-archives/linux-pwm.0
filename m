Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857045;
	b=0i0Df032fBczO0X5Cqm/DnOjBPjALzBRzX37HgpT8dJAd8U5QODtAFZgLVf/7tcb5i3q
	 B4SUtzps3e4K1gBLqedGKvnMT3/xL+VmjtCPeQewOe61rUP6xYJluNuGo7AwuzQpOmLLg
	 0Fi0YUGCBAk0dQebA3jIotvdhrLewdi6E4yQr7rRGb5schZ6Oo/Un7PmSHOd5hwkoK/2L
	 9vgqWNk6/aQga0iofGBJVqaXsAsBoCVfHycHxexUpzF1u8zF6cc5hT2nGpwq/7TyQnJAz
	 mRsaKj4cWXTnZVKF0VS6neVUGfdiucrXC5SBs1mplxUEdwgzB1RfWbcVOFfQ0IY8gbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857045;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=oVlW7isj06C4YzP0Htk29Ws3RxCAuFWNIRaKJWLBImQ=;
	b=nwfMbW8q1hGqsA3iTf5PlI/0b3gjNfc5fE24Eb73/v4UJGcCGyW1pqSdpjRgIT0mL6BH
	 dLgJM5pe3Vv2DViBpBczgADPWhjEsiDXp2AyMSDz85C65g3BAESq9eRhZ3N8f2Hja2TPK
	 H1X5q+TO0t3KXHmKklopUtKP3XtzLP9qjnErXsZMzg2y3edxBf790MP2gH3/F+/xHRh4K
	 y/5KkTKX3MwVCw2SWSxgh8NU2b1nFidTfRArnYZuhyuPqLJd7TPMHJx8yJS4dFRkKr4YE
	 O2KGota+NYWJ8V/tjvz6WEGScDouWi+B/aV0APbj1a/seAw3jtEweiaJEv4INo3/S9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ND8Z1S+N;
	arc=none smtp.remote-ip=160.236.53.154
Received: from mail-m16023653154.xmail.ntesmail.com (mail-m16023653154.xmail.ntesmail.com [160.236.53.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAFA606A31A;
	Mon, 21 Dec 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ND8Z1S+N
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b305bb3;
	Mon, 21 Dec 2026 20:43:53 +0800 (GMT+08:00)
Message-ID: <965821e1-e0c3-49ac-bccb-9acf442a1d87@rock-chips.com>
Date: Mon, 21 Dec 2026 20:43:52 +0800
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
Subject: Re: [PATCH v10 5/5] arm64: dts: rockchip: add PWM nodes to RK3576 SoC
 dtsi
To: sashiko-reviews@lists.linux.dev
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
 <20261221093424.3662272-6-damon.ding@rock-chips.com>
 <sashiko-outbox-281359@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-281359@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa298a13b5f03a8kunmfc42b7ef2183fc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0NMVk9DGB1DGEgaSkNJSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ND8Z1S+NGbkQPSUoQt5H04KVbto4hooE+ix8TLFpoVjIKP7lMUi4SKGjwhsAAJ/BGK9CeJL+yzAYOf7Esv7Ft9ynG9yD+6vsHXt3QoPZlzpKTkZtqt2XKvbtXId6LVCBat48Ourkw7ts+l5BmYuO6wgUgZkHe7JQ/NTCuU16WmA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=oVlW7isj06C4YzP0Htk29Ws3RxCAuFWNIRaKJWLBImQ=;
	h=date:mime-version:subject:message-id:from;

On 12/21/2026 5:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: rockchip: RK3576 PWM rc clocks orphaned at 0 Hz
> --
> 
> commit c941963eaf1f498d6fb32a51d898f855787e2a4d
> Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> 
> arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi
> 
> This commit adds the 16 PWMv4 channel controller nodes across PWM0, PWM1,
> and PWM2 to the RK3576 SoC devicetree.
> 
>> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> index 9d9e9d7868a0b..aedd655b5609c 100644
>> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
>> @@ -1047,6 +1047,32 @@ uart1: serial@27310000 {
>>   			status = "disabled";
>>   		};
>>   
>> +		pwm0_2ch_0: pwm@27330000 {
>> +			compatible = "rockchip,rk3576-pwm";
>> +			reg = <0x0 0x27330000 0x0 0x1000>;
>> +			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
>> +				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
>> +			clock-names = "pwm", "pclk", "osc", "rc";
> 
> [Severity: Medium]
> Will the rc clock source work here when CLK_PMU1PWM_RC, CLK_RC_PWM1, and
> CLK_RC_PWM2 are orphaned at 0 Hz?
> 
> In drivers/clk/rockchip/clk-rk3576.c, all three gates name clk_pvtm_clkout
> as their parent, which is not registered in the clock driver or the
> devicetree, so clk_get_rate() returns 0.
> 
> If a board sets rockchip,clk-src = "rc", rockchip_pwm_v4_set_clk_src()
> uses it as ddata->core, and rockchip_pwm_v4_round_wf_tohw() rejects every
> non-zero PWM period with -EINVAL.  rockchip_pwm_v4_read_wf() also records
> a zero rate, so active channels are reported as disabled.
> 
> Should clk_pvtm_clkout be defined or the parent of these three gates
> fixed in clk-rk3576.c before wiring them up as the rc clock input?
> 

The missing clk_pvtm_clkout parent is a pre-existing clk-rk3576.c
issue and should be fixed in a separate commit; it is out of scope
for this series.

Best regards,
Damon

