Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715487;
	b=FFlRpTiK9YlUIMcY7LO8fc+mjzZ1593vs51KZHDK+2I5oDuOseaoULINueZKB6qV3iHj
	 AG7ET6QNQDUWPRmUAc+9LsgT/uropt7AA2XtvCbSFHAADoaMMLWHvVb7pgBYJf1QH6tWt
	 h1Pw3Xs9neHB657KRfkUhPedHqJxNsI6ARTtE8EymZzue+rZ2LNQZeWXuP48d8Jn0KL2I
	 07H+BXSluEs+IcEujURjFzmmMQzmj5R5oj+UR8cA+WEHtCGTD57WTo9DUaFu3Jv138YNP
	 Z4T2f6my28t1rdlNn1qiOAoupi4rtYwV+4xVi2rLc/L8keC9u+YV8b9kQSN8X2s9kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i5tTHLjvR8avLrX1gjd9WL8xLWRskssnN/qIO5aG5LY=;
	b=3E4MXb1YnKFKXyvNodbKVNpIBYjvbnZeujFpLFPrZmVqq5RGsf/hNJrzZxw3W5Tjcxzn
	 sIXSvqPgekfYr0r9aRoec321soJq3qagyBSfU7lgtsKtNL8gFfQ27SFaXUQBzXs9L8EhD
	 Fh3RF+X5Xr3+xKYndWva3qEgLYlNeT/BWYd6oJQIsAG6u9QLeit4d2eTm9NQXzpjJwBx9
	 ybiuztsKwIck7O/x5OX+h1/ExrHHVjimQPGuCIEjFxBZZu3xkl9P+wyjjl6qKRdTaoDVR
	 GNR9ZLvYBBmyur9GEmFdUXjk5k7pxXfss8mP6cHEgC1tlM5xuQ0VTqt0m6kgIfPHhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DE/RBxej";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2741606A31D
	for <linux-pwm@vger.kernel.org>; Tue,  8 Dec 2026 07:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DE/RBxej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A831F0092B;
	Tue,  8 Dec 2026 07:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715486;
	bh=i5tTHLjvR8avLrX1gjd9WL8xLWRskssnN/qIO5aG5LY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DE/RBxej2GUtuw19UQGrn9LpFckeBWRMDHg0Spy/q3UPZ6tdtKoytfx31lkPI0P1e
	 D67YT68jmTEI1ybMcudqUAglPD1rL9isL+LrtSwDGZ6wNJ315aoibBEfqHFetLw+MK
	 iS9eKbpkimm9V7ubLe0z4nHirYrHjYxmZAQookR6UV+fcQcf56TNSPbCAogHqkGGzq
	 TbXk60433VqxE6YKLo2G2EivBFDr8QJZ3DtS7j9dNIzGVqZqpQmF3QPb11k7uH1uux
	 PZP3U+RkIQdOYD/8y6qpo7gHHtUHZNal+JbLMzDSxGMD2anP26/jwWapC7ShwTY1SR
	 ZJ5Ux9XXDN8Fw==
Message-ID: <sashiko-outbox-255931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rust: pwm: remove unsound Device::chip helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuoqi Yu" <yusq77@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208072642.7500-1-yusq77@gmail.com>
References: <20261203104241.101453-1-yusq77@gmail.com>
 <20261208072642.7500-1-yusq77@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:38:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: pwm: v2 drops Cc: stable against v1 maintainer consensus
--

commit 3aceeb2c86facdec4910c1ee0d9d8c1d2a8a673d
Author: Shuoqi Yu <yusq77@gmail.com>

> rust: pwm: remove unsound Device::chip helper
>
> Device::chip::<T>() is a safe API that forges &Chip<T> for an
> arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
> chip private allocation as &T. Callers can therefore type-confuse
> drvdata from safe Rust; with a larger forged T this is a slab
> out-of-bounds read under KASAN.
>
> PwmOps callbacks already receive a correctly typed &Chip<Self>, and
> there are no in-tree callers of Device::chip. Remove the helper.
>
> Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
> Closes: https://github.com/Rust-for-Linux/linux/issues/1274
> Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
> Signed-off-by: Shuoqi Yu <yusq77@gmail.com>

[Severity: Low]
As reported by Miguel Ojeda on v1 [1], Rust soundness fixes are still
backported to stable trees where possible even without in-tree callers.

Dropping the stable tag in v2 risks omitting or delaying the backport
for d8046cd50879 ("rust: pwm: Add complete abstraction layer").  Should
this restore:

  Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/r/CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=3DSSc=
1hkxJypQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072642.7500=
-1-yusq77@gmail.com?part=3D1
