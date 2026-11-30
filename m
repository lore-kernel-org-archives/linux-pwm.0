Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046587;
	b=crKKzG0gpSbkWv2oDsmJuJdg5wSFVKHYaRdwWP/OArotVL2uzNxcL3gfaN5+f17a0isU
	 cGLizdd6ZaG1JO3IjwO4f8E9mrwi597FJ5Lyu12ZJbyx2gj97+ttHoqwYbtpv/IdimhUB
	 C7Ij17tPicPI93SJNYQhb3sGqrC0nzBTt4y6GyahRk76J9zshY+DX28yZMmReVI0UguEu
	 VuvTpTEj2sdnjP30lLToX66Iu5ZYM2zBH15wRpm0bsEr/NwBTAGZNaBOUUa2CLht9HKNM
	 aCcGN9it4uV72G+oFn1dS/DkUqYYgCoO90eYmESQrdeMBIkrfmuNW3qpU3fIDUj80rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046587;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hcwyaNSWMsm1kxKuhNRuZUJenzvwhd/hdUG1tTNml6c=;
	b=t00bTiCQNfUKvNwNAprYKsqk53JX1z2lKX3+CWKeBo9sTlmrisJGtlTO+pvPrlasxBUp
	 aPyKlk4XCrJeJRkTHwX3IO+ANY8i2pjiQmruUATRO/3ArtzMNbNDMfc7CqF0W/wOOSZXy
	 ly+fQavowq4eJnRft2WkqvwR6p7VCGosWftIMc5jHi04LDfMnmUTRJ0EmZ7JzX2sV45ya
	 ozb7euS2bDhsj0otuDuf3disxdU+d6bC/ABDFzhZZLMtvF3L25J9Ju/hiYV4KMunqhIZI
	 ONGzT7MpTs8oLDLv8rwl2iV4NaZiU8EPEecwLuDp/sV0mq4L1hqO4h47K6v5o5slIHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkkAYCCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC135606A31C
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 13:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkkAYCCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BC11F00899;
	Mon, 30 Nov 2026 13:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046587;
	bh=hcwyaNSWMsm1kxKuhNRuZUJenzvwhd/hdUG1tTNml6c=;
	h=From:Date:Subject:To:Cc;
	b=QkkAYCCI9M424tXTF/cxDHJQdDjutJr9r/K1ZTZ5I/QsJxsug0KTaCS0zb1JZc2Fm
	 eJoXmfayYgb4rCBjd9fX4M4Q2x6cvUcz43LPyjfVvMeJRHUXXLcexcrYBWjAAaoB6T
	 /70uorsQ/kI3eMeCzzxeveWZFTpcIydjDWKUq5cELSA6XsSTx9TCUFrR4Zm+vt3GEw
	 9Hzo8/gxbAm4H9hTqjBLaXp6angLsvJCmBum+LjfOZj2sIcH5+2bLGCsEgrAi8dKzQ
	 NemVZnQH6N0ZG9HrADg+GNT2MnK2Erz2PkduCQkVFhuqDxg/72X5ocKIRgwasXgYxU
	 NGx+8akQWme0g==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 30 Nov 2026 14:49:44 +0100
Subject: [PATCH] pwm: img: remove redundant
 pm_runtime_dont_use_autosuspend() call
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
Message-Id: <20261130-pwm-dont-use-autosuspend-removal-v1-1-aea536a0a3f5@kernel.org>
X-B4-Tracking: v=1; b=H4sIAPd+DWsC/yXNTQ6CMBBA4auQWTsJrT+xXsWwKHTQMdI2nRZNC
 Hen6PLbvLeAUGISuDULJJpZOPgKdWhgeFr/IGRXDbrVF6WOLcbPhC74jEUIbclBikTyDhNNYbZ
 v7MczXbUx+qQN1ExMNPL3t7h3f0vpXzTkvQvrugHhSjKEhAAAAA==
X-Change-ID: 20261130-pwm-dont-use-autosuspend-removal-bf5e82992429
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046586; l=942;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=SmEuuMhqdZan0V8BHOfE8Ni83EOSeWJPhuMjcL5qyu4=;
 b=j28aHi7USLCJiaBBG5GMhUcBj0x9JsksrbaHY7c4I3oyOS6i+8GuRpUbNSvWsB8Q0lOW4juv9
 h3ES/UOAHXcD7PYsjsZjCd4Rj/Ryy24VY29kzT4e6GmilmJ2O32jLo8
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
driver core is now responsible for undoing any pm_runtime_use_autosuspend()
calls on driver exit.

Remove the redundant function call.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/pwm/pwm-img.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
index 91e0b19f0c08..34e6d68b1d0d 100644
--- a/drivers/pwm/pwm-img.c
+++ b/drivers/pwm/pwm-img.c
@@ -330,7 +330,6 @@ static int img_pwm_probe(struct platform_device *pdev)
 		img_pwm_runtime_suspend(&pdev->dev);
 err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	return ret;
 }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-pwm-dont-use-autosuspend-removal-bf5e82992429

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

