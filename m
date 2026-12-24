Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120215;
	b=b1iPFAzASz8BVhJ+fnLcESawO820RaTKeL521CZrxKlXQZbq7a6Wi2tmZr6FuWMOW1c8
	 XwLWfkjfNvpLZLJbilmAm0VuTd5WIku2skwUTeE96yQBwGJOGAY0KJB3C7IMKhU2pfyeV
	 5+dd1Jf3DM6mBRaEipBPQmCuQ/Uhfp6gd0eW+oFD/YFK9NMpc8/Wz7dy5uhahmTrKgWqC
	 m8csgqQ0CwcI+44FzX7yQWEvSMMK3pMy3QjS9yS3c5/8Too1hGwHkm3S8RFDeKugQQ/EE
	 ieCpxdSQxTgT9WaxRIJQslmQ/W1OH4keEQUV9XazS/V1jfhCuSIrXZ6FV0FsHStVoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hi9TOBkGw/OoWIFpHQNTgHs+Y5ck8CMVhUp6d5XYH5k=;
	b=O71yJCzDnWRjXpP31yNJA5IlQRfk01RQIBlYJkgiAfw0LbUb7/oxuHTI5Yjx704b/Qmb
	 UNcIphLYE55utedF0VEzYmyDgwCzUeQRRApfANGDqGKuU08SnhU7V2kqCEB/k1CuL2Ogg
	 M2kSS3G2wckVvDJQ6iMCKDOfOV+9utLVCupUfu3O0aHfNoFnLyfxiJWM+Y7aMbqSBz0Jr
	 YNa5cxQ0DobCtUQ7M6EFhyflMABQhyK2hvS4FuPGnzBfasBmvj4L+r5ZeJZQfeoghPXal
	 y9FElM1ct3Td6zfPozW7zx1NcwuXWw6XZy2zOVFJlLSlwpIArVzCdMjhLN+bmjofYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wys5pAtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80713606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 13:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wys5pAtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044C01F000D9;
	Thu, 24 Dec 2026 13:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120215;
	bh=Hi9TOBkGw/OoWIFpHQNTgHs+Y5ck8CMVhUp6d5XYH5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wys5pAtq6F4cxJ1lKfeAmXLrAWyd1lmBgyKqXQZ2HxJqHeT13Ok/vRnlRnk8wP9hS
	 bpLOcnFbKletAulUeXC0qID2IEWgwBij+j1p90/ySD/bL8BDXx2K0nh+bDOybmzRb3
	 pcHvOS0/pcS7ZH4UoRERJhppXi0kI1AAl3NGyeDovi0VJEWH1o5iNck6sM+VQJ5WNI
	 oBojQgfCD1VhIvB01b3SXXaclHxT1uQrNkwMdZOKXSlAq5DYEDwj+ZZFtxj4UYnIgc
	 3BsDluWSrVm5D2rZ6R6BlOnLx1E8gLZjaQe6q+8ZEqFrFO/nB7hYbe/iAm9mg0NBca
	 ufJjO4ROdqHYg==
Message-ID: <sashiko-outbox-287396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: clk: disable the clock when applying a new state
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261224134438.1409347-1-congnt264@gmail.com>
References: <20261224134438.1409347-1-congnt264@gmail.com>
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
Date: Thu, 24 Dec 2026 13:50:14 +0000

> pwm_clk_apply() enables the clock when the PWM transitions from disabled
> to enabled and sets pcchip->clk_enabled. It then calls clk_set_rate()
> and clk_set_duty_cycle(), returning their error without disabling the
> clock.
>=20
> When .apply() fails the PWM core does not update pwm->state, so the PWM
> is still tracked as disabled while the clock remains enabled. A later
> successful apply enables the clock a second time, and disabling the PWM
> only drops one enable count.
>=20
> Disable the clock on these error paths if this call was the one that
> enabled it.
>=20
> Fixes: 901f8f5404f1 ("pwm: Add clock based PWM output driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224134438.1409=
347-1-congnt264@gmail.com?part=3D1
