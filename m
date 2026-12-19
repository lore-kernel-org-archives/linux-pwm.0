Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678829;
	b=4ryfT3kBRGqaj4DyYv7W/aJy2XMnVv8xnqVmF46I8RsyANgyItg3QFIp5bnH8ouV+9KN
	 p3Go7fpZ7IyAuRyEpx/MSvrwt23BcqCOWbLQbRi5GNXplHIh4RJ2zvM5NvcgOUBN+P1do
	 HJHWB/RUwaWH7BuAImhwrWGD7LVvgKlmG6MOCNa03+uxhTjKFHLGWVFYuk1r/WoRyPGvA
	 Kj8RPaSVyEoxE/U8aUuLkOyFnQg5jW7iX1Mxazvy1Qn+gMnjXryODDxTnW6EW0Y58ROLM
	 lmucebN5Jl++01QheubPBZ14wkC3T0iDXyy0I9/q12MJhgQH/VHKgSlO9LxKcPsYO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cQ/wU381LQAt8V7SO+y+U1Kt0rZok+vtiFFgE41awYw=;
	b=P2Bzv24oNhmaX5WI4OzajCrB+xgfVNgH9Xfr/w4EbqwFmlCNk4q197MKiXFAIT94x2kp
	 1cgJJai+H/+kYIgIsdrwRzE8S5A7ZzcqNaOaG2SQ8CTnZx/qUqEtq/ChWS3IPj2NhVFTO
	 bKx5aJzBsl44bFOCA8sS+AJjPYwIChXniJtFC56t5bFnndzgdVhw2rOPfzlSqtBxEb/iQ
	 2ktz2No7wIFyYDiWOk1F1xzdoWtIrF5b/01jwibtdV1SsN2Mgd7RPfpzOjpBkPqGaUdNX
	 pzJ03lVI+Fvueqp0YPkeZp0CeKZUUPjTZm3jFE4xZwKyDGetQwgcd6nGVegzvW7tsAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJcT+FQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAA3606A32F
	for <linux-pwm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJcT+FQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B594D1F000D9;
	Sat, 19 Dec 2026 11:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678828;
	bh=cQ/wU381LQAt8V7SO+y+U1Kt0rZok+vtiFFgE41awYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJcT+FQQXT3eM06xEym1bf+aLAzdX0mhRJBptN86fiwePjEY9PrxMsAr+6K2n5mK7
	 vCm7xS1EaeeH2wCyPbS5I+2n5AZhQjzP/9gN1hp3Kf+/kZjKvbMeYPsq5BtiN545Zo
	 UZ55K2GJDxbrkA17Uv+sUjBpOunRu4vzBbMDISp37c5oxTxY8AEEXtUov0dmHY0eP2
	 nGtL1qvDTW3Ca2PsPzLcBbQ01z71piepeszOkMj9swnmB9Jg7s5wQvgbZS3ebeXUgr
	 eIzIyf96MVcFK3q2O4n+hav2DqR5cjNpdO266TXClY2YvRiRay3Pt8xp5XtBl7E/b5
	 vEkv21GcTV+Ow==
Message-ID: <sashiko-outbox-279378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] pwm: Don't read the chip after dropping the
 reference in __pwm_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261219-pwm-v4-1-b4b691da5f67@gmail.com>
References: <20261219-pwm-v4-1-b4b691da5f67@gmail.com>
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
Date: Sat, 19 Dec 2026 11:13:48 +0000

> From: Suyuan Wang <stevewong@hust.edu.cn>
>=20
> __pwm_put() drops the chip reference the consumer took and then reads the
> chip to drop the module reference:
>=20
> 	put_device(&chip->dev);
> 	module_put(chip->owner);
>=20
> If that put_device() drops the last reference, the chip is freed and
> module_put() reads freed memory.
>=20
> Usually it is not the last reference. An open /dev/pwmchipX keeps the
> chip device alive, and a consumer that is linked to the provider with a
> managed device link is unbound before the provider puts the chip.
>=20
> [ ... ]
> Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-pwm-v4-1-b=
4b691da5f67@gmail.com?part=3D1
