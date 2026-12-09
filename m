Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843794;
	b=rBhRtxt6tm0dBjfj6EKqzYMnt32WnGQPgl0lRHxVwi1zaHSn/QRLDsM2ruTip79SSDKX
	 S2c/Jr/pnCFvLdYan3L7jKRvQNQYsIlDAGlg5y1riU+OKlbe77iah0HFnaeiVUPF7sKEy
	 RCAIGBCqMWt+niMc/t0iug/Yc+K3dynM3r3GmbZeT565g+47hgp65gG281ar9fJ6xIszT
	 Er1LFcyPJ5eewrbSgnuLTpbul5KqunatIRTG0/Uy0hhhMziXaKOUEeVARykhPtFIy/P+5
	 jpC7oiWTK+9Oy4IXIsPuHNlVY5hNNecv6qpDsoAazDtvPnAtes/UKHK50LjBnxFSBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ksbzAJkNh72tYc91OdyAAfdsXl10T1bHjmCmXsxMKOA=;
	b=HaUdsZGbynfoluuzLhPqGY5swkJn3zpA0+if5u1JIQxMZ3YqiTplyrTngV/q2TiQju2V
	 dKP98fGJ5uVQcNSP0D47FK9Z0eyehbAuNAsmytPn+u/RllD2s9MTMMc+T85tLdBb0RFEI
	 Og99z32l4W0QmgGorqGE+ND5DcmTy6DWhf3rCbkDMhIdGVXABUSUsvsycItjE9MnVVmHX
	 HwhfiDKM7OPrQ6BAUjCXetbeGlpcfSlXXprUDG/yLfTJ6gQYtMivEjMtam5w8DRvT5D2y
	 ckes/x7DsScLaNRjkTGpn/jscpw+xezbr3HcJmAf5pPl9i4Lrk9WK+uk1OJQTG2f7XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pt+zgOuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDEA606A31A
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 19:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pt+zgOuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E9B1F0092B;
	Wed,  9 Dec 2026 19:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843793;
	bh=ksbzAJkNh72tYc91OdyAAfdsXl10T1bHjmCmXsxMKOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pt+zgOuDz4sDfLDtljRBbIfNpKgqOuCnRNPGkQ8Ar7+h3cuR3kiU0BFKEGqR2OyR3
	 33AxBUCxfccN8R1OOEn3LJliOyCDTxVxtjikEfyp6axLwGI/Inm3awWhlt/j36+eCl
	 jlrl57NCYoCgpyp61xy0oD+8nWFPyZZ802Z//ypNLy33DgUG6aONsWSJG/rp5o9fdu
	 iQYxYkp4eP2NBjwd23DVe60uFOknJh68NjLDQhBQPa38Y8+BJjTenV4GyaSGUj0Q20
	 JoBXvJkWaDbYiDgZWNTnwIujAtwfnvSMQWunzKqCMm674s2AYg3Ygxg+RGQRUDceX1
	 +bi5W4aESLKhQ==
Message-ID: <sashiko-outbox-259434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/5] Clk improvements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Almeida" <daniel.almeida@collabora.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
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
Date: Wed, 09 Dec 2026 19:16:33 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("rust: clk: use the type-state pattern"): 1 potential issue
  (1 Low)
- Patch 5 ("rust: clk: add `ExclusiveClk`"): 1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-clk-type-s=
tate-v7-0-98ad23e9dc4d@collabora.com
