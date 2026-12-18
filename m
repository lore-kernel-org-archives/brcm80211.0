Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629187;
	b=doRd+FC8HNSYOcgMyVxq6BPq5/z9sCrbGhUDfiXXkmZG8I5YE/yHtEFktkYlaa3l499G
	 4Q4rnT7JKEDM318YQTwBeBZnwlmjRAme+qt8ODw3zorjqOBjcaW/KO8zOTgFxZzj/JQMu
	 0jotgO9K0QwsGTxi9F201+sZJ3eKvZN9TGzGlS4cadZK3saB+nAx4HhwCx5H48Mrl/3LG
	 w5U90+U5SiMSU3zvgy+h6l3tzfD1HqhthpmxuOr7TMeXTvuprrqBPAExUoCxSDJb41eR7
	 9fllAm4PQ7FAJbmZEQ9ZVZSgbPaKixLwykKIXRr8Erpq3p6OKmg8/auKvhpeza+B5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
	b=pXvEMQyq0GHniNwX6kHW1DAVsp16G/AhmMxGI95219+7nL1HSnUkV3mkOoxF5lpCuc27
	 P7GNbi5P5iB5BhlT1elPSn1+y48PV3UwRirtUi9GpzVUeQa3mN1YDsXcTvlDP6CZGRAMt
	 K3S2dxpbDsZfMJtovu3CPY5DCTrVIe4HIg6eTU6p+yMdkaOfabF4sjzZQaY//+HtxUqh0
	 90uUUqEnhoEbPN1AxyHjXq6Z3xcy5oB8MogQAxlYFKAnjT2O/JsFXx4ZmUjCqlAXIK6sb
	 y8PokOQVZNK0tJMjG5yLwD3+TAJIWzWYtUgxliTk3+2u6hBXC8AkZ1GnFpgqEks0XAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=II07Fo3m;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E614606A32E
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 21:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E614606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=II07Fo3m
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b50bso1519121a34.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 13:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629185; x=1798233985; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
        b=II07Fo3mvBwpGsdE1Qw+G7Emz0hofeAkAT1cZIj2oZlj0tQNRteh1OoCtk3awebUhz
         thCfqc7gnhhkoi0jSXB5QUQFfWmvUD3r0BQ89m+P4LCtf0ezYogc33DxzRZoYevcaDr7
         cr5Vhtjm7CF+zBKCv1DAAAyjdiqs/AZsfF1uCI0vgH0mdgAbuEgFPEyHAATTe8U7F+sM
         K+Y/Ted9mNy/o2tLPeIgZHzEiqYy5zhf7sS0QWbrkyOdDt92qtg9f8///lEqFuBaT5Qb
         8Ck4Wfl72qa+/UO3ofx01Jgd0qRRAJz5gypR85TtP9XoNq2HHk4Oszk9BGZqKT57f7Ey
         qwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629185; x=1798233985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ig0x9QitLQfQt5przZsZAyckIsVhLVdFGR/nQQ5bDvo=;
        b=MhlpMQMUgIVCAUJQU4CKrLMpBPn9J40hNPNwSQ9RDyEv07jwXNDiKHlx7kbsW0PDVe
         74xMAcdnvDfEHD2t+Uf/5qnC64ECBAMTs98JA5HQzM+WVGYi5JSqAiC9+8QPSyUAWUKr
         Q5NGB+s67qWmmrRGRedNRMBGoHUM9Usr/a4jAPXhjQlq1y5X+HB+U5QvZsFdpy0mCnUX
         zCUX9Zo0sUFm1SuNd2m8EwhZOfp7oUuzuLbZkYLdPHr0LRKzZIWVULlHyaypmMcGxl5a
         SVqCH5eDHGJ61SxukXHDMoa/VJWr8b3gE35y3EME0Qrz2BT0ThDmUh9y6y9z12vHxrWx
         NLAg==
X-Forwarded-Encrypted: i=1; AL+hErGQ5+HYS5OyIq0OVOkJaDBQzi4/WFTTAmRsJuNSbCiuliKGy80G1zdqBMac0evyaPI4xLX3bTXmVM4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEFJkgdlLDei2U9Cjs9oZKrtYIa3bUA7UW9GsXv15CtdHPovdi7
	/bUTQwzuqCd8rHZrdG3UBXb6SFDwso23KbojiM8e6KRdVzTzVs/hu71P
