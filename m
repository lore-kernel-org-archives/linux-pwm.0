Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876277;
	b=gT+LxNjQ1qlW8OiRk/JVKFJSoAw56JydtL1Gj0oksHl3LpQD092+tVNbjiB3CdGNukC8
	 zPrtsBD71a/pKRJdM2PzpPcXNeFF+a6ZZcruA2ambAbjvIfU6q/UiWfAVqPCqtj2ru7yi
	 Wl4KxJydk6Gfpwx1RtvtSACSm9HMXScAJser83cYFJ3dLHwsk+ltjqwUaBWWyIVIcX3Re
	 MuyNO3PKJLL54nZ3GJTT/Mvd+Qi/4dyoLtp+01wj9GJVWNmgMBUbE1LF9pyfCtTpjcKmr
	 AEz0Q3Bf5xb6uBwwiZE0qNfGe7MHtY1IiDSo5wIGZ9PxPIVdBIOVNlecFsz+nEqcfAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
	b=2ChWGrrngjByD1p8eFSJxcsfMIeeBj4E1bssCQhAifoXKZAXez/Prf2SANM4G6x7zCEu
	 ExvEU8fKZzOgwwzhsLlFWwiry7LfUmGX5CN+Icly3RDkOU2eetdle06o5H8LxJl0hdgfh
	 64wvfl0j90dWYT2FIy0gT4UQcTGub+SJQwxj40HbMjPwxsgzShwPl/b7sHW53KO6dkOjU
	 ANOxs/9XdvmVUn6kUdOQxm9M/SYfObwPpinFNm0REnyB38oDgR9PWsVFsRY44ocwtXzSr
	 criLg34orow3WHmd6hVrv06rDSHFmRBzQjUbsYm08GveWG4vEP1oKXOGosLi69pDN/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4609606AF6B
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4609606AF6B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFSaKd2885252
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=; b=LvSQBGbvTLnhtXU0
	ptXAHBd4gGFqlNyAnu+UA0tMCWq0kDSpuaa1k8x7S7Q0VpL6j+7zuyfCIDgNsMG3
	Z7zxej2/38oHkkp0d54ple3PKhaE1JzrOOQkL1lvLv81MHBOwBvHcxSQ1miq4skN
	1PvkdM94iBZdN6/i6YnFCCTjUxoCgB9+NW1Gl1Wu6N91NuXYhAy0y4TOhNOHYACZ
	kTwdzSWT2Si78yHdjVX7WpBRq6ZUhqWSUxRj6dyYB5v9H7NYbATZjWCaJHApqVLK
	pUy5t4LyTmhFfeCZRpfem1o4wcwwnX5v8rCjbptdtNWwhxhXVC6UvMJvbWqBICDY
	QIJ6og==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1jad9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so366045ad.0
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876276; x=1798481076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=h5AeHsvYhYDBCkJ061cHawnbbHQjvcXLpU6RFo8n2VM8rO1HG1mevf9/TH5amIBOZN
         WIgeR6alECrIqwdoUm9dLVRVJ3oqTQFoBnt9XaZdPYHsS48mRoRje91adtdIgckQymRY
         cvsZbIzbqOTfQLie+AjeFT6arFBF8CPafC/FkNsE5uyIJTOIfrQf8u/jPbYKTCx/Gf4W
         Tmgv4Inx5oAzFwWOZrJ19We3fPVLnDdTaG8ICoqNJfK8FgYro5CnBd98BqwCQgf7jZPH
         0a1DWifluUk0AtrxnvPSTwo16k0zGIIUobAblGQgaNcrM0+xyWnPQ0Ziccapg53QdGPa
         yMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876276; x=1798481076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=aCkfWZpYH22hLW/kEGtd2jcXc/AwqoTbqYtkonQRssALZZs+qUXPeAzCp8oPe1a57Q
         1zH1eTaReB8ECRBOhdtL44w6e1ktvxN6DpFktExImqaSfP4BQkzgl3OIyAL9ZxuWe69v
         Vnz47YCjRvydjxWLcNXbMC8YFRF5KL4HqgULHjuRNXjLJ/wb+VqIe8tnn7zn12lqOH0B
         4EWpf/euwybjm463kJY+nHxWk+VWkupg2SM3zqog7GzeTVu0XVFatyqdqtXiQ7zakelS
         G2aJZntMEpnFFD9LaDT/zUzipcysXHQ+U8tr59Y2ECY2F8RFaLd9yxPtYCtvobtpH9k0
         2JlQ==
