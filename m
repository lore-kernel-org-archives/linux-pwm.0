Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859310;
	b=Qe59RnlMPjDGR7woDllK9i5+kkHsKPDFZn61PFXqMBrSyMUQd1FeQPuvvFhMSJtUm6Mn
	 MYsjUQsUB+6V6f7jPfoQlGb62kyt+ko9tLeQ+I39vqg5cl6RSQOn1tIZnmLDjjb1PSIk3
	 Eeu5wNzRfAtUfo397wn4dcU8NdjKYhdkjWBg7YJbfc+bEtfBov1G0j54esfEv2RScc0hn
	 QzbdBlYwz1plYfOsDpH8aS6AHjP60xXxv/dUq9FeorWjMgQiceaFDzAp01iMWKaEOrAew
	 7T3SD9Yfo0ir799l6FS3X3MYO/e5+9NnhiQn3M4O4kFHtSwVEcOHtXC6VQFnPp0cJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859310;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=B9N+PuhkmdFmYbB1GglxUaPBq5q3u/za7kMHJsUzt1Q=;
	b=ou/++tGkmkTiw/zesQPkPvl0r92ur+fCTdu8Wz6qVNwbnts3LZBYNECClSu47eik5fR6
	 Y3Cd6XUzMVdzFG+RKYAbtU9t1ZW/2w4atULxn8vIs+cehebe5x/M6KsUZmiy6Ny0pyoV9
	 OKyqBfuvPBL/haFgH6gqT5WetfMi8oduxuLPl+zzY59RWxX/Mi2Hqr1R4m0Ee2ALqh6Wr
	 GrYCsVbb1p4DfyU52wvRrYcytQwmgUrORHLp6FIoEJvMYF4EbScr7YwfVajAd0PNDK8CH
	 Yc9xf2alsUdshPJvF8vTw6CS0tZNkgiGIFCgViifdJfoHZR4HNmBblmFZQuXnydETJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="DT2hlSI/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=z2dt49vS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C2C606A333;
	Mon, 21 Dec 2026 13:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C2C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DT2hlSI/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=z2dt49vS
Date: Mon, 21 Dec 2026 14:21:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797859306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B9N+PuhkmdFmYbB1GglxUaPBq5q3u/za7kMHJsUzt1Q=;
	b=DT2hlSI/MyrahSJAYHOORjZtrOnqH9MKgKotOnw8G0BiC3uVGWn334Jn9562hZ3b4+b6SF
	ul/Dq8SVV1iOZsCwK2d9YBricWd4fI6tNdN/64zpIPn7NFFmyRRPQ+E3/y8l8u+0+rGyjE
	+jYBsqDmbrjeHjb5oUx+JmHxbalpb/SUZCSQ1bPoqqUJKZzOJDYZ+W+5Oy0wKFdWJY95Lk
	QcY0+V9F2TBUNreRBDeEcqcdK6VEah0Fh05iaIzE2Psbnk78L2aiYQpmndUSKsJdOognR4
	OfukoeDw399wKYtZuI+B5fRAvJFX/5IcbHYGhQ0VzSdXF9yDMR7K3UFqpJ1yug==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797859306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B9N+PuhkmdFmYbB1GglxUaPBq5q3u/za7kMHJsUzt1Q=;
	b=z2dt49vSGmojJQH1D1AD3Mu4kGj8O3Yw74gsg2euzjwV+lsA4LQh3bZ6FqWz7q2lkLuG/j
	CGWJqxWf7hvE1ACQ==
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
Message-ID: <20261221132144.SvCD0Gyu@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261221104157.h6xlZXrT@linutronix.de>
 <aykVh8J11xxxQ1zX@analog.com>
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
In-Reply-To: <aykVh8J11xxxQ1zX@analog.com>

On 2026-12-21 13:16:17 [+0100], Alvin =C5=A0ipraga wrote:
> On Mon, Dec 21, 2026 at 11:41:57AM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-18 16:00:21 [+0100], Alvin =C5=A0ipraga wrote:
> > > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > >=20
> > >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> > >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> > >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_at=
omic+0x35/0xb0
> > >   ...
> > >   locks held by pwm-dl/0/64: 1, on CPU#0:
> > >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_app=
ly_might_sleep+0x46/0xb0
> >=20
> > So the intention is to have an atomic user without any sleeping locks.
> > Why is there non_block_start()? It has been clearly demonstrated that
> > lockdep would catch any of those.
>=20
> Ah, indeed there is, but it's only toggled with CONFIG_PWM_DEBUG:
>=20
> int pwm_apply_might_sleep(struct pwm_device *pwm, const struct pwm_state =
*state)
> {
> 	...
>=20
> 	if (IS_ENABLED(CONFIG_PWM_DEBUG) && chip->atomic) {
> 		/*
> 		 * Catch any drivers that have been marked as atomic but
> 		 * that will sleep anyway.
> 		 */
> 		non_block_start();
> 		err =3D __pwm_apply(pwm, state);
> 		non_block_end();
> 	} else {
> 		err =3D __pwm_apply(pwm, state);
> 	}
>=20
> 	return err;
> }
>=20
> And this patch is about the _might_sleep() path not disabling IRQs at
> the PWM core level, and getting preempted by the _atomic() path. The
> non_block start/end section is for the PWM drivers' ops, which AFAICT
> are well behaved and don't block. Or have I misunderstood your comment?

Yes. This patch looks fine.
I question the purpose of non_block_start().

non_block_start()/end() is probably to catch drivers which use a
mutex_lock() (or something similar) while having chip->atomic set. This
will only work if that lock is contended forcing a schedule.  lockdep on
the other needs only to observe the lock chain in hardirq and will yell.

> Kind regards,
> Alvin

Sebastian
