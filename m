Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805458;
	b=Uw2+aP/pgCnQdUmNjZ9TWIIxliqwA1waQnFtNdD/wUYw877ghlySGh2OBcwGpQDhqC4Z
	 zInAMrfHl7OH7nIWYJRPM4JSf3hWz6PKaF9A7AKqOCAzrs1wVAQx92yCDBtNcBI6Assij
	 4JtrwVUK4mEF7eCW/GDX0m4EYncBN4nNPgeQW73K2JHsjtwH7VFjW2VZRNcbZl8GxqyHS
	 2kUM3FHyva3juoIEM08zoCcuioj0DiiMN4TBADDWKgKKYEuDartIP3O1n4WIgF0ieuntu
	 BK2D/b4YlcN9WWZfSe0YG83Z/5so0LmUHFJsi+VIOFGQoeLWArN+m/+nxgOxR1V8AoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h975s8+O1Ab4vZNktn6jTyaELdOK2cU4whE9TdhZ6NI=;
	b=KsXd6f6LRWe1WaYbFZYQGgLWSRoD75hYP4NCZ3M9QQFHupEsKmmjYrPK/k36lu4SYAmw
	 Q3bFgRTTQmys6eqt8kHW2UjJtIqhMQKbb+3crNSF7dGJIRzZWrmFHZIYbFrB4OgKtU80H
	 bM9KM4M6J23nkvHs27ieL22g9MuEUmrcSbv+HbZVhBiMMMV1CZdJ+1wKOtGMOtGtgbfRA
	 rQx7sO7AIyBsD+VTNO+EHBgJpaqHeGkA5gTdKPvBqxMl5+I18DtsZiI0EI2s3rAEk8rkr
	 rm3lV8dCXU5CwyZ5sBt3Auwvu/A6HDyD7Tfahs9I1L0Drnz1gEyZ2n/O7zp46mf8o4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f8/henSH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF8A606A31A
	for <linux-pwm@vger.kernel.org>; Sun, 20 Dec 2026 22:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8/henSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5DFE1F000D9;
	Sun, 20 Dec 2026 22:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797805457;
	bh=h975s8+O1Ab4vZNktn6jTyaELdOK2cU4whE9TdhZ6NI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8/henSHJ9t/FryBDs6XQQlUTRKnS1Ppbs2ALSASc+Ig5+sKsGHh49VhfT8cOvN/L
	 8/BRFWG1aG43thRw0twLcYIEVWpE/kvVkaitE0LMMVl0l0GlvKEGij9NaTQBDBfaPv
	 D6lHEr7lKb3HMG//dSpJOECthcEKaqYIM9JN1ag2Kpbsr0MSrvNzmXnesM40s3A9W1
	 02lgpUkh2KUbN8MU5xouUk1ywgUjwP9b8E82b9IilcOcXjpCkTWjgVMukrGT7La7ig
	 TQYkKvFY+KNMEwb726epsYhirQTbT1Dat1j/L3s8YD8UysjP4mIbZxk3MSCy3oQ07Y
	 gkoAEVTJLUSxQ==
Message-ID: <sashiko-outbox-280682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0ZXVzeiBUcnplc2nFhHNraQ==?= <matjss3346@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261220221714.982616-1-matjss3346@gmail.com>
References: <20261220221714.982616-1-matjss3346@gmail.com>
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
Date: Sun, 20 Dec 2026 22:24:17 +0000

> pwm_samsung_apply() stops a running channel before it changes the
> polarity, but then decides whether to start it again by the old state,
> pwm->state.enabled, which still says that it runs. So the counter stays
> stopped while the PWM core reports the PWM as enabled, and the output
> holds a constant level until the PWM is disabled and enabled again.
>=20
> Start the channel when it was stopped for the polarity change.
>=20
> $An AI assistant (Claude) helped to find the bug, write the patch and
> test it.
>=20
> Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
> Signed-off-by: Mateusz Trzesi=C5=84ski <matjss3346@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220221714.9826=
16-1-matjss3346@gmail.com?part=3D1
