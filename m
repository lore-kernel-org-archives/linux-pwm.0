Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446819;
	b=JmnCOd63BK1zrue67wECy9k81MSiAm9cAxI6SzymQ5vZMJHKlT+mkXIe+iWPad7Qj0Ci
	 I5vvXnJhF0d5WlwK5esDjQv0PfcurhgrYR9jUQT2ZX60CmGcZk+TiGaQPr+8SVTx55MTj
	 m8EiG06aeBVmbLlOrJZxcj1vxCQEx7t5jLl41X1JjOtwzFop0Rb6zLUldIXZj8wgIz+LG
	 RuCQZwh7GjzH3YMPCc6OXaVfVyZi7NCdFhrX6efNOm72GlKnEwh2kQ4jvgOP8o5VKuo9j
	 KQXpW6KUZtkWYjK2rrkAnb0qp5tTH9dYQNkepiJwGAXam20zmx0aY2QIOCz1PbhPw1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446819;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=;
	b=Z0m6v/t4zYIHyisF3PJiFGrVlxHu/75ApyCiwKDvJnBuewuAaxUqpOYgNtS9YZW+5khm
	 fh7ehghoDhNZV6KG4JLiTWMXZJdxbjmuK7j+n8YuKyDp8l7qXJdAgkfThXMaxJ/yattDw
	 4KJiBRJ8qm2cJtDyO+PU5rZykTy2gCJQi0HewoA2Z2+gv1pVO5qMumSLk0f8XzWpWDpGa
	 /Rw2sofT4eDSCLTHCUlZKz2EV2vg3noNdz32wv17xlOZCHsbAwvZMztFuHhO43/LCz+FW
	 UFgy/mk9A27Azh+nprdcxKUG8Enec4e7cTcLR+b7EmE96fBwbuj/4f808CXa+C7MOsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=AkF2YM7Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775B4606A320;
	Wed, 16 Dec 2026 18:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=AkF2YM7Q
ARC-Seal: i=1; a=rsa-sha256; t=1797446792; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ebsubwpyPZ2qq2vYEd5ynQ9UYFJ3fzglr2Vzilg+p5herooAdkwLnMdroIQTOxnWgOl/hu1BpS7XWN2WP6Nf0BAcg6tFeax+82Kv2+sIBDwnSDBq/h6w0zsblnYpI1nc/pEtpi/ckP0BW8+YIaO4yRI7oB2p4aKFa4KatzC1mcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797446792; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; 
	b=Hork3ZgWsL8afD5XPnDnp2MGwK7N1L1iE/5faxqy6eRO4MBve3L1Gs8ymMP2WvYfIhQKcnbqWbGnWpTQffFUvqtTCslIQHk3PTxYfy7wenjW8d/pW37u5y1cW3MsjEY515bF1+qQfTlALqrOCCMRXVf1LC9zyVIP7/aj9A3VCsw=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=AkF2YM7QRYIrYqUW7fcgHCjUsxhkmsjWkBs114Gf0w1sYGcjjTYuDaHXV3ABexiMrE9Xa1scLHU25ygHSidUlDu/7lP3kY6oE7dhmK7OdZHwXZXuWa1nSLKaQXN9ME4Y/rYgIoVjLObdcwLH6dq9k+/xNqTQT5niQJCzB3c1aTA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797446789551389.1185353415219;
	Wed, 16 Dec 2026 19:46:29 +0100 (CET)
Date: Wed, 16 Dec 2026 20:46:28 +0200
From: Igor Velkov <iav@iav.lv>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Igor Velkov <iav@iav.lv>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <20261216-203059-re-aa4a52b4@iav.lv>
In-Reply-To: <ayJj0bqIUUdLMPA7@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv> <ayEqawwE_zKpjMEK@monoceros> <20261215-192809-re-730f2d8b@iav.lv> <ayJj0bqIUUdLMPA7@monoceros>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 11:13 +0100, Uwe Kleine-König wrote:
> On Tue, Dec 15, 2026 at 07:31:57PM +0200, Igor Velkov wrote:
> > After the restore REG_MISC_AB reads 0x00000002
> > (PWM_B_EN only); writing 0x008000c2 back starts the fan.
>
> So the minimal fix would be to just restore REG_MISC_AB and rely on the
> consumer to reapply the desired configuration on resume, right?

For pwm-fan, yes: once pwm-fan had rewritten the duty cycle and
PWM_B_EN, writing REG_MISC_AB alone was enough.

A correction to my last mail: 0x00000002 was read after the fan speed
was set again through hwmon; right after the restore REG_MISC_AB read
0x00000000, with pwm-fan disabled.

>
> > The other consumer on this board is pwm-regulator for VDDCPU on
> > pwm_AO_cd; it has no suspend/resume callbacks.
>
> And is pwm_AO_cd disabled on suspend (because the consumer of the
> regulator does that in its suspend callback)?

No. VDDCPU has regulator-always-on and no regulator-state-mem,
pwm-regulator has no PM callbacks, and the SM1 DT has no opp-suspend
for cpufreq-dt. So the kernel leaves the channel enabled, and without
the patch nothing rewrites its REG_PWM_B on resume: it keeps whatever
was programmed before the image was loaded until cpufreq next changes
the voltage.

Igor
