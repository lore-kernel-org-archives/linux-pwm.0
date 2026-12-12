Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063544;
	b=pvU2q79H5G8ozSpabGg5QGLvEWtSk63u2t2ceOiFtauw5qvVQtyy+wPByhtPCNDiwy/i
	 tyJHbJnDvlbAFt98c1pDN5YdDLFRdxGtKRZxR4zMswVjFjgknwlHaQwwiHbKNmh6WJ+vq
	 6l0SgPa2egOlH9Vg+iTccfrysIAniGF8zxhCepR3rBwohuW3hSitPbPkvUXN7woQc3Wbh
	 MagxThxk2Tni0XYlg50xAWuuxnzsC8CJs91nsPPgdiQMbe+Q+fl+ST/R+4ZRNe+EqVWk0
	 x2J7FWZ5Li1/fU1+BiSV3cIJpAvfYDq0TMNJPM6kHZA2WLNzWmoOe0rNCrqSJsrqmqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Zt2hDFfxuVI4d4j/gz0SBS/am/tJ5arcgMNWZJAF/Qg=;
	b=ALFtKLMoI0U6QA1pQTGxNQKD8EIyhnf72I35zvqdGLl1DXNg7qsvcdJu4g8LRW0QqPD9
	 PzLDEOxEdHWx9xLFCtAfV91FgaQsxmVC/n3IEtCE0r5z2WJGnnpnBvUKJ+TXJRQjwNsQP
	 GyI6LSj0GXaE5uFlRfegdVzpSvzpWRLxuc67Brb+w9e2WXgC8FAZF2+/MGbBOVmj+mSZf
	 1wtDX7L0tkVPcgoY8xBbKPcJ7RgJsXdWmmj/C1tUlj6Ne/yVTvcghUhLAg8A1B0G7+ixo
	 JzX/2YKLVGdXSJwy1ElHLwxcEgBlgYFvlr6Ubg3jwkEwdf+C69vOrAAAmCpHDRsYYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yrpp7ovh;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7F1606A31A;
	Sat, 12 Dec 2026 08:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yrpp7ovh
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jmfV83rm6z4xNt6;
	Sat, 12 Dec 2026 16:18:56 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797063536;
	bh=DLmTYmDASHuEEpRoLBDCfSz+IARCfmN3OdUU8qIoSak=;
	h=Date:From:To:Cc:Subject;
	b=yrpp7ovhABeelKJhcK2wU2Ib+XFRD3WcfC857v5P/Sc7uqbA+yMmv4E/c/weCVg9y
	 VstgBI2Hikr6LwXTU7xuwtz7qVe06grysaKIJGh9DGvvXQziM3v2yk4ns29r3Z1uFR
	 i5Tgq5o7dDy3g8ODeRGj0mwAgrK6O0kige0UAfhkyegGrjEyY+Em1HRYFx3HQbluCJ
	 R5aDgZNe0Tj/G6QSrm2+Rw6RgjPT/2cxt59Qcjx/Qt83gz3V8PU5nAIhaOITCU0vgI
	 2zqy74N2JWhicyreAOvui/KYWZzBMCCtEmvqKZUVfTj/2rwuFnxhshC936NSuP/5qQ
	 f2KMm2aqcFuEw==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BC8ItvB027235;
	Sat, 12 Dec 2026 16:18:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:18:57 +0800 (CST)
X-Zmail-TransId: 2afb6b1d0371731-757e8
X-Mailer: Zmail v1.0
Message-ID: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
Date: Sat, 12 Dec 2026 16:18:57 +0800 (CST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ukleinek@kernel.org>, <linux-pwm@vger.kernel.org>
Cc: <laurent.pinchart@ideasonboard.com>, <heiko@sntech.de>,
        <benjamin.larsson@genexis.eu>, <nuno.sa@analog.com>,
        <linux-kernel@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        <linux-rockchip@lists.infradead.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDAvM10gcHdtOiBGaXggZHV0eSByZWFkYmFjaywgY291bnRlciB0cnVuY2F0aW9uIGFuZCBjbG9jayBjbGVhbnVw?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BC8ItvB027235
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 12 Dec 2026 16:18:56 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0370.000/4jmfV83rm6z4xNt6

These are three independent PWM driver fixes from the five-patch series,
rebased on pwm/for-next. Each patch can be applied on its own.

Changes in v2:
- Airoha: use one helper for the period conversion, document the period
  tick bounds raised in review, and promote the operands before the two
  multiplications.
- ADP5585 and Rockchip: carry forward the same code.
- Omit the DesignWare readback fix, which was applied as e6a37a5ed729.
- Set aside the DesignWare runtime PM fix while Lin Huiyi's patch is
  under review. It covers the same configuration failure and also
  handles runtime resume failures in apply and readback.

v1: https://lore.kernel.org/all/20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn/
DesignWare PM v2: https://lore.kernel.org/all/20261108151129320DvZcvmWq81VyEepd79a-f@zte.com.cn/
Lin Huiyi's patch: https://lore.kernel.org/linux-pwm/tencent_D0442326FDC51A1492E1D5828602AE2DD305@qq.com/

Shao Mingyin (3):
  pwm: airoha: Fix 32 bit overflow when converting duty ticks to ns
  pwm: adp5585: Clamp on/off counters to the 16 bit register range
  pwm: rockchip: Fix pclk leak in get_state error path

 drivers/pwm/pwm-adp5585.c  |  7 +++++++
 drivers/pwm/pwm-airoha.c   | 15 +++++++--------
 drivers/pwm/pwm-rockchip.c |  6 +++++-
 3 files changed, 19 insertions(+), 9 deletions(-)


base-commit: e6a37a5ed72997d4c5bce4ac35d7cb11b0e99dd9
-- 
2.43.0
