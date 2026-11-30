Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073880;
	b=bLc0tDKej4xzuFOSbamTIfqURRJ/tPf/KvMhEDINLRaAGLW9vEC+KDBZbqw05wAFMQlG
	 VtYAfd03Ywk+Int9T5944PnJ0l+iKYDEceJIG4UEKAtFsz3MQD3QDCxblZc5FTqhg4Pwk
	 iyzHp4565RpQQJvOpcKvdLOlVme3jbM4293XZOuT9kSnCfW9ZygajD/EtNmcR/99pN7J6
	 Uwmfe1U16dX3/3PnK2n+j1FCUuk75o/C7lWeSMdR+u1QFfVPqaePYkLTpEsq+bRd3ZWzl
	 BrQ+XIgtwD41qY5OxE3XEpYyVWXK9GIV2fTR+OlJtNCDbqyP3YAxZEc8XFRuKtCcPZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
	b=JIVQ1dCjK+PXomSmieNiR/pAhSdeOz80eH7l9V2uwYsbpmAAydp0/eU0Sz9CNyEpC9Nt
	 pFHyMX9thrgMhk29tf0nqUIVAz8/9X/C5pdb5vm915h0DIOKEQF15HVXTwH2HQwThkiWi
	 O3dfwxlGZ7CfVFQFLcMRunipka1v1Vl9FterEbjvxQdnUiMruWlOrDN+vGD6cCAYVBvRf
	 smVoy94jz2mgkp7uCovFu81t7vzxrjBAT5nibhtxdHcy+y0C5cJWaalXc9E+nZE3iyrY4
	 R6vd9jcgf3GAB1TrxMNu1dzcNt/ciSWlbkw/p/01j90dPgxYSd5Yb0Vuo+NFN/iOBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNEFAtIR;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8582606A325
	for <brcm80211@lists.linux.dev>; Mon, 30 Nov 2026 21:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8582606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNEFAtIR
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so18040659c88.0
        for <brcm80211@lists.linux.dev>; Mon, 30 Nov 2026 13:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073879; x=1796678679; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=FNEFAtIRvLd6gbGuejoKIP0u8fqHIfBa+xdRyfrTDncVTMxiq0FrnU9cBiMuORNuip
         oIT5FS+/ydKm8XkO7ptG/aPzFAVPWjM91VC1mEGGweSNtZ1cZLOk6GU6fZi7YL4+SS/j
         tkbI8r7SnrQ+FVX7B2WX5x/PcvpdxiSlGR2apu58UFmgB2wrCBN+QnzNVJtMYHQW1WKq
         oaHiQKVWJjRs6eTWp7yYVQgQuxq0Jcl/aqOLROklpVYrNDlMVb2bNbXdEN+w4ajn08LV
         9aZefxMVe9OSIUZELH/wtcHEdakDiqbk9R+tTPsJe0lIuanQgy/0/WJaZTN1j2NuG8VR
         mbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073879; x=1796678679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=x9QZ9HwJeD9YPw7VxzZICIRBIJJjsluGPRE+ZsoIWQ596AMAXu6do2hWGlBGAtnRyC
         SlQ0N6UEaR1DJr94zNrSg4hNuj7qxq9h1tte0fNTWmcyMR+P+KhVFlSS32csV3FhiPAf
         affKMlq0DuglcWwI87iFSshmH2Bl78/njRcwPBqCt+xkDjHRv4J4lhRFvFukjGYAxUny
         rEnDc7TOHRdMteQBKoeMmMQE8qHfNSEO3cP+wFZso4S29qbcCyCr5/1xOf9LpAWxuvpx
         JMq8Cu2AVr7CvJ/DFyTJm3tsUwPGv91B6EKkprwrerwzOLeNDVcK75eVp7MpvjVKO16c
         viWw==
X-Forwarded-Encrypted: i=1; AL+hErEE8Sdgv4TkBbpgJTGg1MCrl8x2yxUBhJzaaRI1HGK4avf/0hMy38iqUIHVrTZT3qh8HKl7j7k6D7s=@lists.linux.dev
X-Gm-Message-State: APuU4Z9nepT4bX3Jgy6mY+8AoF7Irn4MjQPB/HN+BC3NdYcvkSIw4fPf
	dXFxchQ2JxlYWA2PicQaxjTHTYichpOVVHDJfQldwSWJ183khIOlRUPG
X-Gm-Gg: AZFdTZcwuV+rTqvLv+T1tEAHHP4PVpHyv7FIPH03abEehvlNpOiospsUo8fjvGM/062
	i9d9Y54a9dAta96vVYwGb526QspmIjrhOcF+sdfNrcoXuaY2hX5SiDOO0R0w7xPRL4rKKTjHFWT
	5TjNW/+g3HYvq33QlMW3qWJj2YyZEZmLu4fVDQ7ne7mUxxh85FQnsKEgE64zdVjGun91RYndU2d
	cH8ZsnX2zB8qlm9/M3phiPnVNu+13aizKZn1Eyay/tao4OHfXZU9oc9uirt0vq1PvtfEpPl3Li9
	tBM6PQS/+2D2wTGeVMPX6WCu2hyXp6HtmIeZyHM5whll+9Ij8+ScZRwnqpydaSIWlfFgTV4i91Z
	Yhm743NIl2rdi/+5I0NoVn+P0at7z/BQMS+MSMHMv9Q9171G88pbekza6Sed2eC2Zjpolm0K9CI
	ToMEYfpoD1GVY5uS+DZPHqWA978kwTFHRL1Hw9OUDTqs+TELZG6ZvB9mK7kHozLjKL/h/c2SPj1
	7ZLAlm7aL7RAE/AAgb+ytcg8U/RdEVVITWsh8N+l1DEOnkeD57f/VCG06DnNE3CChtryzdDjcjp
	WqQUL4noSlVzASqwONKd/5kg2A/Qqk7u3e3oUcxJ+UhgQ9Te
X-Received: by 2002:a05:7300:c00d:10b0:386:fb5e:f660 with SMTP id 5a478bee46e88-386fb5ef7e8mr8645893eec.40.1796073878766;
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28703355eec.27.2026.11.30.13.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Tue,  1 Dec 2026 02:54:32 +0530
Message-ID: <20261130212432.85591-1-ertanuj96@gmail.com>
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

In brcmf_inform_single_bss() and brcmf_inform_ibss(), the
firmware-provided ie_offset and ie_length fields from
brcmf_bss_info_le are used to compute a pointer and length for
Information Elements without bounds checking against the BSS info
buffer size. A crafted ie_offset past the buffer end or an ie_length
exceeding the remaining space causes an out-of-bounds read passed to
cfg80211_inform_bss_data() and exposed via nl80211 scan results.

Add validation ensuring ie_offset and ie_length fall within the
BSS info buffer before using them.

Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 62d072b..7573171 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3392,6 +3392,12 @@ static s32 brcmf_inform_single_bss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	bss_data.signal = (s16)le16_to_cpu(bi->RSSI) * 100;
@@ -3503,6 +3509,12 @@ static s32 brcmf_inform_ibss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	notify_signal = (s16)le16_to_cpu(bi->RSSI) * 100;
-- 
2.43.0

