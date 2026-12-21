Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885254;
	b=icp9xECDFjVYILe6IvXZ24ZL9z2wst5zP7EjJEi7qX35fSynbRJS+lkG6uFR7aweWsDO
	 aLVDnNRghA5ALYXrs6sVMIFsTM1AVTKA+NGg3iVS5mB7nXOsaiVGGbPRAfGCMm0CHV2KB
	 o3+amJiapmxzUtyZlScwQrI5VZ/NNbFyQQhQZmJYo0XjqSmGvnrC8TA3vaEFFIjiqTmuI
	 DEJxRJIHOseHZWtDgwZOXIZzXDiuN8XecgcettJQW0gyqwuWjqVjrDKPxe1j11wpGOHf7
	 1h0E00pYS3qMo1826JF9k6TfzaCzERbpKQlU/nkNP8/TptJxPPraqPhSWqMCAAjwvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=el/yWO2q5de/mJCMK1/D9Pj2WGEAD0+s/8rLU1G/cZY=;
	b=AfZOJ9qZBNy9+GE8sH+Xlyfwi5tCec0eOqf8SRIoKwXvjKg+etKggOw+RI5mZoe1+uUI
	 fTW+4BbHxgestkN6q+ioOm9ewMEZ8QLSA0G+xgMH/S+MrSusJDX1wfryiFdI5+NmbZc3V
	 oC5NVcmFLjh7a1ULKUlQhma3zLNZdD81h1v0TeRAOf0YK9pfHUF9+mLhqtvPS80ao2Lvx
	 vp5qVwdtzL9XwDJ/mMG4wx9r++Uz6uaUjfzeHt0qrdKsNy+rIs/TButrmnfRQWQs3+sEy
	 eE/FlUdxxbm/HGInOkI+aAY3J4Ke+ThjYzX/vmui6QOGgN8wC3SrNhjF9Dx2N5Vf+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nCeW1/El";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB54606A31A
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 20:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCeW1/El
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F271F000D9;
	Mon, 21 Dec 2026 20:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885253;
	bh=el/yWO2q5de/mJCMK1/D9Pj2WGEAD0+s/8rLU1G/cZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCeW1/ElVPPKwAG4qx2qqDKRNnSHnPdG5UUboXn9RVVAUdQgrdSXLXke+XsCgc9Wx
	 igTua3Uo+s2Mx0YSo3bK60S26GDQagJZswyql7LKvESyYiviu6Yv0I/oHFHbghx6Je
	 r8FUjla0SBns6kph1Mc1rOvW2NaoolRtLGzv9gHg0jCvbqqEuhEdRK4CtoEaedrRyZ
	 dxDIMiys5DQ1GJYUw/1S6g0o2S8gk7aGQCh7IpKB3M4bTaXek2f1vK6cjyzeUksgnz
	 wEBTXcneqk3AXUuXaUvZkqYZK83gxi6ahSTn20mqCIR1C3r67EX1JaNFDfVmuuPb6f
	 WxRur23oesW+A==
Message-ID: <sashiko-outbox-283268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] pwm: qcom: add Shikra PWM controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:34:13 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("dt-bindings: pwm: Add Qualcomm Shikra PWM controller"): 1
  potential issue (1 Medium)
- Patch 2 ("pwm: qcom: Add support for Shikra PWM controller"): 7
  potential issues (1 High, 4 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pwm_qcom_s=
hikra-v2-0-128cf98b2ad6@oss.qualcomm.com
