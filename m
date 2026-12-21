Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876263;
	b=MrkYH/fUTprNy08ihLaKljhpZsWbGAfsTjZWoR4zw4Gpj7FZACKKZs7Txg5mGi3C/VZZ
	 vbVLTSsbsswvfEJekxd6J12Vbe6VgMzPnSlvyXioGQtvd1pd81a0JxjA4GHvysqQaAGyP
	 IY8skgTWOhUSQQLfMYLnVv79T67RD7aYs/q3F7ayPFY+NZ0NjEgtfhRh+R4Qblj/VcZfc
	 yFDHSDtpKHrgTtd9mbxFrqFvFPTWUkPEeO8hdVXJFYL4tEzcXgT8DYa+WEgSPJJj3hlH/
	 Y9kFbi9SK1+0lE+POxR9KDqA1xonZYBaQEd2CwW8K/mWjEYAP0KvtHq/KyVkCWgV/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WLvAqD5Jy0LmYbQm/7Dw5prX2NI2xi4JM90pXFnEtdM=;
	b=A9edZYlds1ljwsCycAXxIw+o57OEVFrv2OVh83CDXWnOK9+fZSFM2sUO/7OWcI7yMKRI
	 HALoOtqPKl2QfW8lAiNAKbeDRFwxs7hd0J+Td3LXsnH7LPGJM3b/aEajOWqqXKLf6dY/D
	 6Zc/0cGRuIcwRx1PidALZXab/Lu5T4LxElItj834Bt5XwerZ1KSQSrbJvJhD/4ZgMtSsb
	 iEZVsdKeG82Xu7uyIA8B7D5RiGtaSEoXVkAZ5yHItCLgZpFhcUouAhn5RkNPnhgrnJUsh
	 HHCzov0Eh7ALVvsPstKYEO3MprYZpJF3t/OT5mKtVE3z1db8QQqe6x/74iW8I7ea/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7nyvYRB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bR9BZ8S7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9EC606A643
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9EC606A643
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7nyvYRB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bR9BZ8S7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQMQo3775982
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WLvAqD5Jy0LmYbQm/7Dw5p
	rX2NI2xi4JM90pXFnEtdM=; b=m7nyvYRBA5sNcHXl4fpmUT/AiSeGmeZTaDxJKn
	YEOyvu9us7EJpbACeO7La6DoZYZtvl+MfRfBiuAMisIMiN9kl1Rt7oHFscsukTwK
	zHBMDaFG/r0/ACcN1PzwxJi4WPz2ZjmldSTH91HJXySmmkNA36M1PkAUDJO2ZX0w
	wD3Mjh5BEK+2WER6LwkqFZLqTyeWG97Ht0Czd9C4ulJIZYY8GGThsgmACyEXHJK5
	k+GHS9btTbguitA6evG5XV5lpZUE6++kCCRxgnfTPWTXyV0Wyk6O2rGVmOALWmdm
	chwv92WCZTZmFQ8Z6dWZB1oC6L2N8+UA4dSf5KPXq7jBU+AQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0s3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so361885ad.3
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876261; x=1798481061; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WLvAqD5Jy0LmYbQm/7Dw5prX2NI2xi4JM90pXFnEtdM=;
        b=bR9BZ8S7fueHKxGDf71K9IeibKySeTi9KUNcwNKIOq7Ll8U8dtljHEra/4A99i0FqN
         MGbz1PyzmtZkrjKwsgu+MZbM7Dlg7a1mGWLYCQ7JEk+PxbXjSznDlyg/tQo/1PT/lC/Q
         I4dvNo/gWu9msBBrPZDQ550Hat4JpZeMJdsPqIj25fhv+GiGg6mlOQhNLkRerYrzHw5r
         AUes1BALkX0qJjuUlSiFSjBvqrwOGSuq2duZ2iRAIZaYsUGOX71ObQBIOhfu0psY/+vA
         xnnVu23XefCpXO64paEv+hEZWqD9r6TZLPoxsIdqW5mwCfZ0Y4NmzvBLAiRjPs/GDbOT
         RCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876261; x=1798481061;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WLvAqD5Jy0LmYbQm/7Dw5prX2NI2xi4JM90pXFnEtdM=;
        b=W3cNZPWYfGejhty4BxXIT9aKj7B8wg6Yl/yozNROEhrue+AKZLvPEEZZKkJSzY9PS7
         mJPShwYTOQORh/6N9HWbKtMQvA3NZBFcqrSunxgiswSywKg9JcMCJsmS9DLSyq+4rJpq
         2JXrBLpqhzE57rwonAdffNdvqDmQQ2rHmGiWSLkSG6Ovt2M06UgCfCXq8ow65+z20sr9
         mLVSm+aOMS/b6rvPKqjww6VtEbMeiDZdHITGCVdkhwu3dE0HvBVTXCOFbeG8obWkGGwa
         O1BgSh5BWYLeDeTOJZQ6+4TOcCITysav7gnSdpsdrZPzC3y0yCJ7kutd4Voic21irD5t
         bglg==
