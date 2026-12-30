Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617240;
	b=3miutQugUrOxETu9xyfp4WmXTl2OKnPzOS2F18Vq+XarapUs2g9EwpZhWbC3BATh/hGs
	 B+7/cagqEbGddNCjFwAr96VKj5kcbH3enDHJRvAOYXkMjE029g14l3zCnI0xo7evitH0e
	 eSL96CRUdynDEtFH6hHWq+TnSaDbOsBoJkX17+qvx7jeP0z5C8z7BJ683d3c/L+GA9H7u
	 wOooL7qOx3ySbvDQY3ZiExK+jZU1aXuuCR4f0U89Vp7pgN4RKMPgiAHwMN7GY5d2Dzhjc
	 W+hBhWKopYid+iHsPvWYemb5p1e8ex+eOBK161D+YOgLZsNZXp1kGTqkIFVtz46iTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
	b=tmFPXFBmgEs7Oa2F+qgi8KJEzwgzFC5G1Wo+fVkTTplLA0ItrVQmLFxK+AiKD3ThCZZ9
	 e9FuqOtcZr57lNkmvwUMqT25vIuTBsl02BTdKAW1xFrZaM6Lkuh9ReRakf5TqU72tJLdm
	 BB8YbfoP0/xEX6hIIaTISLYg4upg/vLn1I7+iC+xGEfiTCra/RqlFLTYLCjga3wrEfNJs
	 g2S8TtAOn4n5YJ/9iJGWVjad6QlhiasI88gS9dLD4P5qsRI+6yI8UUg1Vpwav2uUwso+H
	 wgvOnAupPxx1De529vDdYA/gTuBnq2KgesevVvjBzVsudqxAmyULvR99uUZyTcuMeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E159F606A31F
	for <linux-pwm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E159F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7Li339875
	for <linux-pwm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=; b=IMJobYin4z6smkfC
	POFnpMGfGbV4FjIxUZBFsG8zh4FeGLcCu1NcolPMKCDKds+zHNKHb8srsaHJXHpk
	zevHDTkbxSpqbaxM4ARncJLDJo22BSwZLbbfk2uszxKrhwWOw8UvlfiGszVxN620
	SwqEocOdonaDIF9kt3m9wx4W2uvfZ5e6cOx13OV0FRXha6aBKSJvthoQrzwYKbkv
	Uiq1M4vUZbl9b/ne/cwoKUurboE9y+R7G41mKoocIK2u1+i2WAIerTVXH7g76Bt2
	v/i9dqPmHAIaq2rey7vaSx4aQ8J6mcTmLUDDSG1GN381DkaJG8kZqFxVb7RWVv1G
	+TRQvA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9xk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so101450405ad.2
        for <linux-pwm@vger.kernel.org>; Tue, 29 Dec 2026 23:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798617238; x=1799222038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=QQQw5nrQj4c+GlIX2TfsKvX7ir2/c2B9keaROLwuGSNbhV7ljDSbqvXtWJav4likuH
         Vv6xiIj5AfwcFbmc6Q/6Qf57pGPaeXC+cYFmnQqYEqq+Rnoo6yKqRb36bLagtz2EQvKH
         mZoSBj+FGAjHeDz1RccGgL+TvtfezWP0Nwmot260ddmqiWGqyyF5EQd0kU3L7yuySGL+
         NbJdHUjAuLtlKUoqQ7MHLboFD1h9EHMpPmmxHlxGelMZv0NH2WdD7P7Lvy9A4tNDHTVo
         7qpz6MfdIYQvIWtT7B10RU8GRL7MDJkPEzZhHsWq602yywSXQ8+UIi9BdG4cldKxPoF8
         +dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617238; x=1799222038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=h+Y+eG3itj70OSfj8Dy+F5170Af3BwgNnux9XUrH4EZuk/saGXf4BYDt+Gw+YAL0ou
         KT4x4Z/LTa80CXHw71SqgNhhNyFJiFB9CL7ukFWNGb6T6JRyS5gBTFUtjGS+z2nqN+n/
         nh9/ZoDc2pOhJ9tvKfTqmK+/UlV3tJM97MadQr7xHusMgqx5GsFpUSmSYB6z/yvnX7gX
         16i4+gcKltZUUDoUtzmbKeG1GQEMftKJyDnjMzAVGRoQIIlRur346IWHsZmYcpeF/IDp
         0hnGn738PS/hgCKlAfDBP4HsmwK0iGPPj/soQSU35hVrjhZar4kjYLVAITsC9ctTGiX+
         6fyw==
