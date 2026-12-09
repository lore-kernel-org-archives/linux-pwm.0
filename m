Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811864;
	b=q3bUCg/jFrlMMJI5RYTFJPh8z+dTa/ENdS+0B62L2OYNc2fKvqy2xfSudPTwOCmuHbik
	 4cpa+WUUI0IksAztgXMdgwd9YAYCU7tzykIdGZOExt3vdKgUvrZqht45xvKUcIUmU3CpS
	 kxK9IL30SEN+SKCgmdtkibmqyaB96mkxFkfA4Tc5wqsDGhl9X2z7l5eVjkTNVT+fGu/7O
	 hG57lyYng6rr4AGqMgg1h1L2Lgumt1UT80tzN8TweL22Ny752ZPPhCnfIFOhsf9zkiARi
	 D+BjmOOxy3owlbaNa74ewFAxel0CMGAdo84f2oLIVT2dRmnPpp1VtsjHLH3UQ0oinhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5Xe5d6QjJi7EbFKujBy8cT4mnyI1TSpqaOppmG/tvUU=;
	b=f4NQyYa522IBfxs+XQjL8YN6LWCTtDaE19w2dwzj5gBi3nPDIWD7wB8AYlE3ybAWs2Sw
	 6QBiFtMxxWqSrCTAzNjFVBsPO1yjuGqLHK6C+B2MX6oEG8zx8aOKLdu4TvBA8jQYOIoCX
	 0125MCysrZxpWfsOGmh5okYfKeraeA992hSqPaQscn0Z4C4X1oi6V3kIDYxwnr4YViIpq
	 FSpIakcCz3Bu+4/KRCTGNQNgoqT3kKlz9jZFESWTT0j3lmHReNJ+dk2/QQfltjdCfP8Ye
	 fv8V0nLKm5tzU3vdHOsOiEVPDP96D8fPz6MMk/cDqcV78ozoVzsGCqQzdwSlRH+sxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtL5VmlL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0A8606A32D
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtL5VmlL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so642943f8f.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 02:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811862; x=1797416662; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Xe5d6QjJi7EbFKujBy8cT4mnyI1TSpqaOppmG/tvUU=;
        b=AtL5VmlLQuRmB3S28622vPfiUl9tuQrCLGTme3Ci18f7Nj/4bSohFz8qrnMjb8PzMs
         hl5MA6XfjGiiE5x7B884NBQUimUQeK3Ucr3OvH9aELmcQdFb5Xjkv8gFWsQ2wFOFkLnw
         x6s2soOf1pJX5A7hykdg+UqaLzpfOCMFl92liaQNC9GAXJm/6KosWJT1rAkjdrOM5cFS
         HatWbAW4QAJukOhceB6Y/iJOU+i5KImUvC/DLyC6jP20o4CsCieDgubljHfCVI3e2ns1
         AXeets2Q105H7Wy6LUw/DYZ0gzMEbQyHhGzKXxrIWMVWWzJe3fx7oNgbTzZk4P5JvHz8
         olXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811862; x=1797416662;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Xe5d6QjJi7EbFKujBy8cT4mnyI1TSpqaOppmG/tvUU=;
        b=VYpA17vGcfmN4uvI4IISZFqoWYwjjQ39gkLIULkEzqga571TSRiotH4i9On0xn4sAS
         ctyn0GxjvGS9uryR+SvdhxUBjlaz9Y7UXkmFSnu27f+FdzmHAE92WBcy7vHGzTR9fV03
         NKt3MXjyiT/VP8zXhmZXiwVwFTNpb4H8CPa0CojO9XV5UrVPU9z5EPsbDgbTm6xNrF0e
         MvHwA1wVlXJ8HE2cvFFGnOmilB2C0jxQ7L1ollkmLYO5S0iJFBpbElKt5C3yfPRWLhzO
         lOjZwyjRsm035q7wHUd4+jsND+UonOumiCLAnDqylpF1Md4eeRWg3fNo+6yx8GEZ/MDu
         4Yow==
