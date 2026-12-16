Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437438;
	b=uSGI0aznM892zxbgnxtWzVGTaVSCSvL/mzZ8OMMJMBtlEPRc7ZnMyniGFdB6TSiDq3op
	 s7DkZDPGCMpeuuGN3NmPh/qhKD6ITp1jkNI2XSzRO7LiTuRfHI6AZEa8tjXbW1ysqjKt9
	 VfYdhFAc7sy0NJ11mGzTNEtSJ05hsHPxnpLaamOLsZekCaekEWwYNt+3AyI2ZOrmi8sHC
	 KYDLe7bWCsYLfcFdzmN98nr7DNNvVYgG/GmZor1/+mCReicPjy8K4ewV630FkweesEBVa
	 PPnuEHMZBRi1mTUlrOHBx3fliwJxHR3tzco9B0cmDMJEjxByXAtwzA0GF2vWBi3v1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eYGuSdFSYoLpWPtHEwdr8dTgUvbPM4pmf01oBTroQVM=;
	b=RFXxC5kgXWcGjXwlL1fP3Y4/6mspDm1DovaLmLe4p05rCeAiqh8JBhxRK2DOHNMrNKrK
	 O6Rrv7C7pfuJl6+03vChP9pRe2LAxG7RVs/exAIJjD/O5Y9KUJiV/t7uWnj3XCHbFDFyQ
	 BWFJpihWqUeX4WCO54rGs9O7oFm/KcSptmXUDHJreAdIJ3Lkif4dtwjTYofAltLZoG2Lu
	 p7NenZDT2Govs8/s1dZfN2OViGr1CjuUogyVGBVS20lVWgJ8dlbTG/2H/m92T9Shd0Aji
	 +xc/QqpErciRbVJpgjswXuIPUcReNutiMxgGBuDQfPV9WA7Xx5xywpPsOb6NcT4djkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPpIfqrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C03606A31D
	for <linux-pwm@vger.kernel.org>; Wed, 16 Dec 2026 16:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPpIfqrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5B31F00936;
	Wed, 16 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437437;
	bh=eYGuSdFSYoLpWPtHEwdr8dTgUvbPM4pmf01oBTroQVM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nPpIfqrcnhuJWoDswZj5IxG9JQI9yhRK+ubBquURaohTKSEZ8BgK6k80qvnbPTTI9
	 CwkEb9M8IWaAYGEujgrRoN7l6kgmmWMikL5p+i1NYzW3GUOWNw6bJxmti+zrRrgagN
	 9vscHt2rYp81D9bNcq1kbig98Vs9Dn/XgskUKuIzwINcyMwBotREfbF0SnvIwcvsjR
	 ZMJbs7yoy/jYVFWKl7KvelBoJKsD8+L2ZFjTS3M362U0PF7CWsmkBy1/6bfRu3tiw6
	 1Eqwx9zh/6J8WxsdtdACA82dsKv5QBRhQrdG563DWu0VnoAy9LlG6lqqbW6mWUan2x
	 2zpbyyKkDZc/g==
Message-ID: <sashiko-outbox-273428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: th1520: Add missing newlines to waveform debug
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aayush Khanna" <ayush25khanna@gmail.com>, linux-pwm@vger.kernel.org
In-Reply-To: <20261216160537.12916-1-ayush25khanna@gmail.com>
References: <20261216160537.12916-1-ayush25khanna@gmail.com>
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
Date: Wed, 16 Dec 2026 16:10:37 +0000

> End the read_waveform() and write_waveform() debug messages with a
> newline, as the driver already does for its channel-disable message.
> Each call logs a complete message on its own.
>=20
> Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1139
> Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160537.1291=
6-1-ayush25khanna@gmail.com?part=3D1
