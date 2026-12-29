Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516595;
	b=d91b0tEQf/ledmMGNJ6A/OxSFUNSp5GMCMZfp73E/6pVIfz46E5QdZCYYWxpL5Hn3E5Y
	 hLcRNFjRB1dtsRBNx7pGUweanLlydWFxWXyFagA0dWmErhYEtcugfN/JCmlDh8Usta+F1
	 Sib70mRwXffZ2IUDLISrV2P/H9cZPKPpLFF8vvtnx3t1IgH5qx3vqPfHwoKqJUTYjQeiB
	 I0subBMDiUAZPwg3DniopRwZYhfyuURaCVwSmnANVheaeaem+JjOU25X9i9uKN+vNjB+i
	 kokl0fDlpuAk5R4Dq/PaOPJVB4+sLxpAbmaNVd4rG+ZB8t8ADp6IsqtKBwZfYG4zcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
	b=N8QFtojZouvCv3pZcEgt3jXovorJTifKd7hCKYacgDuWWEaMh+JqUlxVNipVB2PJt2EF
	 EtXDiJCMXJ/aKagyBlseWdAMxTu7c9ht9yjhSS3M0RhMPvsmGXP+B01iSUCluQI/EN+iU
	 t4rpCEHl3HhmOkWEPIuadt1QaiXHOa5Fl6Ga+vGXPA1WDxifE1P6rpIRavm19Ii026jW9
	 4TV58hTqojMuREJvH7xX2voB3oD4hmYqyKQAFIHJmcCFDDN4boioHCx2wxEz4whOdFI0R
	 JqBfTusCGZrnBrpd7Dw8Oe0rIrml+7Z0h+SZ0FO9RToVAG5Y1/lrbBl8GTvrM4h31TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fc5eogC/";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DEA606A31F
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 03:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fc5eogC/
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so4479836a12.1
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 19:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516594; x=1799121394; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
        b=Fc5eogC/s3wdvHEiPLlVPgX2vddD7w3hvc69/2KLkJuN+sFewoyYuYHL0boXXyQV6U
         a2TkMrvE1HAjry6NZiVTmCJJ/oA4wO0iLIGHDJfDDRQ5aQIEaxsYCsfUeRKmz9e5FeWv
         nuC8+vvq8TcBvNEyyUBqa4GNC+8oBt+0xsmO+01fzijs0VZWKW78iv11fTMFgarQ0W77
         1vA3XzH0sNxOJ/oIWHUhOTjYaTuktpuhSNVth6q/nQ4Jh3jMH+vy2KSqak+x5ByR96u/
         4lqSXR+BQlnCm/mTUg25urVFMSCL/gbGS0drpM3YIQVGO3NYTLov/aAZmGxYSnzET66t
         Oqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516594; x=1799121394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/i98Z33lh1tYfmqGetSjPJJPNb7S24pgawjRfOPQus=;
        b=MUIFDz5DzgPvMp0aJiEijL5H0AI3VnmBiFcXnUDnc9N5DqnM1uUgBZ9m1Yjxh6P+XC
         DM5NOeoteZMkPRj7zMNvvMYr645KbaN5NraAQeBnG3MB8HByIXdYWVFD0QAIRXPa11VR
         vUGb9cOPCeSQ7WlezWo01DZAi4vV99i3r0chDO2c7AHdvRtqNb5233KikRk2Gq2P4EdX
         azCFPyunmznqTvdKb8nhmbbNT0Pl2wruwx1QUymn68kligidgwiqbYPP0kZ9jD7akKqd
         hgTxok7aojhatv0RA+twM6dQXkYW3f1OL9IN/4+70FNCWYdhFVUu3gFdGFXEjVlBPzAv
         PgbQ==
X-Forwarded-Encrypted: i=1; AL+hErEk/ewgIOccls42/8B6/m2tdokk/vuaHdqyq2JMLQfA5h124OtkJb+Qp0snSkqTwYbq/vrYPvzr9e8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwUfLTvvwIYN1ELf9wTXv+86G44XsvuFxc0Kd7Lb+U2sVS+utN
	V87O2ZWqItpFFpDRkaZ7vLuxCpgVYNNpDjGqKekJ/wWdvdk5OL7WUmlz
