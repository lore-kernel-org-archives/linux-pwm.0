Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592730;
	b=Vd7+u1/zfJfYTYbunY/UXoWohbsZdAxormUom07oBMHzDS46Pwe1fKJm7me77ikrW46t
	 J+VmIUoPDW5f3fwV6+9/hjkroS2zue0MjWr7+TGokdWj6ayfV+0qPGje/bKAWpB9DIJjk
	 xvYkKZ/GmMOMarcR7cOL1jr0eymHHZizrVOM9e3yCrj1XctzzR08jspGH9HyAx4vuwLFW
	 mTSr4tYrBxddOEFlN+PEOgVyofsxQaUkJ+hmPU3nuas0YKlqmyUsrIlJGtUpx7I5YB0c6
	 5zzQkIE419j8mj53XiJrUn/TemC18MUUxBpyRtG8c+RgCYffMd5Vqf5kuLa76sa9QUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
	b=aOF8yTV2trnGynBdzSlHIuzlLveD1sVxL3+bzSBGfeUG93El3zlB+xBU2orri1oI3p2/
	 sZ96WPyb6woJoGJfDr71yh+SwLcX65zX+fgwFj2mKmFaIverfMp7iqwl4WZg1IY/pKRu+
	 gHB5Evt32F5ECqTVm59KW5MrdC+zAVibljtowSLU8FQZQcKZO9VMszkfKY/WuhHSqOTgS
	 3oYOYjCJ/HSROGach4nZ4dTgpp9jgafd6ylEC6rGmo0Wb7/tGWzkJX/N0JSnT1FwZm8ng
	 GE2Luxw3klvGVsKiSHiS+9p1lOoVp8oM3730Hyo+UArEf+Hq9dVY2eMcqGiwYOYrSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dby/Ge80";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43380606A32D
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 11:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43380606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dby/Ge80
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f052ae3c86so9901745ad.1
        for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592730; x=1798197530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=dby/Ge80Qx+YUdro2IFUZob4SA7lEM6Er7lsUiTkaKrHx3H2uIcfh0QsA8+axZhRGm
         W4QIUZXn2DD4mLRU7b1wIUJT0wfHGoFp6nBm4GTUzKmhJ+sTnOzZB4kny8og/uMf3jHO
         9eouMq0jrXkBC99z08wc9jU4c/Zu2maHSmygW5nezWTHo8Y6VUOCkYgMDEs1PyNK98AJ
         QYQBf0g/9XggBsodEWUPWNwnH/AQAIFongZnbWUyVfjMdCiw3OTYovDmm/Mafh9ziVgk
         kXY1kt7zPgsbQzSghkIdDMRACEz9wPGaeOGqfTa2iaOpOlbcmTlAmPoQiEQzVFCQZavR
         MW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592730; x=1798197530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=gaIcVP7FuYcY+Xi8kG6XY2X7eirQq429fLM4QgNl9wwBzNpCjyBet/DwHD2Z2eeE/W
         bBo71fZJGFveVOp2Or2jOKCjZ88dO2NMc6PySTTwnUS1bIwCxvDqMZdABLQNbATWT+SS
         36lcc2Moh65jp03pGlR9r8sPx2kUna1q/iYs6nlbFcieHyB4aHC4+e54Ux+rHGcXx0OI
         Ob3y6jP6iUsNndKYf+KpYLEAYM39MWqssU7OF5WsLOhuMhSjbI2J4AtZcBJnvBThgupb
         xJZ5EA4ycy/ZsYrHD4ZcHp1SKy72KPeKMe10p+qtbKgAcEsaULaODTxk0x/IqSCw+Ckm
         GHdA==
X-Forwarded-Encrypted: i=1; AL+hErE0tOG4cult4r/rLrcI2SyQ0K1zRVD+OmY80v94hMng73COIc4ZF8e/SgQJ1wtgVYxUDHQgz1X1/RE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3deVOLOjmNCx46U4Q1D9pJGHeVCCdNz51nN+ECM4CxwWhibAO
	IjOPZmQySKnMX1vQv4UUmPIZFzCsozX/d67jeRNdb2aUffBIBAY5iPAoPlY0PQ==
