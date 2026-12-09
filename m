Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794620;
	b=EmNEa2gW0MiYCoMXtyNGnRiIWJKl7jiYVF4+ZC1WNkoM1p0xp8cOR2S+hedwS0d9yKt+
	 jQvCWMuBsYXiF1Wzu+MNNXrV6hBUkYLbC8pNpdorad7wTxDAWEze7TyEJo40UBpIBN9k7
	 8Vu8tUHyDFqpTW5DzM3s67LdZH3SGMEISH5dJjh7eXSotWGMcEWqzZQM/B2Tr2/b+O3Ie
	 ax+5dAKP2bCtWy8kyKC842m/D+w2BUq+dBOJZfn+KboyTq1WAr4j+764J4ZfZb21FGRxj
	 WLjbs/3U3zczP+mx6KR/elOVZgdzeS3usIZ+0t9AhQ4ddLFLU8K+h8s8JRnxpZ3aJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j8dPKhTCqaTqTm6AloKvAAcWyTdSkAISOZdF7Ikxpqc=;
	b=EcHckNFGmJu5BzA3QyAGORY3PIBascf07frMWpk826rq/jGL2iQ1ofPm2f1CYxNosNoz
	 PXgtYJMKyx0Ez2mDdI+9AMA0vrbgMw8OreCodkWgGoGDh5EALtt/QxKbc2hlrjr/nqbOO
	 Qo/PEZI0s+2QXmDYgtJm8CFXaPWAjxwGNoyMX0ddGlvC1rCUGMvNs41ccmW66WmsxI7Iv
	 ZFBABAcXdPhWRBy6o9uDeK278qzzys6JIMalXaUqbZ2DbI3DiOFqaTfeVw0DC6phxXau9
	 SwnVfo77L4QtjjF3SQm3PeOd7czHTTofX91t+CJHcdWTP9PQM6ceux27iUoiCl2wsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBoN7EHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97889606A31D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 05:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBoN7EHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62DE11F00936;
	Wed,  9 Dec 2026 05:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796794620;
	bh=j8dPKhTCqaTqTm6AloKvAAcWyTdSkAISOZdF7Ikxpqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hBoN7EHJEIzFJFAreiuEmGUMlcc89yoVe0y8ZhHhepTweVLiWbNkEFEi93xNGVcav
	 0KLBnyzZPcfMKNYXs1kuQ47/3qnnRRkHqYl9D7uYgPYwAi86Wr8+EmGu/RvnM4jhdP
	 pTkwId3d5meOls9F55wrlnw7st1JEG2D4eVA7YK9ciuZFZEDJDG1tCYoLD/KVVuCIs
	 Qod6NVTHp1uDvqE0hfQDWzE4fKmOl4IQzhtnGFHJBNvPIEZgHn7xcisN4I5QovAGDG
	 gxkgvkMV1Q/v+YY03cU1p0HfFQbcPgAvQuWPfqLppfZuYS2csGLEl96t21bzSsuzwk
	 MbcXZlWINkvbw==
Message-ID: <sashiko-outbox-258077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] Add PWM support for Cadence TTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Meher Thanmaiee" <meherthanmaiee.vanukuri@amd.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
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
Date: Wed, 09 Dec 2026 05:37:00 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 1: no issues found.
- Patch 2 ("clocksource: timer-cadence-ttc: Allow deferred probing"): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("clocksource: timer-cadence-ttc: Refactor common TTC..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("pwm: cadence: Add TTC PWM driver"): 6 potential issues (6
  Medium)
- Patch 5 ("clocksource: timer-cadence-ttc: Add PWM auxiliary-de..."): 4
  potential issues (2 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 2-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cadence-tt=
c-pwm-v2-0-824c712006e4@amd.com
