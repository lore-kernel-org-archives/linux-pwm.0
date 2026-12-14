Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254051;
	b=unHn5MG5TN1+Qr8WXhzZ+a8bMYp/KIzoeiFQe7DNVHSkR51WcWC2GULX7a7V6WTdWcJB
	 oW85U2RWQxJdglcR7nxm264zHIUUaDdu7vyRp1SHBVvJrevC0UGT6quGwWpv/35eFhqkS
	 U8Z68p/o1FDIuNzSxkSgP55m7wDG71hv3WeC21YxKZmKMyhLDmPhQ1ts6aUBFHEejyuBZ
	 Sl3zCJLr0sH9yYqMsGy6rw8dHDWWcM6wvvAOTk5BmcUvndxgHu9gUQyKVZbyJDtTaawyn
	 88uqql9euCVnj2KlhLCYKLTGnmrh4ge7mHi+T5IFuUeIgGUeGz/VV770GtsZ+u+GMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W/FmB9BYC+fWtRge/k4ZxCAcEPRzDxhxGaR3b49O+hs=;
	b=qa/qjofQZztqnp/U/D4NUZRDHYR1D7dAfj7ijruwFh5QHbuMkYcwN7F8UYYYGogGQvWQ
	 1A5nQ3IpZUqpYB557Cjm3LH5WpT/7uZTOlxpzaDRahXucVUqxUuQ6/ic4do/I4cUEQSBj
	 p5jtZ8Z63Ro110COC4KwtuTDg9Hld6aOWsMBlqcO5XmYf4sYgJLpQsFhTIKi/74Rea2ET
	 HRh/+I2ixEjmBGhfeLiycNAUros3rlLn9nIuBMNwAujRK7o46aoRoirDFbIA3BapYMvAv
	 vLncVb04lzbRh4ngsiCrLaGMCvd7K8Cjp+9vs7HQSJGLBQK9wBn6BJL5vscBP4pVSCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYZX78Bd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D91F606A31D
	for <linux-pwm@vger.kernel.org>; Mon, 14 Dec 2026 13:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYZX78Bd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA04F1F01563;
	Mon, 14 Dec 2026 13:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254050;
	bh=W/FmB9BYC+fWtRge/k4ZxCAcEPRzDxhxGaR3b49O+hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jYZX78BdNpCLk3wgf8YdvXkNBpqvm3+d3ciZF6lI0Jrm5VEOS0Gkmb9CjrU9OnZdd
	 NALeX2n/+HO1fwA3yPz8YCURoLRHvsIQreNtL9gpHP2Gx8tdPNuca5uVzSvCO67Xtp
	 KIeoJcKnwL0UgP7lKEKxAD8V76P6iSSvxyqUlTUdYDhx9VoBwvWuhwn8I7D8cyVvRz
	 ycqBWAPgQmYlCIXM+j4Y50Ju4taxbpfk5w9eKn8a8gdFOAD/fND1JAIYJWLiAGjb/z
	 RmYAudPsmCqlEJTuFeWcWYTeQJQBKiojGUaMAIwwzlKNMksuKBkBU/ZhX4HgX0gBki
	 z20lcWCSvg0Iw==
Message-ID: <sashiko-outbox-268566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/3] pwm: Add support for Andes ATCPIT100 PWM
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <20261214130146.1575633-1-cl634@andestech.com>
References: <20261214130146.1575633-1-cl634@andestech.com>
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
Date: Mon, 14 Dec 2026 13:14:10 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("pwm: atcpit100: Add ATCPIT100 PWM driver"): 2 potential
  issues (2 Medium)
- Patch 3: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130146.1575=
633-1-cl634@andestech.com
