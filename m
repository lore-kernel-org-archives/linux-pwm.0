Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346571;
	b=xi1BjKu3NEDhfNp2cTKWrU0po0shHYrNvun+uvBzO+Z63VawsE3TmGYf/QRYE/ELaD1d
	 m4Ah27LcBHO61Tat1bGupiqiZSdLh1VUDoXhdLpdF1+Zc4Yh2Cq1x7/VGZcuYzyQ41qeZ
	 XncYEZ/kIUKlq0DddCBDoQkZTQoH4kOajbcZ7hFk22EklHnDiA+7tIKQELXASapiiW4xa
	 v+AnJP2MsWunxFF1NOY4Nfqc0N0l5CUqNxb66RTJYdvZxLMgr49FRPFjlObCJjxPvA8RU
	 bVT3KA7e4jCGKsF6o/8W8X3xiuEcFiYxfTQAveL5qbCG8D9omETPII7Fn/cZqu7krRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a50ofPHWY5X3rlNbbRsJzFTluJkH9Rc0O2MenrGfLvQ=;
	b=VEfhLQTTibXT8g/1my+XJ5QNvK73r/bN5pZGoCgKBTi27bfvRBeKBc8ASC7p50iNSAX5
	 ywaHaZr05E5NokigwpoU6V7PuxUPMFbXJUxlBA9ZG+Xz0+FYIwZZ3Xo/eTtAqEiW6Hfv+
	 D/Tj6Bw4QRm5rZqAeHe28puuznDnCvVAciZPAQL9Mqg87IVXOZ6CPrGCiVEOBB4tDrGJb
	 faKBET7FItoB519MbA6fw1bohNwVQt3yLNAXjUI3wAsG/p05eAh6uUutdD6fxwrscX27R
	 /dsH0raT/C5iuNpMIH1Tf5AFYyDhtic6nsvhLuIMVu6X6cCkVSf6k/FIGwGmykxLITg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PR+/xVOE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5139606A329
	for <linux-pwm@vger.kernel.org>; Tue, 15 Dec 2026 14:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR+/xVOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377C51F01567;
	Tue, 15 Dec 2026 14:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346571;
	bh=a50ofPHWY5X3rlNbbRsJzFTluJkH9Rc0O2MenrGfLvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PR+/xVOEDzxm+kSWDxjpVuOyHi0ReHqvV9xzV+dY3KjXZWGGhcwuHzVKn27b4YUAs
	 aRkt88v34QSOLapGJL3lI8r7ECiNkamIJ91ezNrAnqxpJeZIrrR/6D9JGzlbmyhn8o
	 yw2FbqmVNBX+wZVtDWZZhi7RRU3v4PAGN6IVX7zfpL3sEjvEdE6A8utKfnFL2O0faR
	 KoGsS34aeftDf7IDTlQlHHABk6dqa28StYyA0JfvlkS0UIwrPDPJbS4YmQghZECdUs
	 j5KGN6+/pUL5RbOfhY/Jc9PNaFrVyZgGo/c7TjWaBXFJOzrImCkHASleft5sVBtWHE
	 Tw261Fq99C7MQ==
Message-ID: <sashiko-outbox-270897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] Add T7 PWM bus clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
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
Date: Tue, 15 Dec 2026 14:56:10 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to P..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-add-t7-sys=
-pwm-clk-v6-0-1424cd414ba5@aliel.fr
