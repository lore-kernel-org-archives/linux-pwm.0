Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606601;
	b=dFoHf7XbSVoMnB9F2GTD8RbhxlNGXnOKfKD4QGlZk4HAk51WIAiRnozJ2zmgRebv71yg
	 /jCwv4ms2u1SjWeCdKPH9IoEyW8uticH1bnmcHDgCiCmp/iSrgw2XQYamESf7qdtYKqx7
	 kWY37oTnny2k12/PcHNDkUle/xvpOU5zPckl88cUs1YLbYEOH3xB4ba9WyY/L1GtZmA3D
	 ZjJf18hVoZwqgxlBNLmjDCnkE6+EGiU1VcWS8YRs/Kpf5R/Lk5GijXfLAu/+tHBUJWkj0
	 zYII1wK6rU5BRHI0VDL8HqiHMYh+S2JgSPGe4l1O0gwsbjUsFrYXY+EM5LcbICMWGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yr61KcazXWjp5aGCdx3idvXZkReeqSRd6jJYalKiQ/Q=;
	b=mEa/BBV3e5LGM9zWN4G7SL/EnubiyfXiobT8BwTBeV3pc/HZJpx7Ibbe/WC8cFhq/aCo
	 bvMlWYEO2qOB48B6JE4ydGvtUj+Si2YyMbN89mGm8M1wVQVjN2bb2AtxVEeA+APVwYMph
	 wuHhjE2nftwWeL+qYhcjkAmglBINSEkh7bdZ2q3AIyGhP7Rj0FY/Tj4+CdSdC2If1EXry
	 sNCkfcySpw12ZFBHOrIad1r8N07vxAm9l6iIFYkKAg8KaAu/cSSSO/0JFEMBvu/nSTCnk
	 imAwG2oiaEhM8h/YjoB7ybqeyMU8p6Y/DbV52Ste3I+x3lAvDe5X0xA6dcVFCK/AQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvyYA3R3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27EA60A380B
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 15:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvyYA3R3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED201F000E4;
	Fri, 18 Dec 2026 15:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606601;
	bh=yr61KcazXWjp5aGCdx3idvXZkReeqSRd6jJYalKiQ/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dvyYA3R3CRisxTLb00RV2DkWySfwU6qZx+jgwVCD1jBiHh/Ratdqif2Ya5n0WNQ3j
	 PFShUdYwBcE92n8Ed8/fVyG/R5vGnxpZzyIg7aS1LNJVy2enzR4EkiDxHxipLIf+EP
	 AR7apDQ6KBOzCP5JL0ZVyysqcuOIwokdM/HjLNm0Slh70G7f5I2wtXIOcKAPrH4ymq
	 ws6wVbIs7V1NEdoSotun68K31LLTTP4x+BCj8I1hdxSFOp33EX9wSJ6JBlpv8faEy+
	 s+CZeW7WGu/BgxYF2BACFSEIDaLuchbpF84/bZPXd2M4C+B0xmJSmGEer7IpeDzj9n
	 TsZXbsTQHAI2Q==
Message-ID: <sashiko-outbox-277990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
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
Date: Fri, 18 Dec 2026 15:09:59 +0000

> PWM chips' .ops calls are serialized through a per-chip lock in the
> core. If the chip advertises pwm_chip::atomic =3D true, an atomic_lock of
> type spinlock_t is used. These locks were introduced in the blamed
> commit below.
>=20
> pwm_apply_atomic() may be called from any context, including hardirq.
> Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> calls pwm_apply_atomic() from a hrtimer callback which - on
> non-PREEMPT_RT kernels - runs in hardirq context.
>=20
> pwm_apply_might_sleep() is basically the same function, except that it's
> not allowed to be called in atomic context and contains a might_sleep().
> Internally, both can call ops->apply(), wrapped with the equivalent of a
> spin_lock(&chip->atomic_lock).
>=20
> [ ... ]
> On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> doesn't disable interrupts there (it's exactly the same as spin_lock()).
>=20
> Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> Signed-off-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-pwm-atomic=
-irqsave-v1-1-d154b40cfec6@analog.com?part=3D1
