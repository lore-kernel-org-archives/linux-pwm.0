Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185340;
	b=H8UJ0OFdguwgXmONZw/RvNp1SL23xIsx761LR2mUDVXS2GjI5NFgIVS4NzUutlqiAycE
	 +TxIjRR3AHYK9Xsr9n125LusNHKRMvQx6KS5lDPYeYcu7r+ReH7lMb2BFZamuFOSyS93+
	 Hfro2lolUO0UiQaCrLOrK3bdVTofiWMhDoDN0yDJVMCOd+WFChXDZHPxacdPjykazPj0T
	 zaupCgsArJydu6B+qRPsKBw4w52/GIlvd1PpKzjvdU5LGKynJKsq/cjj4Q50nI9Zc3XxP
	 Z4ZiQyrbjMGY0lHiLSiq32zgY5OAc+RAKnud+l0xEzKEoQ5/WjbZdOLj9AbHYGBJmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NLCkwUMxKmTqcBICFPoG328RY19qw8ioXkPXZLdqTTU=;
	b=4gX2+y8BmT54bvu4bIOFwT0pfriTLGb40qXAHWgu7AG2rXKsuy+EnwQ9/eHFsrvJPT1e
	 69t7JhwZ3OrAIyz6dbkUjkqtFLZSyrvmHCLL56FDG9ntnTPx0Rl0Ug60p7AVsFYJayciC
	 ZqLrjATH0/3a0fISyiXC+C77jM05mJ+jpQzToWC4pHVfiPekkQmG10amTLb58gfP3RcYb
	 QAlNS41tChTIp1VGcI2R6wc9C+5xNO2Khdbymnf8XtLpIat0JiA0NYPzIv6ZVGfVRnvZL
	 P+HMgVsPC0ETDc88EdhuNgTb5wZ98FOMq9niI4T8wH8BxdOFF/8aN48whMdC7pGaReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oYJ4p5kX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNdJy2o7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460AB606A33B
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oYJ4p5kX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNdJy2o7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6KFFg2678414
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLCkwUMxKmTqcBICFPoG328RY19qw8ioXkPXZLdqTTU=; b=oYJ4p5kXiIgpglgX
	wNl5EtpNRG8BrPHMPIhINPsGDdcZksBko80DFQZFrsY/JDAOT8HcaDLPSsnB5pY3
	+2b97KZ1EddW55sn+YdynSzUE8CkzPKML6lZEQ41vb01cXfLjzJNYAb6YozI/bAb
	ZYongUli3cf0SDElLITccWbEcB5yCSYpjUv7SQkFweOW9n7/M8KaFyc+GS7CXWQr
	CwZk4gikI5e7JTryowFSnD9lOSOz0T26uhdyhhbYFPs+HGUvBGB0Qc0sD3iGE9FI
	Eik645sYzdtseRbhfYdrRFAbrF6Cb9OHrabyzE5OFsHhb/rkDowNvRbwU9+QIWT1
	c+z/wA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46r6c4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:38 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so2711707c88.1
        for <linux-pwm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185338; x=1798790138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLCkwUMxKmTqcBICFPoG328RY19qw8ioXkPXZLdqTTU=;
        b=jNdJy2o7+nti0t3QE6dpyX7sR0smx4CAmZfRKRbCobZLB/lqnKGHVKdnkwSaV4KmyP
         PZ40/P2NgIxv8dbqEHvKyhxxNsybUJrWWssEaTw9k+BpLJFX6UZ62LNZ08MHCIk0e/YW
         KDF7CC6iC2ALHRbcp5mZqNPmoiGKEY6vcj46KJd17UFbei/cVh9pnpk7v4x2Awks8FJx
         HDemcETB6mh5FmZ2+SfuFT+UgF82RUkQ0HMBtIvu19zCiVRDhbehFxl+SxhUElT0NjcP
         tuljomFyed0ZMipTRKnKn6BTopJVQyr5zfyk7ogvuxro4L6+1kfQrJPvVjM2tVlBP2bk
         zsRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185338; x=1798790138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLCkwUMxKmTqcBICFPoG328RY19qw8ioXkPXZLdqTTU=;
        b=z3scncd2Nqe+vCWDbEX0tZs66vpp7XXKhwx3lgDGTFs3/grEJQDfrUIsq97LMb+8dp
         c0GbLkKi0kYnsRqxz/FS++VaoSGZ+YkREi9IBgyHxdvvCj921i9v4sgqsXJDpEc/+MO8
         NtZZYg/Z9eN5OUgF22f+UK7c3MGpC00cfAXrj5Ig6SwLLQidclB24woG8sY9ws/kFJ1q
         ZbHKBfDWZ/Hs+T7tdOlf5CGVTyFCddSzX/VvMxKbWy8YI5SS2krDnub4mu9NmzmkC+ZP
         eX+Tr7UbZzh5ZxNJx3tEib4eL29xlCazu2hOqM2LQZdNriRj8CJe5gg6FRKBn6hcLPG9
         UY1Q==
