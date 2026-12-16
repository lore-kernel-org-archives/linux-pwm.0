Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434124;
	b=yWsUkFC0rAsO2ePy5VuWu3azIK9li7hfyp3ijs0VGev020t9RPtAT8gp29rfxVUXOhDY
	 ZDyBKfsaXIfKZoDUyfV3o71fOf5ED296T4td7CgKdWgW8PkVUYtyBVh/6u6dspk/JcWOt
	 Q8POH2pJdR1CUKb6ccg+b3jhugH9C3yirXojJGv//3L+PvobKOV79Mt/Aht/ed8CXiO//
	 fFHnYW+6ZNkPb+VZhgTcCvu9MfRRM1D0IQrbNtB7AHz8figEoUI1xD1diMYKw+Watg+OI
	 /R1BniJUd0aKUIF4F+Psz6LnhSFYZeJBOOwo+FcOs05dkMyaW8XCZ8/dMjWX6wz/Qww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QRTzZ4q/nBKdeKs5/wd4t1WVelWK3W0K2Py785V4/pA=;
	b=5A8s9+5iu9eUrvLE6YWQbxv4D4rK55gtOWKzVs1h3uzlour2NL38rI2W2OlLaw9DImJf
	 UNdsqBHllNEz2hOIITIxhV7Ku84dqQ3kpW8/zelhDZeMHVC0wQWvXeqFcBm7pG2VHrR6Z
	 apfQ+MIl0Coo/SXXJ1Ld6NQR2GKPqhI0HfD37uWeZ1TfhQw2NirSB38gzoZo3UmRPnh/c
	 2UPbRgb8p6WGUJJV8VCW5G0cDdkNGfjcFSaQKLL6lUxa2tcViyuJf4rmUAcwgUw627kS/
	 h85eSCHPkO4raxZqOoyXilpkmJBU80xxd1nljFDa0U79nkzEcrs/Iu67eCzQi+s3E9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFg9JO5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147AF606A322;
	Wed, 16 Dec 2026 15:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFg9JO5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08D5C1F00936;
	Wed, 16 Dec 2026 15:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434123;
	bh=QRTzZ4q/nBKdeKs5/wd4t1WVelWK3W0K2Py785V4/pA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AFg9JO5ud0mfx2698ObQBcaX/7qt/NwtflJxQM6KqGmM5/L8vHUvOkq21ocIKk/Sw
	 91tQSSxxHQnY7/xff59OWSZdX7UqEsXloRGsCTwI6jzTRi3nR6Lv/LRcNWyAtYs/HV
	 Dg5qY7pGe6WwhPCrjyMMdGwr6oz2y7482ZkW/EqnQ9mEFVHFesy/gUmCljNvvZSdq6
	 pJRpKzoK4wBaZ4amXjGFRzj6isvhaWbf1YdQhae5oi8AWeT+WVmbOkKntki++tWszK
	 2pgfr0gTUu1PFCxGI3F3Z5jQIeIQVcT7iUqvp3aBKjD9bMXu0XWt/+gMcidO3dHDRj
	 jvXKLBgqVBQPg==
Date: Wed, 16 Dec 2026 15:15:16 +0000
From: Lee Jones <lee@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Andrew Davis <afd@ti.com>,
	Ezequiel Garcia <ezequiel.garcia@imgtec.com>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Grant Erickson <marathon96@gmail.com>, imx@lists.linux.dev,
	Joachim Eastwood <manabian@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-pwm@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	NeilBrown <neil@brown.name>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: Re: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Message-ID: <20261216151516.GS87716@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
 <ayJ_Nt2-GykWCyDI@monoceros>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayJ_Nt2-GykWCyDI@monoceros>

On Wed, 16 Dec 2026, Uwe Kleine-König wrote:

> Hello,
> 
> On Thu, Dec 10, 2026 at 08:10:42PM +0000, Lee Jones wrote:
> > Lee Jones (5):
> >   pwm: mxs: Return early when disabling and fix error-path clock leak
> >   pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
> >   pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
> >   pwm: tiehrpwm: Enable runtime PM before registering PWM chip
> >   pwm: img: Unregister PWM chip before disabling runtime PM and clocks
> 
> Applied patches #1-#4. #5 has feedback by Sashiko which (I think)
> contains a valid concern. As noted separately I dropped the stable tag
> on two of the patches, please disagree in reply to there if applicable.

No problem from me.  Thanks.

-- 
Lee Jones
