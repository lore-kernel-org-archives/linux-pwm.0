Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486249;
	b=vCS1CPIRIwUrcZ3qC1fEhbl4dMnNK/q1znZdg+QHPAAeoKNDVw6F4RpoEuMGD4foGCmq
	 yOlSON9F2tttUNvaPniKw3UMEifZI6n9I3f7Q5+NOLfvq5teFglbCFboyOWtEx+rUDsou
	 KWJDXK2jLbscwkfN92LZTrOC119XggFrDgHOMhtO5h7JD97MmriIPUMEMur4ba/yBriQT
	 RLeeFEDkodT1P8urpe1cBej89ZIEr6PSv/tja2O81SNSkZX2ixfVG6eoHLOP4xEifYegg
	 ioPwEEezV4Ns3SKqk2FwUsu/FKchoh473poDYCA5Hroko/6QWW3eexJkhqxjCby8rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WvUmsw1DTk7nLushMbJZFxDgwNt3PEuIm+HpSOZOvgg=;
	b=fJYb26thvhluI2K9mhGeXttDA8P9AVmENBkArYShUo4rQfnsCe9kSswLSgAmGzO6yOSH
	 cEJ/j9tZQYIUOw59UcIh8NqAsnJFYb3zZK4I2i0sV9X2mF2REpd44HJfO1xGo94PfJHEh
	 znTtWaBCDhnKWpd1wdt++sSkMSZOVeCp4KVG4AIeOyBDEkhRxZ2I3Bngy+9FhtAL6BskF
	 baSrcVSIlutQ72NSm7NvovBWIKdSNxrnCS8W+ZhAbSrc1+ONZoT8ZzLaFedvVXV5yqF2O
	 4/6OV1+60LSJ6SgxGuwKg8+TmBNLo/gRFE+igbZNOm962Exy/4/29GGkysqWYZ3GzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkmcLr3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E19606A683
	for <linux-pwm@vger.kernel.org>; Mon, 28 Dec 2026 19:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkmcLr3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29251F000DB;
	Mon, 28 Dec 2026 19:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486249;
	bh=WvUmsw1DTk7nLushMbJZFxDgwNt3PEuIm+HpSOZOvgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gkmcLr3X7lMY6YUeIpcIercH7crbjDxvu1agsTg9gSblsFV5YmeKhAFMJ1mSpiOBp
	 nFK1yAPqMMVku8msv/bTrlYodPKHIceKLYS1iH2foDq1qlyaZGQZVxUPd8GMRYD4on
	 YZar1Vxry44WfvcQU/0kpafjDSGsSS9QevXoXkxx3jWR2wnzCa+13SjlFW9mT/JpuL
	 HWpVX7O82zy/MVHQWbeB/FyGMXszOMHnB1JsZfbdXbhJcigJw0NOljpX7hyxaFYmCP
	 K1WBUm6lOqFqDPTLOm3hO6MeLhmLhL/r214ftxPqwz1MSlbMCqpPFIUM/7yzaS577f
	 gHH0cO+88MqtA==
Message-ID: <sashiko-outbox-290776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] pwm: Factor out pwmchip_unregister() from
 pwmchip_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261228190659.818652-1-sashal@kernel.org>
References: <20261228190659.818652-1-sashal@kernel.org>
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
Date: Mon, 28 Dec 2026 19:30:49 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("pwm: Register the GPIO chip without holding pwm_lock"): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228190659.8186=
52-1-sashal@kernel.org
