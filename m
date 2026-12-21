Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851251;
	b=ru0v1oET7MVI8tAP5w64ZiWTl7XpHfCJTQ9HWZN/+ZdO5Qp99yr/jaKGGARflIEcdoh+
	 6q/4oL9pPaiPvY1IL4CcXe9q4p/0tNEwoLOp9zNYrNw7oByHjbnRh93CAhcXktCkWreBl
	 q1BMvYQic9KdkMTA3qXJkZBmel1JJDv7jWJeuxjnn17hLN/nnp7e16zK99UREZ8uXuZM/
	 8nMgXz7ss5IAsbmlK1/Tmi8BZLPfa5F50fUtsYlU9FTOZZITGMu0Q1fYpxo2hoSznqxAb
	 FrgfXK6bzBvb2E0iXCvDL4IkXCHDVZT3yueecC8XpC8OHve1iccOaHMCO2XPFRUy+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JOSXc/IhWXk06O41JMi7oO5U602sKCO/+rj9PLnffGU=;
	b=KrGsMArw7r+nL1h5HmI831kbaE3qC6bphIARFkrwPPmYF2034eJSCIGfT1tyXS3cqCEf
	 Hypi010qr41unU2C/b/RaLvkKVMlWKzP5LYuZf1ZQCo8gazM0vFdufhhiY+u+75r75rZ9
	 GimZtbT4jcmzGDneg/1pHor8CNosDkJDedWCRG2d7Sr2ortBynzD1KWAOIxfi4mgDU8NM
	 6sJl9NJm9IMaOku+WbpqhW9is3DvrX+YbR/Th5UPQSqBxofrrDeSH3t5c14iZ/FXoAujw
	 h0lUuIP67sAAdVul9pVa7qwlzgRV8X/zJL5+ftvSsDIF9X4BYRrhasixE2XouyuYmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxzlBeXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494AF606A31A
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 11:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxzlBeXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13AB01F000D9;
	Mon, 21 Dec 2026 11:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851251;
	bh=JOSXc/IhWXk06O41JMi7oO5U602sKCO/+rj9PLnffGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxzlBeXAFRaXO0UK/5vfk1XL7zheoxh3STQoBs/S2AI6e8YSgIVIHNsOmdiu5jeMH
	 z73wwy062SeJLuG9PwdFB2o5HKCKoGdBNyNy/3qZYHxdniklJiI/rcypESh7AoRHU7
	 r36SRRPvIl46RFlVEmi7s/j6n95SMkF5IcmSxjZFoEWqUI/yeRuP7vPxrGgwtk+PeX
	 XMYS4BZvO9OtomvkfHEHxCOoR4Ie0qHO3LWP+kOrgUpLkxMGKJtfGQWeTMSXe1vi2/
	 bkWV435Smnyo7yZE0d0jE6OAm6YSSB7vmWAag3X5tUHS38KEkIIQtJHyMcwuUhp+8d
	 ykW/ron+4rRVg==
Message-ID: <sashiko-outbox-281520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/3] Add PWM support Amlogic S7 S7D S6
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
References: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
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
Date: Mon, 21 Dec 2026 11:07:30 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-s6-s7-pwm-=
v7-0-44a0e167d1a0@amlogic.com
