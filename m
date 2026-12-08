Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698699;
	b=BTvHg0xOnEWiazFQs4o0HwkC9hLz0BkJHnhX714O+wasJifS2fjOQQSY8eXZzmJdBM8b
	 ODskicMCFfAx4fShyKZsB+q+qABQewKByBDIlSCim3piLk4ngaO88cWcp78dn+BeKs33N
	 1S8mOmzOCO305P61hjKKnabAyMLbzacXPfCL0XK8p6YiAtGznUb1hL8inb7mVwinc/XJ0
	 sJ/fyYNBbrHH21zJlKKuGT/U4CAGdHzlGau15F9LIBkFIWraED+uVvx2yjPDjGcqbW1Lb
	 pGZcQ+qeFndR5nOCqGd4VlbrpUvyKb3VEpQ+UzQ+WAPRHgG5Pj2VDG1iF7PyVGNuAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h176NfxjNpNUaoA/NnOeLb0wY3hdMFIQBWHRnZaHwjk=;
	b=d2HUs78V3tQgY+DE4Ggvbst6k2LJ9jQOQnLK9mtOMUy/ZR45G6I/Zif+FPu7AfRlEUcB
	 yPYCig5WttkJVODOw3dvhV6mtpOLW7H7QlFawhUPOy8VEDT8CpakxB72N1/wTvMasqNkr
	 jY3pi/AsfRHUbPTxl5RQbgXmJTM//m7feOW+0KNL1JVuvf1fHbOpu4CtpZx9Ez551BEhn
	 sfLYBVIG67GGGEbjQia4jDdfXCipc++r2Kyz51Vxm6i1CPtkGGqJjlGe82bozRQX34JkJ
	 Mw28CQ/TFq1wfxRQZqiCq2Y1HegezgafEpsXOWAMvx7oFJWtWLgw6AP6HDzOUyW4ZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkhzykFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8AE606A32F
	for <linux-pwm@vger.kernel.org>; Tue,  8 Dec 2026 02:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkhzykFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693681F0092B;
	Tue,  8 Dec 2026 02:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698699;
	bh=h176NfxjNpNUaoA/NnOeLb0wY3hdMFIQBWHRnZaHwjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkhzykFhjYHQjn8WsnLBK+H32UCTvam/K4UsavroMpjCKKLD4sVhvToF2uwNLbsam
	 DAvqijErvcdlzVZK+nf+W4jSgF/oQx07yZn20IlG4tMzvLSXsf5cS2xKbmLseCEwbV
	 wSHXbi1o2kbia+eaxRSkTY5104WnU3SI/qs2AnZRga4h7SI8Pg/SPyaoSOdPKwhAVV
	 XcgluRxda5iivXfJlJ1N0FD5kys9erRLqSHOBSIl4aX+br2j3DKItc+EP8lgeult32
	 O4VEOUCJoVflgusnPqw3UOxHzPLozZ4JkKeCjx7qG1/LOUHx7mf+gRywn15x+ixK+Z
	 aPjmndrc1M4iw==
Message-ID: <sashiko-outbox-255666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v25 0/2] Add OpenCores PTC PWM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hal Feng" <hal.feng@starfivetech.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261208024320.3435-1-hal.feng@starfivetech.com>
References: <20261208024320.3435-1-hal.feng@starfivetech.com>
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
Date: Tue, 08 Dec 2026 02:58:19 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("pwm: Add OpenCores PTC PWM driver"): 1 potential issue (1
  Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024320.3435=
-1-hal.feng@starfivetech.com