X-Forwarded-Encrypted: i=1; AL+hErFmjSvs9Yr0/d8zqLNl9Yn26YPkbi+YZB9Gp6W3vbzQyOBcf+jf6CFfuY8gNhfAU7sAeYuDlCkqMMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG34gdACl39oGADA4dNEw6a2Qn0VnaF+jSI5Vo9x+k4F/gpBgDr
	otXAZLZTXIxtgd57RMltrAk0uIStezSYTNopwzX39H24GgbvEhrCCUxf8OR2skpfHUsJwfk9vmF
	BpHeM6ua9Ocy/dgD8gqy940qZYMZohlNbPPtbYi71FH/sLEIAPqhhMDfYBo27lQc=
X-Gm-Gg: AZFdTZdZr25RwZfgek+p2WT7uEnsoCs37OiOzvjBO3G1cYdV9cQYBjlB6rA2W/Dl2kS
	au1EYitLDm7sNUcwSajhKXXRmhubAzYU/v9FAZAiUcaHzIfrwWfr3tyH9CQQqjUrXOkYdY01gaD
	uyzdS8rpS2078o6lKofrq6yofzkX5abnbVtx60xxNtRziatXn3+jI/qfgYREnW1J9xdTw1O922G
	t5j9mevJfcETzMDLOTHN978ID6Ms052wrY0kshxlK/jJSUH5DwRD8Me81yudLAyFXOpdNci/OgR
	irBU6rr+hBcvQTEs6VJfLeJvUj8EqoZlrDz8CfNz6bxcH9CDRUmCTBD8irqUXjtJzNTHX2n1jB2
	k6527yh9VuoLVRSEkpI0ru/OokRhxw8DJyDDnu66+u/3zPiaCmQEZ44P8IccNoGw0qe3+K+z/c7
	3G4131ob9mc/bNEMc77LCwzUPzSESFBPAk9rGK
X-Received: by 2002:a05:7022:b154:20b0:1b5:cb9f:c6a3 with SMTP id a92af1059eb24-1c9b96d0a26mr10191619c88.28.1798185337450;
        Thu, 24 Dec 2026 23:55:37 -0800 (PST)
