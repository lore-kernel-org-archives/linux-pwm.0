Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=ri8s7+IeuY1Islbwo/RXzCVnOf4Hh5EX1Wkg/YP5DRgpgb6vszQVpz5YJBXDFJCZCcPk
	 OqZkz65yl3gbUyQ0l7JRjCG1EFcejTKWmlvMWjrtPc/stZRV521rh9MxFr4cgnjFKIa8e
	 QfMCxJry6UrDVCeXcFvj05/HWESDKV5DavnoKspwL7G2Vxd/tGZqcFqR6/jLvlMXS2kEK
	 dKJLi8GAHJRlccCalI2zTSVOb0WK2duwzLVXStne/pfpIR8R2d3tnG3hc1TQAIs2+WpCn
	 gQ4U/aU6mLYLgDt4Gy73oyz6OraZblrY5+Rde2siwrm2Htnoja/kwgMM9LJ/hs2o1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i+Frg3n5YP20HJg+vsFbBKpFFOG8hX/BM2ab9WAQHZw=;
	b=SfyR3ParvA2CuhKbo7hOsNM/dD83U3TVxpVaiIJjk4PUfVuzJegGiPu+7W2BxmGKUQem
	 rmOldNhFddH5UISJdg+9zVgpXnj6gGIb2SgAC2uUBqfYHe89oitBtzdrB5DQ8AvHg+Gxu
	 CoeMHtUDYeWPVvDyodUbaPm5G33Hc93sQhcjeWoJoV0LR8igG9sDCvBGpMwEcMoZpRtTT
	 XKTha93TbaM3vjw1Nd5T8zssbxcnwDpCyvpOTEeR1MuY7BuhFnDemEO2q6NxyBWsDoseJ
	 7aw8Fgg1mDAYp5ywQPZFHqWQ3cXTmDsuek+vvgTOx9SGWJpdnUwIhC/BB6Lh6GQlCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQjB+ypw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6CA606A686
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQjB+ypw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52B31F00925;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=i+Frg3n5YP20HJg+vsFbBKpFFOG8hX/BM2ab9WAQHZw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HQjB+ypwGVdgZ4x7c3JUihYQ3ahm36pCxOQZdd0G7Cs1BftJ0CpcEo0eBs2PlncCy
	 4vEPIamlXUkdcQRUnRrt85OkwLauO8IKpC42mErX8LEcdb/57/t/aphAAHswiuPKyJ
	 bVKoGVO75FHnmb3TF93S3aQb8PcygP+b/Ldp1fg0hpAS8VNojAqduOpV7/Xsyu11xi
	 JkdJ5MplfIHGuBHKgxH9FxpxPV7tMRnVFZtF2JQnWjJxO6x6BDgKJGnvf6klJ4tpdY
	 hB0q/bHuOm2PfzZed2baMBfkAFOCJiPxwXf0ZCI27pCGUZPQuH5ecYtR8x9iaWF7Yy
	 4JaCvi/r9XlvA==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	linux-pwm@vger.kernel.org
Subject: Re: [PATCH] pwm: tiecap: Handle runtime resume errors before
 register access
Message-ID: <20261130-hyena-of-eternal-courage-ffca5c@quoll>
References: <179598033893.2.5216737719766013303.pattern-ext-092.13@gmail.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033893.2.5216737719766013303.pattern-ext-092.13@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> A disabled eCAP PWM can runtime-suspend after configuration drops its
> temporary PM reference. On AM625 BeaglePlay, the TI SCI power domain can
> fail to power back on when the driver enables the PWM. The enable helper
> ignores the resume error and attempts to access ECCTL2. If these accesses
> complete, the PWM core caches the requested enabled state despite the
> failed resume.
> 
> Validate the period for enabled requests before touching hardware.
> Acquire a runtime PM reference in ecap_pwm_apply() before the first
> register access when starting from a disabled state. Propagate a resume
> error with the usage count unchanged. Reuse the running reference across
> polarity changes and release the reference after the last register access
> if the PWM ends up disabled.
> 
> Verification
> covered static call-path review, git diff --check, checkpatch, and ARM64
> driver object builds with CONFIG_PM=y and CONFIG_PM=n. Runtime and
> hardware reproduction was not performed.
> 
> Fixes: 8e0cb05b3b75 ("pwm: pwm-tiecap: PWM driver support for ECAP APWM")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/pwm/pwm-tiecap.c | 71 ++++++++++++++++------------------------
>  1 file changed, 28 insertions(+), 43 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




