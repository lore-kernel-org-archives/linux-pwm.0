Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313831;
	b=u0KDy5rTOm2VgzTFAXArwtFA2jf5GkTNdO8iDziO72xG0geT8xFIVULSzALBf8jkLpA1
	 6G2eoRNRdEXoU7z3VLjZA1v8s/QDT0acE+PtTACM5eLPQZtWRF0sXWrIe3P82hgv0N0vf
	 7CeQe69uqzwjWXUTSAWwBmOeQxjeKoJamRvCGSLt+FwcT8wxMoEORoH+9T9a4ELjRu+3T
	 37vyqJpLLWzoufHPjRx+rjWUeYWXQkcgkvQoZGQ+NXji9NxkykxD/JKQ8moq4jVV3MtPM
	 RcO4zvVQxT3tTbhzs5xO/0gh/SHIw/j5plETrdXUhuI7VGvIJsWIckl5gnHq5EEnePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWxEG2i/is0tNFCfIzuTvzoUAqEDdSFdQ3dSfkphGUY=;
	b=uEE3Oug+GOP5GKyL/MaILbsj+mMgLZCVXcdkICKVkX0FBXO9ApybfR4w4+7UQO5f3s71
	 33MljgYsLdcrilTd854/ngdKXynU5N5TPWCYP9qNjAHJs5Q7QrCVNMRK91jm97qkQsVjn
	 KDNjmzJPKc8AOcxkQqmGSEZYQhZ986Lvqdno8r20ggBeHHsuxvaCEJM15vvGzolChZhwW
	 rsFvI+Q46XElw+P3jXTWfrnDSxYv+nba9s5lwqKd2KOw66z9VfjezgJpu/lP7Ebwg8Pl5
	 aiHs0UNMct+/O1iLGY/aJMm97/AOE6Wh5cRIQwTYu9vcH7pHe/hfPsbYNclIg1krZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgxuvWl6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A307E606A31D
	for <linux-pwm@vger.kernel.org>; Tue, 15 Dec 2026 05:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgxuvWl6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0511F00936;
	Tue, 15 Dec 2026 05:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797313831;
	bh=iWxEG2i/is0tNFCfIzuTvzoUAqEDdSFdQ3dSfkphGUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LgxuvWl69uuyrZKPKjotfgmYbhc4SB/s7/HCM+ZlQNBKgbt/D/mY7p4uV9gh4T1RM
	 xS9VWH0n8uKVYCCuF3QdLh6NdPokSfhD9S0TeBwQ5L+OLvPT4RPNciTdY1nANL0XVk
	 KI9C5wWy/mhCPuoo5pYWYAqj1LypSZzTX64xflj3H9rbR1SOCW0VO3QdmfCxOD0uxz
	 rAGbyeVtksVBL0JcOAWUq45l9iFciVin9BMOi0AfVfZVm5LQjC9UW/Y9PWYYodfg+l
	 aUIcTYkyNCsSilstbGr5CQkQmFWb5t/Oc4Lsel3d4l3XWG7vLxK/5K0su5ejX9C6fm
	 tZusM6PPQIpjA==
Message-ID: <sashiko-outbox-270026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pwm: mxs: Disable clock on invalid period divider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yi Lu" <cod2643377464@163.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261215054055.376-1-cod2643377464@163.com>
References: <20261215054055.376-1-cod2643377464@163.com>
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
Date: Tue, 15 Dec 2026 05:50:30 +0000

> From: Yi Lu <amatri@whu.edu.cn>
>=20
> When a PWM channel is currently disabled (!pwm_is_enabled(pwm)),
> mxs_pwm_apply() calls clk_prepare_enable(mxs->clk) so that it can query
> the clock rate and program the hardware registers.
>=20
> If the requested state->period is too large for the maximum divider
> (PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
> the divider search loop returns -EINVAL without disabling mxs->clk,
> leaking a clock enable reference on every failed call.
>=20
> Check !pwm_is_enabled(pwm) (which remains unchanged until the PWM core
> updates pwm->state after .apply() succeeds) and call
> clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
> the clock running if the PWM channel was already enabled prior to the
> call.
>=20
> Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215054055.376-=
1-cod2643377464@163.com?part=3D1