X-Gm-Gg: AZFdTZdSYfNxb31HW2LAA8ZCcym6QAnvTrvWN6SLay8HQiWe3cgt0lOJRY7IYBk6yAz
	i1i5wJ2cdUp2ZrTaIG8RwYb8VYb5lp9cvaw92gqqFey/WxbQ8IW63YmP4tEnRY7CqtU7h635k3K
	g4UGTWaj8b2vjzrp481CDMntCO6n8SDCf7pSpJE0NLXZ18bMwJ4h7hIMSuiqWKdzMqn0dG3U9Cm
	zhypTE1aeIDGgXONmLwrnOipC5eBHt/NMAHu0RMXm9H7S5fTYpfXbJGbgnfPoJ4730CY5QJVIAq
	9rP00gniDJnx7jxbp4BDwVMYjAUobeXcyiprDNjmW4RxPO8LEyvA5GTGcnTesP6RfyvTXALdIzS
	KIspnfO0wLcibuTfcAbDOJWWEUj29avkUj44WGwdtqX1bm9O63rSYAkBCaYB6i9IBlk44gVeONl
	GpHnxoIeWZ6i7HDZAkZW/jRdLHYXvMR9nvNkYOgK36ZMZYH78lN5u5SFKxWy9q8+yPwoPot7ANF
	iQ+5sCPMBT0xZqfj8EksA2+J13ZI48CuS8FmezVo0QgqpQK9nH/KpDqHpzQMmmIb+5zVuUqRLSf
	wQ7mPKlu3fkmtKoU6zujAeQNa6+KuwbY0P6Wz0Hhvf60wfETeJ/yQrwRHScVf37mjk0PccgKOcl
	9Xfv2MXB5slz4kVtHaFxink2Pm4/UjeEANPB1IecCkIoDQtB1MwO3Up8o8fIKRBYjGrd1UyHOWd
	XEU8CG1S5BIjhRDoArZaZb
X-Received: by 2002:a05:6a21:e081:b0:42f:9446:a1f8 with SMTP id adf61e73a8af0-430dce3ab7emr19044139637.17.1798516593608;
        Mon, 28 Dec 2026 19:56:33 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:33 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:27 +0800
Subject: [PATCH wireless-next 1/4] wifi: brcmfmac: create the P2P device
 without IF_ADD event on BCM43752
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-brcmfmac-p2p-43752-v1-1-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2296;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=iw3iHlhdTKqrxH4MhzDzp1IrU+UEl4JiVRnw8AQbITc=;
 b=eU1gPOhS+0Wz91XxxjYaaVVGmnLjPK4ppXz/C9e+dgOTIbHXWG+AKiwDQ1TnIYr1GU6IHzYEW
 8xxhPk9/6ISBehWoBiWOv90N15QUkiJINTT4XFgsiuKI6EcOYP/LSHm
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware creates the P2P discovery interface but never sends
the IF_ADD event for it, so adding the P2P device fails:

  brcmf_p2p_create_p2pdev: timeout occurred

When the wait times out, read the bsscfg index with the "p2p_dev" iovar,
like the vendor driver (bcmdhd) does, and add the interface from there.
Do this for the BCM43752 only, and not in the legacy P2P mode (p2pon=1).

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 28 +++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
index e6f73188d42d08ae2142e95ff69fd9beee65f8b2..7633849e68aa7a72b44b0368c9abf3b7f424423c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
@@ -9,10 +9,13 @@
 #include <linux/unaligned.h>
 #include <net/cfg80211.h>
 
+#include <brcm_hw_ids.h>
 #include <brcmu_wifi.h>
 #include <brcmu_utils.h>
 #include <defs.h>
 #include "core.h"
+#include "bus.h"
+#include "common.h"
 #include "debug.h"
 #include "fwil.h"
 #include "fwil_types.h"
@@ -2218,9 +2221,28 @@ static struct wireless_dev *brcmf_p2p_create_p2pdev(struct brcmf_p2p_info *p2p,
 	brcmf_cfg80211_arm_vif_event(p2p->cfg, NULL);
 	brcmf_fweh_p2pdev_setup(pri_ifp, false);
 	if (!err) {
-		bphy_err(drvr, "timeout occurred\n");
-		err = -EIO;
-		goto fail;
+		if (drvr->bus_if->chip != BRCM_CC_43752_CHIP_ID ||
+		    drvr->settings->p2p_enable) {
+			bphy_err(drvr, "timeout occurred\n");
+			err = -EIO;
+			goto fail;
+		}
+
+		err = brcmf_fil_iovar_int_get(pri_ifp, "p2p_dev", &bsscfgidx);
+		if (err || bsscfgidx >= BRCMF_MAX_IFS) {
+			bphy_err(drvr, "retrieving discover bsscfg index failed\n");
+			err = -EIO;
+			goto fail;
+		}
+
+		p2p_ifp = brcmf_add_if(drvr, bsscfgidx, 0, true, "p2p-dev",
+				       p2p->dev_addr);
+		if (IS_ERR(p2p_ifp)) {
+			err = PTR_ERR(p2p_ifp);
+			goto fail;
+		}
+		p2p_ifp->vif = p2p_vif;
+		p2p_vif->ifp = p2p_ifp;
 	}
 
 	/* discovery interface created */

-- 
2.34.1

