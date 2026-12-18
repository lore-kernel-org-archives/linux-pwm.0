Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626043;
	b=KyXZbE4pxjcN1Fv+V0BZA4UdrshJfz4elKy/UjJRYjSRwTdX2vLv6IjZVQZK3NS/mZOg
	 h68xFMtp1oDXRnJXPWm3Hjb47iCp7BqaLxRIKwz9QlsZru7gm9lh4BO6SZUTCwN8fTwKb
	 r2FAM0iqjB02ERtBhsbMJZmidnj35HJSP2xbKGYpXF6/KgVKjqj0uDzrO61lMoMjH2yeU
	 M1GzcUD1ktxKFXH+SzETaX++Qm/i4zxWOGIcVIh/H0mimIB6XhRIYTbu0OHZVCQ9ng82B
	 OYelW5Z29GQqLVMEjyq/2ZXwyC2vaJt2y2bGRrpP8l8WfNULhmtHOR5+4OKfKJB8Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jb4pTCf4Z8+yZVsFjsvzRTvJEs59Gvdli0++8gsVDBg=;
	b=Si45uanVNetsNdDP5T5BsUzC3FXWRyMDzeSZOTTx6kgaXbHrknKxMfsxEoX5DckiirsL
	 SQdTMZIL7TWPNoDQDlnzvgX1gzjPXuaqv/yXIfJ2szSNNWleDSf3W1BIFptbnTa9T/e3l
	 gPOAfqBSU4Z3hx62djJkM0C83a0ZtgbO0rh5/NA6MN6TsJtD5urTaPOKnz0wt/OewpQWo
	 5fgHx3katGhC/1aC8IJZWADWm9jM3+qme2d456dTnr95gQHLzPzoS6yG5ZSb9Y60FYBI3
	 bsyNZzfJ6LjuTFnNTgXKqCY6nObsCGhhUIcXoJkXuRi0824EiRbYfIyAVeZ04x/LMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmY5W8lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F6D606A32D;
	Fri, 18 Dec 2026 20:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmY5W8lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6561F000D9;
	Fri, 18 Dec 2026 20:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626043;
	bh=jb4pTCf4Z8+yZVsFjsvzRTvJEs59Gvdli0++8gsVDBg=;
	h=Date:From:To:Cc:Subject;
	b=KmY5W8lcrR/sssCxy5/UPIw2D8BumETfPvjVhROd0hS0FVAcF0ZVVklCDqQyUdmbj
	 vS1CTLwlfKEji+KyveYN9YSra5Dc+QxptMRVmlHrKaGAKPIub8Hx4Z2FJzi6LFCwHe
	 gY7RyCOPgr9o6ekgB8OEffSf90wFdSqm9ebMpc5Y3Ek/sPZn4ZURu9WmJx0HXCBtf3
	 9DwHNandPe/fNr5I9dPhRiwZ3XrIPAruFjeZDA3m/ESbQRppPeW7QS/vqXQqTzTtrS
	 elHn5S9fM1RBcy2W0mVfG0unT96gPjIPkrKpTtb21k49W1B1wuWhkRKc8J3jXAUvxC
	 UEfsz/JR0iAjw==
Date: Fri, 18 Dec 2026 21:33:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] pwm: Changes for 7.5-rc1
Message-ID: <ayWTepvgCSNXp8WF@monoceros>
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
	protocol="application/pgp-signature"; boundary="uxitctnc7eux3hdw"
Content-Disposition: inline


--uxitctnc7eux3hdw
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [GIT PULL] pwm: Changes for 7.5-rc1
MIME-Version: 1.0

Hello Linus,

the following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git tags/p=
wm/for-7.5-rc1

for you to fetch changes up to ec556da6a372f7799edc2053a39a5c9f5ba790b2:

  pwm: img: Unregister PWM chip before disabling runtime PM and clocks (202=
6-12-17 17:17:34 +0100)

=2E This is the first development cycle where I have the impression that
many AI supported contributions fill my review queue and there are still
more patches open in the PWM patchwork than I'm comfortable with. I plan
to work on my workflow to improve here and get back on par with the
submissions.

Apart from the topmost fixes by Lee Jones the changes are in next since
next-20261209. It merges fine into your current master and there were no
reports about issues from the next integration tree, so as usual I don't
expect any complications.

Please pull this during the upcoming merge window for 7.5-rc1.

Happy holidays =F0=9F=8E=84
Uwe

----------------------------------------------------------------
pwm: Changes for v7.5-rc1

The big part of this cycle's changes are small fixes for corner cases
in individual hardware drivers. Apart from that very few changes from
the usual mix: 1 driver converted to waveform, 1 dt binding conversion
to yaml and 1 driver for an obsolete platform removed.

----------------------------------------------------------------
Alexandre Mergnat (1):
      pwm: meson: Convert to waveform API