X-Forwarded-Encrypted: i=1; AL+hErHkBjPp/Urhr6wNtDvTmRPoPryjTX46XgEHN+QhU94f+4KZ1GaQzanvORxG+YwGCATkIF8L69Zo4v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf744+ww6VTEcpSZpBqy2fK5Jwq6YEf5Li4hQCQaoj9LXSx8fu
	/eekG3X9knGOPIRTC5H/DSP62pEBpU7E6NciAKcu8rVoTx1N02KHfl2d39uFdI06eY6OchW78i1
	Yk6muCB6y42vA4DNEsQMQ0p+IKCBRusLa/XdQKEY1M5gbLvSTSAYem6d7ryTPY1I=
X-Gm-Gg: AZFdTZcfl15MxEzYpkmMP5uSLgZtLS2CK6Lw4wIa3ejso62PbsrQlcbYzzZIPqeKZ90
	SugEAuBNYCIU4dXQPmNLHZuAUivftnG8x/ZWXSRiCK8iHEZokHTF/byUXpUUXkvwlRR4HKzyFz8
	l/umudpXuTKMhjhQrCe0/GCRJFKDR4jZpJ5t8tt54vk1FX3vapNmJREgeBCcDqJniclVHYWoW2E
	qw8Tpe9dqPXwAMT/Scdlor+A5vjh3Nc9FZFLfLrM95Bpqszz2H3SwqpazM19s5cpL7ICwWvTBNg
	W0I2O3ja+QFxv1cYfBm9cg8XtdHrhOI6sin44k7vWTdVig1tXSS8Q4Lm+2dESuR2dt6MnTqcBFk
	3zxh1xtxJQeVS1VJu4zwDWfW1hujynA9H3GUs6wnEDHQMLthHyvXx6PxoV2xQ3LZYboz5z/ApEx
	ivYpeAeHCS
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176885ad.10.1797876275639;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176565ad.10.1797876275143;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:13 +0530
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add PWM controller node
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
Message-Id: <20261221-pwm_qcom_shikra-v2-3-128cf98b2ad6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXwOwRVsfBTH0Y
 bRcSkSY76NrVZ0zaZH5jSM9VaXIlQov6ZrYOntgW0FL/KqsbdvC5VIJbKCWD9MoH4hZRDiNSRSx
 8Xfxbb9k6XizseVGkc3yUHWFfyxbQws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5fR2IQ870uyp
 ELf1H/1LxxU5KNzEoiBJFcUjRcIedYTUaNYoUBKaXZkUGUmtrlGmjTylOpHlyN+r02/0icqDoAm
 nvQWsvHRSEKAD0GMF1BcWDXY4sxnUDMa0Md6ORT44Nw4upD/BJXqUS/cz4VEng+im0NCtEg+Jie
 6cKjrwKpqkxRD7bV4/rQZRfkQQONtqMt9sD2dSHbrNAN/voEurh6rN9WEhEzT9KcTLVOp8oLEaW
 6O1jVYLVGEjn55jt1ZYBaDaqV06m8VmtS4CA4bO/XeI3QRv+NAx+IKH0Caxg0G0RAQF+RSJaXDL
 w/SMqguCIaMONPIHj2z2qTjyds6uVDm6vhoeg/h9HYDeUrzyI6VaWlIJ2u765naAv3HXtbdzMZN
 /OCm2BuKqlJMrWMzA2KTT0mjZMKI6PbVv7tVj7tk3XCQoDI+o/ACXG32FSlIOVbRGrjAL56NrT+
 0j120NuP/aIMBi7oIQA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b296a34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NBgptWoPGZhDPHLgi5UA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: IEI1Qc81enF_HL-HZbeSrMa_9DpBftKN
X-Proofpoint-GUID: IEI1Qc81enF_HL-HZbeSrMa_9DpBftKN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Add the Shikra PWM controller node with a single MMIO range covering
the shared control registers and all ten channels. Specify the AHB
and core clocks and request a 9.6 MHz core clock rate.

Leave the node disabled by default so boards can enable it as needed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..272c4149f55293b13a4b1f9c5cd8d64846620990 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1306,6 +1306,18 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		pwm: pwm@4700000 {
+			compatible = "qcom,shikra-pwm";
+			reg = <0x0 0x04700000 0x0 0xa01c>;
+			clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+			clock-names = "ahb", "core";
+			assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+			assigned-clock-rates = <9600000>;
+			#pwm-cells = <3>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

