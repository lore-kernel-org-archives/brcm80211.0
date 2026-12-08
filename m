Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734782;
	b=Fdy9HVCf5GsEl78LX2T4FdE3ALWgpJExZDW7OTKqlrYbGbsMOnIPhHX+Ta1ENrqTtsBK
	 JHkAx+zaNCvvDGbsTA3JT6WKN5KjNaF+YcERaF8jEnOejmqXur+pW5f/bjLb4ZWz3ybVQ
	 3ZAjO3pgk+QYWBA76c55R413UmT/7b7w4arJO7DdxKXoIK5tKe3was3WMMU2putyIjJin
	 UmDF5dQjMYD1vQh/hCPRy9k1zn5opIceX/o8+kkl9fSF2t+qc/46h/Ym828J28HMwZ3Vc
	 2C/LWQpb1kUiDl+eGUiCCV1uIwbaljN9d57Mhdn9S2BbSK0gWe61CggXzI8sE24EbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
	b=XpTVF/ipdL3NFYSlrfxK9EG7Vy9OrfDiwSD0zVUwjKItYU1UJoXIeWF0NfLPMRA4Hs8x
	 NCkECdpfFWxJ0/dhRAERhATQCxIBZ8ObV5pxSf0XWT0dVD5rEN1WZj6Qg14X07sWeI6mG
	 bP1/+26B1i6FbaguSYV9aAvYlR+7zAjb5Tc+wUBwE/Ojh8LwZ5wJZiBfTuU8FQCHR7NYx
	 klQlOYMk8tNDXX9MlDPQDlEXu6a/5m0S02N4VCMZ5RHKSVIUMzQP7EuM58dw1nRHJJcUy
	 wOkmEJBZsMo11Y4gsQMXNHkXog3qNKvZrIIfPLXrPQON2EpjEAEIr7HyIUzpCgl8fNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDdjON+B;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458A4606A32F
	for <brcm80211@lists.linux.dev>; Tue,  8 Dec 2026 12:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDdjON+B
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so7031353eec.0
        for <brcm80211@lists.linux.dev>; Tue, 08 Dec 2026 04:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734780; x=1797339580; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=yDdjON+BDPo3+MAL1h3PZMo36nFJ3ATYYaXZkoQe1JeCCxqwtviUI25UW9adm2zAEh
         JsqzsMUvRDosMx6WNTxbzr9HFhSugoVjQJOnG++Z2sH84nsSqi6kx9gsEVAPYwlij83f
         wV87tE4mdwpRKdhQXR7iGMuogP3EdJ/LTcl0msvzhhuktP5MJJgdxvDM7yyXnmVwcP3J
         oDT90QtKUg0g2LyXsAPfa0lHBJMEFb32WZhurv0ZlbvhgRqq/iL4yKsOzEs7hK5ydsaw
         JJFYKyJxHRpe8LcYMdwrLmTjyHklnezSZ3cFjcvyNHJ6Y08kiEUe+N0OVfCBH1pAARXE
         Z2XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734780; x=1797339580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=x1Bu5UpINc/R8T0Qmlxhf3DjuPOWQMYv3Scg6LFUbxWE+I3XpkHiZiG6dMX5ykzXto
         XPdebK02x1ia1PlkO/efvDaaD0e2vvW2GYMEkook6pRiYyhUIXJLb4yWhcLUI4EuAk7a
         YMSh+u4XZVaW7zkyoxdD87I0y0XAKAi3HIH1PklLaz9wRUn2IqNRnX5vyh1jdksqnNgB
         TQsg48beyMXxUdR7Na0pLDsPi9oOnaAGD4k9DnDre1aQ1pf8lHcU+VmWu0SyKUBtHcrk
         c5k3ql1fQ3OPWiene5cpyOwukEMLCfxWyabaRDPN/dwAPxt+mBuu7iZZDdnaThNv0ggX
         DjcA==
