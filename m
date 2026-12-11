Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971976;
	b=UFj9cgGX27VLzoxqzQn84fyLyESYjDpXhYOKiuoPpfLTYcSRnBEXhxJL3HpiNZ75nzIp
	 t26079YlzG9F7kkodg3AD2fNxQIIW+fNQ1LuOCjfCFgg5vmRJa8imUYfMuYqrKCA6A95o
	 XGDhdYgbQ8Wqky4PYBtALuZ55WMcSpHR3Yhi6eH0iiYeyWzLv7QheqSiAeRcw2Wlt/wiA
	 CyjxDo708EkdqG//YrkZ1B4vOdFu2OIAPXeNjQIkYpKxYuPB+YAkTHI0lGrvJPzDlcTvE
	 AEVzgP9BvBLlmnLOJ9b3btYxwjXY8HCcfn4oS6QIyTsd/adOtOqj/86BGZ7po+ygUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XxSB5+4mAScuhAgcNaz2pljKreDsWrbNGl3kOu24M10=;
	b=mWlssZM6kw+N5wYr9jT5879CtiMXMYloVCs073FRSFIdygFJaK/XkUPQvtEghVmSivY7
	 /3EeOAjvOMpJ72a3Vq3UCsTjg9sGXXk12bJM7o3bsO55dXu6bKhRekCtq7XFfP1pa8X2Q
	 86+nfQ6iPz/ZMyp2WhizTs12ju0+V3OCMbPLKbqNl6HaJYxTJmrVLsimbOgucSpPyqciU
	 ZN/QtYkzMkeJONgtbquB8Nu0fcmJeDtuj4ldRyAXrdwI9V3rg3RVKEZZamnkStemM8sNB
	 KjcUrXBOBpcaDSE7jkwLg2kNzoIkrqrL0up53kRMIz9UV05ZSDZWvMARjDGN6fY6Q+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdbzT+X3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E05606A325;
	Fri, 11 Dec 2026 06:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdbzT+X3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112D11F00A06;
	Fri, 11 Dec 2026 06:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971976;
	bh=XxSB5+4mAScuhAgcNaz2pljKreDsWrbNGl3kOu24M10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GdbzT+X33LDNP3XrRkgkb19nqLPp8C35w0dsX3ogt5NpCzPTNpuyW/tU8ApRPKPtk
	 nvYR6TjQkLP78ay2O1MnGX1ORG9Q0XcTuH2xp5fW8aWbUbDblEU+x0tu0zosDgDNWY
	 bhHGEvjzWjtYb+IbfQjgAVxAydE2H6auE9cxYUX0IrwVu0BL0BY0yXill2k8h6Kdv8
	 VSnY5oZUXqZggEgiSLarnL7oh5Fz9JVbHD2hcYR/92k98wBVFoOROoLLsVw1T3xccm
	 iKoKvR0CSl9M2vdjXTaUxoIkVpv2wUgMqGZ9vnjVf7llMClxnzO8uQc+At24YtR7BJ
	 9Fwldrc97/gsQ==
Message-ID: <sashiko-outbox-262720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] leds: leds-qcom-lpg: Add several fixes and the
 PWM frequency mode support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 06:52:55 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("leds: rgb: leds-qcom-lpg: Fix LED color balancing in..."): 4
  potential issues (4 Medium)
- Patch 4 ("leds: rgb: leds-qcom-lpg: Add PWM frequency mode sup..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-led-qcom-l=
eds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com