X-Forwarded-Encrypted: i=1; AL+hErHpjaBnan5OwlG4J9NX4MRdZo3AG7+vtUVLws2yjNuetoAQUisR9kLz0kKeXogkXee/OvOYmz7AIU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlWSkFpANT2UEypmpyo40/kqvAZbVpy/fkBu7iqsIVzYiPG1YI
	BlLFKFfaJkgR+RyAp/Hy65o4ZwPpzatWnuR9KfJ+J8ZhEvW0F/Yuexhhjguds4LJpVYVEm4QX2s
	KNz9jDwMURBLr4Ri1chAPq8Ctn5AbPluj8VJRNgvbftU06rDWWUDv0A4lapVKOYrpRCOnikToaw
	==
X-Gm-Gg: AZFdTZe6derDpXe9GpPrT0wyqQu9thkoZ1Ql40uUzAe9dc1Mpa4+RiHiLQ+Ll5i+kv7
	06On3Qu5bw4B6XBVVQTPCCskJfJRrfR9PjlNwEIr4uRpxB7hvwB4mgjXAe2jG0YcnJH6NZ4F8ok
	o742eV7cTBPqMKDRsaumPb3Ap6FV78OFw2hMqWUERliwyP7HwxmIwnaWQPRo2LUxhSEXPAXxLqF
	X81si26+PEiugVct5l0KjSI1S+ENrohL0gs4zLZ0E3FltDvIpjZDeyCLrlnBAmxIivpR94M0YfC
	yOqCBDF2L3Bsx8lQwR18bKzGbsZqV0+mL8LwzdHKsAS6H/kkHsdoeGrplnn0i5dlw/kDOUwFKy9
	b95KFf1Q6yOR//Sy9YYoEEHb9SP8wn184Y9p0n4zP0CjCARWJ0Sp2KlI5vZpgJJAvRlENe3rw/4
	M/LoMAphuGibgEar2BYqrvg6MbvIhhylWjkh9zqfU=
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333155ad.21.1798617238084;
        Tue, 29 Dec 2026 23:53:58 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333055ad.21.1798617237588;
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Received: from [10.133.33.92] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm188281315ad.20.2026.12.29.23.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Message-ID: <6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:53:52 +0800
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
Subject: Re: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for
 active high-res PWMs
To: Jizhou Tong <fqwqf@fqwqf.xyz>, lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, andersson@kernel.org,
        abelvesa@kernel.org, ukleinek@kernel.org, linux-pwm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfXx4hM0PlAZeTH
 96kt8H6fGAzhbjmPObT6YxnWktU9Is8aUqSqQwy/T2RyuF/1R0mQ8EF0Bpce37p4YvgEfgAjqJf
 HUkNlM32WFPRTnZtAU1qFvy1H4myPNE=
X-Proofpoint-ORIG-GUID: osCx4Tir5IcS7_EIoMHZv4Twse0g9kxR
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34b896 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=LZVrzZBjqlptdMPy3MAA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX180/j0zfmb7e
 bK9202eKrQdROqHw+eq0etu5utaeesUklwrTuCKC72PUlD4QyY4MVbLZSox0Fn5Vy2YuUiTrUcs
 h1JKo+qKN7PtbJJLfo3eYb/MULvEjVS3AotGg8jh0YwphBI6RVA8VwORMl1zStUjH2s19Q04rXe
 BSOufQixpu0McFaWrNeZgivrE6vsSWswR8FHya0XRAreBUdZQMkOimcmTxP4xuQiCPD+6o957lt
 WPvJSXPoFbkI+OkINxPPo2nmqTk/RMZxkRIg/Xc+moRqhRotg98XM4yQ+EC1X2AlYCbPMKBtU4D
 Mfv7WH1H0irs57GqSeq2JMd2W6E+g5mjwyS+HvzDyKzRLcwPHZ56i0Nh+hrI4EcxoRNq1lOqNEL
 AQezvucvn1X8/dRttvkrwztdntiAKW9R43gaVvjnTTy1kHkaQaTLAqo59OX7xteIaWqCK/IK9+b
 LcggzSrhXRkXpDgsY+A==
X-Proofpoint-GUID: osCx4Tir5IcS7_EIoMHZv4Twse0g9kxR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300029



On 12/29/2026 6:26 PM, Jizhou Tong wrote:
> @@ -796,7 +796,10 @@ static void lpg_apply(struct lpg_channel *chan)
>  		lpg_sdam_apply_lut_control(chan);
>  	else
>  		lpg_apply_lut_control(chan);
> -	lpg_enable_glitch(chan);
> +
> +	/* Keep glitch removal active between high-resolution PWM updates. */
> +	if (!chan->enabled || chan->in_use || chan->subtype != LPG_SUBTYPE_HI_RES_PWM)
> +		lpg_enable_glitch(chan);
>  }
>  
I guess the expectation is, always enable the glitch removal feature
when updating the settings for a PWM channel which was enabled, to
ensure that the output only changes to reflect the new settings at the
boundaries of the PWM period, regardless of what type of the PWM module
is. You don't have to check "in_use" flag either I think, it should also
apply for the channels which are used by the RGB LEDs.

Fenglin

