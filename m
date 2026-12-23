Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065281;
	b=OdMHcIN/VPaXunYB0WTf1XDwGxvu84ALdbwt7rwy3t8x95VMfNjEzIMyVV8EPzbSwFmm
	 4fJ7Xs44ROpuZT1k/lt/+2aCQLHNIC+Tww0NdWY78dZjf9/9D6B8Imz74K2K3YWfKG/bG
	 rOrR8dtSzcYTIOksMTBR55mbfzUOO4CaAvFO9QtQdy74aTDURdQ9DTK9YwnsxNjzmYkVe
	 rQ2xUVmBqy4JceLUuKv09nS+5SHco9hvKADtPbLN1s6kKkRdnw7vQi0vzZ9cFC/lafZia
	 3jLSP8mh3fMbStUj0/M4gRLKygYHoNf34RCAxW6bBeX234rrrsLXxGTU/RX8p8JIopA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FS8K2vZeYf5HrOECleCpxLjfd5k3vry8r0kYbpXA5xE=;
	b=ROircQQidBjUkVsmMyDiYSaWYAmBfCcFGiolbnkhMyS0b7U0nddHb3X37vR+1xbORxU9
	 BacIznIoGU5gBmamy+kBaUy1HlrVC8S7rNC+/qB+TmZD1Ekr+dm0ATzViHMkf9Yy/QhaE
	 WA7Kl81XJvBwEpzK6zKEdHcNgZcIz3dwda9XWQjNjps/F1wongY1J/oSO7TCwouDz8OUq
	 r6+qa1lUZSnVnBdsRQ2+0WeTxvMCrvtag5k/ioKLraYVJ4ZyJE6pUtprWMpFmwQ9ZAco/
	 DV3vo2mNvLjywkDH9o1Er7qkz/lhdVp8CPmpdxCrFsBoZAE01uqAPIuch7j7NFR/y7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbbV9xGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B396606A31A
	for <linux-pwm@vger.kernel.org>; Wed, 23 Dec 2026 22:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbbV9xGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1639F1F000D9;
	Wed, 23 Dec 2026 22:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065281;
	bh=FS8K2vZeYf5HrOECleCpxLjfd5k3vry8r0kYbpXA5xE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CbbV9xGJ6hEtTCoHAbpvNAW6Oc7C0Yffq794GEX/WEyW3ffJC6UqUMpar/cIjg6hh
	 gbArsAvipBGyS+W7ybFViakAG+NUqt7nVLuKVpIxkEJqe5dXwQLZQ3H40bUAIdK4hS
	 2SXrV7r+Rmi5Vbm5IAXIrEmz/8sjH088PVFdVk3eUUSopzy0ZYCkZT8SLyBCZU9qEu
	 FMp5HN9QyHXVE0uuazo6OkU60tw6mYX24dyBnSYV70zQcuDpZXxES3E6Uj3u3eRSg7
	 XwF2yF4yZvqzgF7W2ingH3+/6bFyXVg2NoFIXq16yIqm1EwdDczU10aDoFatJcgkE8
	 bPbR7ExdhTeGw==
Message-ID: <sashiko-outbox-286626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] gpio: mvebu: allow two PWM lines on one GPIO bank
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
References: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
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
Date: Wed, 23 Dec 2026 22:34:40 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("gpio: mvebu: allow two PWM lines on one GPIO bank"): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mvebu-two-=
pwm-per-bank-v1-0-27da9b9166b0@iav.lv
