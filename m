Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812729;
	b=Tdj2oPLh6aVqmkOCQm5RkOtRXDheJoOj3MGzgQ6gn3FAvXtPtTtTk2URZEVjo4erUmT0
	 xdgNnngiwv8kE0lZ2Ug5vIQ3Q7ASQp/lyHIPXxOJ8gf0DKEbWAFVzIU+GyEQEK4DDMccU
	 dP5S7Ul3ib/+aNRKWnZydJtlVAzPNF/euC8jIL7HTvS67s10ZW8LwpBqN/HuWKNc3T+Yg
	 sYtsDwKXYs4JYo4c6x5oyj6uq9mGdNhI4rZ2DLvSTHoIZO1sk1RXa5fzGFIxbAdN9Y4bE
	 /5d79fMnU64SYs+1PB4R3JKm/UxJ+K8KkLiNN1WU43AoTfpYn07TnSO9KpTzk12XBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XCw/TdrDgiVy6LpPF8xw/90nzsuI2oKiGhMnnRX23XE=;
	b=33fOy8pZADN6I5ZZ+Ap3tCzTt7zrba4WVdr8fvNxsm1Q8Wj5aMJRbahoqlAvsEYTvgO0
	 MFl2CGB0lk1eCvq7Y3tk+dXqlAhbaj9uXrRCVUdlomurUkmyzpevl86qa3dvLQj51Csnw
	 rXqEwMc+/bHKS+SxOwr5zgEMrCUPWhIlv6zp/oaVdv1ArEUvPse0xqlGSUFp8YwtVjs3V
	 PQlMP6VPAV/+ZqMnUgWBCUnB12Mz0XgDD0KTTLQq9B2fbfa/ufhjhhJ0ksqzk5ySBLMNK
	 9KV7gInDFtSJIg7h4OV8g6H5tpbKSWj7E/LZzWy0/iagrydeKk7CdJ65U9/YHFQT/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ0QwBBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D69F606A682
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ0QwBBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA86A1F0092B;
	Wed,  9 Dec 2026 10:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812729;
	bh=XCw/TdrDgiVy6LpPF8xw/90nzsuI2oKiGhMnnRX23XE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KZ0QwBBnk+oQBfy+CY4w1OxzvCo7Y68B4A3XSBiP//pNuxLWOihu/0PoApd1zPlN7
	 01a3JuE23toSgIh/cKnw1t4x2/WBg1wvs5abZPUrFTULv7RWKaq1Vl+CJbqtmo9Qsm
	 7KktDYHaTxUMa6lBd8pWIhX6cp/JCjYrppapul16/THh1uZMXgsh39+WJ+XL5j5qz2
	 1xhSWlKdlN67G5XiYTna6I7l7q8uGp+vYrT3r+YoQXYgYV28xA9NzMNklvbdpcojNb
	 mIo3Uq62Ri/Q4Hn2bTpp/qsssrNrN6ID5lFyiAKKSK1sWo56Hw+iDzYd58I/24J8Ss
	 MS10WJBmVUO+w==
Message-ID: <sashiko-outbox-258528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/8] of: property: Make fw_devlink follow GPIO, PWM
 and clock nexus maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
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
Date: Wed, 09 Dec 2026 10:38:48 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 3, 4, 6, and 8: no issues found.
- Patch 2 ("of: property: fw_devlink: Follow GPIO nexus maps"): 1
  potential issue (1 Medium)
- Patch 5 ("of: property: fw_devlink: Follow PWM nexus maps"): 1
  potential issue (1 Medium)
- Patch 7 ("of: property: fw_devlink: Follow clock nexus maps"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 5, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fw-devlink=
-nexus-ready-v4-0-f3b591e01f1e@toradex.com
