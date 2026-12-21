Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849728;
	b=UINPnRFjVednVv94teJlozidAF+ANFF1fGJ07hsniNPhvzev+DYoKaTjWDNuZ2ApyTv8
	 oJL0piq0gQGLbFEi59uPRKQQEqkE6ovDmWjB8NAQX1/Awte1OdY2VHUfNvcnj82aTiWsS
	 zsQFrovKHLX06OQqMkaHB3gCeAhTYl+JcEBhGZKkh/9CrC0+lPOg22NN4T7BsEQIp2qTk
	 ELZyRlqK5rfuYrgIoDm74kP+F5cXPuvoAC17aoWW3ObCZ6J4P4WAfMr1K8I+qumf0zXqD
	 3oJyWum7M8kgtiyYsx0pUXkKxCGZirKMdKiCRrdAAUeWiDwxrAwZ7qZi2Vx7FeknHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849728;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=yllwqSVBzwnQ2DzNraUCjIQe9orncZN9kqK/4fjjTiwaHRENHdS0FmHlzf+zoRgvX/sE
	 LvJZtDW9WBapom9erj4EGZ2vOhF4nvFrxK06Mv7HyeouERW2T8vtd31iTEDm2JZB5b9vy
	 LEa27J6v8TYP7ERIwaf62A+38zRUJOAkhfFiMe6Pf/3Xihffbw7E+6OXgoquctTiUPlL6
	 ZozKwEdAmX5LN0/7Yre7Oc2PkGmAa7ftsciF3pzZ9C8RMxaWvXmHZwz9G1PiqnSmz1DBR
	 dvSUf75QiUl+nyfE3dR9/NDcT57jCzLVaB6GhJqFotzvITSPsgbt7q/CJmFY/r8CbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EpWQ6FfG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frixoFZR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88418606A338;
	Mon, 21 Dec 2026 10:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88418606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EpWQ6FfG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frixoFZR
Date: Mon, 21 Dec 2026 11:41:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797849719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=EpWQ6FfGZVCVitiswIcIgPUeKKG9g31eimcCf0QoMO3MdREB2nC1emwZ2A6H95TlPDHw6y
	up+HhDtZ3uXCNzkI1icsXbeqCb/tGTUAsfM2HRCcd2cCHTapVWnM1LbRK7ZszS+3Er8Tag
	5Uy3AUaLFJ02qjy8BjcjadaH51bUBz20YnhorZHXW2E0GhrwSig5Aa3lzJ17wv1/3Le7Ah
	2sZYwFSEcVkgKyvb5DM1pJLHtkyHNfVu2v9ApqE3jea4g6OGp1JFnfCZrlB1jqDIAvOjp1
	zvOy1UKVLJfZdkjZpEgsrbgMnhKiE7Ceuay7lPZdUGzbbb7n1BUaxBgoL05FCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797849719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=frixoFZRS1PK8UYR8NkosMjCQ38STXTtmgSPjFBCgw19NbfHnUDkfQwGYJSGpC9+um/BMp
	2XHzA7/8VG5+rbBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <20261221104157.h6xlZXrT@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>

On 2026-12-18 16:00:21 [+0100], Alvin =C5=A0ipraga wrote:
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
> This situation can lead to a deadlock. Consider an atomic PWM chip with
> two channels, one consumed by a user (P) in process context, and the
> other by a user (Q) in hardirq context (like pwm-ir-tx):
>=20
>   (P) pwm_apply_might_sleep()
>   (P)   spin_lock(&chip->atomic_lock);
>         // IRQ fires for (Q) on the same CPU
>   (Q)     pwm_apply_atomic()
>   (Q)       spin_lock(&chip->atomic_lock); // deadlock
>=20
> The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> got interrupted by (Q).
>=20
> There are other APIs besides pwm_apply_*() which lock in the same way,
> and for which the above scenario can be rephrased.
>=20
> With a synthetic reproducer in QEMU, lockdep rightly complains with:
>=20
>   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
>   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
>   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic=
+0x35/0xb0
>   ...
>   locks held by pwm-dl/0/64: 1, on CPU#0:
>    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_m=
ight_sleep+0x46/0xb0

So the intention is to have an atomic user without any sleeping locks.
Why is there non_block_start()? It has been clearly demonstrated that
lockdep would catch any of those.

> Fix this by using the spin_lock_irqsave() variant instead. While it can
> arguably lead to longer irqsoff periods triggered from process context,
> the underlying PWM chip is atomic anyway, so it should be relatively
> brisk in its ->apply() op and the impact should be quite minimal.
>=20
> On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> doesn't disable interrupts there (it's exactly the same as spin_lock()).
>=20
> Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> Signed-off-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
