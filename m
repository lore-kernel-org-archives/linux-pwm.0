Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904042;
	b=xagIlm9cMbgyQ+Qw6Lrb0NCeNH//SwjpY988KeEtmWfXTh92MG9oHPvZggAOp6dtcoRu
	 CNURrVohV3ck+DdzGtGV/kdu1Nk5E974v3Es8NXOWcPtCwrWTEXXtGVmG/+15lRQpsvOa
	 lBbsGRLm2//3BpCi8+D+PyuWHO5CTA6WGduKMm9J1SeVIisE0PHLN/IkpkZdzTiOk9gb1
	 yzBSSj0Oz9F9iJLNwve7AfWMZhLepE4gsicj8zpMPFhW/G9ClIsPCqNxP366qqZMQToqi
	 2x1L1aHMWazTCazt+5iXw8/ZvnSfB845uwMhaLJgUF2gTyKEnpwEgKP57uQi7f1yYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904042;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hhvNY1YQ5kqRcGBIKGgsMCUUc+Qztnqq/di9si8skKU=;
	b=XpTnVr2Gdv8+Q9//74VdvG/RVI27ullo9OAZa5HKkLbXdt1/8SYtNGNd0MTUWX7o3lwh
	 yFg0lYS6f9iyJ/LpZR9UAS7ZbOAfnD8ISgczv2H/HXD2bXDw37jagAUNOH30QhVjZEwBX
	 yhiWZLNZlYhg2oS5HRVDuY5np+AUBkvny/KliHS9onet8+v4tABNR0JgKpnu7U3UFQK6E
	 zc3HpqMWHLW/oVX+ErV0Sr9e5bd2Y+gWz2FGh9By9JCsVjpusfmfTZq8THczX0tA8xC1S
	 IkVLOuDeiVmgjAYZ6xePUbfJ1dKhtwGA9urJR9akehOt3IF6rdQroiurVaidWXWUnHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abutCSG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14B6606A337;
	Tue, 22 Dec 2026 01:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abutCSG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE9C1F000DA;
	Tue, 22 Dec 2026 01:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904042;
	bh=hhvNY1YQ5kqRcGBIKGgsMCUUc+Qztnqq/di9si8skKU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=abutCSG2uba7OoDWxfSeumMfRLH/6/VnvMp0yZJC2qlSdNzRpSUAzGaLc/9lWtjHd
	 gYoRWV3xYjHwAVtzKlk5G/NpV+FlJhO8ic9qWx0tnY2360Djv5+ps+O+kX21tldO8q
	 mfv1mD+8ycwyVIaQIdsSRC2pH1+em9sTE210UYLgeJpEp36/xo1yhQtBPa3jK7E5xX
	 FbilJuQEWdu19MECwEi3zWGyKlnFLIFU/YQ/rNu2UDy9FSO6PGJfxvb/d6J660vzW6
	 xW4QGlAAdoMNSa8euIYH3bkgcTzwxo/jCS9kfKllWSQxysx78k0eohVR654Hze6hUe
	 o2+DYw/KMvE8g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAF03809A0D;
	Tue, 22 Dec 2026 01:47:22 +0000 (UTC)
Subject: Re: [GIT PULL] pwm: Changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayWTepvgCSNXp8WF@monoceros>
References: <ayWTepvgCSNXp8WF@monoceros>
X-PR-Tracked-List-Id: <linux-pwm.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayWTepvgCSNXp8WF@monoceros>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git tags/pwm/for-7.5-rc1
X-PR-Tracked-Commit-Id: ec556da6a372f7799edc2053a39a5c9f5ba790b2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 25170edf850c5e771ef05c5625ea5cc5be390db0
Message-Id: <179790404101.524093.15660072498662448540.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:47:21 +0000
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 21:33:58 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git tags/pwm/for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/25170edf850c5e771ef05c5625ea5cc5be390db0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
