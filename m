Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641281;
	b=HHU0D80jzLZtIYD7FrXucS3oyYxxsRlgKxVug9Em2uPwa57HUQHEIJiUiR5QQBqvRk9Z
	 FYWuXRMWocfGnQFQwGrJN9anbnwITpSOSuh7XSVTLG7+/dr7JKX394rPomoLoJtJ/W9Cy
	 Alh6+z4QY9Rk9G8QDdWm2LvapPVlF3q4HjyLMzfnhSAjsbGns4hAmxIN2fpSa49ZsTb3b
	 AJNT2Rq7Ys+RPeKLSiQRKdwZ19wJXgrTe85x16DxBA/kSWQJ37wnnUIHzuQauIwbW8SS5
	 g/kHBbMCJ0+xGBlGYX+MeW7nepTxXtWEB98YlHlOhSIOmOmqNroopYo0h76jCwfJirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zF3I1XWH0o6TU+cl5Fy2DtlSgJQJbXlmjj8ii1+Uvtk=;
	b=XpcqN+gMmMON8Pp9xlC/j3MOsPkkFUD6FHzZR9FE8zbjjPFb4TZheV1RlIm2yKziiv2P
	 jLu0tflvjH7YeS5h5E2p7GU26YXlxM283CnOEosvpa9uqVRE/jDrzL498nY5BMCnzGC+V
	 223hmOCi851OrIekJHCj92x0/UQyVgFKHHPJrFlhTTnrR3bHsHgEUbBU70OmKeAh9wIkz
	 nWuzit7X9dPUpoE1SPiWS05aiaFfSkJ5VXCh0NaMbLXoSpjZuXCmweYdY0mRnZfcU3ggH
	 /UKcKHRdNE9zxzjiXzVATxeXfad7sLc0ejJix3kJPMCM7khH+FMnYqwwb0RGIvimJMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F0IL5a/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7B325606A31F;
	Mon,  7 Dec 2026 11:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0IL5a/H
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C93741F00936;
	Mon,  7 Dec 2026 11:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641281;
	bh=zF3I1XWH0o6TU+cl5Fy2DtlSgJQJbXlmjj8ii1+Uvtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F0IL5a/Hxt190eAiWiSMEp3c0kXBojdx2N3O5gGf71/TIN5ATGyZo7mqXVxbmc7Eu
	 1XSmhTm/EouA6RkjxV8aW7Hxpl9Slyn4ryQIk44UkRAUL+bwX0IwuI1BP1MKsudXEK
	 B3FnMdnCa1iyz0If+o//55VawWm/EhhmQjmMxHvyExfrcTv71mI/Y1L3padaEVvlaW
	 +F7q3S4y+fyoXx4fpiG/ZUn6QD1UkWmX/P4asmg7dquhE0g5t7F7D1/bhV9O/0RAUB
	 9NSHSmKq+vS0u/gjCKmDJeLjRmR22ERuQCRK8xBx4WjeG306tnKIfRbK7VDToGOPjR
	 oeEQlJH/KMJuQ==
Date: Mon, 7 Dec 2026 12:01:19 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Olivier Louvignes <olivier@mgcrea.io>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Cercueil <paul@crapouillou.net>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Discussions about the Letux Kernel <letux-kernel@openphoenux.org>
Subject: Re: [PATCH v3 0/2] pwm: Add the Ingenic X1600 PWM controller
Message-ID: <axaRvaTjct-NXuD4@monoceros>
References: <20261102201325.29507-1-olivier@mgcrea.io>
 <F04C8980-F5D1-4828-9174-7780B794C4D2@goldelico.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="yu3ld5peh6kmg7xo"
Content-Disposition: inline
In-Reply-To: <F04C8980-F5D1-4828-9174-7780B794C4D2@goldelico.com>


--yu3ld5peh6kmg7xo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 0/2] pwm: Add the Ingenic X1600 PWM controller
MIME-Version: 1.0

Hello,