X-Received: by 2002:a05:7022:b154:20b0:1b5:cb9f:c6a3 with SMTP id a92af1059eb24-1c9b96d0a26mr10191600c88.28.1798185336875;
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:29 -0800
Subject: [PATCH v6 4/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-4-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=25232;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=1C/b3nZO92vMkyEuVzswYz/yvxe5aOFML/k67HBb5ck=;
 b=eP6W4uft2swZOVal9YwHQabC+kGnrQMyz+8DdE2xyXLSJWxw3kJsvG4/plOEnYkxlRWkgwyOz
 xqkmdZCTDyLDdK5nkyKV1GlNYlV5nux5Za05i3lxkE0IyWz0/xt+DVj
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXyh8UuE2SQ+rd
 CXGITjTB9eO2cdbXUY4QjGTBJnNFB6uIpudqSibFZ8EMXcog6kl3eM+WMV+X6P/ax6UrqdKyBmW
 0C4MkvsdLwh8q0qBigHbJXA3N8QpYl4=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e217a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=IRI6Uu6Fzdp9VL01qw0A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: NWn80VsUOD1FUdeWuA9gRN8vC7wjdu21
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX6ky4SCVoko9P
 g9qnLtqvo9e4yEfLmEHuVdMOXdreXIgS4Rjf3Pz5hjNPokXAZuw+IpCvolkYJQpnSXuys54bJVJ
 C3D0bWsVgdA4d/dc1yTkmV+mEgSD6/ge/HBbHi50MifMTdxQf1pTi4NppUEG8RJ0RiMHNzxy132
 1KIYyZeHu2JpUapaybQqbKFDb/n417jshoCbzjo57On7Pr9obwvOqDLOyiJ9hYGQbj7IiQeg0qA
 sGRJyVTC/H9U+fgYlCqf+jDymdije1TQ+N1SJHbabWaI1x7/yo/nF/SoJXpSBEc7w61jYS5yVXV
 LqY3CBDXobYrgKtt6AxQ+9/vfEPinR8pEXkJUR7CY50yO7kCYHOUyPNBhlrkN7mhHFoXOoGKJUh
 OSmZQXnF+HROhFzv2yRE7fOOGzOWf6p1jXTTkqzAEVDZw1QtcMQ3fvrRrdUoF2nQfh78VO31tGf
 vmWNoqSlb46rX8G2Lcw==
X-Proofpoint-ORIG-GUID: NWn80VsUOD1FUdeWuA9gRN8vC7wjdu21
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250031

lpg_pattern_set() programs one unscaled LUT range and assigns it to
every LPG channel, so RGB and multicolor LEDs replay identical
brightness values regardless of multi_intensity. The output is
white-balanced instead of having the requested color.

Fix this by normalizing the requested pattern once and scaling it by
each sub-LED's calculated brightness, which is derived from the global
brightness and multi_intensity. Each sub-LED gets its own LUT range,
except that sub-LEDs with the same brightness, such as for a white
pattern, share one range, and a sub-LED whose calculated brightness is
zero gets none.

Scaling the pattern also causes the following problems, which are fixed
in the same change:

- The scaled LUT ranges become stale when brightness or multi_intensity
  is updated while the pattern is active, and a sub-LED that had no range
  falls back to static PWM once its brightness becomes non-zero. Cache the
  normalized pattern and rebuild the ranges on every multicolor brightness
  update, which restarts the pattern from its beginning. Check that the
  LUT has enough room before touching the running pattern, so that a
  rejected update keeps it, and fall back to plain PWM at the current
  brightness if the update fails after the pattern has been stopped.

- A pattern written while the global brightness is 0 would have no active
  sub-LED. Start it at full brightness instead, as for single-color LEDs,
  without changing the brightness reported by the LED core.

- A queued set_brightness work can run after the new pattern has been
  installed and stop it. Flush it before installing the pattern.

To support this, lpg_lut_free() now takes a channel and resets its
pattern indices, and the validation and normalization part of
lpg_pattern_set() is split out into lpg_prepare_pattern(), which is
shared by the single-color and multicolor paths.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 Documentation/leds/leds-qcom-lpg.rst |  11 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 502 +++++++++++++++++++++++++++--------
 2 files changed, 403 insertions(+), 110 deletions(-)

diff --git a/Documentation/leds/leds-qcom-lpg.rst b/Documentation/leds/leds-qcom-lpg.rst
index d6a76c38c581..d1ae89410d0a 100644
--- a/Documentation/leds/leds-qcom-lpg.rst
+++ b/Documentation/leds/leds-qcom-lpg.rst
@@ -39,6 +39,17 @@ described below). As the LPG hardware is not able to perform the linear
 transitions expected by the leds-trigger-pattern format, each entry in the
 pattern must be followed a zero-length entry of the same brightness.
 
+For multicolor LEDs, each pattern brightness value is scaled by the component
+brightness calculated from the global ``brightness`` and ``multi_intensity``
+values. If the global ``brightness`` is zero when ``hw_pattern`` is written,
+the pattern starts at full brightness (scaled by ``multi_intensity``), as for
+single-color LEDs, and the reported ``brightness`` stays zero, so a later
+change of ``multi_intensity`` turns the LED off until ``brightness`` is set. A
+component whose calculated brightness is zero does not have a LUT range
+allocated. Changing either value while a hardware pattern is active rebuilds
+the per-component LUT ranges, which restarts the pattern from its beginning,
+so a one-shot pattern that has finished plays again.
+
 Simple pattern::
 
     "255 500 255 0 0 500 0 0"
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 0c78697c86f0..178deacdd939 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -149,11 +149,32 @@ struct lpg_channel {
 	unsigned int pattern_hi_idx;
 };
 
