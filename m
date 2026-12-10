Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877847;
	b=oH3P3LYhznb9WIRulDohDn8TlIU2YM8K9afPf3bV9KnB10SOCHTapxXhgBP16OMHTl+q
	 x48pkVXNxaidO6Zm6ATgnRdeLM4Um3JlEwU1fg2RTNVvJnD5/5o3gEMBjp/nsOOyoTpNI
	 9SXtx213NlPFFKxvb1nM36pgMjSrczqv89hYaL/uyRBYMzDy8/Mx77dxTBEA6OntzFP47
	 HAAO2ENAxXT2yefCtj3mzSZsBNL1/sQtc3kOFu54SlEEvt26tG12tCZG6ImclvCft/nr7
	 L8EbTbVZt/wMqRstfqnhWSEk3CtFeqRfJm08BdLgvX4uVj9uZsQ6qbzq2BSv5xYNz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
	b=hD18SY1BwNvTfmqtDKRP0fxuFpyUXDlmCq3W7TGcYsN2HOVzXsVz81aArWBWIqhAPrYP
	 Qzp6D8YyHKF8u6sUyxBctXBkSOpCQftxdOdWxFDZChKiRQ+NuJK5BLadL11eZyIEERWdr
	 FIx0VDvtetyWRube/+dxLMavn8v82kNkczPjrU2gY7iQNvDx3fyHmZnVyH1KaRf6suk0v
	 RjMPEdeOfqqa/qcUZGnYe+fxne6oqPx+V2d2gqL0TuZhDo6X2D0l9Zi7tAI23ptB83jXw
	 uO+e0k/z1IL1TzeUIyRkBcUn25Ct14KtGyy/RWnxWZwSdaCBAoo7YwI8JcLSd8nJOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1314A606A31D
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1314A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2DTrG513244
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MEUpN6DlFwxSb2zWoYePoy
	MtyHNXwO5DG2/3Zjs+Krk=; b=Omsdd1wlEN+55RTHXo873yuPRbaWn1tMtWYrU+
	qyjN6mIH5Fc/qBNpE224pAtZXJ0Xoban6ZSUJOyL94PQ/Z7Hs+XPoGgY1Vwu7n/q
	JxvW4ZGd9886GI0iyy924nsl2U2++F9/Dp/TmAOtm3RHLbuYUHidIiKJ+Un+57si
	28XipF1ZQBnfy3Rk5XYBLSRHihdlFIj5G1nOFmrXO4Dejj/f1yyUjA/YO8xHUWVw
	fG0wl1qMDulVZf6jJQPPctT/GeVEJNrat2pMkSLDzUKCep/9d1TLb1AUhL9f9/Zj
	cR8kmrCRgGIwZcZIeTpJioO0zS9OXV14T8IMNIgPcMuJHsZw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k22ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 04:44:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso3034338eec.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 20:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877845; x=1797482645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=FvFxyJby49UHIS/GyGhM0eDZgaAAoL2gUvGQE88Zhhc2CtNRMwwv9unnsCMRqua1hs
         vkjg0xeFiX7yz8ZwmqEYll7rN+25b3f+vJNr1wCrEm+2u1pVopPRrnnM5XuSrGqx8ejl
         HG3jMjXWR7KX1ZvasapcxwZ32EfDliFvPDK4erAenQVyW0aeUp7pixwG1qaQdf8vngUO
         h2BL7pkuxP4c9m4DpwTUkeRYKhMu0bf2jS1FOdCsECF+r2UoaYnnDGn52E3/QXRf47VW
         kWRJzBBgOCwMdj7qPLcH3+3WdIhVBq6nuL8NBNH5/tk+owU+SvA5nRecWShLiczRg47c
         I8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877845; x=1797482645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=AQCwVDSPeM7Rje5izG5GSDHynbpFXJnQ4ASwb9Wo9smj7PdBL/OkF3eb7OVo318hvX
         iL4isH8jDsWImzZp7EOSMhEhyQMnf9gn2IRNg6InDa7L917gSuRxGXKj+ffoPUMvZt0g
         lUF5aulpTrtBiyb9GWHRSzXvmd+JwfulEL+ItG0ESj5IXzyviT/EotP1NFFIkMDYokUq
         74GkA7wxOxi63jzJlvd0cvKSEO6fRu/YpFsqW6HTmUuWjfB8KPp33FN2XUg8wle4boo2
         QNyTS4CVnJwg/DGiOxfqt1KflHzz2UCXayT/wiI3e2zdpNIhEFoblETMtoN3FF7a8Ic8
         RaZA==
X-Forwarded-Encrypted: i=1; AL+hErG5+M91M5KiM3PNkDMTX+md5Zg6hpfypGtcKmgzYVOWuoORsLwrrJlDfie/EUiXWVUSdrSM8ap8dCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzKtcJZgSBYg7/YT3FvJvE9FUceeEND9ID1/LBq0TM3JDv5P0P
	f9v2TQgmhSPPSfEeUPPqcLccLwrMLMBpAJaF9NUIY9iF/oXbGWk9HEKz79v9y4OW1kFFZLX0kOh
	Glz5LIxwulPAmmEnkWfVRIoAudtVtrxxa1FrXdmxt+iYBt9Bq8cJXo3A54Kepkro=