X-Gm-Gg: AZFdTZfkx7W77kjUyeWqgat/T9Pows2Q30kCPsmJMds2JpxFREzS9VhJWRP5ro0dJZv
	Lb1+ryTglZSiLwL11S8TctLeLSPSoJH5YqAwgHPK+IPmLy7qXD5JWI5pn4YDZArYDdHaC0Wo85Q
	8rbeazp0t1cd2RBCYjGyV7dx2Rrsn7ykTip6cYCRDEjOdjuTy4rpb9E8dVr5lHBmIOaWWmWreoG
	s2aWToviIalfO24JbHqnckvmEM7jjqduvUQBza4rqK8lxN+nix4r2bzUxBszCX8bSkhZXd18Sry
	4RDrM8IifMvRsbnNXBHYideDvQ1fCok/QqOoHrx15QTl0rS3AQh16PpYPzBB1/kGoHFGJztNgZg
	qTKy8WGnibsUVOcmDJaFU+JW4lQoQ9GsnsLCJl/QtKr/Vk2e1xdrLhqyPPQmg2GTuryEgtkqWW/
	vg8TBZWBz/ECyY+jE0GMqI8gXOQlEx0pcjG2ov0ElGuHNv819y1XbB5hVScld/iwa9KcsnTcT25
	1KY/bGtzJTcvCLzXKHndPtTB/4weasR0E9cK1Ca/LjIKOZv4GbaNqLP7EC28BIlQfJf2Tq9xdFy
	iH7fV23XTGGQAoU6Hi7bSfPrbT0ltwseFw1gzuYpCbNczEYE5+2Kc0DfqrX/hDXcsFKS4tueCaP
	6RrJiQ8RV9QhAjeao/zuGTO0JVkewaqjjuuD8Kt1TFsrnd7qzsWzPaYMXxbmf022+fSo12sWLZ4
	SA
X-Received: by 2002:a05:6830:3911:b0:862:a48e:24d0 with SMTP id 46e09a7af769-866304c4f66mr4899130a34.24.1797629185413;
        Fri, 18 Dec 2026 13:26:25 -0800 (PST)
Received: from localhost (dhcp-ip-130.corp3.michonline.net. [69.41.0.130])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fcesm12638287a34.20.2026.12.18.13.26.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 13:26:24 -0800 (PST)
From: Collin Rose <collinr@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless v2] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Fri, 18 Dec 2026 16:26:21 -0500
Message-ID: <20261218212621.42563-1-collinr@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
References: <CA+d3OrdhgXy8Dhfi_V=9sEqU=FK4tDzt4HVgOz9Uqw7OTP+8Jg@mail.gmail.com>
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

Firmware that predates the interface_create iovar, for example BCM43602
firmware 7.35.177.56 found on bcm53xx routers, cannot answer the version
query that brcmf_cfg80211_request_ap_if() sends after interface_create
v1 and v2 have failed:

  brcmfmac: failed to create interface(v1), err=-52
  brcmfmac: failed to create interface(v2), err=-52
  brcmfmac: fail to get supported version, err=-52

The function then returns -EOPNOTSUPP and never reaches the bsscfg:ssid
code a few lines below, which is how this firmware creates an additional
AP BSS. Before commit 1562bdef9251 ("brcmfmac: Fix AP interface delete
issue"), that was the only method used, so adding a second AP worked.
Now the add_virtual_intf call fails with -95, and because hostapd
configures every BSS of a radio together, it disables the whole radio,
including the primary AP. A guest or second SSID therefore takes the
primary network down.

Treat a failed version query like an unsupported version. Set the
version to 0 so the switch default reports interface_create as
unsupported, which is what already selects the bsscfg:ssid path.
Firmware that answers the query takes the same code path as before.

Tested on a SmartRG SR400ac (two BCM43602/1 PCIe radios, firmware
7.35.177.56) running OpenWrt 25.12.6, which builds this driver from
backports 6.18.55 on a 6.12.112 kernel. Without the change the second
AP fails as above and both radios are disabled. With it, the driver
logs the unsupported version, creates the BSS through bsscfg:ssid, and
a primary and a second AP stay up together on 2.4 GHz and on 5 GHz.

Fixes: 1562bdef9251 ("brcmfmac: Fix AP interface delete issue")
Cc: stable@vger.kernel.org
Signed-off-by: Collin Rose <collinr@gmail.com>
---
Changes in v2:
- Resend with git send-email to avoid line-wrapping the diff.
- Spell the historical reference as commit 1562bdef9251 ("brcmfmac: Fix AP
  interface delete issue") per checkpatch.

Notes for reviewers, not for the commit message:

* brcmf_cfg80211_request_sta_if() has the same early return, but it has
  no legacy fallback to reach, so I left it alone.

* The run above was with the backports copy of the driver on a 6.12
  kernel, not a mainline build. The changed hunk is identical to the
  current wireless tree. I have not tested other firmware or chips.

* A change of this shape was first published for a Netgear R8000, which
  has the same chip and firmware, in patches/861 of
  https://github.com/88plug/netgear-r8000-plus (GPL-2.0). This is an
  independent port to the current tree and a re-test on different
  hardware.

* The downstream OpenWrt pull request carrying the same change is
  https://github.com/openwrt/openwrt/pull/26697

* If you would rather not print "not support interface create(v0)" at
  error level for old firmware, I can send a follow-up.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 46714d871..87aabb7cd 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -760,7 +760,8 @@ static int brcmf_cfg80211_request_ap_if(struct brcmf_if *ifp)
 					 &iface_create_ver);
 	if (err) {
 		brcmf_err("fail to get supported version, err=%d\n", err);
-		return -EOPNOTSUPP;
+		/* Old firmware: use the legacy bsscfg:ssid path below. */
+		iface_create_ver = 0;
 	}
 
 	switch (iface_create_ver) {
-- 
2.48.1

