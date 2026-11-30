Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054665;
	b=E6gBKRUejEiuTF7XVnPandOZhZ1VzJsc02qVM/qMlz4u7HibjUqtHzrN9oCQX715GOl0
	 4pquABFAwv5XOaLu8RhG9BpsZWeEEO5mPDwd8hiulo12HprcZFAAcI0a96xse/2b2r7jl
	 W8EpQCq95a7JgvBlBolbzDbrVz87dJQk7Kb6Dy9p8yRgDcsXDVByHlrSZLcUNNozbhIw2
	 R/W2y8VzQgItaAC+SJ3jqnJ0SCpwfQApkal2h+1Ys/k+k98OjSgkn3UmPiQr/gXKwOHqg
	 /tK8dIL4tkI4pm0dSa/u/+U/7TOlqE9TlrHJkjQ9J8OU4KhwjEUgP59cEaLvgg1M9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C5WYNl0EDHOJg29mXEUT2KlGz9WDOH7fadVaqmqBRb4=;
	b=V3jy/0slXRveIYXi6u5unWDi5c8Pm3XRlOnDPSofo9cbJvya0zCZoq9xD2b8QetjvK18
	 i5wzgh0gdv4Gjn0WPCs9Dx9L8MnAnkj3/CKg7E+8UEDTxGXz6aZMLE+1u/xmi+TkkmWee
	 k+kxNHYEqzWxKP2IvwmJU77Ftjo6eto0uABgwCI1kE/Dwmp7/MQpUj6buLZCndl+M2gzj
	 iSDN2ILXgw36Xj9dYirSpCU/69OyOFcTLpkYY+3S6pDHJXG2kPZ4mXMrvfTlS7NdH+HWs
	 QIvT04UflcbkOXPARrVfi7HIJ33Thi4AE3IKEL9HmCi10o/grRJINreLl3oDMmisOsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLDSVISK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 096F3606A33F;
	Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLDSVISK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1BBA01F000C1;
	Mon, 30 Nov 2026 16:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054664;
	bh=C5WYNl0EDHOJg29mXEUT2KlGz9WDOH7fadVaqmqBRb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QLDSVISK5GGvHKJUz4IboaoNHBudMz+8NmnfCk+b2MuLqkDBmg4TEJrAwbPe3zWqu
	 0UlMgN1eAq+dTcanZzNLYhIwhLTdY4JRElO4bEMT5kzbBjqccFOtSHI52Tpk6Lb41b
	 pdl0hv7fizyNOh4IdwH6PMiQL42EBD47oRNoexY3ujn7PEXlwkOAQj1YspPY8Mr01w
	 UDkLruGbgF2nWAtLlbGMRfPgz6N5hWLUQRnlc2r5Fv9/cz4qLHaQzoGKQAW27jrwMQ
	 le9jRYywc/ycWHJSgfu8VVECjEA3Xl7hm9t6aU+F8RMYAtbEuFKZYTn9Kk8gurJl9D
	 a9t30arojL/Ow==
Date: Mon, 30 Nov 2026 17:04:22 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: keguang.zhang@gmail.com
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/3] pwm: loongson: Use field helpers for period
 validation
Message-ID: <aw2eaS0sHEKINIhJ@monoceros>
References: <20260920-pwm-loongson-fix-v4-0-41b36b3c6497@gmail.com>
 <20260920-pwm-loongson-fix-v4-3-41b36b3c6497@gmail.com>
 <aw2cpsSG3p0uCsL4@monoceros>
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
	protocol="application/pgp-signature"; boundary="7lbsuym24kghje4o"
Content-Disposition: inline
In-Reply-To: <aw2cpsSG3p0uCsL4@monoceros>


--7lbsuym24kghje4o
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 3/3] pwm: loongson: Use field helpers for period
 validation
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 05:03:38PM +0100, Uwe Kleine-K=F6nig wrote:
> Also I wonder if the RST bit should be used when modifying the period
> (or how the hardware behaves if the internal counter is already higher
> than the newly configured period).

Ah, that's patch 2, never mind.

Best regards
Uwe

--7lbsuym24kghje4o
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNnoQACgkQj4D7WH0S
/k7kzQgAtKvbdunUyRlo9FOPT+h+d1kS6k1Cs1EU+CkbUwz5Z9QSsk1V5r7cWXrq
p3tJOvIw62Zte7vrOazrhEZUqB2uS2OzuvT1r2/rc1czwyYOnNvtnIlZCxFHF5IE
zjrVxjQis/tGS9OhNxzHlZQOYWnAjnm3y9aJUKKrGNDaqmuQlMvA4aTS7LDjKtGj
2/cXyyqD4WyuKBBYGZbeObaYbjxJCN2CM+xq9pSB7fefVchur0D6e3qFwgH7gosI
IhVedIU7UNF+wRQBB7HLjQwzldPrtAL+ADbj53Fh/4mJxXuu+aEEQCNf3EW/4Z3M
hLYwOO8e4Sv++BjTd1Mmzu4ho9KZJA==
=8dl9
-----END PGP SIGNATURE-----

--7lbsuym24kghje4o--