X-Gm-Gg: AZFdTZdGRLhCU6qUjYcRJ+NEHagWWz35ZYw6xNgQNfvrn7i8QSnYJaiuSLE+hjn9Rqm
	JsYkupx5IrWIzn24CdW8DOG8V4lo5IrgrjxxkTnkTxlcV76iOeL+jZJDhzvIgGrN/VK5uhvmRc2
	GPwNx+fuQm2PSprJl+dN3DFL0REyTaZjoD9w7/FXeAYC/3vgRAmVaY4b5Gw+HTZtum1ZnotUUE4
	0vHZ+vcmZBKjjSYuXAfAqDh5cCFIDDDkR5GL+gAVrUxsMLHUbLetXniQW8S+MmuxvQ6fmmud3ZJ
	8oefsFXaEUxCKdC2rphzT3N4CqHCkWQZdHU077Id1mPjSbXxwxXYedc3OqssrbxPneM1UGr9RrZ
	e/uV0dmz6a53Xo5uieWZeo3PcjD3z0/uqbcM6A5mSzIG9NzsbTudBvzEGRz9g01y59K3DGVFDvA
	NDAZiU4eIFY+tbP+nQxAIJxjyx0BY2E+PR2fyJHTyDH7Yis+CjLRIUQC5xKP2hfDyScbN9LcSoD
	75s+iRgdwYPiH1KYUAjo78p/NhawlIk5eeOlNFziLgA1MKt0eUrOYZG7j7s1q8d8QXX4cE64L/a
	pWJBkJwPnZXBJseBvB4oTD+X3BEBW/27hWyPI5QsVb2f61CEyHylZawsgcGffLPPgsD0fczh2g=
	=
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f5488823c7mr44050305ad.5.1797592729573;
        Fri, 18 Dec 2026 03:18:49 -0800 (PST)
Received: from [192.168.1.9] ([106.200.31.113])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e395fsm98820685ad.3.2026.12.18.03.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <be8d1e71-bdd1-4051-b780-3ba096d7ecac@gmail.com>
Date: Fri, 18 Dec 2026 16:48:37 +0530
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
Subject: Re: [PATCH v5] dt-bindings: pwm: st,sti-pwm: convert to DT schema
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com>
 <anmK4os44Uz27oR9@monoceros> <anmSBVnH82AE1b2Z@monoceros>
 <20260810110316.GT2869284@google.com>
Content-Language: en-US
From: Charan Pedumuru <charan.pedumuru@gmail.com>
In-Reply-To: <20260810110316.GT2869284@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 10-08-2026 16:33, Lee Jones wrote:
> On Mon, 10 Aug 2026, Uwe Kleine-König wrote:
> 
>> Hello,
>>
>> On Mon, Aug 10, 2026 at 10:32:52AM +0200, Uwe Kleine-König wrote:
>>>> Changes in v3:
>>>> [...]
>>>> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
>>>
>>> I wonder if Lee has a comment about that. In v2 the maintainer was
>>>
>>> 	Ajit Pal Singh <ajitpal.singh@st.com>
>>>
>>> and I don't see Lee agree to be named maintainer. The only rationale I
>>> can find was
>>>
>>> 	Also the maintainer email doesn't exist now. I will change that
>>> 	too with other maintainer.
>>>
>>> in
>>> https://lore.kernel.org/all/9379bfdb-9a9c-4fea-924c-6c1dc8e997c1@gmail.com/
>>> . At some point in the past lee.jones@linaro.org didn't exist either. I
>>> added that address to the list of recipents to test.
>>
>> FTR: I got a Delivery Status Notification:
>>
>> 	Final-Recipient: rfc822; lee.jones@linaro.org
>> 	Action: failed
>> 	Status: 5.1.3
>> 	Diagnostic-Code: smtp; The email account that you tried to reach does not exist. Please try double-checking the recipient's email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser
>>
>> I marked the patch as "Changes requested" in patchwork accordingly.
> 
> Right, and I don't have much to do with this driver anymore.
> 
> If you have to put one, put the PWM maintainer(s).

Sure then I will put Uwe Kleine as Maintainer. Thanks

> 

-- 
Best Regards,
Charan.

