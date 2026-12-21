Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797855069;
	b=hGuZeAKIrumJssxOmF1LXTqw3XYhgjgWzwd8iOHT+bcb7pEWKxf0/oBlRfuv4broqzQE
	 uoMaGm0DCkj8BLnjPR5vkkzaW49NrlSGL0g+zJMhTv7pcqhO9Zd5GSzo+QnaL5wdOcklH
	 yd6CLxc3IwyXwK/ovChUytWSHmU8OqoriT7X3Z08bOeTxFIyhAZOfuwwEbSTgvnsEXy1H
	 6TLqIaJp7QH5GjCfpSWKkYGXiji7BCPzKHcli91lZiQKo5xaqSGkDac6NmkscIEm0jEkH
	 c5eQrw/SGfi4sRbHaLoWJ10Vu8OobfZhImzLAVfCWDiHsHOd3eIutdYfbXnvOgIsE4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
	b=kbSaS8HCZ8EOxOnojHQXuirw8pL/1Zi3mQFqqEWexyblhBW96JlRhCT+RPx0+s8cOM4D
	 w3QDvvQ4sw1v96pY6ZSfZD3MhCeFEZCYT5Ui6XMaDar5KRiBsnqX3A6voDHz24zmUwRXt
	 Xe+DAy7ChRxt4VN346KiL0ZffspCb7QdlVkB7aQCMmMHrzcNUPBVB5zKlDZ1bl9gUyjtq
	 7BixhOnPkfPpNu6PiW+JNQHbRZ8tmd6Tboa4euI0QuSh3VEEVFClMoMZufgP6En57ZcMd
	 TZOUWfQrBZHeDWPCZRgvuL74aYJBBZTqTM9SgYTHRRFu5NB5wSGoYH13ZStTPdBhd3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E0C606A31A
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 12:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59b602888cso144419466b.2
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 04:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855068; cv=none;
        d=google.com; s=arc-20260327;
        b=MnU6PGVaXs5AuVlk07aG790O3iwEdDCH9uKoIS6gNZ+eGHL/c13lKavgHFJ0secGPk
         craqHIQ9FR5Xu5Sj4s7fpbWsNRhIjk4I/1p2NQS78tLqtL/Xc1Dok2qwqhb0qwMUL5ut
         PRh7JaaMlcBcUlnpbrHoeuOi3Fp35J3ahxyoteW2WwpSR2C8GohSCEqgjpcTobfSWEwZ
         8EGg01ocaFRVYJQNmy5Iz9B35JwM4cn1ckyprwmb5zJA7ECXjjpOeAT9Jl8ujlhWllNR
         gkXx0dDAxTTvIN5/CuIHIgv8qichFMqfLlYHF96CQMdnufp0afYWFZa4Bq4YhkXr9eIl
         iWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        fh=eZi07JYL3hS5iDyxQWoHoTBg7h1+cmJBs+J2g+LgQ9E=;
        b=G0ZmXuDJNJGlqymJXYVbUm3E3DF6hUpSAURcckTIrXnjGe1cINMO1pl7m2koCRA8fB
         yDO0Q+W4whEn1e5uqiCFzVnWG6/Ga46E80l1PA3mZN1YqhrE+A9FCMiFmkB75F402J6a
         RBap/J4p7p966KS7svu0WgrH4uZUfIchW/zo7QKxZQq2M7m1Ty2BLUq9Vxm2XLeGsPLD
         hKwjA/NeBdN2MJiK3iZpy1qKm5KADp61QHR5TeF8wivpT+a73boYPQuXNHNGK0onDLjV
         2CHirTsDDIqNlyz2vEwy6JsYTIS4HQpcEMlFhjFhdV8V5lyoWmee4+YH/Xl7JLIvaZTt
         CJfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855068; x=1798459868; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=o3EpXaiJshqNMtMIAnxBPZUKnB6IVI+lrXJGw/C+IFiAXCFBdkQOY3+F4W1MV0tum2
         mqYzbfYOO9IgqqsGdq4wqxa6DRy488qgtyPQ82+KkeG1N+csH8X7nCC1lyg31+v3jCvP
         vdye+2rNbSHlYP5YLdEicVHfxviljpEqBuVD3nrcUdPgwNCLZLbbBXFpJanqWmxLLqPG
         Ff+Wrvp2OPaJKdQ3j1y2Fj2gynJ3oXzeTrBV+bOeCSbAjixwml8hLE73ymyIIPlazUVv
         dhR61WSdoErjJcOX75cEtKGsX2VMOv9fMFIbnmFiXzLSaYl93SMbTkfWBsL2oH1OiBli
         XJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855068; x=1798459868;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=WET72nazUm4eWKuACK6ZtqUUX/WzA2sfE/dqyMqGHXE99njv/NJhDNgZhtJZbyRCUi
         Y9CYVCEk6Ua39tEUEaU0n9twJNhRlEWahgvplEDjdt8eP87LpIIPCh63ScWrjIh6aC/r
         qyQ+iLybB/qlpcD56ksmBaks/4dHReECmVHojNdJ+z9Y80oonhVMd9nr304EgMUrudeW
         Y5JQCZ5zMmXEnnbGZuT2NT2CqhxLH/FqF6TBbIr68gPvKjKy4Y8GvyJ86orED4csGL0L
         5SxAeI5S/YX4LKDsxBgVqc3v7VZan+vlZjXBTBe35m3KOCv7B9H87T2w1K/rxznLjbuA
         W/PQ==
