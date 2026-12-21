Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876282;
	b=AYA0wKlVTXVAdg3IzSLaiDC8o63XuRCIb2So9Tn8hcbc1BzN0wP7bgPdlbKDUpoMM4oW
	 a90HR4MNA6UhdZLWd/AmQRaeDELTz4/jEWzKOD0zsF6FBxttyunZV7OvJCS6Qh4q0jaZ4
	 vgXf/jddjfG9vhklBS6qYGwE3Y6ZNdjZyFtjGDkXys9HF0C6gOMhM0iUQWeBS60P0yhLZ
	 7+xBj89jFnIF2JLBfmK/HNDaawjMFnFxw8PwFfc6WR0PzrmGbYmjess8y7Oo+FvpvSuSO
	 q4UwEM/5LY1txLGuDQHUlF/zT0/5/au2HMelsqz3lR+Oe+M7FJe+b4lVA3KELl5eoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
	b=pSd//OyS92siPRrqe0/DzZJJGuw1vuyneTgeA61dToxMUnTaX/efFdjVmW6Nt2jFktSw
	 bvY6dtuTBDMHh4Q4Fwl+fmUJXXyBMgEDOMq7WK0YDGvnalKRGzF4C8HPn+asxIQlAb38p
	 KEhUwdECGYVDHLfAH3fMfWFzsVc8QbdnxcSswpm9SpgA/2A3ox/Hpy36ybti90m+14EGK
	 SYT8kpp1fk4JzQfOtS1Qqci4LmYVeOoBC93C6EZrFVN2nJWsh4uaLsQyVAm+b2A5eXXK7
	 zlWtdZO4E4ihMDp/0MRKlFtQkUFHIjJiurE9w0/Oghp4bP/i/FJFNDMbwMIFOGIsFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0645606E103
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0645606E103
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQd743455457
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=; b=eKOVMFLs70QD/hnu
	90KTd39rkQbwpQp7wi1mxOmL3xflHAx9wNx2N0o4SmF9MfWQS+C1XPpTKbQDuGks
	jo8u+jV0FCUdXZkLjLRpwn3fqW/b6+B6OOFnSUdp8f3n0FCh2DGjaVVBaEM6UVMz
	NrZSDl2Wxhmigez/TKlb6IbxNt4SxyoLNZakVoPu8TFgIkS1OI//MlELlhRsd7Ae
	Z83OM+zcXl9AII4L9hEK7dwVWe5Ng66Fiz0gQEW78yHAQSMqq4EPk+hOoG5Sa4Lz
	r42ZLZl4HEMV9G/H9pG/ZkZfDEN0q4glzTVsznClWY0QzWnc3w/RtuHrKJA21kx2
	r5FEsw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jtbuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f716ab12f6so745305ad.0
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876280; x=1798481080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=atjT40AV8/8aWSJymr5o4+1+ICVov4zq5S930jXPnk1X2HlvOjhWdIrZO7cFmkSH7q
         gjplOseFlaztTbz64/CQvvr5+N9ycKXdwyK1/u7y1W+IhsUGrMOIDVfdhWOAKviZZ900
         EYYcT63kMmRalKBhNoozpyoWPam73SFAartMnBaNL99Mb4tciij+4CQvLfWq0Riz+hqu
         9qMWUuJoLEtcdaqLN2SRbVA/mOkV65QcMRCwMdWz/XZyU5grnUAWuP5Adqf04vgLvR6X
         cXB51XZoVjQ7cCiMXkJwp/0PJ/wWpxcAfiB2N28PVxkRqDMrbn538kgZXS9VMsHK6teN
         ZFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876280; x=1798481080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=uhNHuz0GNTrwivDinwXMpbA8IqF2xxnhIIKdL3pd1+hlPqNE/qSGy4w069O3+AgJGI
         fqUIrivwVdV29GFzi8jHZmLCrrex4Mb30oQm6qPZSjl8xEczfekkNqbWY4k7Ja1WlssX
         DBsdG7eHadV+gCperq2Ck2ievt+fQWEZanTPpiQTkPjmqc2RJ+Hxh5/HLL0I5UAJOPq7
         FBSVzIjjHmTtcryIrhXhh0J8l1fZxOfssx2sy/iGw5XBNX43ED+uy/7gp0H7Tmb3BV6k
         yyf8WipZ52psD6GB7H4SF8Dw8dLO0bhESd7xvGE/IgOhgMuhazTPXaciKBMwyIJvjU1k
         UYrw==
