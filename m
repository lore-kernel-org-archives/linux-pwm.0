Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849994;
	b=cD9b2tcZqm7FoBx8Rd/OGZM9c91vV8r6aJUvOl/sZ4UYfSKHOZWnIPEXiJhK4uv7mHtO
	 my+EIJCxnhSrKoHLhKj3GV+WzbC/N6UnGXhWI/MxZeb95rBlYhJgLVGP8Xi8TyTkKrMO8
	 uNOYutXh4uClQcjOUorIb2SLX0t0kQ9GWTmCuBWl83RmiYx3XE5IIanwwqNMUEYcIJwYq
	 PALq66smTz18j7F7HakfMzhwW8GCuGX7rceWh7twDCpqPpQQEPNnha8+6pWIP0WI+2YSQ
	 1gOZI3tXGlF8lDWzGnnTPiYnULkQYuQtMK5LPCOvV/1tG4UIcGJqxeC7JURZPtZ2GvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849994;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=JKmlLL7ll9CqZr4J8mEV5xrSBT8nWDWrp3jCxeXLqySyY0dqHKOH7gJdx5TKRkJU9q65
	 uepoQ//yBHOeSPZzMMijDn73fSu2bglkt5OvwNwitXfG+D3UF+j8ZbzCRtMhsVRH+DJGD
	 4XD/VFdexF+vP8UqEjQcD0NhFjm6p8IoQ6rlu7JSkkDyBm62MNJGGkjJqniDIPDe5OHXn
	 cbvjek17hxvCAhIGtJOLCME+LZvCF0zaKlW7k0sjKddpZ5SyeLm4+X8vxEWok1bOD8NB7
	 u6RFt0aLXto/Qps/Nr263y+Ekt1r9t2/bvjxSPLhPbWcshCHDZk3qvGzSrDZTYmX7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TFNMlJcj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1dATpy1O;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EB8606A332;
	Mon, 21 Dec 2026 10:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EB8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TFNMlJcj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1dATpy1O
Date: Mon, 21 Dec 2026 11:46:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797849992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=TFNMlJcj/+Hnn21R5lxRNNwsUA68e2u+7IHjBbSl3dTGTGiNOf9MEmIC0dBJkMt1yU/g5E
	JJWKL2rKJ+pSi/+c3cl8aEA/y3MuHMAaGv+j/Tv3Xmiv+QlFY0fGa9qJTWfgfVn90dcwHB
	hG1SCSN6PSj3LUC/HBeQR+VFI2qy/0vu0fbFu5FM2S8kuyfmqUMi6Bc3Yy9Ovt39WYPtk3
	aE9LQMNo3wdUcOLAQWnUQD5M7MHTsJe7mTUzBK/1LSvTvxejiZw2rchbD2LQkIy6WlEXNU
	kcgiSZRlKWrg2Q7O50x9FRQtqUTufsUxhHp8D12DyJ3rYMK890oTWOTeB/WRCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797849992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=1dATpy1OD05UfJs9U+Uev6muV7OdgqaqWV4xgYb6dniDf34k9MdsnAQMmJ89F8aqXxV4uM
	Thpfw7O3K/LU5tDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <20261221104631.lrzLtjYk@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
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
In-Reply-To: <20261220115059.b3ca24f37e62f09c@analog.com>

On 2026-12-20 11:50:59 [+0000], Nuno S=C3=A1 wrote:
> IIRC, we should have ways to see if we're already in IRQ (or user) contex=
t so we
> could, in theory, decide what API to use based on that. But likely not
> worth the trouble. So...

All the functions like in_irq() are usually not meant for drivers. We
had plenty of cases where this led to bugs or other headaches.
If this just an optimisation regarding spin_lock_irqsave() vs
spin_lock() then it is not worth it.

Sebastian
