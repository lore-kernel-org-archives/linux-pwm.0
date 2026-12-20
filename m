Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756211;
	b=oeYgk+LZMHfiVnd+wbbcVLpGLND//Gek470+3GgtXtQuTWrim0DxcK/aghe7UZVDpBoI
	 jLO8ruBNbaiAtTp1e/7DKB6buk2bld0Q+vf9EVK5bG3uanl/KBy8XHkFDSzGGnxxCtX7H
	 beVGc5XtXU67vyiqMEdccky7pntlqMnm27JrETzN5+DknYf3NgYXk1VTKurK6kObUg6CJ
	 sGJuVWE/YwmomMDS+mK+zUtfWpvIZhLDkJvntPf7a5qn0Q559Kn89b8pY6a3sGGHiP1p2
	 dzCezbv9BDgz2qZQ0HUGmCkGUo/H65GcUz5tClI/VVzeO5Dwl8wrussff7WsRqlgJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
	b=tgduoIG4KzVPnw9V/NKpKT+mstw5/M2i5heWiFC8CHluZPh1vA+Rm9a/Gn/wx/ymCLkt
	 GJ58/8P643kjtPU0f8XimMAm3tAFnx+jwXrw/6OCp54MG6vDz/HMiVI9Qhb3RvC21zsR4
	 WbMWF8mf9vtMNxo4J7yR3NwG94K4uD6RCOVQe3c86OT0TsKGAVKpvWdrg1PyfCTdh/7IG
	 85k1PO2P5dxJAc42p+LzyhWS5y6nAdZP8Uydnu8CDlztCsJWu4S3mSZkm3B3OFoPhCu8J
	 RoMS4V3ia7MLMg05evH82HnIX3aLUMNCjccAn4QQNIUiZL/cFiUvOo82UZXWeonvrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Omc1zrCM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521CC606A32F
	for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 08:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Omc1zrCM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so7016889eec.1
        for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 00:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756210; x=1798361010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
        b=Omc1zrCM5PX5LVZoOrNeTGnt0DOqcbyFRafdFUUFTuLrFsH9sSqQIcNtYc+6ypga2G
         YnWi6oe5fCwq1muakl42SkaTHhmLZwjiRm8sVecu+OCu6y3zZK3TIxZTUUCTDHYUf9dk
         K5T6Qg9MwvFv7h5hW0PBwIokIFAGZ8zaEQ2fatrkwKihWi6tGYnM2rXOiRJHS1Ppsfe2
         YQbftQpve2sgqHFmyYlellziqlKk+LROURDTKygSjK/EyZlGKV5lP3opyVBfr75rOnxZ
         YRPd2ShF8iqfnC83K+VbNGE9lq9h2WFXjj5n4jqT328G//nz05oWnIeV+NKA+e0kL7os
         JgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756210; x=1798361010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2NTvYVRTc1FoYjUCZWKmlxm4K+D/4YZtgBEBkV1sXA=;
        b=RMD/rSdjBBxaTi6rkEs+o1OtFLjdC07bkzD0QbDmi/rjS8Zq9pXVavZ+R8ZQoqZUcg
         JjUojrk3KL698qA1e+dlGjtqTwCsyI0VgqIYTW42ivnhiGK4os4CWsNgyeKLHzlF1QTA
         PhVUMhhMBXccPPU5yNgDbEJunrjZ/8Lbk/i+7wJQPYEBnEPzzGFucuEWiOqbvwrrw9VE
         2XlAmKVVk6+F41O0Vg5m+IIH1oNaQjcW91dDYHp5NRLp1Fux2cGRIXimLOHD9GjIcMwz
         B9h2+KJHzy1MhcgcScdy7leZ7C2R5MQyNWmNgCkDzRSY6b3cpBB6Guq8oj/XJFWyk9oA
         CFNg==
X-Forwarded-Encrypted: i=1; AL+hErFpn+1y/iRoQNgFJe35nC7xB8ZID8NtZodr5S+3SJNfdA2f22ko0X3U0QSxM3O8qgtHOfg5hjAu9oI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOseIAtVVkxjKIUbfLRH7WgUi1pbRx2z2BV2nzJ1VcpfrvRXj0
	L9V9ohxegxJMwXTHMW+OVU9sEBAvRWSdaG26CopdwegFkPSiWGVFlwP3
X-Gm-Gg: AZFdTZd19L+e4XtfLGBJPeWB7faBiBGueeE7KA9F+gkVJ+y+BX6j5G4waVx3hsGtnqd
	O7dmMeqkaazsYbnHlBYbFJt6L3YLkSgQx7h+2ALy3uSWD3Nwzt+kdiSfCYDJGQuPkMz4gBTADPt
	MPbqoWx21z89FC1ypCEnxa2+U6b4VXXdY8QduaSqFA4DyL4JLeqJ/jiZ2I694QH7hJNbMWUip8/
	L7JCA79zV8Ax/D8G0wxt+fltSDLAEtaKshn9VYtHWWhFuzSprCGtXtDBp89vFVmH1sm+09ZV29P
	ikiLvFKvXOG7HVO64jmTRO94DgjjIZWb8uZbcQDO9gOgcPqjxoQlJrcWU7wz+BOaJvsPpmVo4ys
	QlFUVRkG0wG5HOQJesMNtCoS2Kw7Ed3myHg+2rv5CU+QzO4hX1xfIb6eyigoPHlQJFVHSuuIz8A
	h0fzSFlqmbC4m/MqDe3bvEnzIRlM4eQOqQy1/cuaknAxI5sudZg05MON/uWbm8Ah82FGULlsdhJ
	xjyS9+9nqF8Fa7YdFpjELeJN/P40981tHg+0f2+rg8IDlil3ZTRxX143nkbfb61lUgDqGjH7oH5
	uOliK0uh22pe3r8lL0ryv38+bs6m1oqWqA/pO7reYMUsL6+mqBd6dOHZclvkz4nUtOMLk+rd
