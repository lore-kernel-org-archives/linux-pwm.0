Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192900;
	b=Cy/ursf0/4LJBI+1Y9//qOFj5wtiZQMYPsV2s698jS5Sr8kcQ99yn511IKoj43Bl+RcM
	 J0mKZFsVtwdvymgAXokujK39Lucz7DEBq5A/fpiRpHl2kodatBLBcIpJoPMCZLkpDrqFC
	 wS1pSLyr0vxM9YjLkFXtMSJkQ5npUc+jDKGyfvpr/2K5s2WxvXUa6KwhXGwkapahyDoRg
	 oejYdSmE5Xkyd97AxPRGdbod0SBvC1xIQswDbXjpWsYlf391uoQ11zfQZn/DyxH75FqwQ
	 99y29VEkEz2Izwh+/gThCBp3SzBh1HqPoPhBpKpgghgczlBrrmS/y22AuZ4cwbWJuGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5UKyNWGqAoxDbiBX0Za5dLOOnqnsDkMYIzU98LkqfQg=;
	b=UxcaBCHce5zxk9OxEM6SvaY2HpX1OAEbquh7LGp5Mm9VrJqnBxg5egGVj6ymkWoBmv0y
	 tLrmPmvDPWAUWElZfRWQmrZexzk8sHIaPwdHSKNbGNyFq8xiRVw95Iew4v6pEFLBoMg+J
	 iqR6ua0aHajrLZ4xEJR5KoUqzxiujLMszRpO9SU8fMRfnqkCNvZuF3zJkaaMcj5isJT3Y
	 F+raUnab4NYcre8vj8h5Y+jYh6CCh6Oe7R1IIcNeHibQcdQletIDjz+D2QPabBUoIr0Bu
	 iwt1D+Od8Xl/tvlQZ0nEloiLij34a81QbuwhJzPA/YLa8mXYxziT4oOLW98RGHl0uCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II7CeBel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74227606A322
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 10:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II7CeBel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172501F000DB;
	Fri, 25 Dec 2026 10:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192900;
	bh=5UKyNWGqAoxDbiBX0Za5dLOOnqnsDkMYIzU98LkqfQg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=II7CeBelyner55rMJDZjwmRQKcD6neR2aNmm3USu5G3ex2/n1lIr7rWVt9NG9H3Xk
	 LVvM7l975YKBx0OZVAHLNLyuPPTgPPmvFa3TLRgsY+QzEwsEmcECpAg1fIHRtUr3hR
	 aJOM3UU+m7oGKmgxavCh/SgSF5701HW+m43QJ2S0lS1RZTGFYmBEouLkqfEJFqVl0K
	 AmyJx307s/2mm5Zl8QDafDExuCxvyttdBla70PEm4Z9uID4vi068lMAIXW0IVeWl+V
	 pyMzQaHks/HroxF5Oeh63PYSHAg+LZwg1EIGzPCXDeln2lND9SKdifYJnNA3MFTiFt
	 9ex54tTYHJlIQ==
Message-ID: <sashiko-outbox-288152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 0/8] Update designware pwm driver
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, linux-pwm@vger.kernel.org
In-Reply-To: <20261225094204.281-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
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
Date: Fri, 25 Dec 2026 10:01:39 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, 5, and 6: no issues found.
- Patch 3 ("dt-bindings: pwm: dwc: Rename snps,pwm-number to npwm"): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("pwm: dwc: Convert to waveform callbacks"): 2 potential
  issues (2 Medium)
- Patch 7 ("pwm: dwc: Read the channel count from the npwm property"): 1
  potential issue (1 High)
- Patch 8 ("pwm: dwc: Add of/platform support"): 6 potential issues (4
  Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, 7,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094204.281-=
1-dongxuyang@eswincomputing.com
