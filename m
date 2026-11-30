Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073894;
	b=R1EvWiQWvUeav7dapTWLyWzUKn2VuAJLaCRx9TREfCbFo02mk0X0XB3lRCuM1NZYhkcy
	 jF9EvnrEvhtujcVWxnt+fsrrnA8RScQjGqcnVdipRnKVH2h/FMumFEKyDx73w3BJgP6LW
	 h4iMP991hp1p6g/WQTJkSRwJN3NyWZn199HiuDxyhKSB/2UgLAvgYNUx/axlz0nkD2juZ
	 ArSggOZnUP1/CgHxTtuNMYVe8dN88rQofjbH+JgjoilVW8aPuLahCVgjodpNHkm7cQwFD
	 cKcLYJ13qBnH6Cc/9TWLkpZV23KCB1cWbaPtBe2Qh5Szs/f5/krzcvgjPthsjk7kgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
	b=Gf3hGx+TbcjTEvKGPUHglUJUQW1q53dnXzdRbeK4pwwJKz+9VtM2bJbmi4z4tMrb+9rq
	 UyhjeQQ1uDjRKZjvOt129t4MRmd6A6KR9pa1qRyUNGulPbnQbjjZQGDuCcFnCu4nwzkHW
	 lu/PKHG1+rAimumJDovIA3LL9D9+3feCtqwdnZN+IS5n7kIfGTN7yij7Zmp0gETOZnnAq
	 zgXSfpNp7kMF5P5+aVkbpsvS7hvMevQO9pfdEhHcndhrY4VaqgKxUvhoqLeHG1tmczu4K
	 ypOkWnxt9DhVn2T/P8+puzBcVhHQ2zNplGZrVii1i0qnZeIqAZ7oJLUzjzkVi/dClgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZaOO69Q;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8339B606A31A
	for <brcm80211@lists.linux.dev>; Mon, 30 Nov 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8339B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZaOO69Q
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15dd124bbe7so18408567c88.1
        for <brcm80211@lists.linux.dev>; Mon, 30 Nov 2026 13:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073893; x=1796678693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=LZaOO69QJezNTRDukJUbmzQVlCl7q4SZ+J+2Io9m+W1cwU/SNT+K9v6jNHaNyV8yJ0
         3g96uIPZeWqkU3z8LM2onu8aYRwfzgPeShxK2q3MZaJDcAQrPY7YaTmpzZrWqYOEv/3m
         uHpiiqi33o8QmBfmOW/JXMPiI+yOkZ6YbpvvsYZY++4iU90cNniWLkC7qaRTVE0IJDrd
         PxEvWiOLEPIJIQgdnMohT2T1pBlmIPegSTwYACFbPLA9d9fEUtihp+YZmwYTJUHLMFkC
         YhDTBFtabsHWC1KYmpLjTfiIG6GR7PAMiarPG5hIANs4lSiAGbEXNPltNKdZ7dQI+RCG
         Rv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073893; x=1796678693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=VdBB4nt9i5nFTeRx75U1Vk/reZzt9TQKsck4lYVqZ7Y/Q6j9nq9KFaA/pTrYSYPF4V
         RJDJn9iVI3t6nJhDHbRnDavv665xFTT7JkCjjdfdKxIBimecAQxyERy9hksVawxe6gdJ
         M5R2c2nobmnZtRZhsetMWAalXTx+8NX33Ip8XaAHf2ckjfCna5nDC1vum6KBTsYqJKDp
         FtImb50Cgtju3ZFE8KUiVZwETFedzIEsFv4Km6GuHQmpc8CdOXgIUQc/4HyXo9Ls/LHZ
         dhsWk+iJgD69eMwBUiv0Fe4piMqZeYQTjgfV86kNrWHdcYiUO91vIMFFk1AIGcPIleC/
         q9Gw==
X-Forwarded-Encrypted: i=1; AL+hErEKtAD+mSnyeEyp2IDgBWkCIwtdSMzsbYTMvqCFJ6CRz1/7Ow4goIjk2QjPOMLEeq9NlnZVMniYzFM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+IsTlPHNh2UFRqPNnRO0KMv+Owazzd1hBVNkBQhl0vg3f1kGBT
	AzaNElDpKiroQF8H9rXH0DwtkE24oFqodDNEVH99xLKlLEKSHlWvmuYX
X-Gm-Gg: AZFdTZdr6DNy/Lkbx0+cLWeqOdpsKcAJo0odZ/lIoWW1TxbwhyjqU9G9Vef61NDEzmb
	uysd2n3mj7/36jwidFQoWveTuwZsuVtsv3YGLBIOzObbzfX0W151LAoaVMPda/Ud7yZysWTe8SM
	bGaZpsSW5PB9pidb8cNXToHdhg0wNSQcN/A17iIOG9woXTo3IOUwlm6Iqnnfx7pxKXw/JrfJB1n
	/+UGYlXhUxXzptq5yPDDtjLbuvEnJ7RJsH/QTdEPPGF+gd6dQ7Q1qPbbZTmo8YrYG+MIf0My1L0
	kBl8zJbmfNqSXY/WrsT/MCTPgX/al/hob945FwAE211PTCm+tYccYmX2N/Fm/tp5nCbYoPOZBl5
	hDQuZevcfEXEE78u3X2RGCKd8v3wNJH2XjFZXHV7Hp9YE5RiHADkAWVyBR9zlBzVOiFJIVFFi0P
	soOhCx5Bj7pQYikRPvePgv7jug+93Wdr8Ip/572RKRQJKwEPc1Cqgndh1o0WDO5zgEPBk6IuhMK
	sIntsYP3SzCfZRWEVs+v0wCp27xq9acpQnYo8amf01wMtXSPcw6Hz+nIHSBfIqHSh+bLl32A9u0
	40mFHlOAg6ekhC4VXcEuXlkkSpWmffzst5CVfZyo9tp3PN+q
X-Received: by 2002:a05:701a:8148:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1b55682362fmr32781940c88.2.1796073892575;
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm98505452c88.5.2026.11.30.13.24.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Tue,  1 Dec 2026 02:54:46 +0530
Message-ID: <20261130212446.85622-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In brcmf_compare_update_same_bss(), the firmware-provided SSID_len
field (u8, range 0-255) is used as the length argument to memcmp on
the 32-byte SSID buffer without validation. When SSID_len exceeds
IEEE80211_MAX_SSID_LEN (32), memcmp reads up to 223 bytes past the
SSID buffer from both the incoming BSS info and the cached BSS entry.

Add a check rejecting BSS entries where either SSID_len exceeds
IEEE80211_MAX_SSID_LEN.

Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 7573171..fd09c27 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3619,6 +3619,10 @@ brcmf_compare_update_same_bss(struct brcmf_cfg80211_info *cfg,
 	ch_bss_info_le.chspec = le16_to_cpu(bss_info_le->chanspec);
 	cfg->d11inf.decchspec(&ch_bss_info_le);
 
+	if (bss_info_le->SSID_len > IEEE80211_MAX_SSID_LEN ||
+	    bss->SSID_len > IEEE80211_MAX_SSID_LEN)
+		return false;
+
 	if (!memcmp(&bss_info_le->BSSID, &bss->BSSID, ETH_ALEN) &&
 		ch_bss.band == ch_bss_info_le.band &&
 		bss_info_le->SSID_len == bss->SSID_len &&
-- 
2.43.0

