Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845770;
	b=I+y8z7MjGmS753Dly6p18VC2ukIFNbAuokEVRXr4Y2epM6jBEttk9SmD1dGv9BeaHpy5
	 CSHGzzMlUKyzscCCewmzX9gIeEEbLLD/EVWt5dhLo4ilZ/5pitMkq20W6kA4pbK95bqDf
	 bhY3gNyl/di/TvovSaOeW/tHHX+pZQItV10MLZcJsRgMC1idXaocHOpA20m1nnOEJM5Es
	 ekxfNHt2590F8NmO3L4uIEctS73MZ0PHLDsKC9LFK9efRUBwbPghDE2wuhUya+Pa61EeC
	 jiqYgboXqnKz4rALBKCBNCmbOZ6W6ZwysyA8bsEGmAnehZzNwffv7Xu/97uqdaXL91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7COpk95z9+48NDBk6HxXoFhicMwnZleflgmj859xzzs=;
	b=wfYFD2RFf9vN4/j8yZ1IEOtgqpvvL3nqslDeaVln9cKkcqni4dnE+3hciP4oMes6CA9j
	 5wZxqyf23iSqpiOYjhmTCtg/GbPy3X2oE12eYGgVEyaMsBEDkW2XEsmN5rzYv4rL5eJuT
	 yKMucSuB/9v8jnlltSIyZaDqFpZqGEVdtrQnHZ66Egu0IdyMCC5d8wufGHnLHIYqvL5ep
	 nmfJw83o4ZiHodC8Fb0fLaqEBtEKKA+kf5qbfDppAmth91d/QWGJRsNLQMWzr8aA2UtEq
	 KisY/eManEFlFBHaBKzS9b4s22RHo0I1vVmpdQsbCiFSebheHvJMowah5tZXrV79YiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5yxQHv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B68C606A31A
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 09:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5yxQHv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57881F000D9;
	Mon, 21 Dec 2026 09:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845769;
	bh=7COpk95z9+48NDBk6HxXoFhicMwnZleflgmj859xzzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5yxQHv274QJsPCbDLnBkIKe2qmDRIkGrXr314I3m8FKChKjPJtScUVZqZ33PQtrC
	 ZKsahFwAZhA7k7ZgKZHH5T9Xy22sTYai2nUAtOxT+D44Nc60eAkn6j3Lstg9kD3v/9
	 8kLdmYWCbJaEiFZHK27NpImPYwJAw61fSjd19Q/oaDewqrrGlyQNh+KnWd/htUOR3y
	 XLzk1Ywt3FC2EVWVShDelNK0lD0bHNvBtSExxQhNmlQ9JpMXPM/JDVR+BwxGOUqypR
	 rjvzBlhsEb55xDH2vaat+9dTUblJTohQs51eiK5t3iPB17KKGntEgMhaLzngGy52L5
	 yOrspJ/CcFvyg==
Message-ID: <sashiko-outbox-281347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: pwm: amlogic: Add Amlogic SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
References: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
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
Date: Mon, 21 Dec 2026 09:36:09 +0000

> From: Mayank Raut <msingh2127@gmail.com>
>=20
> The Amlogic SC2 (S905X4) PWM controller takes a separate input clock
> for each of its two channels, as on S4. Use amlogic,meson-s4-pwm as
> the fallback so the existing driver can use the per-channel clocks.
>=20
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-sc2-pwm-v1=
-1-c99b6ad31f84@gmail.com?part=3D1
