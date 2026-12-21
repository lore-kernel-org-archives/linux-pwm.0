Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867003;
	b=CRU89CWyXH3xKB5eGr8W5m1KVZnFHyUSXoj4JWkaq72X7R46AyfvWjFIGqTOJI/ZZfxI
	 23z4S48LkEq1jnHe97YdczGOx+ePeex34JD9B//iZNCszT8Pt7FVs0llkqFSxe9TdVAEh
	 VhKMKBKTPURAi4QUyqQseaRd+LhE/8bOxqq7Uwu7NtxZrccS0lfA4KCGTlTk0R7WbQZQx
	 9MOip/aeaeSFS4afQFYMQiUct8yDRNq6t038ywwOIET/7Sv+9zOMo8+DoDKxgykazO13X
	 5G6ngZAvCkN/9Z2WHHt+Ka/itdDztxd5bPjj8iq2jKkUAF9Ewd+RjPS/Ym4UAw2ILag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867003;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=evAMSAtum9sxL7i7cAAbwtxqfBaBUJEKCZnc2aLKOoA=;
	b=t2Aw+15AW7awqavMX1bkWFbfGwzm2X3Aqg4jH1zK4pCuv5wDRj8krbVEzRTCw8lepZLQ
	 6PHvJxMkEHTyOiTjLRipLAcC5JGrZqJB/I1ug3uiERH5klGw5hCZK2ipzv8RvOPHt69WA
	 iRJo22+DX4Tf+61TZZHryRu4zxPVmGnnNiYifoWwEb0NC6Ekl4Xg1Kcoz0OMpjaouhkYz
	 cm/fiIsKbInKTcQmU7sIHWq1lmam1g23TnAFfCiqBpamLUf/jvAls0cXn097++7OBCFJc
	 YUuwEHaXIEUDlMbqpJ5vmXMKKA1vSYeqdCAn22764TP5daM675/n7vQZgJQSpeVHGHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B1ixKZ9R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O+PkGIWa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33CD606A31A;
	Mon, 21 Dec 2026 15:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B1ixKZ9R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O+PkGIWa
Date: Mon, 21 Dec 2026 16:29:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797867000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=evAMSAtum9sxL7i7cAAbwtxqfBaBUJEKCZnc2aLKOoA=;
	b=B1ixKZ9RYZEMMtqYRZSibbUgY/Q4rmDSj5Xl8s6lTmmtFnFpbR5XBC004JZhU8ynolGz61
	mSsNjRC/4vz1Umgogz8QIvhN0liiR+TVeC1gchV9KeyKsyryTav2c+MpvhSI0ZhtOeEDE7
	ZuuRCPKN4UZwT2JpcEdy+w+Dt0odsnoZgR0GUeogklNBuqgK0QJHownihVl0Zs/cFkVLFA
	bHJqz01/vXsL3SXc+/pba9GppO9cbPr4NFQAGTSG2Oohsn6rW4zi+o3DpXZrLgDBmlYRcv
	Vgs/lwF4Faip1nhFMx+NDjeRIen7zPi/ymQWCqPz09/eccACtP/IsxSg9ykyCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797867000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=evAMSAtum9sxL7i7cAAbwtxqfBaBUJEKCZnc2aLKOoA=;
	b=O+PkGIWaqxNy91AAXU99wSy77idGIqu2j4VukOHMHNa+tZ8v+5ZnWWg07qCFEJF+uCBc48
	5X9E62tVlvNxygAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
	Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <20261221152959.HiZq2KVY@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261221104157.h6xlZXrT@linutronix.de>
 <aykVh8J11xxxQ1zX@analog.com>
 <20261221132144.SvCD0Gyu@linutronix.de>
 <ayk8_HSykGRE4dbd@monoceros>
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
In-Reply-To: <ayk8_HSykGRE4dbd@monoceros>

On 2026-12-21 15:58:28 [+0100], Uwe Kleine-K=C3=B6nig wrote:
> > non_block_start()/end() is probably to catch drivers which use a
> > mutex_lock() (or something similar) while having chip->atomic set. This
> > will only work if that lock is contended forcing a schedule.  lockdep on
> > the other needs only to observe the lock chain in hardirq and will yell.
>=20
> lockdep only catches sleeping in atomic sections. The purpose of this
> code is to catch a driver claiming to be atomic that actually isn't even
> if the current context allows sleeping. I didn't test however if that
> code (reliably) fulfills that.

If you acquire a spinlock_t instead non_block_start() then it will
complain if there is a mutex_t down the road even if not contended.

> I'm open for better alternatives.
>=20
> Best regards
> Uwe

Sebastian