X-Forwarded-Encrypted: i=1; AL+hErFnHdkOKH9tHegSbtC54rLM1L4/AvoP2DxG+xMiP1sYJD1kvOV0cURET0U6jPBQvlJjiL4H2cRe1ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI3Yv5H8/Wu1eBw9cJBiY4YpZSkvB1aNC65KWJjmUWF75UJWk1
	6kjs8Ax8NUe4BYgihcv4YAi2gcxUND+3/syct2jZEZXsDbytkIex+NzA2g3OUHlrvIqxvBeIpO1
	zpltFFgl4VFE+tUVyPJi4MQQYzdRFMDepmVA+8Ro5fPWmclNfVeyi1AK7OvpaPAax6PHIUyA=
X-Gm-Gg: AZFdTZfxAYgORn1aUhIYN360dvrs/bt+12wP16NP6QFxd9f1re8D5ZcNoRibsfJu4BW
	zhvtUQnPr9s1N/9ARKQhoWM9YBbEBSltO1XSta5KnzYRDCxqgDJ058tkX2zWm/is+K74HNY+sxV
	rVoULoxsHdYXdP/gW4bffsEJ2Y+84mAhoSgQW+cImzm9+m7UfM7+LibLQXe+Ve8NSBmJ5w1HqH2
	uYhl9r3OojSHoSvPQzv6YSPG/VCykWioIE2BZunLG+HbezzFAhefdM/WTZSt6SkP5lCg9CDp4eU
	wysPt6LQYawEtRGwGaWwJh1Nlybi15ZhelM6fBoWrZQWhTKAwA/KfrB/i2iMOySdTavC8yayFeS
	f9Hwv7mb6/iuLqNAwWsEw09dNwHuEaOHVLMvZnNPQ9dW7VjXtAskgmbAAjV4CfvHaZTXzkTQSW+
	EQ6CD60reN
X-Received: by 2002:a17:902:c403:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f590d75ad8mr63117395ad.27.1797876260572;
        Mon, 21 Dec 2026 10:04:20 -0800 (PST)
X-Received: by 2002:a17:902:c403:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f590d75ad8mr63117185ad.27.1797876260026;
        Mon, 21 Dec 2026 10:04:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:19 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH v2 0/4] pwm: qcom: add Shikra PWM controller
Date: Mon, 21 Dec 2026 23:34:10 +0530
Message-Id: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIABpqKWsC/3WNTQ6CMBCFr0JmbQkttkZX3MMQUmGQiZZCR6uGc
 Hcrezcv+V7ezwKMgZDhlC0QMBKTHxOoXQbtYMcrCuoSgyqUkVIaMb1cM7feNTzQLVhhTamVufS
 2U0dIrSlgT+9t8VwnHogfPny2gyh/7v+tKEUhzAFxr3Vpu1ZXnjmfn/aeQi5PAvW6rl8ctXf2t
 QAAAA==
