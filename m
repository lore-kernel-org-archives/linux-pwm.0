Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728299;
	b=irah0TuYJirdvtanIIV3gOCgo4BRGf4kpDRQhUAUUo/t0H1sw0p+NfCJXxA2Z7tOx1yd
	 XMDiN/ORbUDktTubV8bRBr12EuLQjuOpw8qk79E4PqrX08+9+tBAg3iVcp+WWFCVaXj2E
	 WfcJe2/RFjsKJVlTQpzix6Hxp7vOf/mYbpUKTofFhm22lYpWZ5h0wWfr26p9aXSnqK6Xe
	 OWMo40cL2y6araz9lDc93I2x23YnZEdegF8P2urY2CuvqbSkj0GlOI/d9rLs5UlZR3yQr
	 6FcOcr77SCxANeau+f0lp5XQb9/zKHNg8vq1G2MIfZWRvl0VHk90WHP3ZauYe0Mvilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9GjBaTF03xwM3NT/azrG2MhVJFOj7/HvpRa5H/vuy4U=;
	b=jZNut3CH3IsZtA7breM5pFlz7+J/qvDtLmqd9fbssH+AVkieiANDXa/k27iM3E5BsBHs
	 TRpRO5Gd/EywmZnj2IMUi29+p4y07uWeesP6k6JcKuubd4T55jbIoECgD80i+hx2JlkG4
	 LYwhHE9xF/PDGI1LDGQ1U2E+REDtoJYxi7EGVoPoP1e65+QHqzpnCK6Sum2o+drT3qKIy
	 HyukPjNs4PV3OFZgwzWqWxEa14OwoLCb/vxeVLSYKkfCsAyD+aRHW03GX7687fXMsEJ2M
	 rtAstEduB4lry5fbqb3g5Qe5tS3ypzoOLksuhe8OoYuD0m304k1KSMLzFKvAzzegg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3sKzr8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 47BD9606A32D;
	Tue,  8 Dec 2026 11:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3sKzr8r
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 37FBC1F0092B;
	Tue,  8 Dec 2026 11:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728298;
	bh=9GjBaTF03xwM3NT/azrG2MhVJFOj7/HvpRa5H/vuy4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I3sKzr8rt+3tZHmd10qkiAT/UXY6jESASlDdwFHuBMC6dOwl6L7mmEFsYBbBqaNCQ
	 TTSBGN/+dZ2f6R5pKn/9MvEn63rLkPw3AMdWP8tPU9IfsJVM/513qEkYufKDac77w/
	 F2uVbKDy0Y/KB1VhlXoUC+y8pQUb4VNVlySGqnt8U16SHI6M3wLJWpxdK+5dwOr8vE
	 7H2NN7yEwKL9REqMS3tBId5dU3rE173o6HR27YvFqeZUpwP4+BE6wN6jwIyWjbLzAV
	 Gb9rp2Scbo3X+Np65FNWF9fXp86a5ppXrViU/jqHvYho+lKabHPIlPqPNluB0hI9Uy
	 q3wYpjsiX4Z/g==
Date: Tue, 8 Dec 2026 12:11:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Shuoqi Yu <yusq77@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2] rust: pwm: remove unsound Device::chip helper
Message-ID: <axflxyjesQg71Jwr@monoceros>
References: <20261203104241.101453-1-yusq77@gmail.com>
 <20261208072642.7500-1-yusq77@gmail.com>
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
	protocol="application/pgp-signature"; boundary="iws3bfrq4qrqnx75"
Content-Disposition: inline
In-Reply-To: <20261208072642.7500-1-yusq77@gmail.com>


--iws3bfrq4qrqnx75
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2] rust: pwm: remove unsound Device::chip helper
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 03:26:42PM +0800, Shuoqi Yu wrote:
> Device::chip::<T>() is a safe API that forges &Chip<T> for an
> arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
> chip private allocation as &T. Callers can therefore type-confuse
> drvdata from safe Rust; with a larger forged T this is a slab
> out-of-bounds read under KASAN.
>=20
> PwmOps callbacks already receive a correctly typed &Chip<Self>, and
> there are no in-tree callers of Device::chip. Remove the helper.
>=20
> Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
> Closes: https://github.com/Rust-for-Linux/linux/issues/1274
> Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
> Signed-off-by: Shuoqi Yu <yusq77@gmail.com>

I replaced the v1 patch that I already applied with that one and readded
the Cc: stable tag.

Best regards
Uwe

--iws3bfrq4qrqnx75
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsX5eUACgkQj4D7WH0S
/k6M0Qf/dKiiYCUMluCBO2eFWVzW9JAftcwj/1i/tB8ZbuXyn7gIdMcXqsUER8LW
BWBT4pmR/+RsbyVlpqUCEb/lUAooNmaUs+UdWdCRU0Vts7ZCCAF1CUaSrJpL7/Gc
nZpl07ReJt5st1HO3soLpMk0cxh91GB16+lfwDnZekVxV62a2HkoFRxjezSl31GU
dQZVAyeFWRYx7I7YPUA1Wo7k3IL8X44YTAzcSz9PCZuameg8vFjMlvSJ9U4G6wj4
/nQX3bUQeaD71e3aanZ2joMciUgzRElMT0aKXjCtSule0O9ATPsFudm6l8T43o6J
Lb7tfyxo89Kajrv2RCqUvoHdjvsC1Q==
=khqS
-----END PGP SIGNATURE-----

--iws3bfrq4qrqnx75--