X-Forwarded-Encrypted: i=1; AL+hErFZvOGpckh6OgM0fwZbax0dfS1F6xrxrhagQ/S+aj/HpBFcWXNmsMxBXyIL/f02kmcGdyhYWpYBV/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6L6nzp51ITlz5JQwP50HOchb1A4P6BXRS1jiJ5aDffQ13S25w
	dKEVenGS03j74gONeewJsduyGa7iNXfuMRZwkxXRUW7MVRHq9X/s9wUHkDsE++DZ4qG2n7aIp7b
	2SMBVvw2dzKnGwStmbvk7JOfTqqexZmc=
X-Gm-Gg: AZFdTZeieEujPFclOytdJHmCgBF6FVoMzHwSYhZBMHWGG5kimvCd7cbuxUIzMHlTENj
	3DudF9HVk30UBRyQ6zpvGIHc4vAgoUD+LIhle+s8z6yHEVq67GzFpQ1CeR1Y9a4USjOtVqeL1ki
	AeI42gHxLLg4VRXzO4Mx3pAze4NfJeJVfkv3DZheqiKIlEqAqSjwORzb1QJWpH4wLVa3LRjOQmz
	dn2K47DlPVfTBfZeLucxYGQYhVtDvIrQDg7U9y1mGIBgRt8WAtbAQNfpbniVFEaFJkwPxOrDj+f
	VD9F4UKXt4As+UVafN1S4p37ojnTQ6W6Ky6603rqysCUzeaQ5iOZhH0iuUEUEJnkUQ6k/K+Aom2
	JGoG7c8wzI5XjcOKblEAxI10CRcqU+IniBiKmYcuQRHZrxTYvQBoAvTZ2DA==
X-Received: by 2002:a17:906:100b:10b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c599c69a6b2mr258007066b.25.1797855067445; Mon, 21 Dec 2026
 04:11:07 -0800 (PST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220221714.982616-1-matjss3346@gmail.com> <ayjZcIqAa4DD2QzZ@monoceros>
In-Reply-To: <ayjZcIqAa4DD2QzZ@monoceros>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 13:10:54 +0100
X-Gm-Features: Aa3M54qgEa6nGo6SOSucmDVRXUY7pwWZ8Y5leP6doZJ9pOzyHmaQhiQUblR1R7o
Message-ID: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity change
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Uwe,

> > $An AI assistant (Claude) helped to find the bug, write the patch and
> > test it.
>
> Did it help hitting the bug, or only fixing it?

Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
the PWM support for the SF21 in OpenWrt. The assistant found the cause in
the code, wrote the patch and tested it on the board. So my sentence was
misleading (and the "$" in it is a mistake of my script). If you want to
change it when you apply the patch:

Reported-by: Rani Hod <rani.hod@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-7895131898

An AI assistant (Claude) found the cause, wrote the patch and tested it.

I can also send a v2 with that. The next merge window is fine for me.

Best regards
Mateusz
