Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278986;
	b=LP9z7yHB9ckdjSu0Zm0NqbKCPRYO3m3aTzbXn5ZsVn0aEIAVRotZo8ghE8g2l+Pppphu
	 pOALvLhmBLBZGOvx9DO/gsPah4AKzEZxUIIG8bLEz9/0uyIZ7fC3enN0tpDv1DGqcux/1
	 BSw+7CxWhq4Ol/RUJPwRCidiY4YBioI4poKPskZyVGVM9iBfseZwnJIlV/YRmk/95g0sr
	 AGHNO/cj7LzE2o0e8wx1BfLB7v8hbFgMDQ4Y/JJUfdfTmW1MGFIeaNauguLPIvHHYhQWA
	 VafCfoq3wWF1tarPYFg+tCYpE7k4hNIwk1ynnQx0uymstsQ7v3QR3zWfD3uRh4cAdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kLsgkDL3PueD51NRfyLMh1shUlJRds6SisnHRVqQn6A=;
	b=KWvTz/cnR+jlLO29Z9HAzRWi/zU70vAditlvUG4z6dJZwqTB/Ti8+HP16VwgdOGEI0gr
	 m9bdNjQrp9gMokzJ99gqMo5bFkR9LuNcUvYFRoYfSsB23gFtlzV70iVfIBtRid/wRgBgC
	 iyX0UvPT9qYNRG41mddA7AbJcMc+izm0VGVgGgMYy4DblhkP5u+y/MF3SZf2/6jje2IKd
	 3utDHvESwkWvEKqBCti5Qm8PsGO8Tf295vq7SUhDWHESzMpHbG/cPCK5TsxszS/OwH6Pu
	 oZ0HcqOeYPCZHuDnyZbMZYTbsnVUAqDZYvVP0LPIJZhTB6SFvyOoylf0ZySNS9HsGfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YApBxrKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6116606A31D
	for <linux-pwm@vger.kernel.org>; Mon, 14 Dec 2026 20:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YApBxrKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02D61F01564;
	Mon, 14 Dec 2026 20:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278985;
	bh=kLsgkDL3PueD51NRfyLMh1shUlJRds6SisnHRVqQn6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YApBxrKONxZlWVqfwJYTZzHBi9M22tG484X3HjNPQFhapjLFbfyLbkfFMnHoUX/Rp
	 TSSIUkgoUuMVUMslSZpJ76MEeqCV4crSAgA22V5hPJxrMYthNmvZ786w9Ld54K38Bq
	 7WSVgQVgJ8jAy5AfmZzn62hz4kpmJ/GeTO7oNOuEvOdOTdb/soN7gtFzP64g+Q9w9v
	 R8/YBswHrgbMd6GSGbS0pUYDYQ0IiZy0vXGcUwy76fFHqPX43Cv3yPADsAqD1qux83
	 xHpiHckkJJmAgAyvep4r8/m2lR7UBBCRSNfymLDGT6peo0ksyfo8KOO0AWA7nCuWwM
	 FchCppLSWxIMQ==
Message-ID: <sashiko-outbox-269409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] Add T7 PWM bus clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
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
Date: Mon, 14 Dec 2026 20:09:43 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("pwm: meson: Add optional bus clock for S4 PWM"): 1 potential
  issue (1 Medium)
- Patch 3 ("arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to P..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-add-t7-sys=
-pwm-clk-v5-0-72108de3dd4e@aliel.fr
