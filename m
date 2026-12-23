Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000282;
	b=vzvkmH7mA/7NDILfLXUSuOq/HgONa3hxgH1jrVfgh3NfoacIYA7st4FSQtIXyjIGt5J9
	 4otFkmuYhq6GKmQ1e2pBVrdEY2k6hnrlQbkns5pv3k19g55gtMAw8AgRLEm9jpa3zSdkX
	 jTJ17iqtSdrKIndhJLDdlUVwsrW4b1Qfo7JzG5/29zzA1RnErRXAVjqhajETWrKL2gcQX
	 csSTpTnBfALw2VKYYl7QtQYZEtwmvdyBqWfFlwQGk/NI5qVS4GoBbLYXrOT1U7GPhtsOu
	 1Sc47UiNkGxhHQtrTd6f1MYnrZoDrGuIMCvQ5jeVGXhxqfT9apiXBMgqjQ0E6Ybw3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/RBzPsMGT7K7YSrJK6jOU5bTSFBQ2/sUPiRCtLYJr00=;
	b=2J1bjbpMFHoUfwKN8UHKZQzUSGXc5iJGBfgrIaglnTSbFe8l40wHZitxyw2Nqj/Lpqxz
	 HFQwmCw8enKJzXNFEhXwKgi9xmUJjXttulBIdVsjfh3CpnMmJhpZxwXRChvWK5r+jKE6x
	 GQdg8XvSDXjoGxsrqS8BSJ9yJcB+cdj4U/w+dpeS2fDONerwBYQbktM049aaDwDsJOOVi
	 HHBycX/ReOl4SDtlhmdYl6mCCIPsTixiph2V/i+HGjdaLCl2YSKoG9y5AMUWxSuzHv0nr
	 MALc81V65EG7ok8B4Jx5WJpX00ABI5bRBcl/xgE2Ky8w9L2UBDOjuo3mYvcRfuQRAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/vmI6ff";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BD9606A31A;
	Wed, 23 Dec 2026 04:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/vmI6ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439691F000DB;
	Wed, 23 Dec 2026 04:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000282;
	bh=/RBzPsMGT7K7YSrJK6jOU5bTSFBQ2/sUPiRCtLYJr00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/vmI6ffd5P4eszSVCGpVXj+I4pS70hDj83XK4KHmG51qsB/Uln5skjfkfy8a9aBq
	 t4lku+2EiKgnpUtIS5cuGOZdPs4lX4w/8ViYbpMH16INQ9WeHnpDICpREz8svxacZD
	 z9RW99pT1zex3/Bcq6PqbB7TwqQfpTjmHVp8VRLK9dRhuMM71hsdsX1tSIDWaeHVBe
	 AWtWssDf7GADZsKjeFmNyIdVroR+4J6cGbaQnq8W6wSzVdaAK4zOHt2TDf49n0xqgf
	 dG6i15fmgXMXfBBC0P2jccipAZxkHBImvAY5kAqehkDUgA0kpzvy1JZBVNOUM7XjMP
	 VcjCUIJtFc5Jw==
Message-ID: <sashiko-outbox-285495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/6] Add support for Rockchip PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261223035832.3903082-1-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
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
Date: Wed, 23 Dec 2026 04:31:21 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver"): 1
  potential issue (1 Medium)
- Patch 3 ("pwm: rockchip: Add support for PWMv4"): 2 potential issues
  (2 Medium)
- Patch 5 ("counter: Add rockchip-pwm-capture driver"): 3 potential
  issues (3 Medium)
- Patch 6 ("arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223035832.3903=
082-1-damon.ding@rock-chips.com