On Thu, Nov 05, 2026 at 07:01:07PM +0100, H. Nikolaus Schaller wrote:
> Hi,
>=20
> I have started to review and compare with our (old) pwm x1600 driver
> which is based on some vendor driver. It appears to somehow support
> DMA.
>=20
> > Am 02.11.2026 um 21:13 schrieb Olivier Louvignes <olivier@mgcrea.io>:
> >=20
> > The Ingenic X1600 has a PWM controller of its own, separate from the TCU
> > timers that pwm-jz4740 drives on the earlier Ingenic SoCs. This adds its
> > binding and a driver built on the waveform callbacks.
> >=20
> > Changes in v3, after Uwe's review of v2 (thanks):
> > - Krzysztof's Reviewed-by on the binding, unchanged since v2.
> > - Kconfig and Makefile entries in alphabetical order.
> > - The programming manual's link in the driver's header.
> > - The limitations comment says what 0 and 100% do: the channel is
> > switched off, its output held at its idle level.
> > - No mod_devicetable.h include; bitops.h for fls64().
> > - X1600_PWM_MAX_COUNT from FIELD_MAX(). PRESCALE is four bits wide, but
> > the manual reserves its values from 8 up (section 13.4.7), as a
> > comment now says.
> > - A comment on why x1600_pwm_ns() cannot overflow.
> > - The prescaler computed without a loop; it matches v2's loop on 300,000
> > random waveforms.
> > - A channel that is off reads back as 0 or 100% by its idle level, over
> > the period its counts give, and as disabled only with both counts
> > zero. Its initial level plays no part then.
> > - .write_waveform() no longer waits for BUSY, the clock rate is taken
> > exclusively and cached at probe, and the chip is atomic.
> > - Fixed: v2 changed the divider or the initial level of a running
> > channel by switching it off and on again. A channel switched off
> > finishes its period, though, and switched on again before that, it
> > keeps its old word, so the new waveform was lost. v3 writes the
> > divider, then loads the initial level and the word through the update
> > register, running or not.
> >=20
> > Uwe's questions about the registers, measured on the R1's channel 0
> > through /dev/mem, with its pin sampled through the GPIO port about every
> > microsecond and the clock divided by 128 (a 10 ms period):
> > - IDL is the level while off, and nothing else: set on a running
> > channel, it changes nothing; on a channel that is off, the output
> > follows it at once. So it does not depend on the offset, and every
> > write now sets it.
> > - INL is loaded with the word: written alone it changes nothing, and
> > with an update the new level starts with the next period.
> > - A word written without an update changes nothing. After an update,
> > BUSY stays set until the period ends (8.7 ms in one run), and a second
> > word written while BUSY is set replaces the first, which never shows.
> > - The divider takes effect as soon as it is written, in the middle of a
> > period.
> > - ENC clears EN at once, but the output finishes its period before it
> > goes to the idle level.
> > - An update on a channel that is off keeps BUSY set; ENS then loads the
> > word, and BUSY clears at the end of the first period.
> >=20
> > v3 itself was tested on the R1 with PWM_DEBUG, sampling the pin the same
> > way. Through pwm-backlight, 30, 60 and 99% measured 30.8, 59.8 and 99.0%
> > high, and 0 and 100% switched the channel off with its output held low
> > and high. Through sysfs on channel 0, with the backlight unbound, all on
> > a running channel: a new duty cycle; a period from 100 us to 1 ms, so a
> > new divider, after which it ran at 1 ms and 25%; the polarity inversed,
> > so a new initial level, after which it was high 75% of the time; then
> > 0 and 100% inversed, and off. PWM_DEBUG reported nothing.
> >=20
> > The X1600 has no device tree upstream yet; its support is being posted
> > one subsystem at a time.
> >=20
> > v2: https://lore.kernel.org/r/20261025191624.9219-1-olivier@mgcrea.io
> > v1: https://lore.kernel.org/r/20261025084643.93167-1-olivier@mgcrea.io
> >=20
> > Olivier Louvignes (2):
> > dt-bindings: pwm: Add the Ingenic X1600 PWM controller
> > pwm: Add a driver for the Ingenic X1600 PWM controller
> >=20
> > .../bindings/pwm/ingenic,x1600-pwm.yaml       |  47 +++
> > MAINTAINERS                                   |   6 +
> > drivers/pwm/Kconfig                           |  11 +
> > drivers/pwm/Makefile                          |   1 +
> > drivers/pwm/pwm-ingenic-x1600.c               | 289 ++++++++++++++++++
>=20
> Here I have a first question about the naming scheme. It does not seem to=
 be common
> to have pwm-[vendor]-chip.c

I'm happy to accept pwm-ingenic-x1600, IMHO it's a nice addition to the
filename and makes it easier to match against ingenic,x1600-pwm.

Best regards
Uwe

--yu3ld5peh6kmg7xo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsWkfsACgkQj4D7WH0S
/k5qYAf/eDBo3e47ZdjukgAGjN7ULEGIrhc/5dtenccPDaKHotZUe2sMPUbnizqQ
tgZzIp54+he/7LkKlJKPriJO93GyCU/CX88xicqyWkcYGFm2S6z/q5aOYYy1Rdhq
St4c+wMs7JI8ugJEg3IzNJeThVm4ANyCAQNCVHPfWN+0WT05rZdAkRQ0ARSFZSun
jUL6KOT3exfs7mF/8wsGCcFrQILzLFO8dRqnlCQgawk/ANRU9NRKEGsodLLSJUHI
rjy4Cn+MOYZTYFjJ/kjv3+GgvCws20EdTa6gyQwgNZvUkL99eOE6nbCVuInns++j
lMi97Z4Zp5uZc6mGfAS1QUoa6m6hnQ==
=DMYN
-----END PGP SIGNATURE-----

--yu3ld5peh6kmg7xo--