X-Forwarded-Encrypted: i=1; AL+hErEWq5ms/J1f38fVRQJ0yUF8jm78Ce1aUZCqP4XoD91J3ZMIWIsUJPXqSjCxQcdnQOJyyMDL+iZA0Wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ0eosRxLAFWCIUXNK8iNiirgSGfCp0zw4KSyvxysaGePPEcm+
	3JlFex8vGKEkERBHogPyys/q5hlt9Vt5kKaN7zpGnVbXSsJ6s9wZ4dqh
X-Gm-Gg: AZFdTZeKjMKR8zhDQmqIFUy0Q/4KJLXthyuvRyZpVVJse5YbRjBltewB0rBjFMEL8vu
	YxnLYrpfBWdKxREoW/HDIH+DGmSXkp+XMPFUDPzh55x9rzyt/x7kYuu2GsaiBMQm8xSPIc05xxG
	PBZskfmcda7YUkrKbYOgDfKdHkPTg3KQrE3lvOfHrokHfVpP+C3CWAaQercn2RFM68B0yFRixxQ
	DjjgeatiSKblDaT/NBMegUgLzV6ZllpIIz1XjbklrJ60EeQ1R0ROwp9sFDDkzvw8XRkmpBiaFI5
	+rUlkm2HSCMzoUQt2ySUKYcax2GtUlxbfXmrr4QXP6ig0e5AG10wlQaghLe8ncYDS1CA2cWTXgQ
	XtH+uCaMT0G8oQ4csWuAeSSX42ubYL4EnlhIwCuBcFH1A4kgNM2+0hgZl3Piy/M91hNE/UQ0EZZ
	kcvm7bFBjJ7KjqhadhqYQ7nz8icN9s1VeUavYWgLWL1pC4NjessmujSoAaCqn2esEwPJBoTJ+Lm
	xB8tui9goh4VD8Zj4uTHFRv8Nj7kEj/8ipYFmvbskg2XUAR3epDoF+Aye/6jRcxXbxAT9egmONL
	GRIUaPe3QjWTAZ+r0ynJdsBcEhoc8Hq/FdmAyOqQSlq2fljfcFWUMlW8oudXJYsRMZE9liywfZP
	W5WtNxHXLX0Zh2+9RK2EKOKON4ZOEXA==
X-Received: by 2002:a05:6000:2483:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4e04cf727d0mr4297934f8f.52.1796811861749;
        Wed, 09 Dec 2026 02:24:21 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:21 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v4 0/8] of: property: Make fw_devlink follow GPIO, PWM and
 clock nexus maps
Date: Wed, 09 Dec 2026 11:24:15 +0100
Message-Id: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAE8sGWsC/3XNQQ7CIBCF4as0rMUwU6XFlfcwLhAGS9TWgGIb0
 7uLJhqN6fJ/yXxzZ5GCp8hWxZ0FSj76rs2xmBXMNLrdE/c2N0OBUigB3N24pXT07YG31F8jD6T
 twE29VJWQOwHKsnx8DuR8/4I329yNj5cuDK8/CZ7rm8QpMgEXXNaOQClJVa3XWdCW+rnpTuyJJ
 vyCQExCmCGotKnR7ghR/kPlBwKB01CZIWelAwMVgbS/0DiOD2SaCMhQAQAA
X-Change-ID: 20260901-fw-devlink-nexus-ready-c859706b019d
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 stable@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

This series fixes an fw_devlink supplier-resolution problem reported by
Leonardo Costa while using a Devicetree nexus to describe GPIO and PWM
resources routed through an LVDS connector. Consumers referencing the
nexus could remain deferred because fw_devlink linked them to the nexus
rather than to the providers selected by gpio-map and pwm-map. [1]

GPIO, PWM and clock consumer APIs use of_parse_phandle_with_args_map()
to resolve specifiers through gpio-map, pwm-map and clock-map
properties. The corresponding fw_devlink parsers use direct phandle
parsing instead. Given a consumer which references a nexus, the consumer
API and fw_devlink therefore resolve the reference to different nodes:

  consumer API:  consumer -> nexus -> mapped provider
  fw_devlink:    consumer -> nexus

A nexus is a translation node rather than the resource provider and need
not have a driver. The link to it can consequently remain unresolved and
defer the consumer even though the mapped provider is available.

