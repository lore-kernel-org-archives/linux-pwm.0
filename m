Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563978;
	b=yeMa4uas6YSi7VUlhLf9yVoKHNWC1JQAvlkK4ccX8xsxuprl1TrvKntJ+72x3t97fOQ9
	 scHbIeVWtRgCTydNCy9GMAD0x8TPileo3yIJS8ZrPTByFQzZhFQEbe7un22NNqKUrpO7Y
	 rOlZ49mBE7ww4mJY+OGfAr1mz3S/FOVjleQTgnz4hceIhj5T1lGURfl/cXEOq4VVfPKqY
	 XLuG6F13RnwfeyMEqbx+37Hb3nZZMK8UU4QMTjzVe2QVLTHBZWHzCU5HiqzmtSK9F7qeX
	 Wf06ZvkhA95Bxl+nCTVvk0foajECn/AE/G6aUkR2cSf5toygqsFr7gaxcyuFoctpxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sg7tFpgXjLKAs2d32gw5M1/fSHmjWOwed0IGz17r0OY=;
	b=bFwUpSR7HOaeR1lc3RApByoVtUyvtiHvkrPxOixqeyY8W/x3lqbm8pmzcDEo77upV5/C
	 8q45E7Fbra5N4bUSP9LxBvkqsKa1SyOpGcBlZDqn8hLX4TyCMcXnV01Guc2/6fWbzOtiQ
	 ++nVH6Siky4yRHtIj9Z5cYuH0138SHFHNTgv4WZqDqowUgGcpU19eelt81SsfozJJZicZ
	 YpitNn+irxfk6wLfrTY2ZYM3j+f+tq1K0RVEavacUN3ZAjmX6JYxAR7THxCsAIT61ETjS
	 GkGJIAaNEhHkCiIFeeHKG4yLQLaKXZgYuvigdJ/urCnZzwhL6bylBW0kn1SMafgsdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/WPoEG3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC87606A31F
	for <linux-pwm@vger.kernel.org>; Tue, 29 Dec 2026 17:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/WPoEG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046231F000DB;
	Tue, 29 Dec 2026 17:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563978;
	bh=Sg7tFpgXjLKAs2d32gw5M1/fSHmjWOwed0IGz17r0OY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/WPoEG3IdBdvhfmyy+jGFNEjQrWv9k1LvvdVAQj/S51cO8uLQ+qkayr/woQPxCcK
	 vk+ljhRs+CwjFJZtbN7bZIHF5CluVPid8RnQONMnRR4PDV5lwb3TVEybtKi+ZN9WJ7
	 ZNLHdxLIN8RAqNPVsn3iRjmprWSELHzzTPAaeQJCBv29US0MkK6EmNJHgvX3qgkehz
	 6XX2Atx8N7lLFPCgbOjaoBbpQYM3KObbRvZCB0JvGNhJlbpSG7iYV6tLaRWnGhPKJG
	 DGEYNRpLpC8Xitv4DWyS0G+wMg/rREHNyRgbwqKA/d0RxztKecdcjJQTwpe8vI1WM8
	 LJsuau56poxdg==
Message-ID: <sashiko-outbox-291881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: rcar: Use pm_runtime_resume_and_get() in
 rcar_pwm_request()
Reply-To: sashiko-reviews@lists.linux.dev
To: "V Sowbaranic Raj" <industriessnic@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261229170208.17588-1-industriessnic@gmail.com>
References: <20261229170208.17588-1-industriessnic@gmail.com>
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
Date: Tue, 29 Dec 2026 17:06:17 +0000

> rcar_pwm_request() returns the result of pm_runtime_get_sync() directly.
> This has two issues because the PWM core treats any non-zero return from
> ops->request() as an error without calling ops->free():
>=20
> 1. If pm_runtime_get_sync() fails, it still increments the device's
>    runtime PM usage counter, leaking a reference.
> 2. If the device is already active, pm_runtime_get_sync() returns 1,
>    which causes pwm_request() to fail and also leaks the PM reference.
>=20
> Use pm_runtime_resume_and_get() instead, which returns 0 on success
> (including when already active) and drops the usage counter on failure.
>=20
> Fixes: f2e6142cdc10 ("pwm: rcar: Use PM Runtime to control module clock")
> Signed-off-by: V Sowbaranic Raj <industriessnic@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170208.1758=
8-1-industriessnic@gmail.com?part=3D1