X-Change-ID: 20261116-pwm_qcom_shikra-a63526bfad29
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX/8kUzQ/mVEcQ
 2r4uxoPIxRyXE596wMd2jh+tmdK4imC5DofdDPB/EtExOUg2eVOT0OGs6c3LRV4fBAQ0zOMvV15
 CQ7FK+8B5A+uQAD84LKL/h9R92o9RCiG7krXWsHb7i8q8TBvaBKAwrvZa/CVyqQ0+aNptkyPhXc
 cKaG5TCkZzT6fniKHy6Mkv5VaonvnHOBpVi6bSezIInVw4iymgBuxGdNJLBAI2CBVRYJvbiS0dL
 2r9dlZxcDsUO9QQqXA3o/JEZYIrTmNJBQQTM2oxcfZsuk+6GWiAPpOHLMzea2RHY8RHjIlvYbPb
 M2QwnoJ1sM3g81MWOvfl6bPbezKPyZwC1YsNXl8d5UTZS+GzdW4gxIwu4/auuOfX1POj2zuxetl
 +uydKNMw/QIu3csCbvNY4eZBDnengvBNW4eiPc6SZ+Q5h4tCwHL68g3Rfc1GSpGx5JxWFe9rgWQ
 k8usEP65JkvBLy9gnGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5D3Hw6DwhFJw
 mucbnUEgc8QVV+YmMorFbX9s3Q2suKt321mQofzg4o6NiYNCwjH2zU5qEntPU5vTlaj4sY1AOrt
 w66wvl6JVvBzJs1Uh6eX5k+Mv3s+4GU=
X-Proofpoint-ORIG-GUID: yhzowo2-7VL8nfqBaZBcu3RxHvrIMQZ0
X-Proofpoint-GUID: yhzowo2-7VL8nfqBaZBcu3RxHvrIMQZ0
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b296a25 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZxpAdfkLfICkaxKmuEYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Add support for the Pulse Width Modulation (PWM) controller found on
Qualcomm Shikra SoCs.

The controller exposes a shared output-enable register and ten PWM
frames in one MMIO region. The driver derives each frame's register
offset from its PWM channel number and retains the shared AHB and PWM
core clocks while any output is active.

The series adds the Devicetree binding, waveform API driver and Shikra
SoC PWM node. It also enables the driver as a module in arm64 defconfig.
The SoC node remains disabled until a board enables it.

The series is based on linux-next 20261218, which already includes the
GCC PWM XO512 divider and allows the PWM core clock to run at 9.6 MHz.

The generated arm64 defconfig was checked for CONFIG_PWM_QCOM=m, and
pwm-qcom.o was cross-compiled successfully. GPT-6.2 Sol assisted with
the binding, driver and DTS revisions in response to review.

Changes in v2:
- Use one MMIO range for the controller and all ten frames. Drop frame
  child nodes and qcom,frame-index; use the channel in the PWM specifier
  and the fixed frame stride (Krzysztof Kozlowski).
- Remove the unused pwm: label (Sashiko). Remove ranges and the child
  address and size cells now that there are no frame child nodes.
- Replace .apply() and .get_state() with waveform callbacks and drop the
  callback-side pwm_get_state() call (Uwe Kleine-König).
- Document the hardware limitations and use fixed Shikra frame geometry
  (Uwe Kleine-König).
- Drop <linux/mod_devicetable.h>, use devm_kzalloc_objs() for the frame
  array, and clean up register and bit names, driver identifiers, error
  message capitalization and the OF match-table terminator
  (Uwe Kleine-König).
- Enable CONFIG_PWM_QCOM=m in arm64 defconfig.
- Rebase onto linux-next 20261218, which includes the GCC PWM clock
  changes, and drop the separate prerequisite.
- Link to v1: https://lore.kernel.org/r/20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com

---
Taniya Das (4):
      dt-bindings: pwm: Add Qualcomm Shikra PWM controller
      pwm: qcom: Add support for Shikra PWM controller
      arm64: dts: qcom: shikra: Add PWM controller node
      arm64: defconfig: Enable the Qualcomm PWM driver

 .../devicetree/bindings/pwm/qcom,shikra-pwm.yaml   |  79 +++
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  12 +
 arch/arm64/configs/defconfig                       |   1 +
 drivers/pwm/Kconfig                                |  13 +
 drivers/pwm/Makefile                               |   1 +
 drivers/pwm/pwm-qcom.c                             | 541 +++++++++++++++++++++
 6 files changed, 647 insertions(+)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261116-pwm_qcom_shikra-a63526bfad29

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