X-Forwarded-Encrypted: i=1; AL+hErGjgZDHDKb0136ceUI4KIY2XEaN5TJyN1bmSwiSJT6g7Qj2wC4tg+cVd6gDsq/wC7UrNb7aQalrYxA=@lists.linux.dev
X-Gm-Message-State: AB4q+uH083Qi96FXAcKMa3lSfChVNTK5qMqXTMQh0/b277HteCO1lgaC
	XLq9UmApaQe6ThLsvLax8aS7EO+AbL31DYQ5H5qQNhNfPG8+0JSlVY2l
X-Gm-Gg: AZFdTZeRhvKpMA8bOLbBSqfmyVlPYiESJmf2KYAZYEaaX6gfNIlMRJBmusluEGRXyfd
	z9e0JXXnlOeT1IrqmGEahEbE1jquJAb789ZpCxscef2fMsfsHhH/lxNA1qZQzzzWxTbxcK2poY1
	/kPcJm3CIHNnx5CNtt7zGTgA/II2T87n4kX3Di3pOsV2CdAwRzJPW09MHKNJZEmQA0LqRt9XlX/
	YGSNfPlffr43YIJ3Wte990X2w+A4ffFPIzSQhwL9AtgALCdVsQoSQ5dIJKkivBK4XnneiiWHPYA
	UKjKzzNqjct+3D0L5CPGZgIXfIOw5qhBYp2G9lkAmfY//yC61jxCRWhd3JHDmg1E3R4AelfonRZ
	gaqmRcRE3cTTXVlBwtNGIGtd/YwrBqwjrpXJu7opB1PEWs4bLOXgr5/FdtShUgbMGTHXBZs72fy
	TsG/N87qPkpLr30SiCiAMBDzNSBKuaXQAHkXqdWwzeAQmF/rNSbLcmo7ghxNCX60iGdNsb+fTNG
	Tpl+cpBt1NJsxgNAS4wUpQTmk72tzYzAvebZ1OU5j8mgn/fvjMfY2HS+ypCcaUijccLB/qLj5th
	avCJUZtf1NHduoqanzslRIUzR7jc5zt5VsMYXpGs3L6kNso8fg4BrRDAc4pfushuNMddHtPtFhs
	=
X-Received: by 2002:a05:693c:87d1:10b0:389:a992:beeb with SMTP id 5a478bee46e88-389a992c168mr2934217eec.14.1796734780296;
        Tue, 08 Dec 2026 04:59:40 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm56691352eec.23.2026.12.08.04.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:59:39 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Yogesh Gaur <yogeshgaur.83@gmail.com>
Subject: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in
 wlc_phy_compute_dB()
Date: Tue,  8 Dec 2026 18:29:30 +0530
Message-ID: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

wlc_phy_compute_dB() reads the second most significant bit as=0D
tmp >> (--msb - 1). When the sampled power is 1, fls() returns 1 and the=0D
shift exponent becomes -1:=0D
=0D
  UBSAN: shift-out-of-bounds in /build/linux-t3H3uO/linux-6.8.0/drivers/net=
/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c:2512:27=0D
  shift exponent -1 is negative=0D
=0D
Decrement msb first and read the second bit only when there is one. The=0D
dB result is unchanged.=0D
=0D
Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")=0D
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-=0D
 1 file changed, 3 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=
 b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
index 7eae73ef7e94..2f57b2c37f29 100644=0D
--- a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
@@ -2193,7 +2193,9 @@ void wlc_phy_compute_dB(u32 *cmplx_pwr, s8 *p_cmplx_p=
wr_dB, u8 core)=0D
 		tmp =3D cmplx_pwr[i];=0D
 		msb =3D fls(tmp);=0D
 		if (msb)=0D
-			secondmsb =3D (u8) ((tmp >> (--msb - 1)) & 1);=0D
+			msb--;=0D
+		if (msb)=0D
+			secondmsb =3D (u8) ((tmp >> (msb - 1)) & 1);=0D
 		p_cmplx_pwr_dB[i] =3D (s8) (3 * msb + 2 * secondmsb);=0D
 	}=0D
 }=0D
-- =0D
2.53.0=0D
=0D