Jeremy Dean Clifton (1):
      dt-bindings: pwm: Convert NXP PCA9685 PWM controller to DT schema

Joshua Crofts (1):
      pwm: img: Remove redundant pm_runtime_dont_use_autosuspend() call

Lee Jones (7):
      pwm: loongson: Fix 32-bit control register truncation in pwm_loongson=
_set_polarity()
      pwm: axi-pwmgen: Enable clocks before accessing hardware registers in=
 probe()
      pwm: mxs: Return early when disabling and fix error-path clock leak
      pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
      pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
      pwm: tiehrpwm: Enable runtime PM before registering PWM chip
      pwm: img: Unregister PWM chip before disabling runtime PM and clocks

M=C3=A0xim Pedraza Padilla (1):
      pwm: tiecap: Implement .get_state() and keep a running PWM

Pengpeng Hou (1):
      pwm: sti: Select REGMAP_MMIO

Priya Bala Govindasamy (1):
      rust: pwm: Track the owner module when registering `Chip`

Rob Herring (Arm) (1):
      pwm: Remove orphan HiSilicon hibvt driver

Shao Mingyin (1):
      pwm: dwc: Fix 32 bit overflow when computing duty/period in .get_stat=
e()

Shuoqi Yu (1):
      rust: pwm: Remove unsound Device::chip helper

Uwe Kleine-K=C3=B6nig (2):
      pwm: tegra: Fix value discarding for duty and period
      pwm: lp3943: Mark parent device's platform data as const

Xianwei Zhao (1):
      pwm: meson: Use bulk API for per-channel clocks

Yu Zhang (1):
      pwm: gpio: Unregister the chip on driver unbind

Zhu Jun (1):
      pwm: atmel-tcb: Fix the channel restart write on resume

 .../devicetree/bindings/pwm/nxp,pca9685-pwm.txt    |  27 --
 .../devicetree/bindings/pwm/nxp,pca9685-pwm.yaml   |  62 +++
 .../devicetree/bindings/pwm/pwm-hibvt.txt          |  23 --
 drivers/pwm/Kconfig                                |  11 +-
 drivers/pwm/Makefile                               |   1 -
 drivers/pwm/pwm-atmel-tcb.c                        |   4 +-
 drivers/pwm/pwm-axi-pwmgen.c                       |  20 +-
 drivers/pwm/pwm-dwc-core.c                         |   6 +-
 drivers/pwm/pwm-fsl-ftm.c                          |  12 +
 drivers/pwm/pwm-gpio.c                             |   2 +-
 drivers/pwm/pwm-hibvt.c                            | 285 -------------
 drivers/pwm/pwm-img.c                              |   5 +-
 drivers/pwm/pwm-loongson.c                         |   2 +-
 drivers/pwm/pwm-lp3943.c                           |   4 +-
 drivers/pwm/pwm-meson.c                            | 442 ++++++++++++-----=
----
 drivers/pwm/pwm-mxs.c                              |  34 +-
 drivers/pwm/pwm-omap-dmtimer.c                     |  54 ++-
 drivers/pwm/pwm-tegra.c                            |  34 +-
 drivers/pwm/pwm-tiecap.c                           |  71 +++-
 drivers/pwm/pwm-tiehrpwm.c                         |  19 +-
 drivers/pwm/pwm_th1520.rs                          |   1 +
 rust/kernel/pwm.rs                                 |  19 +-
 22 files changed, 507 insertions(+), 631 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/pwm/nxp,pca9685-pwm.t=
xt
 create mode 100644 Documentation/devicetree/bindings/pwm/nxp,pca9685-pwm.y=
aml
 delete mode 100644 Documentation/devicetree/bindings/pwm/pwm-hibvt.txt
 delete mode 100644 drivers/pwm/pwm-hibvt.c

--uxitctnc7eux3hdw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslmLQACgkQj4D7WH0S
/k6vFggApC7ES/SZ+7+RSrVt7295J5PgOvQrc+agoGYiOrwOH9ek6uBAuRvGWL0r
WbiJGmt/Yc4Nrpx93cz8ur4V+6mSCGJdtZXQujSklYesuwy5lpqqrx4n+IKOn1Od
YaGnXlC1J04dasfQ9UQG+Um6xVwjeL54UAUoERGk/t1m3MVKAQNRK6xH4CIJBZSe
dJfGW++D0odqlyFzaVCWErjF0NHR+IdjujRj7ZlimBB+y67hJTPVhRfa/dOlJejB
QvzRYSdbDGjs9pP4LNWR37mBb5l1oWuMIXu0/R0alPeVe6eluIDgCA90kQ3KjUPo
0+27FBN1A+w2Zz2BewwyISvkd7+0wg==
=4UGu
-----END PGP SIGNATURE-----

--uxitctnc7eux3hdw--
