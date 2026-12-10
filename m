Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933481;
	b=yeRtySTWr62SOhGqeZhXe9adnxLcIATB9I1s2pVuWDC7kESXwpSJ96zx2Y0rWqxR3zuc
	 ILbAyNfk+L0Qmk5Z2dxhl/W2yfw9erqYASb6xFnZvwEFC4rG4IlMvVuOzCd7X28P9uzyr
	 dbNHBUonHofJJtUhxkGk7pKZfaaqmaZ7PjIO6wbCNfw7slqtkX8YZrnhn7g26sXbSMcm6
	 iGduTYEPxklHaqkR6rla+jyDefmZBQG2xXsG03dxigT1w0SkXgfUpw67WdRORAtkmeDQ0
	 W5T+Y4BU4MOOlnrotppFT65S6Gn4NgHDvqum3W3A6OmVjTKOroen/lKKYYgdi1zBNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=00UypJgF98kLu2KsFRqrlS7Rnp0NDzMYbmYljn7qako=;
	b=xFzs9Kcs6IpQVDMbQswaW6L5awzugj+L4ZDeot/5zd8SS+y8sLBzzzPAGqzYWIfadSqH
	 r/1GBSLtlPFGEZqWC4xWs7ApqljBZHyIomZMJb3xMl1pB//gUxp+n460mve+x+N0izkqn
	 tcO9BS+UZhuFwyjZ/npj86XAuU8hTQK6nV5P2IqSUxy5WeJ7Wow9CGr1znJTLyyD1VRb9
	 PdfCJE7hyPAnHdO3LJy1WaLOqoBUvVWYrVDFMp2nNHtc0ahhm5/t2eTJhIyHTaBklA/s4
	 DPSGsH0SxNfV+zlIlO1QEBYCBegrIftfmB2ol0W+Q4FYeXo22Uu116oeguMds8QH6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dI48/hXU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE35606A693;
	Thu, 10 Dec 2026 20:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI48/hXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892C81F00A10;
	Thu, 10 Dec 2026 20:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933480;
	bh=00UypJgF98kLu2KsFRqrlS7Rnp0NDzMYbmYljn7qako=;
	h=From:To:Cc:Subject:Date;
	b=dI48/hXUTNcdCFdC1+Hgmf/zJBuDormp8KJ3OyOGFT3BDgXw2djSIn5MH/DBFiPTv
	 Baqs6hGanE53aDy5ZumzVoO4XvWmk76ksUYAQqSzGSpTaND0jk3y+x2kG2bQOp5rA3
	 bcKS10vNXO5t23Qaf8ALJOjBxH/+eyDgZQZOR3zSvGbYN5hfY2fr5RNDQALZHVaday
	 mP74Zk0iwgLwdEVHBLdOcU5cffGiOG4BPcRgWGp8VK/hBm3fK+LK6iOt54jmpb2jYz
	 C+yH+yhBv7AfaVYXfaeS6Bw5AP8C/KGGjW54X0NcMc06cwBAtUsNtaqYyNspXI0oFc
	 aYFFa0xfp4cDA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Philip, Avinash" <avinashphilip@ti.com>,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Andrew Bresticker <abrestic@chromium.org>,
	Andrew Davis <afd@ti.com>,
	Ezequiel Garcia <ezequiel.garcia@imgtec.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Grant Erickson <marathon96@gmail.com>,
	imx@lists.linux.dev,
	Joachim Eastwood <manabian@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	NeilBrown <neil@brown.name>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawn.guo@linaro.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Vaibhav Bedia <vaibhav.bedia@ti.com>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Xiubo Li <Li.Xiubo@freescale.com>
Subject: [RESEND v2 0/5] pwm: Fix various bugs reported by Sashiko
Date: Thu, 10 Dec 2026 20:10:42 +0000
Message-ID: <20261210201114.3564859-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Resending v2 after two weeks on the list, rebased cleanly onto
linux-next and collecting the Reviewed-by tag from Andrew Davis on
patch 4/5 (tiehrpwm).

Cc: "Philip, Avinash" <avinashphilip@ti.com>
Cc: "shenwei.wang@nxp.com" <shenwei.wang@nxp.com>
Cc: "Uwe Kleine-König" <ukleinek@kernel.org>
Cc: Andrew Bresticker <abrestic@chromium.org>
Cc: Andrew Davis <afd@ti.com>
Cc: Ezequiel Garcia <ezequiel.garcia@imgtec.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Grant Erickson <marathon96@gmail.com>
Cc: imx@lists.linux.dev
Cc: Joachim Eastwood <manabian@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pwm@vger.kernel.org
Cc: Lokesh Vutla <lokeshvutla@ti.com>
Cc: Naidu Tellapati <naidu.tellapati@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: NeilBrown <neil@brown.name>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: Sai Masarapu <Sai.Masarapu@imgtec.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Thierry Reding <thierry.reding@gmail.com>
Cc: Vaibhav Bedia <vaibhav.bedia@ti.com>
Cc: Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>
Cc: Xiubo Li <Li.Xiubo@freescale.com>

Lee Jones (5):
  pwm: mxs: Return early when disabling and fix error-path clock leak
  pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
  pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
  pwm: tiehrpwm: Enable runtime PM before registering PWM chip
  pwm: img: Unregister PWM chip before disabling runtime PM and clocks

 drivers/pwm/pwm-fsl-ftm.c      | 12 ++++++++
 drivers/pwm/pwm-img.c          |  9 +++---
 drivers/pwm/pwm-mxs.c          | 34 +++++++++++----------
 drivers/pwm/pwm-omap-dmtimer.c | 54 +++++++++++++++++++++++++---------
 drivers/pwm/pwm-tiehrpwm.c     | 19 ++++++------
 5 files changed, 86 insertions(+), 42 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