X-Forwarded-Encrypted: i=1; AL+hErEWU+TCP6JYA0fWT/Ja+fetrq3HGa1HMglrUi51BDcqZpamt/x78jtJMC/q1L0D+t5PX+IY1XNQUrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0CqmAjHkRQdryMPLEkZCtwr+Wi8rdAoT33QA70N+MwMCSxEvh
	C63KV3kopR4qNVHFVQROzWU/PCXRDfRtmU2mtrfQLO/UGptw5Di/l0H392ZHws+kxSxRs8EsPRn
	2hLN8is6+eM3lThVJtDkAkY9KnrUMt21xaw2z0247K3g4ItOgM2iOEm7NgiM35Uw=
X-Gm-Gg: AZFdTZdo9Eeebw8krgO/hrAl5D3HSI04/MAm9U7TVfIH9SN91FRSyvojjQZzSwlg/IR
	urDucTQJRmQ3aLJxH1OTprQBI4KRvvlNHAT8jopvAm/S2qGTMKG0z9bZuF9DCu4fNr9lijPFraX
	2vTtpUQbIhRJ8JYoLWEYRG6ztJ/yT+naP82D+Mz3LUOrwKETxpjdBge60FvXr0kgEpbuIxvk0n5
	sP20cz3mFAsb+T9pMsjEHZ6w68ohYID/kmBX+Dg1aFDtZSDlZ2U1qWKDAX/B8x/X0a+MCMu04oE
	SBHsKJ3ti6XI7rhc/KawIyliffKeJjJ07eg/J/PrX+eyyDrpvJkuqnB6CEJ42XSkfapiU/M+qwK
	a0lJd+jIcg07VzaXVzqVZPPfTZqMxoihaT3B4r7Kn9Gd4Wu/wXbSQZLO3EpBCZUidXMjBv0Q7ln
	id9p8x8ChI
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101435ad.11.1797876280454;
        Mon, 21 Dec 2026 10:04:40 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101135ad.11.1797876279976;
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:14 +0530
Subject: [PATCH v2 4/4] arm64: defconfig: Enable the Qualcomm PWM driver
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
Message-Id: <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: nXVvpwyHhayOnkphtWX1ehOJW2g-3YZ6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX6xJ8ApvzxgRb
 ZO0lNdxqUo/mZKm74we/lWstXj1fmJl/6CQrjmq1Xqr1ZEr4iOGOs8uvyty+HGd4eOPl4MjxXmN
 PqKltGse4tblKOIdf3awRUuTZcWYhT8=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b296a39 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=sEiqxstMgsWj4NH4F_YA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: nXVvpwyHhayOnkphtWX1ehOJW2g-3YZ6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX4WSWz2D5EUxj
 Y9KMBy77DIkI01vXoLluHee8P04LTODWtOsYCwsuVyqvWxmf6cyWGnAGoAZeZfIU34HVRXdac5O
 X7zZlcCN++dFrd4i3QuX8hSlS6q0NJECkA6l5velR5+YhYjI+XS0+8cc6U2aBdfRbSa15X5EZet
 hUlmVB77tWZ8OGCaOGKzpnxBBBmFAFIPhgNCcs2L28OPHD7AiM82wKXo3U49v3QU404ILfeIz7C
 WVPlohvuoq3uBxX12xixclGat12qce2hBBpuKYCBDGOls8kB/5iJrHCF/OtwG2mkuVO9+9yCH0C
 RnAXObZi2Njxtoe0Dj66fwM4HmhkltjuWS1e0MGDFRfsEl4ZqKg3yfAYUHeO1WbVYayYTlq6Pgq
 m7pu2RXE61xLf6YnwHlkCmMSvOMMLldQLzXY5MLcyCY8bZ9qJpWViejAxv0ugBgwE45ssIIqheP
 5w1if9xG1soS8FdXTjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

Enable the Qualcomm PWM driver as a module so Shikra boards can use
the PWM controller when enabled in their device trees.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e837e7be16212b8193dc84a025ce297..427934902067411e218decde97fc5467ce7780fe 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1627,6 +1627,7 @@ CONFIG_PWM_IMX27=m
 CONFIG_PWM_MEDIATEK=m
 CONFIG_PWM_MESON=m
 CONFIG_PWM_MTK_DISP=m
+CONFIG_PWM_QCOM=m
 CONFIG_PWM_RENESAS_RCAR=m
 CONFIG_PWM_RENESAS_RZG2L_GPT=m
 CONFIG_PWM_RENESAS_RZ_MTU3=m

-- 
2.34.1

