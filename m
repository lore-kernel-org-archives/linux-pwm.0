Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934409;
	b=tcrRvPG7k2SQCBJAUJ+MRJq+JNPFjy8ot2cUfv/M0XUyWQuWW6QuO+zRfd2+rcsouhWL
	 rGeyfXruwmZA090uo1dPZIlqZxTTGQV0dWEL7BA2UtfX/XdhGW3gyHHul2EAu0ARezqHg
	 IQJYzlnNa2S9EUZ74TlZF6zWQLQMkyX3ND57gVCUP76VFb+Mk1B65JNGUYGOG76lofs3X
	 JREJgtqewWTALB9WNm3Zcc9mXB1HcLk9jLUs3HT8cZvi2vX7uwkJqfejpo5XUa+ovGF9D
	 ibLAkRf1mnE/VmGNp/PMT+nqtsei7bArpQrEmwvJDNTG26j9ecpSYdJ7kRBueHqYGkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UXa8Zyv2lWwLiQiJEJ8qSumANaw2iy/Sk7dtcKQg+/k=;
	b=kC743o0pWpE7esLK8LbQy2jwQZakN5SBopX7XtOwQMgcn6YaiYYEA4Emj4pyPbASaTdM
	 heHRaTxPiHvwR4NoX72Ddbi3K4SA+SaTI+DWM3CX/JePrFeuNGCp9AR2xALFoj+DNMWZb
	 +J+0MKbljuoT2Yua2pO8a8Y1BrZd7vD2wEaz/8WmzKrjAV0srvRMOXVr+V9d0FSaIddC2
	 h8nRftIcjYL+1hdIfT2XQ7loztUGVx9WBuJXXmg4fIVkQkRnEZ6yBmEFjxeSuaNuvhi5L
	 kxdJMnw1Gn3IVTMK+VSBfq24ZnCRjF2PkPqaTzx1R9x6hHFCixe7CC1RrDY9KGRJ8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cq3J2cIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1005606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 20:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cq3J2cIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750E61F00936;
	Thu, 10 Dec 2026 20:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934408;
	bh=UXa8Zyv2lWwLiQiJEJ8qSumANaw2iy/Sk7dtcKQg+/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cq3J2cIOJj6uRYEAqS5MVdKX6otgmU6unRyNDlKK2t6bocXPAMaZLZj5j5v53sQYW
	 xExSTA0iQ2dilNSCgWjU1ffHfgblZqys/Re6EQFKA92/8PrGqMaoopRy64FL6DvHuw
	 By/jgTwWMa46l7ZkeXh3oQI6mOD7oEH206A9IXX6pS7BlGS/59DbdUIe1Eh55AUHeX
	 ZEVE7zOuf2GdC5n5onwg0mXxs1JKgZmrX16z3AP7OMiWzQKIv5BxBTs1zKg0Nzuq9G
	 jToiYz9SoGgqVCODZcnqcBEq/OxISjtxeK7+Av6ZuSx0KfeeDbZ1iiwFmxpPOydEfy
	 XmHzRsAmFtriQ==
Message-ID: <sashiko-outbox-262026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:26:48 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("pwm: img: Unregister PWM chip before disabling runti..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201114.3564=
859-1-lee@kernel.org
