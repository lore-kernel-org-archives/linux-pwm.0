Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590913;
	b=aAZURbTNVRNWyi0UIK5OIKJlPVsFflt9uCLi/WL8h3q+SL0ToxGoqvSm75KI/UlkKvuy
	 LYisMBd8+cxrq3fzmwAp+jW1f4OASfa36HKXnLypIGRWDq+1hqGOnvGj1cIlF/LnAgFLL
	 fMp2SZ16NnDqnSntt989kxtjN0VKbLJiIP/MylD/eDvZ/t3E9k+sjlHJvpNv7MdKFqy7e
	 0XYuYQOwXFLvp/DrbJN41S2YrVD2yHCVgRQlsT6NTXWUcQkHMT8XaTsIpPc53pp+bDWS0
	 4P8lTkMxUvDAVwKJ5HWKCcljp0ecV1pXPOa02bAAkYQO4wq73eeMs3blyTx9AMy3AOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UV9n8cXPxtpCD4BwQ0+f/Bvvn1N/BBkpp4ZLzbbd7zg=;
	b=BgUqgMS1U7TmwIqCdvKcexaIvrg4bPnNQWiaeplBnjAq7mFxzIVAbb+/693ZpNrTGPPx
	 R1TWARCmJi8V0QyxcVaBx+8ZtnPpdeD3IzUySKh4Yave9nIbjJWGD3y89lJ1SDexH9lls
	 O/LgizDGH9X8ysNe3gKgZ2f9nA1UL9DoEJKqLgszO4JAUJPXYNJp/2Rf/mHWbrllNjM4J
	 RdxbZ1IPmWi8XiFV623tQ/Gp7g4Hxoyg87gA4udb17bQunEiJ7w7zBauMQxG3RlzZhTMb
	 154l/BOHWJKRE9mKF+67FfnLgMWk+TxYJzxCg6VCWlMSgEPGRbdFhtZfhEdCwhOKdeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbv5yIQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C476606A32E;
	Fri, 18 Dec 2026 10:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbv5yIQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43CD1F000D9;
	Fri, 18 Dec 2026 10:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590912;
	bh=UV9n8cXPxtpCD4BwQ0+f/Bvvn1N/BBkpp4ZLzbbd7zg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tbv5yIQWdL7G1zaJozcr6ni0LfYh2Dx/Cd3ZbJUNTkFF6JR0Z7Cc2fTaNLobNpzub
	 X9Qp1fl1HMgSeaythi0sgSnay7NM70L4GF1lIYwAXNNyf/R+O4CW9FujAz7v79jj7p
	 WSkI5d5OkEfQk/UtSuFC06wbzWesaHgCoV730I+c9m45VogaPtC3BQ1PHlWWPHmTpR
	 /IJWrutgLI9bmXHsfkb9VAi5UNS7Ekj8vpevhXl7rvRF1kDbnHqximejIbvDSVSSGw
	 Ss4DCWzC9DzUaLyWC9XaIho0CzsU28PbXprPSwdduI797N0Jlw6ZxTbwQ2wehSjGhC
	 6+Hrih/LYX+RQ==
Message-ID: <sashiko-outbox-277363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] leds: leds-qcom-lpg: Add several fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
References: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 10:48:32 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("leds: rgb: leds-qcom-lpg: Fix LED color balancing in..."): 5
  potential issues (5 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com
