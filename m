Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148509;
	b=FPLC45GMqMTt5fbY7403sGuJKvv0vJ2RHWET925g8IxOP3LewdcIGFcrqMLMfE6B+043
	 hPY1E27Rx3Gmu8cwVUwdBiwHYYPxs3OKtZyPBeLf27iobOmRRNscTivQ2f/o6+/DQ2KZ1
	 1+aWcHHkGSGN0cvMC5jx/cNpSfezMakFI27LT0O1IHEwviLIbTAlAjoft9jaCVOPNkBvb
	 u5SczuGqHSe7i/nfOktzQPpTc3mB2OWy1B0wSSxKacuTjUnJq+T9X5YdefdhFT6CkRTQi
	 SNKX2OFW/soB9JcD7XnrRiwelG1HGVA7GX0TEfVwQx1nF39tCFBI0pNg0sPaPSGbSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y1eNJzmgNEtfQ+6Nb6z+LDPKHrWvI6Y8EZran8d2+ro=;
	b=Zy+EAHWvxCegHFov40dMou6eMdBGy3ZlUmHpLuqiBuh4KV51VmNppHTKSsFeTHR/Ilmy
	 5h74+nRuxhPkMVOYev4ui1azcTWYveFIw4EH73psMM+XjTMlHEJB7PVS7Awyy18c8Evy7
	 iQEjjwTZ+n2ValccrYdx5mp5xAPe4k3jsVXunKDnxauDCkFfatqLx+jdewa5ySm5BPB7r
	 wyiw1RecgbxtZVx8ujBBLQjUx0iGng/Ieen1Vo9zf/p6IAZs1+20RTPOAtX6/L7TW2csM
	 1uhrOr0BT/UtFmrEM4Jk8w1BRmRPf7CFyuzVcwftXsQo3p+PiU4ePD+iHRJBXsrgf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ax6V6O+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB8E606A339
	for <linux-pwm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ax6V6O+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD1D1F01565;
	Sun, 13 Dec 2026 07:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797148509;
	bh=y1eNJzmgNEtfQ+6Nb6z+LDPKHrWvI6Y8EZran8d2+ro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ax6V6O+3Hkcb2iH3fP6+tAhOtdr242AiwZ3/Vb+KMzYbUxqDDHoJw+bCPP5SXrAFo
	 fJcERjwP8/xqGkfV44g/NbJUIv+2xibjO5VjmBQYiV8fjYfS8cMapADb/XZLjlstWs
	 SDvoErWxgvU/O9I4egK0RR/QWWAJJTyvoLf43LkMx4k5LF6kEMgt5t6+tvA5qkioHl
	 NBEoeS7JNZ5hCIZ0/jfO135flvPhhElkMNCaxedsVC50djEJYSaikczm97GuR3swM9
	 ldkpjFQPYHhNh69Yz0iNx8f3ucE5nTr8BI50P1i2UUhBiAIQa0xDzYoTYdASbscZIy
	 q8zi/SboCxddQ==
Message-ID: <sashiko-outbox-266397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: mxs: Disable clock on invalid period divider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yi Lu" <cod2643377464@163.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261213074652.408-1-cod2643377464@163.com>
References: <20261213074652.408-1-cod2643377464@163.com>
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
Date: Sun, 13 Dec 2026 07:55:08 +0000

> From: Yi Lu <amatri@whu.edu.cn>
>=20
> When a PWM channel is currently disabled, mxs_pwm_apply() calls
> clk_prepare_enable(mxs->clk) so that it can query the clock rate and
> program the hardware registers.
>=20
> If the requested state->period is too large for the maximum divider
> (PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
> the divider search loop returns -EINVAL without disabling mxs->clk,
> leaking a clock enable reference on every failed call.
>=20
> Track whether mxs_pwm_apply() enabled the clock and call
> clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
> the clock running if the PWM channel was already enabled prior to the
> call.
>=20
> Found by static analysis and compile-tested with CONFIG_COMPILE_TEST=3Dy,
> CONFIG_OF=3Dy, CONFIG_PWM=3Dy, and CONFIG_PWM_MXS=3Dm.
>=20
> Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213074652.408-=
1-cod2643377464@163.com?part=3D1
