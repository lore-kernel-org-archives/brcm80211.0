Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161673;
	b=iuSsvxemcDxSrLd0jIWN6+VaqfpkiHgUoAtRJEskw23a/ohjJ4SyZWA6nox3UIjePESy
	 TtD3EHZdd1K2sFz9ZKNCZk6WBw8qUuJ8dcB3Nn19AuPqeGUreglIaTF8zG8ZNjUsFfZxk
	 Km++w1CXTmKj17DUU/Uv+OTzfpUZ+0wqR78IDmIl7zQ2cmVbmwFibdEEIDSwBwdFXIvdy
	 kVeJyH0XS2eRWuY5a1E5m0vC0qOyPGpbB3NyektNFOe4aR2vtLwKsw096FSOKt/dyLXhG
	 1lAS295yZFd+6uLcLWP21qU9yvYylzNfBWFXJljhDsSLaj2L1mgQafYOuDLUt0+KTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
	b=FS1TdcHTjxNtLPKoSPW6/kHMxxp4rBf4MH8fupVgQL/DKMNsm9PZ8u+3xpoEBggdkSEB
	 /M82g1VqhGlyhAFf+K1TWA8pYldpoFj1cGgSCMb2wZLm9IWjV1skMK7uieptUsSUZLcDE
	 IhM/xGISnlqG7NoHLtl+PgJs/y5tLGu66iW6Btpq//0tHGGFw9agdcE5UNnnh8ImZ2d+w
	 fshh073IVkCu7b0+HylsFlNvEcGts0oA8BGClyZWA8JKZr80bD8lcsS+3W4n++CCgOpAe
	 v6Ub7Fu93jvkxMjbpx6zNvULKGEjgIXZhDduGVNQeVmnvwnKCXr4vYWxX+ELL8VTR+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoqP634i;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6504960A263B
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6504960A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoqP634i
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2746109a12.3
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=JoqP634ip4sXXchBZQSiiPrden7uQKpKOaZU/FEfF/2ytJQyWOP28fnGCr38FtmcOj
         +X4pYIX+jtH+8w5OjryoMfG7jAFaRqJM5CxCyE3/8UR+k3cU+F3LRUuCvTfNjLzAujE9
         VR8wHTLtml4vPMYe1EvrTiDvJjKAonmryn8z4wKPJP7o83bIUaSdKGEyK7WFNzthXPcY
         j70FMkhYVonJbyCf+RUVDmvpBx3wy0nznGoo/ixfOH3mg2T2krvrEYc7/As1Me9kxYtq
         Sy7I6UkBpEwXiWt61cv28LZOnSkaCTFvJ3Hd+MrEHuvuVvuK96GE374APG0FM5NnAGvZ
         QZvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=yEWD6CoQxH+S4KujillZrrq2ixlDV3TgyMOsdyfVbFPsoMGczKzn6xArpq+CDivDlO
         aJeA8oNyLK5A5zrNYDZn96I53mELyY7+N5YcrjV/2Qesh9F8N0kiDiGT9WmTt+/gWVLo
         k/TN7GEGoRN8X6yQ6FCrCVc62VA6YNxEbfF0PB5e50W0HGsZNspGdsFplnqesR9nyDnJ
         wUtApw9QWM3v/ojT7H3PZipI9yco5CsMUyT5QTkCWPHogY6C/qZvVMoDtYh4DxE8tK6g
         KN3LidQFMNBe9XQZu2DFraHEzG5ZwSXCAG8eUlcSAcyJMmyI6dP/b0vzaUzSO4a/i6x4
         MT3g==
X-Forwarded-Encrypted: i=1; AL+hErEE5QFJar/tXR4gy7o4Su+Q3GWQccpcJTiKouqBaA853YnfO9tIzRm0cI4e5GfYaI72yAHCY4gTHnM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEQeqmJ0DfBtGgntiLmHO6WNIFV3X/EdJy8s9XoaTtbNtQpmTFW
	1RcPfgXWFeGAj0UIBsqiEa5cohTeDUpHirxlXQr8MDjJlFbkHG70FRRh
X-Gm-Gg: AZFdTZfF8Q2ov9NGhhrjCU6ksF7qutQzLpCkJDbi7HKvrVvzhtKxJKeyGAZX+vrYAkU
	wn2XLxQyhZyeqt8rMEYMCU+50OhIhy7crVdqxjGF24FxPX4u6MS0PXivbE5J0IIW9ksKUvIdlg/
	qQ3otI39alCtz55UuF0Gj4kOQ2YYhyF73eJMN2ysuwvtFLepUJemrA3LBOm/eS9gqUM7F95nMN+
	3uOA9wui3gJas9MaomF81EvKlK6BfemuRjmQZf7loPdhoo1ehe8T3KQlt3iyryJ1vYyKME7IhQS
	WBHEwpwqgGS/1XVeIjJkO/k6Y5a3K7I7Wa/PgP2/4fFyBTF9parw5PPyu+eb/AkeESypwCSBOrZ
	Zl5bNNlcSYT6/ER1785u9Z7M3pFBr9zXXEKfOYRbtokwU6nXjIrVNuOOZNoKqGmSlUc6btLBFni
	m3NHdpJB62FHdK8us/tnpvYyhuOrje3P1PFa4dVOJEyJ91W7zFVIQAdR7IhmTRtumFMEvbRqCUD
	1ZYK4lA5d04e8a5a5492N28YMMBnoZbxZCrBUUiyAP5OZdb79CYGjmUmwpJM97GjzGtTWBbQWIb
	xzBlhXxlv2rx+TUWe7T1JGIdVWY=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

