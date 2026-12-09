Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811871;
	b=vgXLKyZLLn3WAHUKpg86HfptVCcEpPuuoBJF+SUQ/iloTdcdEnUmB5nJNi+c2W1ziECA
	 kY3iMlHOJAokvfoXV9C1S3chNeb7rKEp7v3ByxTWH8cNEdK/lh7Gi0VbJ8JVf3iN4s8Lw
	 f6f1ZJhWA3BiZgeYuPoTXwt/ya/vwJL1tju1bIdOXGQAGC8yqpneJhzUk4Lzqnr01yXbN
	 7XhB+BUN78/jwpD8KpKt66W2+aqoAGI4W/Wk0LGaAxJuCOrwJyJeBluq6YjAdtkPYFYwv
	 4/gF9QVWoFe8zfBbJJ5DfaxqG8A9pEdgUag3P8TadPZ9zsmy7IuX3lpqpLAnZePtXJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
	b=lifY3KQT9a1zQ2NVM+UsW0j/W6s6k2ZEKuM2lDAHKgeCmU116HAq5f7Y1NKIau6Y4DBw
	 nyja8izfEvPZWxlAsIMBAbFZzt/JzVi/rhPS3bL9qGbgJj2YlkU/nNwgRDIZWBiIuK3wT
	 LJZu45x3r7PYuM716GwHVeOFNczIlVbHnJzMrcULIOdWTuelXlCKbV4EiKXy7mttR3qjP
	 yptryicfW58D8qi0PzgsG6NSnxumX2ru9Aw7XMjrGzu2n9/qhi8GpfnHaitxg2K5961ef
	 tbE9MiMqF4/x82483H3Zbq/JU/llfWtr1ORaxMtjmZNtN0xyxuZ2xkFYryirBI2Bk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA47260A2626
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA47260A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so542069f8f.0
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811869; x=1797416669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=Cy0tv9VlkCBt5pIqw3wjmV22Ik9zSp2WZYXVImb9jvKIthrXjLOuZsx+N39yDTP9kF
         ZgAAtEJy7qQ9uY3Q/VDpUvF7wOF81BDaPLpudNZ1yCCsaCeo/PgiwnBxsthvI4ESDUHl
         a4wOlosgTXKnrSaWbYKRnvKCjxz6J6WkXdCRUfUG7kcLcJxC4D47GZS+FpEFlWlmY3fQ
         J/yhxQGqDOtL8PLM/mjyapxbSo6LLa1iP61p23HBMPtWIVVo8+tY4dTNaXBpCZ2SvVvN
         YNQexVQEgKeNz+LqPdBq+d5JxWCboyr+PljajY6qQYFOz55TOrTMb1UTChQyQEmHXoY6
         acDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811869; x=1797416669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=SrbdqKgAcnkTFXgQODrsASN4V5CCojxi+3CjFV4P0TDjRJ7ARcVBtXyUj+NFzkY5UV
         v2sZKZ2V27JRu3uNyaj9M//WONrXjJIXhV8zjsnoXxDlGnkYsUse1mcFgN2ORGJLW/nV
         nAY64NVYzgImFjxOuD5ZQoz7afrKC28xFkPBIJp9I3rjONq8dnhJQSl1n+Mb087sDZ7z
         tBSBY3au6hTamm6Aa1Vey9MpX4/PlG4PHkGCWgo84w6zlO74QDrQ9JMMOHeBL17zHeTM
         2mbtqNJCB9iP4OZ0YvKbsihpfwUvZsHlqfsyuR6az+gvdZ7QY6ZzTVLh0qWFfXKXHuxJ
         thXw==
X-Forwarded-Encrypted: i=1; AL+hErEEhwK82HlLMXOd3TEO8k9smfktOdwYBgxlkWoNkqE9tvJsdw3hfcXi28kq8G7baq0zmhtTjj+oXKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrTbtUIFpX6LWJCwJsrnyRjIv+e4+7eJQNWb7qq/ckaK5ks5Zm
	jqlQUvwnTXpatY680s/fFBTisbACagIeE4zJOSQ4vX22D8LaqSl+GNXM
X-Gm-Gg: AZFdTZcqVlyyYGzZL+8x4s1ogEFZccohtJNz0OA5CSJS+DWfr8qNBXgf2yBQbq+nrlZ
	O4MctQ0psZ1E+5YT5zLrLOkMP8vzWDM6jbUwiMFHUbIliVuVGdkOgeIV7IHZ5VlNLUdXlFTqzBz
	0tTB9tc/PqADOcxYfvO3acagHqI4XC2uQ/WUiHwmjXhUR0chcvXK3e9yGJs2O34k9LCK7szHeHg
	8IatNqSriBH8crwjZhYs222PBykyH6rcIul/T9oU9Yz2xGtJPwcFj3qZ3yzw7e6BKkoyKs/GUam
	hOLLnSRDB39CeeCgGQ1PwWUN8LN+XBuh9tDHDtXQi4Z7aWc8VQf5CEBCL78BUI+v40afBeAitXx
	1YLY7CPmpq+CJ4Tym136C56FalA8K3o0CyDVs7ixpmCjRJX1QtPP7o0X91NYGR9KxY9DHgTKB95
	dGT6Q/RmXuyQmYFBLyk7dluhhcq3C2hLQErtkRbK2UlIe9EBe12zftuLNs+eJgs3C798AcpKUJ9
	C5NmyWPTblI/T+ZS/Rhlz5bkf5pCdNN7uEnUHvmKXGcrCQ66cAW2xhliTpH7VgJb0+dozNTmOW9
	j0E67FX7x7rx6V7+rJNV/fGMVf4ezKHe69uVFfUtKvjPt03HyYgyEHs99U8Drm/K1LiPYzMNZ31
	Xbh1VEpNs+6KaIkumOnnvsP61FfIqrPG1LI0=
X-Received: by 2002:adf:e8c8:0:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4e04b2b637fmr3064164f8f.48.1796811869162;
        Wed, 09 Dec 2026 02:24:29 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:22 +0100
Subject: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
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
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Clock consumers use of_parse_phandle_with_args_map() to resolve
specifiers through clock-map properties. fw_devlink instead parses the
clocks property as a direct phandle reference, so it records the nexus
node as the supplier rather than the mapped clock provider.

A nexus is a translation node, not the clock provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for clocks so fw_devlink resolves the same
provider as the clock consumer API. Direct clock references continue to
work because the map-aware parser returns the original provider when no
clock-map property is present.

Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 7b1bbc04ec1c..ce7c914a8344 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1422,7 +1422,7 @@ struct supplier_bindings {
 	u8 fwlink_flags;
 };
 
-DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
+DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
 DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
 DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
 DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")

-- 
2.43.0