X-Gm-Gg: AZFdTZfwNg4iS+u8YsmGk86q6lMiejUG3JqTAh+88yxZL2Vic8t74OiZ7Yz7N+2h4W7
	7Lg7QRhslxZig6Zye3Zq66sATvFO31OrlBhon+xS7pZLunMVcAPop5tH+/lxOhiit6N5s/PwK+z
	n3MzZyUSAvAHzTGWhj95JiHztRSBCkDegOg2cLxtwa+rpBFjhcBQBDkiZnYfa/a8bc4ryh7X9PR
	QbMbp9D5EoujaOBdXYr7krjyTaM3rAf7hib114DfcFWPHgCWMmFi9qSKI67UzO0nIpJFD07DLaT
	WjGB4ZJZi4Q4/iimgfqk0Gth88G7ppaO8Uv1D3uwhA9lZ7ZKsTbaLk23bDDhYDoWg3VxU2X3sdZ
	W/zJVhLa6uVU9Pk/fAVIXyaAB91G/g+zZQqxBAckbIs2agdMva3kHEM7wzPw1Uk1EFCugMLG3tB
	7e9cvj4+2P2zjZi/ymzEHNz4jI4fu3cdd2PGrJZIBmjMMKDJ98c5myg+nTv51dsEsM8R6UpBlfD
	IXq9ZP6Sqq0
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814418eec.35.1796877844852;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814382eec.35.1796877844099;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:03 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH 0/2] pwm: ipq: Add support for IPQ9650
Date: Thu, 10 Dec 2026 10:13:57 +0530
Message-Id: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA0uGmsC/yXMWw5AMBBA0a3IfGvSVjy3IiLFYCSo1isRe1d8n
 o97L7BoCC1k3gUGd7I0Tw7C96Du1dQho8YZJJeRkDxgpJc0Cnmpj5GlKlFxWLUiUBxcoQ22dH6
 3vPhtt2rAen0XcN8PwNYwdW8AAAA=
X-Change-ID: 20261203-ipq9650_pwm-9a8a75bf13a0
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: JSH-x1Ocb9ctj7AWwu5oM3JR0gHYIQ4u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX5ibvv9C5BqCd
 cu6VjMMS5av4At64AUhNa0nwTQ4Ed4oeooMiL+nJJz8IOQtKDuLpMejOBb7OdlNxnRCvv4lGoT7
 Th1JzwA5gHBK0LP8/w8QQpNstk8/69g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfXyIlp+ApnARxZ
 2HDRqvLzGJSfa27xqrNXLGWn3wyTihQHfO7MrMcOIFwZ7fTjP9ZEkFQsPTO3We5gxGv5kM2Go2R
 2GAlls7eA97BV6nYUobUP3DGhHT+bDGITp7Q+n04g6CFmgekIc3jFTcOwTJreJMhS8cW4IsOTeW
 nJujAUwKFGhOeA9StxgCPzZVlwLUMXXrcNJD7/lW+YVY9qkg0wv/ui1x8/PcgzD1ZZfiKS/CzSq
 pLy7gFFaJ6yMWrX5qT4AXUVaEhYEDHwWjCs0x6TjPSdmj78wsjtjgSQxnlXqX7lGJ+d7ybZbRWY
 Zvjn4D7F0atEy/vMq5JaDR++f4Y8XFqkDpkA3XUNCnuuaMO+LArs+jrHtd5BwoNH+n2rAHMdgOG
 /ILTpyVNbgr2h5rljkkmYWFXYMkiHU1zKdM30W+t3UMOPUKYqFqSq02uIXX6NL7Zh45Lxe9//fg
 ythyTzjZNvoMxqcIVVQ==
X-Proofpoint-ORIG-GUID: JSH-x1Ocb9ctj7AWwu5oM3JR0gHYIQ4u
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a2e15 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hSYET9LbwbRFVwI11HwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100018

The PWM block in IPQ9650 is compatible with IPQ6018 but has six channels
instead of four. The two additional channels use the same register
layout, continuing at the same 8-byte stride.

Patch 1 adds the IPQ9650 compatible to the binding, with
qcom,ipq6018-pwm as the fallback. Patch 2 adds per-SoC device data to
the driver and takes the number of channels from it.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Kathiravan Thirumoorthy (2):
      dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650 compatible
      pwm: ipq: Add support for IPQ9650

 .../devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml  |  1 +
 drivers/pwm/Kconfig                                |  2 +-
 drivers/pwm/pwm-ipq.c                              | 27 ++++++++++++++++++----
 3 files changed, 25 insertions(+), 5 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261203-ipq9650_pwm-9a8a75bf13a0

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