+/**
+ * struct lpg_pattern - The LPG pattern normalized from the LED pattern
+ * @data:	The pattern data array
+ * @len:	number of entries to write to the LUT
+ * @delta_t:	common step duration in ms
+ * @lo_pause:	low-pause duration in ms
+ * @hi_pause:	high-pause duration in ms
+ * @ping_pong:	true if the pattern support reverse
+ */
+struct lpg_pattern {
+	struct led_pattern *data;
+	unsigned int len;
+	unsigned int delta_t;
+	unsigned int lo_pause;
+	unsigned int hi_pause;
+	bool ping_pong;
+};
+
 /**
  * struct lpg_led - logical LED object
  * @lpg:		lpg context reference
  * @cdev:		LED class device
  * @mcdev:		Multicolor LED class device
+ * @pattern:		unscaled active multicolor pattern; zero length when inactive
+ * @scaled_pattern:	scratch buffer for per-channel LUT updates
+ * @pattern_oneshot:	whether the cached pattern is played only once
  * @channels:		list of channels associated with the LED
  * @num_channels:	number of @channels
  */
@@ -162,6 +183,9 @@ struct lpg_led {
 
 	struct led_classdev cdev;
 	struct led_classdev_mc mcdev;
+	struct lpg_pattern pattern;
+	struct led_pattern *scaled_pattern;
+	bool pattern_oneshot;
 
 	unsigned int num_channels;
 	struct lpg_channel *channels[] __counted_by(num_channels);
@@ -177,6 +201,7 @@ struct lpg_led {
  * @lut_base:	base address of the LUT block (optional)
  * @lut_size:	number of entries in the LUT block
  * @lut_bitmap:	allocation bitmap for LUT entries
+ * @lut_bitmap_tmp: scratch bitmap for LUT allocation preflight
  * @pbs_dev:	PBS device
  * @lpg_chan_sdam:	LPG SDAM peripheral device
  * @lut_sdam:	LUT SDAM peripheral device
@@ -201,6 +226,7 @@ struct lpg {
 	u32 lut_base;
 	u32 lut_size;
 	unsigned long *lut_bitmap;
+	unsigned long *lut_bitmap_tmp;
 
 	struct pbs_dev *pbs_dev;
 	struct nvmem_device *lpg_chan_sdam;
@@ -393,15 +419,18 @@ static int lpg_lut_store(struct lpg *lpg, struct led_pattern *pattern,
 	return 0;
 }
 
-static void lpg_lut_free(struct lpg *lpg, unsigned int lo_idx, unsigned int hi_idx)
+static void lpg_lut_free(struct lpg_channel *chan)
 {
+	struct lpg *lpg = chan->lpg;
 	int len;
 
-	len = hi_idx - lo_idx + 1;
-	if (len == 1)
-		return;
+	if (chan->pattern_lo_idx != chan->pattern_hi_idx) {
+		len = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap, chan->pattern_lo_idx, len);
+	}
 
-	bitmap_clear(lpg->lut_bitmap, lo_idx, len);
+	chan->pattern_lo_idx = 0;
+	chan->pattern_hi_idx = 0;
 }
 
 static int lpg_lut_sync(struct lpg *lpg, unsigned int mask)
@@ -870,18 +899,234 @@ static int lpg_brightness_single_set(struct led_classdev *cdev,
 	return 0;
 }
 
+/*
+ * Channels with the same non-zero brightness use identical LUT data, so they
+ * can share one range. Return the first such earlier channel, or -ENOENT.
+ */
+static int lpg_pattern_mc_find_shared_chan(struct lpg_led *led, unsigned int chan_idx)
+{
+	struct mc_subled *subleds = led->mcdev.subled_info;
+	unsigned int prev;
+
+	for (prev = 0; prev < chan_idx; prev++) {
+		if (subleds[prev].brightness &&
+		    subleds[prev].brightness == subleds[chan_idx].brightness)
+			return prev;
+	}
+
+	return -ENOENT;
+}
+
+static int lpg_pattern_mc_preflight(struct lpg_led *led, unsigned int len,
+				    unsigned int active_mask)
+{
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int idx;
+	unsigned int i;
+	int range;
+
+	lockdep_assert_held(&lpg->lock);
+
+	bitmap_copy(lpg->lut_bitmap_tmp, lpg->lut_bitmap, lpg->lut_size);
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+		if (chan->pattern_lo_idx == chan->pattern_hi_idx)
+			continue;
+
+		range = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap_tmp, chan->pattern_lo_idx, range);
+	}
+
+	for (i = 0; i < led->num_channels; i++) {
+		if (!(active_mask & BIT(i)))
+			continue;
+
+		/* A channel that reuses an earlier range needs no new one */
+		if (lpg_pattern_mc_find_shared_chan(led, i) >= 0)
+			continue;
+
+		idx = bitmap_find_next_zero_area(lpg->lut_bitmap_tmp, lpg->lut_size,
+						 0, len, 0);
+		if (idx >= lpg->lut_size)
+			return lpg->lut_base ? -ENOMEM : -ENOSPC;
+
+		bitmap_set(lpg->lut_bitmap_tmp, idx, len);
+	}
+
+	return 0;
+}
+
+static int lpg_channel_stop(struct lpg_channel *chan)
+{
+	struct lpg *lpg = chan->lpg;
+	int first_err = 0;
+	int ret;
+
+	/* Attempt every step even if an earlier one fails, and return the first error */
+	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+				 LPG_ENABLE_CONTROL_OUTPUT |
+				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	if (ret)
+		first_err = ret;
+
+	ret = lpg_sdam_configure_triggers(chan, 0);
+	if (ret < 0 && !first_err)
+		first_err = ret;
+
+	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+	if (ret && !first_err)
+		first_err = ret;
+
+	/* The hardware state is unknown on error, force a full reprogram */
+	chan->enabled = false;
+	chan->ramp_enabled = false;
+
+	return first_err;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int first_err;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/*
+	 * The callers free the LUT space even if stopping fails, so stop every
+	 * channel regardless of errors and report the first one.
+	 */
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	first_err = triled_set(lpg, triled_mask, 0);
+
+	for (i = 0; i < led->num_channels; i++) {
+		ret = lpg_channel_stop(led->channels[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+
+	return first_err;
+}
+
+static int lpg_pattern_mc_update(struct lpg_led *led)
+{
+	struct led_classdev_mc *mc = &led->mcdev;
+	struct led_classdev *cdev = &mc->led_cdev;
+	struct lpg_pattern *pattern = &led->pattern;
+	struct led_pattern *scaled = led->scaled_pattern;
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int lo_idx, hi_idx;
+	unsigned int i, j;
+	int shared;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/* Release the LUT space even if stopping the pattern fails */
+	ret = lpg_pattern_stop(led);
+
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+
+	if (ret)
+		return ret;
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+
+		/* Ignore pattern config for 0 brightness channel */
+		if (!mc->subled_info[i].brightness)
+			continue;
+
+		shared = lpg_pattern_mc_find_shared_chan(led, i);
+		if (shared >= 0) {
+			/* Reuse the LUT range of the earlier channel */
+			lo_idx = led->channels[shared]->pattern_lo_idx;
+			hi_idx = led->channels[shared]->pattern_hi_idx;
+		} else {
+			/* Rebuild the pattern based on component brightness. */
+			for (j = 0; j < pattern->len; j++) {
+				scaled[j].brightness =
+					DIV_ROUND_CLOSEST((u32)pattern->data[j].brightness *
+							  mc->subled_info[i].brightness,
+							  cdev->max_brightness);
+				scaled[j].delta_t = pattern->data[j].delta_t;
+			}
+
+			if (lpg->lut_base)
+				ret = lpg_lut_store(lpg, scaled, pattern->len, &lo_idx, &hi_idx);
+			else
+				ret = lpg_lut_store_sdam(lpg, scaled, pattern->len,
+							 &lo_idx, &hi_idx);
+			if (ret)
+				goto out_free;
+		}
+
+		chan->ramp_tick_ms = pattern->delta_t;
+		chan->ramp_ping_pong = pattern->ping_pong;
+		chan->ramp_oneshot = led->pattern_oneshot;
+		chan->ramp_lo_pause_ms = pattern->lo_pause;
+		chan->ramp_hi_pause_ms = pattern->hi_pause;
+		chan->pattern_lo_idx = lo_idx;
+		chan->pattern_hi_idx = hi_idx;
+	}
+
+	return 0;
+
+out_free:
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	return ret;
+}
+
 static int lpg_brightness_mc_set(struct led_classdev *cdev,
 				 enum led_brightness value)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
+	unsigned int active_mask = 0;
+	unsigned int i;
+	int ret;
 
-	mutex_lock(&led->lpg->lock);
+	guard(mutex)(&led->lpg->lock);
 
 	led_mc_calc_color_components(mc, value);
-	lpg_brightness_set(led, cdev, mc->subled_info);
+	if (led->pattern.len) {
+		for (i = 0; i < mc->num_colors; i++)
+			if (mc->subled_info[i].brightness)
+				active_mask |= BIT(i);
+
+		/* Check LUT space before touching the running pattern */
+		ret = lpg_pattern_mc_preflight(led, led->pattern.len, active_mask);
+		/*
+		 * The pattern that is already running is kept. The LED core and
+		 * multi_intensity_store() have accepted the new brightness and
+		 * intensity before this callback runs and can't be told about
+		 * the failure, so they keep reporting the rejected values until
+		 * the next write, like for any failing set_brightness callback.
+		 */
+		if (ret)
+			return ret;
 
-	mutex_unlock(&led->lpg->lock);
+		/*
+		 * The pattern may be stopped already if this fails, drop the
+		 * cache and fall back to the plain PWM brightness.
+		 */
+		ret = lpg_pattern_mc_update(led);
+		if (ret) {
+			led->pattern.len = 0;
+			lpg_brightness_set(led, cdev, mc->subled_info);
+			return ret;
+		}
+	}
+
+	lpg_brightness_set(led, cdev, mc->subled_info);
 
 	return 0;
 }
@@ -960,23 +1205,16 @@ static int lpg_blink_mc_set(struct led_classdev *cdev,
 	return ret;
 }
 
-static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
-			   u32 len, int repeat)
+static int lpg_prepare_pattern(struct lpg *lpg,
+			       struct led_pattern *led_pattern, u32 len,
+			       int repeat, struct lpg_pattern *prep)
 {
-	struct lpg_channel *chan;
-	struct lpg *lpg = led->lpg;
-	struct led_pattern *pattern;
 	unsigned int brightness_a;
 	unsigned int brightness_b;
-	unsigned int hi_pause = 0;
-	unsigned int lo_pause = 0;
 	unsigned int actual_len;
 	unsigned int delta_t;
-	unsigned int lo_idx;
-	unsigned int hi_idx;
 	unsigned int i;
 	bool ping_pong = true;
-	int ret = -EINVAL;
 
 	/* Hardware only support oneshot or indefinite loops */
 	if (repeat != -1 && repeat != 1)
@@ -996,15 +1234,16 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	if (len % 2)
 		return -EINVAL;
 
-	pattern = kzalloc_objs(*pattern, len / 2);
+	struct led_pattern *pattern __free(kfree) = kzalloc_objs(*pattern, len / 2);
+
 	if (!pattern)
 		return -ENOMEM;
 
 	for (i = 0; i < len; i += 2) {
 		if (led_pattern[i].brightness != led_pattern[i + 1].brightness)
-			goto out_free_pattern;
+			return -EINVAL;
 		if (led_pattern[i + 1].delta_t != 0)
-			goto out_free_pattern;
+			return -EINVAL;
 
 		pattern[i / 2].brightness = led_pattern[i].brightness;
 		pattern[i / 2].delta_t = led_pattern[i].delta_t;
@@ -1017,7 +1256,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * through the entire LUT, so prohibit this.
 	 */
 	if (len < 2)
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * The LPG plays patterns with at a fixed pace, a "low pause" can be
@@ -1079,13 +1318,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 			 * specify hi pause. Reject other variations.
 			 */
 			if (i != actual_len - 1)
-				goto out_free_pattern;
+				return -EINVAL;
 		}
 	}
 
 	/* LPG_RAMP_DURATION_REG is a 9bit */
 	if (delta_t >= BIT(9))
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * Find "low pause" and "high pause" in the pattern in the LUT case.
@@ -1093,43 +1332,64 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * duration of all steps.
 	 */
 	if (lpg->lut_base || lpg->lut_sdam) {
-		lo_pause = pattern[0].delta_t;
-		hi_pause = pattern[actual_len - 1].delta_t;
+		prep->lo_pause = pattern[0].delta_t;
+		prep->hi_pause = pattern[actual_len - 1].delta_t;
 	} else {
 		if (delta_t != pattern[0].delta_t || delta_t != pattern[actual_len - 1].delta_t)
-			goto out_free_pattern;
+			return -EINVAL;
+		prep->lo_pause = 0;
+		prep->hi_pause = 0;
 	}
 
