Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186117;
	b=TylmkUfRpXmClkbLaLoqq0B1Yx6LNOV77Hml/REnci/72fWreXakWHkqkzfzROM1Oj/M
	 lrGqM3nLlEQvmnwAixicOw0miKr0glrhEGYNxYyyUCnekN5C3LbPgRWGITQ4bovWUZg02
	 sF3FJi3q6Oc8wvqtmgYBNg4Nsyt2j/eEaQc8+GvHxds3YzUa0EiLrOPl/c0rzy8i2FRbl
	 sGQF+ioUlkJ90/y9cQ+TIxTyy/XvjOsll4C7Ot9ByfyPCI/epYxSgEQPFK8Ws7y4+aBcT
	 MyVKzmkcZJyzwdxY1FBbL55MsHP7ELSqmaJDA2MhB7MnUhW+Xj8FRTaWlNCtg/ug6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5xapV8NcpQSV5Uhg3Q4hy+u7cqABJL7hBZY/DsHB4Ts=;
	b=Z1d9JmiFZdlpDqUv44bYDKGrMHTg/VxOXHMNUULcCVJA6q+3FbQV7NI2lKWEdZjk75hi
	 AiVKcNftRBI1EYUmPiTvSmvTUBshNxnrstAWUdmLEx9vHXwLLr+l3kYAhIt4C/1Q6P+Hk
	 Mz3fvQGsH4zC113czIUorXyv9/xEI6eWL91hUJAfonIjRXQCzucI6UjFYiTV/UEMnljXk
	 mmCiy2I7qGT9IKAW2KD0ZiNLXP2Bvm+f/aYG/+FM/8MbE94RSkejXYfLHzwJFRzqM2SQb
	 7ZKjhkKeaqdTRkWpMLJcJw9HR8FWgNw5kushXj0bNmAyyBJ583rApxAbaRuXf50joTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AREYuw8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE93D606A323;
	Fri, 25 Dec 2026 08:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AREYuw8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DDD1F000D9;
	Fri, 25 Dec 2026 08:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186117;
	bh=5xapV8NcpQSV5Uhg3Q4hy+u7cqABJL7hBZY/DsHB4Ts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AREYuw8vTnC10Qx76PvzDDNl299iSIBeuOP95LRWdyFyebrqNtmS7I9bjxhpE9Ari
	 /BcCYYr4SINUyVD0mILFPam2Te0pKXP34K/cj5vYW9NMx2Wz8HkCE7AIwLVXFREWIX
	 Wcop/wViFpB2YHN0cdZt397l/xV7l7HuYzdWct2N5huzhmcKQbhWDk5WZ0/B42fb7z
	 UraMXxRGqpU98DRLmR+omWr0Ev+I9dztKwqh8FT85RB2EJ7hjo5S6mgytih8TUYWpN
	 DpQnvvQEfOeG6UCrEbTxEVO5N0bD0VsOPMQFbITPvi2zRfpjiSJt6BJrrOqitV5n2Z
	 ZhX7hyyIOXKWQ==
Message-ID: <sashiko-outbox-288046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] leds: leds-qcom-lpg: Add several fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 08:08:36 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com
