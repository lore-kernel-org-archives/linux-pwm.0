Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313300;
	b=NRDAD8pLEdqq1sqiAe03uQrk6WwuW+pGYoHct5fv1qcT8IfRkBqTCfzWfVBR5c1p27KF
	 H43QlDLRaZO6zo6fWSw1l9jOXfrg+dq65Wi0VEbK1TQe+o05pOOt5RT9rXUYlNRssY9lm
	 F4AEXvXXEgjKe4WN7pbh+BHuUUg3BQE/SdPdjQ4WZfPyUvPIcD7+oFZznUTa7LmEW0Yoa
	 MG8ALcww2Dr3IJoueD9CEMWIFJ5MdOIXULumeP3mxLxGZlDLXCcqhWSgi5vCEw3O8G7mW
	 DER5LQcHlqMBzq5zicGTJNvYZOg6xESZZCbXH/ic/A5jeFaK3TeG9QMmOMkZHQ88Rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313300;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=;
	b=lFfwLPt4WNnDNGE8BV2QAR1XDzMyawKk0pQitjvRramjIN6rThIs2Aiho33hcGF5R01i
	 knfhEAApDr8Lz/3SqOOFNhwo0ixgNfsFzG4A5fulX8am8aO6mBOE9APDeOoguMxLNn7nZ
	 3mNfyJjRWE5fEtS5eviCR8oa2mAC7HW/SaxGxpj/S4CA/Pn4AWzSXcAmpVuLvjydN33Zq
	 pcjS2n7EBsj53iXKlrQZOi60MilZQpS7TZko1QMLUM1ZsE25djf9CQcQFy6TqmSdNymXX
	 3ztZMwnI0yydiANQQlBVvkhH4dAfz9C1qyLhbUSVOw1GAqHvWnMWLmw/QshMlqmmxOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jk2f87Ra;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D2C606A31D;
	Tue, 15 Dec 2026 05:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jk2f87Ra
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=;
	b=Jk2f87RaVhaB8ju73iCI3TQoy1x2jxbC84TQwUy3ZtzrV2gFskhcs1PZHLGsAT
	wmmlOYRfIGVKzF271RaeCb6BfLsL/YdCbhMBMUI1TuyyNCZTAUkaAYwh7kLV+B1W
	8u5eXFRiSVLAwSkww7cwMpA+V6GGDbuHDLYLP5ODOfBto=
From: Yi Lu <cod2643377464@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>, linux-pwm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: mxs: Disable clock on invalid period divider
Date: Tue, 15 Dec 2026 13:40:43 +0800
Message-ID: <179731324374.38952.15765602670003012028@163.com>
In-Reply-To: <ayA7q2U2QdtEeEBR@SMW015318>
References:
 <20261213074652.408-1-cod2643377464@163.com> <ayA7q2U2QdtEeEBR@SMW015318>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgCn74Xb0iBrrGuxKg--.25916S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar4UGFy8KF4Utr48Kr47XFb_yoW8Ww1kpr
	WDJr4FyFWUXry0ganrtrW8Gr1FgrW2qFyYkrn5Ga4Fqan8CryIgrZ5Gas7Xa92vrWkC3Wf
	Xr1xtF97Jw48urUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ua9aPUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8x3OvGsg0t10GwAA33

On Mon, Dec 14, 2026 at 12:55:39PM -0600, Frank Li wrote:
> > @@ -78,8 +80,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> >                 if (c < PERIOD_PERIOD_MAX)
> >                         break;
> >                 div++;
> > -               if (div >= PERIOD_CDIV_MAX)
> > +               if (div >= PERIOD_CDIV_MAX) {
> > +                       if (clk_enabled)
> > +                               clk_disable_unprepare(mxs->clk);
>
> suppose check stat->enabled should be enough
>
> if (!state->enabled)
> 	clk_disable_unprepare(mxs->clk);

Hi Frank,

Thanks for the review! You are right that the extra clk_enabled variable
is unnecessary, though the condition here needs to check the current
channel state (!pwm_is_enabled(pwm)) rather than the requested target
state (!state->enabled), matching the clk_prepare_enable() guard at the
entry of mxs_pwm_apply():

- If the PWM is currently disabled (!pwm_is_enabled(pwm)) and the caller
  requests enabling it (state->enabled == true) with an out-of-range
  period, mxs_pwm_apply() enabled mxs->clk at entry, so checking
  !state->enabled would skip clk_disable_unprepare() and still leak the
  clock enable reference (as __pwm_apply() does not update pwm->state on
  error).
- Conversely, if the PWM is currently enabled (pwm_is_enabled(pwm)) and
  the caller passes state->enabled == false with an out-of-range period,
  mxs_pwm_apply() did not enable mxs->clk at entry, so disabling it on
  !state->enabled while __pwm_apply() leaves pwm->state.enabled == true
  would cause a clock disable underflow on a subsequent valid disable.

Since pwm->state.enabled is not updated until .apply() succeeds, I will
drop clk_enabled and check !pwm_is_enabled(pwm) directly in v2.

Best regards,
Yi Lu

