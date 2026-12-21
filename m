Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883003;
	b=U5nhneR6GxXPEWlAFJsHhULSA0p4d8XrV5PeeiVHjfgj5f38d5SnazDp7FD4BYVuhBon
	 lsIEcwAZXcdUh6oO7/j6Egzyzctee/NBHeoryxsI/FiOLBJP5JqMaNiIi6LaSxigK+yWC
	 LWkGWvjPGolq679mKQoLsApS1C5EhAP0A0z1EllQq3NqHUZ3lOX+I+OZCJJODt/cHbfyB
	 +J0SQM8ihOdjLkcsVmVHepdjSHZL1c2CRUMUjxRD2Gvzu45M1ntO2FW7tXjZYXAh1JKG0
	 oTfOmQ36bim4JTIShPvhR8xaeM+1B8GgMyUFoZ2MPv2gEKtXvuYAxXPxrc79WGssr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1S6O8oJIauKa8Cd7VLJQl3UsRK3bzAw5L37AfMM+R6A=;
	b=QdzhAld3rLW4fkf2L5rmp2Cq2oVJ+n3ddDlpsPn8FOThwPefBrnkQgefKYeTixksDKPo
	 8pzg+A1z7aavQe4sjewP0OyAsqmoGL1ql+4QMgFWf2KAXCH12x1Kw3v9EcK1RTGKHAOBU
	 TeTilw6CUnGUUGJ0LQn5/bBeXbdM0LKYCCVwokPoHbGUtjFIlPF727j0kWVg6PEh3jrBh
	 BDW7iRYmD0WKGqc8Pt+gsFYV9LtjboIP/JlhYy2ZJ7Shv4ViJBpwKlVb6cXiqkYNLyyyk
	 rIF2LWCpsF5seLXPCQ9sYdiafN4s7I16C+nhzC4KtYs/IdoJ0oygrYcVmpOR1AsIVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITdocqCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34FE606A334;
	Mon, 21 Dec 2026 19:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITdocqCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899401F000DB;
	Mon, 21 Dec 2026 19:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883002;
	bh=1S6O8oJIauKa8Cd7VLJQl3UsRK3bzAw5L37AfMM+R6A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ITdocqCER54xiU2gZwCYpSHeHXHRY+9dMueRvO5K475rzqN3C9Yl0NsBE1Ns+9c3D
	 XHVNLGiPr7f5mIQ/Zx08ubqOQZXrPNec9or8+CoPiM8VOlpd5VvFkKlLF7wrhYqF7A
	 YnXxc1CetpZDILEcwnX6cIzgKdJY4yQdKt6gJGUB6TEzX8LfD9kgx0Ioiw6dWTTixv
	 yoNUqq+HbE/Bek6ePouK1uA5WTpDHhh1+6IXlibj1hRkZE4sQqx0iNgsQpPIvIB03c
	 ToeL9z5ppIP8rPNDpURq9xgzYICB2El/bzsH35i/KUWdcBnRnAAImY++buAKa97SZN
	 fFpqb9Irm+f+w==
Date: Mon, 21 Dec 2026 19:56:38 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>, linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pwm: amlogic: Add Amlogic SC2
Message-ID: <20261221-rural-pliable-48920c7a1498@spud>
References: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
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
	protocol="application/pgp-signature"; boundary="8hDHJygnE3ctVYYC"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>

--8hDHJygnE3ctVYYC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--8hDHJygnE3ctVYYC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymEdgAKCRB4tDGHoIJi
0sRIAP9XOASOimBsaRAzkiJIvmUue4snyFKB3dMeWzTR+dj8JgEAwRKCVKplwjKL
9tsZR26jkb3Wd97Sk+mror798qeHaAs=
=Jrsj
-----END PGP SIGNATURE-----

--8hDHJygnE3ctVYYC--
