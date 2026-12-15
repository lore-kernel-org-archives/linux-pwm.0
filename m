Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336072;
	b=xi/J/kNco/s1dyIlkKDu1g1Mag5OAUBp5xmC+/1jP2G9eqQzOakDDxtD9SYc2oyeDvb0
	 FHZKqQwqaDts1naXi+hS7k91vS2VVEg086oSPph7SiNnHQcLiq6LnrbHb+3oudwzVWeGl
	 LteNdIE4gFDj8IMGL3QSklDOI1NN2F/g2DqakdHUZ0GpqbECjPeV5NECReuwx80pdtcH1
	 WEczog1bWLZCNSF3/xdh7K2JV7AaV4oKWhe/1Ceyc+B782jFo8lgOfEPNaUrguKf+4qdj
	 NSF1KpF5BCF6BnZdfh4cPJQq71rpYw/2dP3QLH5j7wVVZEjKg6h4M1hyB2aw4Foqr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336072;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iXbZsPq/vZJ16B6eRFPr5BCs9YQIarDbX1a6pmpF2Pw=;
	b=x+sQUDesm9hcHD37l1KyueCnflDuwKcozZ6rRy2ZRuE/TIflqoyy2em8YmSevjj/0M4F
	 aA0j9+6xdo+vwCphtyxiABeJdayBMmnMGM6BWa6opdght/+HsgizB7VURPkuf2ZAZbS9b
	 mRtqbyTyOmDL+ri2RohdM0O5VkCDwA32KO0WcxtdgCMMBFKaZv/cRuwDS1hjkbEKiJBtn
	 8QzaYlefaie+L2NSexQV8OlPMSWOX7Yuz/8QWIlzMbn2B3Su9OsNNVp2Y59Gs8KhyC6G/
	 X+uGHF9INWwfAuhjroh87eyBrwkV3ffqBT1nbcYhqErqnZo1Sh+diQKmjgWIkvYwHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxtlU34Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE06606A31D;
	Tue, 15 Dec 2026 12:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxtlU34Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EE21F01564;
	Tue, 15 Dec 2026 12:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336071;
	bh=iXbZsPq/vZJ16B6eRFPr5BCs9YQIarDbX1a6pmpF2Pw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lxtlU34ZyLOhTKrrz7xxCtTb5L7CaFRileAoKURweweu82+ZzQNc1ORI7lkij6LoB
	 i3SceB6Tlo84yqklNdQgee9Og6MPjOw5MB3orCgAxV21K4mUs8q+XPZxFngMard2hQ
	 /6K0O5ws/ErDMLdBTGFehe+dFqlD3gKdshlaOs4japd9UttF+PLSfMIJibUjpMoRU+
	 ZkhQ4p62Fg6e35UxqLHwCjI1Gh9KUD4PkROeD9lutPZHfbp6bELcg8IOw4U+KjxFMm
	 YAxxX6PVvYooo5DqauiL/6qf/tw+cbadA5nBcnPvWIPklHeCO+ngua3pThnOmfZApB
	 xn22gy65WAyqA==
Date: Tue, 15 Dec 2026 13:01:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: iav@iav.lv
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <ayEqawwE_zKpjMEK@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>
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
	protocol="application/pgp-signature"; boundary="3cdojnhm5xyi6mxu"
Content-Disposition: inline
In-Reply-To: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>


--3cdojnhm5xyi6mxu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 05:47:56AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>=20
> When a hibernation image is restored after the system was powered off,
> the PWM registers are reset. The channel clocks (mux, divider and gate)
> are fields of REG_MISC_AB, and the clock framework still counts the gate
> as enabled and the rate as set, so none of these fields is written
> again. pwm-fan reconfigures its channel on resume, but that rewrites
> only the counters and the enable bits, not the clock fields, and the
> PWM core skips an unchanged state altogether. On ODROID-HC4 the fan
> stays stopped after the restore.
>=20
> Save REG_PWM_A, REG_PWM_B and REG_MISC_AB on suspend and write them back
> on resume. pwm_AO_cd, which drives the VDDCPU regulator on this board,
> is restored the same way.
>=20
> Tested on ODROID-HC4: after two restores following a power cut, the fan
> follows both manual pwm1 settings and the thermal control.
>=20
> Signed-off-by: Igor Velkov <iav@iav.lv>

Hmm, I'm not sure that your expectation (i.e. the PWM is restored to its
operating configuration after suspend + resume) is what should happen.

My expectation is that the consumer disables the PWM on suspend and
reconfigures it at resume. And maybe even that a running PWM should
prevent the system from going to suspend (unless the PWM continues to
run even in suspend which I think is the exception however).

Another thing that annoys me is that the suspend/resume handling is to
be implemented in each driver. I wonder if the pwm core can/should be
made aware of suspend/resume and simplify (and unify) the behaviour
here.

To come back to your issue: What is the pwm consumer in your case?

Best regards
Uwe

--3cdojnhm5xyi6mxu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshLAIACgkQj4D7WH0S
/k7RGwf8ClL8tlPzW1ZJUlUOaUKn+6eq4lONZHbzl5H6RmCPPGQqG2Fb33xVEr1l
/jU9tS79g8JG4hyA/aCeDbGTKbjQeNmJNQRyGFxMt7h8erBRlR0NoyYb4hWzGgz3
sew3B9Em2t/bbbOhowxyw/3hoKuLm6SSystlLJ/+3wzNF7xVbqDUinhNPhHDtpFz
/ZhBCqL1bjQXESTd8zonuzGTwPs9Cp4UWhmlVFERFzSSwFDExhJAGzncNOs2lUsm
Z+MhUphSrX0Bmv2hSyHCAELQHQNQODY1B7r8SltGIeT/myVuJ8i/Zkxkxqc5I/Z8
ytS+mBaLvzSdbuJqFNR5UA6un+Vq6A==
=OGds
-----END PGP SIGNATURE-----

--3cdojnhm5xyi6mxu--
