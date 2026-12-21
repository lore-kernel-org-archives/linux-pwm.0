Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846727;
	b=jC8VEfLTl2r5UpcFwPjJ0IWs411PdmNbQ/Ac3Jo7iZm5R0ZsaqNfM1YjdPnTlXAz47T4
	 r0L7eovKCX2jRc3W1rfbQUJI7bLFAff4l6KkEnjT2FAEkcmK+pAg+C99KIXQq7fl9v8CU
	 u10kh+KbIazXhMsoyJeFYEMopK8kCjC9zSK3defDOHyCIDZXBCtIzM+fSAZ/yRIDPuuQo
	 bM1JC+WS+4jIvvgoUCqEl71ySEkSPYnBULp+kpTJ+lzNeZJaX5pCqD3q3unyTUeYO3EBc
	 aBmH1BScmjjo7J034TTqWmCjdQuD2pCS9dD8kTQEdCWf78e4+e4sssVX20WmeRwCs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sp+cSrQpOb1FlTdZ8KpWAVFp/Fhx6yp5QaEmpCsrx4U=;
	b=4D25nhGTnT8MzDtDk0CMN8W8XoE0YXSPJHiX4k+ziKUpsy2dS+vLoL3Ofj0RJ9C5fNpp
	 UErJ0ZgdmLAJAXMjNcRKymFpIQb2fkdl4vfcAvzEfF22QdjbhMeAhbdp6YYvWg5caB5qm
	 ZkuzKgwgIF8EpzAWfaZyOW4pxeMXiJYgYKvLajGRi+aq1+Y/bdrgIuurEOWMeBq2yIlZh
	 OFxZW1FKOLEzGcHQIfvClSVQ7wZrpRJbjZTpZ9rKWZdBqegw+caDXXlck4xBwZb7keP7X
	 lX626eog/ODt5oxYDlp3OAEQLKFIqSKaDBAd+Gl1jI73CYePd3oEQTKwQo5c4lxFY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bei4Dj6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EE6606A31A;
	Mon, 21 Dec 2026 09:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bei4Dj6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE531F000D9;
	Mon, 21 Dec 2026 09:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846727;
	bh=Sp+cSrQpOb1FlTdZ8KpWAVFp/Fhx6yp5QaEmpCsrx4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bei4Dj6OsdZ5wG0fZ5qMykQ74rWmHlF7fayoq6K6HspeaFx9GWjbWvOgL3/C5SOgv
	 /8dK1RTlCpGMN85EzYFVM4LZboKg6RRxfBq0xdL4RTcOnkYJzTE8jWoX7Is5kr/o7f
	 ghiwfzCTt0z6IOhRQoNdsaEdyQfO8AZXwtdXBvI8YLwfizRKklRdvjAV2ZhG39gt5o
	 If1+bxintokfI0W4wH7jMRmjqVlETkSuVOmcEJV1IM1Z9Db/oSqroi4bmwKoaEyk1H
	 DLvBRHZk/UMnRPGB7xVxSw5HrQpZIAqw7L0KTQItUC138xeseTKhwXypULT/RAe1ET
	 6Qn/Yv2WL0VZg==
Message-ID: <sashiko-outbox-281379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/5] Add support for Rockchip PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261221093424.3662272-1-damon.ding@rock-chips.com>
References: <20261221093424.3662272-1-damon.ding@rock-chips.com>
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
Date: Mon, 21 Dec 2026 09:52:06 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 1: no issues found.
- Patch 2 ("mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver"): 2
  potential issues (2 Medium)
- Patch 3 ("pwm: rockchip: Add support for PWMv4"): 4 potential issues
  (4 Medium)
- Patch 4 ("counter: Add rockchip-pwm-capture driver"): 2 potential
  issues (2 Medium)
- Patch 5 ("arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093424.3662=
272-1-damon.ding@rock-chips.com