+	prep->data = no_free_ptr(pattern);
+	prep->len = actual_len;
+	prep->delta_t = delta_t;
+	prep->ping_pong = ping_pong;
 
-	mutex_lock(&lpg->lock);
+	return 0;
+}
+
+static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
+			   u32 len, int repeat)
+{
+	struct lpg_channel *chan;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int lo_idx;
+	unsigned int hi_idx;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
+
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	guard(mutex)(&lpg->lock);
 
 	if (lpg->lut_base)
-		ret = lpg_lut_store(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 	else
-		ret = lpg_lut_store_sdam(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store_sdam(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 
-	if (ret < 0)
-		goto out_unlock;
+	if (ret)
+		return ret;
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
 
-		chan->ramp_tick_ms = delta_t;
-		chan->ramp_ping_pong = ping_pong;
+		chan->ramp_tick_ms = pattern.delta_t;
+		chan->ramp_ping_pong = pattern.ping_pong;
 		chan->ramp_oneshot = repeat != -1;
 
-		chan->ramp_lo_pause_ms = lo_pause;
-		chan->ramp_hi_pause_ms = hi_pause;
+		chan->ramp_lo_pause_ms = pattern.lo_pause;
+		chan->ramp_hi_pause_ms = pattern.hi_pause;
 
 		chan->pattern_lo_idx = lo_idx;
 		chan->pattern_hi_idx = hi_idx;
 	}
 
-out_unlock:
-	mutex_unlock(&lpg->lock);
-out_free_pattern:
-	kfree(pattern);
-
 	return ret;
 }
 
@@ -1150,81 +1410,97 @@ static int lpg_pattern_single_set(struct led_classdev *cdev,
 }
 
 static int lpg_pattern_mc_set(struct led_classdev *cdev,
-			      struct led_pattern *pattern, u32 len,
+			      struct led_pattern *led_pattern, u32 len,
 			      int repeat)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
-	unsigned int triled_mask = 0;
-	int ret, i;
-
-	for (i = 0; i < led->num_channels; i++)
-		triled_mask |= led->channels[i]->triled_mask;
-	triled_set(led->lpg, triled_mask, 0);
-
-	ret = lpg_pattern_set(led, pattern, len, repeat);
-	if (ret < 0)
-		return ret;
-
-	led_mc_calc_color_components(mc, LED_FULL);
-	lpg_brightness_set(led, cdev, mc->subled_info);
-
-	return 0;
-}
-
-static int lpg_channel_stop(struct lpg_channel *chan)
-{
-	struct lpg *lpg = chan->lpg;
-	int first_err = 0;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int active_mask = 0;
+	unsigned int brightness;
+	unsigned int i;
 	int ret;
 
-	/* Attempt every step even if an earlier one fails, and return the first error */
-	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
-				 LPG_ENABLE_CONTROL_OUTPUT |
-				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
 	if (ret)
-		first_err = ret;
+		return ret;
 
-	ret = lpg_sdam_configure_triggers(chan, 0);
-	if (ret < 0 && !first_err)
-		first_err = ret;
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
 
-	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
-	if (ret && !first_err)
-		first_err = ret;
+	if (pattern.len > lpg->lut_size)
+		return -EINVAL;
 
-	/* The hardware state is unknown on error, force a full reprogram */
-	chan->enabled = false;
-	chan->ramp_enabled = false;
+	/*
+	 * Let a queued set_brightness work (e.g. from a preceding brightness or
+	 * multi_intensity write) finish first, so that it can't run after the
+	 * new pattern is started and stop it. The work takes lpg->lock, so this
+	 * must be done before taking it.
+	 *
+	 * This doesn't serialize against brightness writes that arrive after
+	 * the flush: the LED core updates cdev->brightness and queues the work
+	 * without taking any driver lock, and hw_pattern writes don't hold
+	 * led_access. Such a concurrent write from another task can be missed
+	 * by the scaling below or have its work run after the new pattern is
+	 * installed. Fixing this needs locking in the LED core or the pattern
+	 * trigger, so it is accepted as a limitation of concurrent sysfs
+	 * writers; the next brightness write brings the state back in sync.
+	 */
+	flush_work(&cdev->set_brightness_work);
 
-	return first_err;
-}
+	guard(mutex)(&lpg->lock);
 
-static int lpg_pattern_stop(struct lpg_led *led)
-{
-	struct lpg *lpg = led->lpg;
-	unsigned int triled_mask = 0;
-	unsigned int i;
-	int first_err;
-	int ret;
+	/*
+	 * Check LUT space before replacing the cached pattern, so that a
+	 * failure leaves the cached state intact, and recalculate
+	 * subled_info[i].brightness, so that it doesn't use stale values from
+	 * the deferred set_brightness work.
+	 *
+	 * Start the pattern at full brightness if the global brightness is 0,
+	 * as for single-color LEDs. cdev->brightness is owned by the LED core
+	 * and is not changed here, so the next brightness or multi_intensity
+	 * update uses the reported brightness again, and a brightness of 0
+	 * turns the LED off.
+	 */
+	brightness = cdev->brightness ?: cdev->max_brightness;
 
-	lockdep_assert_held(&lpg->lock);
+	led_mc_calc_color_components(mc, brightness);
+	for (i = 0; i < led->num_channels; i++)
+		if (mc->subled_info[i].brightness)
+			active_mask |= BIT(i);
 
+	ret = lpg_pattern_mc_preflight(led, pattern.len, active_mask);
 	/*
-	 * The callers free the LUT space even if stopping fails, so stop every
-	 * channel regardless of errors and report the first one.
+	 * Nothing has been reprogrammed, and the sub-LED values are
+	 * recalculated before every use, so there is nothing to restore.
 	 */
-	for (i = 0; i < led->num_channels; i++)
-		triled_mask |= led->channels[i]->triled_mask;
-	first_err = triled_set(lpg, triled_mask, 0);
+	if (ret)
+		return ret;
 
-	for (i = 0; i < led->num_channels; i++) {
-		ret = lpg_channel_stop(led->channels[i]);
-		if (ret && !first_err)
-			first_err = ret;
+	memcpy(led->pattern.data, prep_data, pattern.len * sizeof(*prep_data));
+	pattern.data = led->pattern.data;
+	led->pattern = pattern;
+	led->pattern_oneshot = repeat != -1;
+
+	/*
+	 * The hardware may already have been stopped if the update fails now,
+	 * so don't keep a cached pattern that is no longer being played.
+	 */
+	ret = lpg_pattern_mc_update(led);
+	if (ret) {
+		led->pattern.len = 0;
+		/*
+		 * Make the sub-LED values match the reported brightness again
+		 * and fall back to plain PWM, as the pattern has been stopped.
+		 */
+		led_mc_calc_color_components(mc, cdev->brightness);
+		lpg_brightness_set(led, cdev, mc->subled_info);
+		return ret;
 	}
 
-	return first_err;
+	lpg_brightness_set(led, cdev, mc->subled_info);
+
+	return 0;
 }
 
 static bool lpg_pattern_active(struct lpg_led *led)
@@ -1240,12 +1516,11 @@ static bool lpg_pattern_active(struct lpg_led *led)
 
 static int lpg_pattern_clear(struct lpg_led *led)
 {
-	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
+	unsigned int i;
 	int ret = 0;
-	int i;
 
-	mutex_lock(&lpg->lock);
+	guard(mutex)(&lpg->lock);
 
 	/*
 	 * Stop the channels before their LUT ranges are released, and release
@@ -1256,16 +1531,9 @@ static int lpg_pattern_clear(struct lpg_led *led)
 	if (lpg_pattern_active(led))
 		ret = lpg_pattern_stop(led);
 
-	chan = led->channels[0];
-	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
-
-	for (i = 0; i < led->num_channels; i++) {
-		chan = led->channels[i];
-		chan->pattern_lo_idx = 0;
-		chan->pattern_hi_idx = 0;
-	}
-
-	mutex_unlock(&lpg->lock);
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	led->pattern.len = 0;
 
 	return ret;
 }
@@ -1506,6 +1774,17 @@ static int lpg_add_led(struct lpg *lpg, struct fwnode_handle *fw)
 
 		/* Register pattern accessors if we have a LUT block or when using PPG */
 		if (lpg->lut_base || lpg->lpg_chan_sdam) {
+			led->pattern.data = devm_kcalloc(lpg->dev, lpg->lut_size,
+							 sizeof(*led->pattern.data), GFP_KERNEL);
+			if (!led->pattern.data)
+				return -ENOMEM;
+
+			led->scaled_pattern = devm_kcalloc(lpg->dev, lpg->lut_size,
+							   sizeof(*led->scaled_pattern),
+							   GFP_KERNEL);
+			if (!led->scaled_pattern)
+				return -ENOMEM;
+
 			cdev->pattern_set = lpg_pattern_mc_set;
 			cdev->pattern_clear = lpg_pattern_mc_clear;
 		}
@@ -1622,6 +1901,9 @@ static int lpg_init_lut(struct lpg *lpg)
 	lpg->lut_bitmap = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
 	if (!lpg->lut_bitmap)
 		return -ENOMEM;
+	lpg->lut_bitmap_tmp = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
+	if (!lpg->lut_bitmap_tmp)
+		return -ENOMEM;
 
 	return 0;
 }

-- 
2.43.0

