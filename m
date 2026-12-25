Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212717;
	b=sgBr6TpDke3WMvVpNCiT9eGMLh0bTkBI/5L7lNiXMEKs6FG2ftGtKkBhyOELHBzj5Zmd
	 JkpiG40QPgWnJqYC4DtoCyLus7+5Jj5ZzIqQE6mWtxtQRQwCyBKBfXNCBnbqkpkaFe4Cf
	 L0ehfPN5C9JdowT7Gl1iwEXZBRKCWE9BESaWtcJdkNSS9nA49CTmT8XIzZbE60MJrkjAl
	 pV85/RHYp8sw+kbAhSQx7iPjyL8vNLCUx00ITCIHf5waQnuY7csVr2+9Vlyd+McGtDdWH
	 iUItno0w9PK1viPGHnkWp7Wi5188LU6cKYw++HxRtlgJDmLsQu8vUwq6DY2kpwvH4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UDTwu6JbLtvdhgxdMu2DmUzRmdRtTpnUXojkhtmTg4Y=;
	b=zgqfUv5DajWzhHXyEwVM9wqpYstTefXGuQKO/oqG6Txb8uz8HC3QlA0Qo2cQSVLGVuXT
	 r5oTAtovfvgPFMo4xeFlzkWUKPRLNDE5GtfDextE87MBvGChuOrRuV3IwYATDbkwM9ydA
	 RkA/WhSYBGH/Fu3Y+ECdv3agqm7JBbLjZLxYq9XfrWuS/XbwQ9AE4+roj557crGKtLbne
	 CNdhImQHSeH6HhVSN9Ol1OE6HTs2903QdygIP5Vg73ynjRtwHd8KGTrKR0oeLYT7ywO7H
	 X5lYW1OstRJRwa9VBWbVqSbYyDqoJbTeMsW6u1BO4XCx8Rtl87NhpnhXWgxsu4Gr5TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am1RoMP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C661E606A31A
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 15:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am1RoMP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E0B1F000DA;
	Fri, 25 Dec 2026 15:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212717;
	bh=UDTwu6JbLtvdhgxdMu2DmUzRmdRtTpnUXojkhtmTg4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=am1RoMP8MJESjYkJrHXWyddaJ+uGwfoYwVaECD1oAigTxhpJX6v0kf5b9INIFaOTI
	 SoihU2A33M46YqHOKovgwNR55iRgpcljR7Qoyp/WHPTl23rMbDbJdugCYCA2zI19px
	 eN+PmTjOevNWwCbSjH3lSV2OCrT9d6jIG+o6k5xfK4vP9v6gGngUOzvlZj67Cdjve9
	 p+/A7ghUNLtKQIeJCmLffMlwnq5hZ9zCKIBPQSDtEMbkcRRaz1ujfPZfxtne+c2IVA
	 4HnHIXWksL8klC0t3Kq/ANbItt1XGGynGJAzvO/63gJltPUV6SwoCcMW/MMIWbn8JA
	 xQnglrpiVpEog==
Message-ID: <sashiko-outbox-288329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] pwm: Don't read the chip after dropping the
 reference in __pwm_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>
References: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>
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
Date: Fri, 25 Dec 2026 15:31:55 +0000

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
>=20
> Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
> Cc: stable@vger.kernel.org
> Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-pwm-v5-1-6=
d77a02b349e@gmail.com?part=3D1