X-Received: by 2002:a05:7300:6d2c:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38a9cf41fc0mr5907597eec.11.1797756210222;
        Sun, 20 Dec 2026 00:43:30 -0800 (PST)
Received: from [192.168.1.9] ([106.214.2.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm13229917eec.3.2026.12.20.00.43.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 00:43:29 -0800 (PST)
Message-ID: <f637a708-5805-4d5c-997c-2ddaf3d9f044@gmail.com>
Date: Sun, 20 Dec 2026 14:13:21 +0530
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
Subject: Re: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
 <20261219-humble-colorful-boar-e9bb1d@quoll>
Content-Language: en-US
From: Charan Pedumuru <charan.pedumuru@gmail.com>
In-Reply-To: <20261219-humble-colorful-boar-e9bb1d@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 19-12-2026 22:07, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 02:41:07PM +0000, Charan Pedumuru wrote:
>> Convert STMicroelectronics STiH41x PWM/Capture controller binding
>> to DT schema.
>> Changes during conversion:
>> - Fix compatible string from "st,pwm" to "st,sti-pwm" to match the
>>   actual hardware variant naming convention used across STi bindings.
> 
> "to match existing in-tree DTS and driver."
> 
> Because variant naming conventions are not really reason to change
> existing ABI.
> 
>> - Drop pinctrl-names from the required list as pinctrl properties are
>>   inherited and validated by the pinctrl schema.
>>
>> Signed-off-by: Charan Pedumuru <charan.pedumuru@gmail.com>
>> ---
>> Changes in v6:
>> - Change maintainer to "Uwe Kleine-König <ukleinek@kernel.org>"
>> - Update "clock-names" binding to support both single and dual clock configurations.
>> - Add "maxItems: 2" and use enum-based validation for "pwm" and "capture" clock names.
>> - Link to v5: https://patch.msgid.link/20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com
>>
>> Changes in v5:
>> - Enforce stricter validation of the clock-names property.
>> - Link to v4: https://patch.msgid.link/20260625-st-pwm-v4-1-958d7d6bdf39@gmail.com
>>
>> Changes in v4:
>> - Fix compatible to "st,sti-pwm" in examples.
>> - Modify subject line to point to the correct YAML file.
>> - Link to v3: https://patch.msgid.link/20260625-st-pwm-v3-1-ace9bff88529@gmail.com
>>
>> Changes in v3:
>> - Fix compatible to "st,sti-pwm".
>> - Drop pinctrl-names from required.
>> - Modify the commit message to explain the changes made.
>> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
>> - Link to v2: https://patch.msgid.link/20260618-st-pwm-v2-1-c792d5795ce2@gmail.com
>>
>> Changes in v2:
>> - Add the missing interrupts to the required following the old binding.
>> - Modify the commit message to explain the changes made.
>> - Link to v1: https://patch.msgid.link/20260613-st-pwm-v1-1-458c2c89709a@gmail.com
>> ---
>>  Documentation/devicetree/bindings/pwm/pwm-st.txt   | 43 ----------
>>  .../devicetree/bindings/pwm/st,sti-pwm.yaml        | 92 ++++++++++++++++++++++
>>  2 files changed, 92 insertions(+), 43 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/pwm/pwm-st.txt b/Documentation/devicetree/bindings/pwm/pwm-st.txt
>> deleted file mode 100644
>> index 19fce774cafa..000000000000
>> --- a/Documentation/devicetree/bindings/pwm/pwm-st.txt
>> +++ /dev/null
>> @@ -1,43 +0,0 @@
>> -STMicroelectronics PWM driver bindings
>> ---------------------------------------
>> -
>> -Required parameters:
>> -- compatible :		"st,pwm"
>> -- #pwm-cells : 		Number of cells used to specify a PWM. First cell
>> -			specifies the per-chip index of the PWM to use and the
>> -			second cell is the period in nanoseconds - fixed to 2
>> -			for STiH41x.
>> -- reg :			Physical base address and length of the controller's
>> -			registers.
>> -- pinctrl-names: 	Set to "default".
>> -- pinctrl-0: 		List of phandles pointing to pin configuration nodes
>> -			for PWM module.
>> -			For Pinctrl properties, please refer to [1].
>> -- clock-names: 		Valid entries are "pwm" and/or "capture".
>> -- clocks: 		phandle of the clock used by the PWM module.
>> -			For Clk properties, please refer to [2].
>> -- interrupts:		IRQ for the Capture device
>> -
>> -Optional properties:
>> -- st,pwm-num-chan:	Number of available PWM channels.  Default is 0.
>> -- st,capture-num-chan:	Number of available Capture channels.  Default is 0.
> 
> ...
> 
>> +  pinctrl-names:
>> +    const: default
> 
> Drop this too, in such case.

Okay.

> 
>> +
>> +  clock-names:
>> +    items:
>> +      enum: [pwm, capture]
>> +    minItems: 1
>> +    maxItems: 2
> 
> You did not implement my comment. Above allows any order, which might
> have been implied by old wording, but not really looks like implemented
> in DTS.
> 
> You got my comment, you implemented it and you got review. Then you
> invalidate it because slop machine told you so? Honestly?


I will revert the changes I made to clock-names property.

> 
> Best regards,
> Krzysztof
> 

-- 
Best Regards,
Charan.

