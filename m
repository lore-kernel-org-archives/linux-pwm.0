Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482537;
	b=X85oeEGqdn9jRs5Q1N/28osO8jWDCHM8JDZtTifrwsbbsaPFKizc8l67Ecc2Dpfex1ZZ
	 JNVFQZEqrH4eB++4NmSN5J+uGPNAX33iUrw67WcIIUZO+y5Um5n39TMQvWGoBndEf705g
	 buz2VSGkJ1Bd8k68wprD3A8eKdg37Gd5zzJWKvTDCqRxzdmHeS9XpKaxyCGRBCnJydWqU
	 wnGg4hN5+0hueTXeLXqViDXXg4EuUEc2dfApembeIUd19k1q6KSKKS+ikil5nmDWr7S+b
	 E2uq+xwXKvf1PWx8tKAPZHD6In9IqQJapSAueQ4ePLWiRVR5FRCY6R0iqgwg/emHcRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kM9eOKPMtkjol7fd8NIgdH5jSPEbb0W7EaO54c4iJm0=;
	b=RMD/pjK1ztnHAm5+9Ziuhe71ZbmWe24lxjKTJHp1kJGrttKw7nOlc/nCzpOopszydhUW
	 FPifETHaGU5iZtwdZyN6PZ9V+icSyrx/WfHhrrtQUBRvjkj6QqnS5/mYBeiE5DW1kgUnS
	 axfmitzQrqJZRv+LuZkR/5K8L8mnK+lCUeQDWf3rlE0YkMMbON1B9dS6SLCilzMqIZUCy
	 ZCUJr9QThlXEJip1+1+HhMhinGsXnBL8YJtxRPq+H9VBTklC6s+qmCJxT7hZdrZ8Eemk2
	 7FyI1DG9lzinnlAB1mnUH/MwjoPAOKGMehZKCjclGBogO344gz6raqM3ooiW00xGm4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWJt7iOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0562B606A31F
	for <linux-pwm@vger.kernel.org>; Mon, 28 Dec 2026 18:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWJt7iOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC1C1F000D9;
	Mon, 28 Dec 2026 18:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482536;
	bh=kM9eOKPMtkjol7fd8NIgdH5jSPEbb0W7EaO54c4iJm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UWJt7iOi11W+v/YwZuHyaxi3nU2JfnQlFabDoGmnxc2E7XJj3XCKsdS9Pya0B1IM0
	 Vm6y1spwXM3Q3gRuI520EUQd79JXU7GHx5C2t4MV5vepJ2uUIeJVyiPjETWGTpkC0S
	 LWwsSbd7tjU6G81p6iuUGD8wxuhVjf1JIuoysiS5cBG9mL1yrQo7QdNrwbH8wYQpRp
	 vf1Yn2aE4dlk0LhDcAQyDe3GljKGNTbl3xHAGSpJxIffMyme4DKYx5SQy0Sr8f1UQA
	 QbenwlyYQG2Jq1QDLl0oxBVXmFP76tfSPs5UA6P84aoEJhyfJWBt7c6pO+Hc99GfiR
	 CdSdENMsEURZA==
Message-ID: <sashiko-outbox-290713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261228181942.662708-1-sashal@kernel.org>
References: <20261228181942.662708-1-sashal@kernel.org>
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
Date: Mon, 28 Dec 2026 18:28:56 +0000

> pwm_gpio_apply() calls gpiod_direction_output() to start the PWM, and
> that can sleep. gpiolib also sets the drive mode of the pin, which takes
> mutexes in the pin control core if the GPIO chip uses
> gpiochip_generic_config(). gpiod_cansleep(), which the probe function
> checks, only covers getting and setting the value.
>=20
> As the chip is marked as atomic, the PWM core calls .apply() with a
> spinlock held. Enabling the PWM through sysfs on pinctrl-bcm2835 (QEMU's
> Raspberry Pi 3) gives
>=20
>   BUG: sleeping function called from invalid context at kernel/locking/mu=
tex.c:623
>   Call trace:
>    __mutex_lock
>    pinctrl_get_device_gpio_range
>    pinctrl_gpio_set_config
> [ ... ]
> Found while analysing a report from slockdep, a static lock-order checker.
>=20
> Fixes: 7f61257cd6e1 ("pwm: Add GPIO PWM driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228181942.6627=
08-1-sashal@kernel.org?part=3D1
