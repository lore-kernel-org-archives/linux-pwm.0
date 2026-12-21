Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845580;
	b=D+9xB47cI7AjFk+ds4MdpS5C+C39D4J8umbrw1ACbQnQYFh65ibcOWjMPehO+yzo/Lk3
	 CUolIk6Kz84W6+GxOnCkXqcV32KEZdD9JTp2gCxScySaKn7YcA3qb7O2boX9BYjA3wgOH
	 0lP165FT1vGjkbfvFjMi5fnxz2r5hxkWYVHQsiaSm4pvA9WIix7b2DgR6f9qZYfZSjFpG
	 3hJuKgdXG4bw94r/hod+UkyqVeKPBKfvXZBpjg34OB8hwuwYlHNbA6wJw/ILdHs3Q+hiN
	 BxnEhjhosgs5JrACbLpw0J0KlKhlKv2WX3/XNGW2L17EHCegTZImykgBD2+YVYnu6xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845580;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0xnP+lVaDiW6+Z8+JcDzrZDD/BkC/yf/JLZ9AUoh0oQ=;
	b=B5c8O/5JVzaVaDgY3u53zCmW+geO4bN3AS9Vmm+1joshOqLiTEen0w8F4d9M78mxMS/i
	 mgp/qUhRIXdOUuqGAjy62Rk/fAbSBXwq9JVN/c50Cys04wqt40n8f49QZHxQjrTdfJzgv
	 8uZ5M/n8uCPd0dbRfl2J3rhHKmfw/SN/au+csocqKbvfc4vuNt70ogFa3tjVdFiyXLq6D
	 MfKFqg8AytyM7WzNrJbZL2WZ+/ZIKa8jvOYbhDUkNcaXRqcZn3sO0hb5AGbD82mLqAwNQ
	 J5bgqs6oWPjVkIqBDE7pQqkVgzfvRM67T0ULLdFo/X23mRJ46FjAn5VfyE12LbSQCrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JABp8XnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166C1606A338;
	Mon, 21 Dec 2026 09:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JABp8XnQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797845579;
	b=igMCgExxtmJdJBaOK6MtXbwOC37uGazhD+RXcv92iPQVUgbLI+4ZAd5PUK4o59WsGPxF
	 bmGWb2Z/qNWzO50tUMuNaH78CIMEItqocn9D3sflgDyWT95fZergtvUKZdLhyDMbUYZ+p
	 jyMrRDTAZAboEcpB03NlO3YYGZSYhouShtKjGqlR2EeGp+EFv4UT42E6CchWtu58A7EIu
	 7AHbSnxi4TexxqFpSgt4en1Y+mjqhUtptkTx51dn6bORIk1yRLAWW39hJv1xbENm3nuWu
	 q2bwF2RVaZuoNseAX4q1XPl05nL4DdYPGQS5J1tHmw+cU3f/+sDIiiAIrpPGfQmixIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845579;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0xnP+lVaDiW6+Z8+JcDzrZDD/BkC/yf/JLZ9AUoh0oQ=;
	b=aw7uoFdSP24o9JJgCY1xYF+VYxbVEKQ4Z/Ykmm3TxQZHdz5QDLIx4n4JEGJGgDzZTwZm
	 yzpyERztg2AFgIaAEDKLJ+5XLhja6de8OBaIb8pt7YxaKR6696aQbnlihfofSN8ifcNGK
	 SLneM8MneWK8kew4WsYuvlXlsN7te25AnA20PCWiPq4lkfenaEAzjy+iEe8N3piyZRYEg
	 f2cqPzpj8oRqruftSF1wL8x1May6PJF+dp44wVrjW4f+AVVGx9E1IW0F8XPAQPKHrMoO6
	 Y6Yh3C12QU3KuO9RAwlB/BMlPb/M6cXN/0FTJTs1J06wP3pZrjeKuqePI+z3/IdwjFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 574FD1F000D9;
	Mon, 21 Dec 2026 09:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845579;
	bh=0xnP+lVaDiW6+Z8+JcDzrZDD/BkC/yf/JLZ9AUoh0oQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JABp8XnQKwbPrckmpd+E5Ps040k4cjvcxGuN+LjLuyMXhz0+mPnmH/U2QexalPx3b
	 2Q6xE4DRROvYvvTdMPhHZPCQ2a8wLPGx8gXkG+h44nhNYFyou9vGdH3ypDWlmaQqy0
	 mJFl0G1zDN4XDnrd0RAiBDFb7X6trmRhPTIV9JKTzYIaoGrcoxu/L9vgakg+GA4eo9
	 EqDWJ8XMVXbDiXvs5KwhxBtYTCxBYigiu95iVVwsUoeKkzhSOb6xcXO13J9IFsgk4B
	 AIhqBy9quuojJdQvDTCTwunrmDYlCRjv5CpgDNcQgaZUCbB4PNBL1no19IwPyDSqks
	 FP3awiKXR0WTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAF2B5612F;
	Mon, 21 Dec 2026 09:32:58 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 09:32:54 +0000
Subject: [PATCH] dt-bindings: pwm: amlogic: Add Amlogic SC2
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sc2-pwm-v1-1-c99b6ad31f84@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEXyKGsC/yWMQQ6CMBBFr0Jm7SS20pJ4FeOiUwYZEyvpgJIQ7
 m4ry/fz/ttAOQsrXJsNMn9E5Z0KmFMDcQzpwSh9YbBn6421BjVanL4v9J6G1vWdcxcDxZ4yD7L
 +S7f7wbrQk+Nc79WgoIyUQ4pjnWqIWky8znjUTQf7/gP9oN7ukgAAAA==
X-Change-ID: 20261221-sc2-pwm-66bf45d75531
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797845576; l=1741;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=emXePU3wkFRgafMV2vxG3wgCgFPGRVAg2cLWQKKVt8o=;
 b=WRNQKuFzsahU5DXWAp+v3RH6nGsRDmRaC56KaJAB9Z+Luj4yWf0tL0aLWq78qAs5RYQNt7b9/
 hUM5HtlHXZ7C2TDhmbA4S+kal7YgEDvgxvlSZ40EyIUh5DdbWeVogCE
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) PWM controller takes a separate input clock
for each of its two channels, as on S4. Use amlogic,meson-s4-pwm as
the fallback so the existing driver can use the per-channel clocks.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
With the earlier SC2 compatible spelling and the same S4 fallback,
PWM E reported a period of 30518 ns on a Jio JMSC200A.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
index c337d85da40f..3c27d6971fcb 100644
--- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
+++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
@@ -42,6 +42,7 @@ properties:
               - amlogic,a4-pwm
               - amlogic,a5-pwm
               - amlogic,c3-pwm
+              - amlogic,sc2-pwm
               - amlogic,t7-pwm
               - amlogic,meson-a1-pwm
           - const: amlogic,meson-s4-pwm

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-pwm-66bf45d75531

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