Make the fw_devlink GPIO, PWM and clock parsers use the same map-aware
resolver as their consumer APIs. The resolver also handles valid direct
references by returning the original provider when no map is present.
Use dedicated exact-name and suffix declaration macros to opt these
bindings into map-aware parsing without changing unrelated property
parsers. Retain GPIO's existing exclusions and compatibility handling.

Since fw_devlink runs the resolver for every consumer when its device is
created, patch 1 first fixes a stack buffer overflow in the resolver
when the provider referenced by the consumer has more than
MAX_PHANDLE_ARGS cells.

The regression tests call the OF add_links operation and verify that a
mapped reference creates exactly one link to the provider selected by
the referenced map entry, not to the nexus. They also cover valid direct
references. The GPIO tests exercise all property spellings recognized by
fw_devlink, including the deprecated singular and unprefixed forms.

The clock patch fixes aacc54c67869 ("clk: Add support for clock nexus dt
bindings"), which was merged in v7.4-rc1. The series applies to
next-20261203.

Tested with:
  - The CONFIG_OF_UNITTEST cases under QEMU/x86_64: all passed. With the
    fw_devlink parser changes reverted, exactly the six mapped consumer
    cases fail.
  - W=1 builds of each patch on arm64, including the OF unittest data
  - Toradex Verdin iMX8M Plus hardware using a connector nexus for the
    display GPIO and PWM resources (v2, same fw_devlink changes): the
    display probes successfully

[1] https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

---
Changes in v4:
- Patch 1: check list_size against ARRAY_SIZE() and add a BUILD_BUG_ON()
  for the array sizes instead of using MAX_PHANDLE_ARGS (Herve)
- Rename DEFINE_SUFFIX_NEXUS_PROP(), DEFINE_SIMPLE_NEXUS_PROP() and
  parse_nexus_prop() to DEFINE_SUFFIX_MAP_PROP(), DEFINE_SIMPLE_MAP_PROP()
  and parse_map_prop(): "nexus" names the node, the properties are maps
  (Saravana)
- Tests: drop the fwnode_links_purge() before add_links, the test nodes
  have no fwnode links at that point (Saravana)
- Collected tags
- Rebased onto next-20261203; aacc54c67869 ("clk: Add support for clock
  nexus dt bindings") is in mainline since v7.4-rc1, so patch 7 is now
  Cc stable
- Link to v3: https://lore.kernel.org/r/20261020-fw-devlink-nexus-ready-v3-0-fd6f1c17e16d@toradex.com

Changes in v3:
- New patch 1 fixing a stack overflow in
  of_parse_phandle_with_args_map() (Uwe)
- Tests: route map entries to different providers and reference a
  non-first entry with non-zero cells (Herve)
- Collected R-b tags
- Rebased onto next-20261014
- Link to v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-0-17ac82dbe226@toradex.com

Changes in v2:
- Split the unit tests into per-resource follow-up commits
- Added clock nexus as well because the clock nexus series was merged:
  https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
- Link to v1: https://lore.kernel.org/r/20260902-fw-devlink-nexus-ready-v1-0-68fe1996e78a@toradex.com

---
Ernest Van Hoecke (8):
      of: base: Fix stack overflow in of_parse_phandle_with_args_map()
      of: property: fw_devlink: Follow GPIO nexus maps
      of: property: fw_devlink: Report unsupported supplier linking
      of: unittest: Test fw_devlink with GPIO nexus maps
      of: property: fw_devlink: Follow PWM nexus maps
      of: unittest: Test fw_devlink with PWM nexus maps
      of: property: fw_devlink: Follow clock nexus maps
      of: unittest: Test fw_devlink with clock nexus maps

 drivers/of/base.c                           |  6 +++
 drivers/of/property.c                       | 53 ++++++++++++++-----
 drivers/of/unittest-data/tests-phandle.dtsi | 81 +++++++++++++++++++++++++++++
 drivers/of/unittest.c                       | 78 +++++++++++++++++++++++++++
 4 files changed, 205 insertions(+), 13 deletions(-)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20260901-fw-devlink-nexus-ready-c859706b019d

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

