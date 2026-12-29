Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516596;
	b=4JV1L1lYz2PSHl0XiNEttqkKoFqa3WWGy/Ty2aOPCOMr4I6Fae09uH1UZjX2ADoMUrei
	 9RFlRp4wb3eYQRc6G+uh566xKfBsRKIIQcjCou1Jdd9Kn+ZDfKd7ZJmCcLM+JHhsCPCHC
	 XGJbx2+UyCCvvb2v/s6RMs+RDZqVkvLFOw6wgoftFF8mKIaLiUDFzfpzieXQaQGXBVo2C
	 HmR6ynnUJ8cO0SQRMgHdMkPrWSLL8vPuJqoSoHSJoEG/sTtdZN29o1i5qqeaW/vNoCVRB
	 kjQ27Vk+VaYSQO/uS9+xZ8VbBvr5xF5676vpO2zsDZalTY4TatrwmPo1NQXMZEu9NkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
	b=h0hJJxfbqJcv3VJ/0qwOS7ZirpEstDX2Ms2OIDKm5XBfYezbOFyB+m3/5g0IjRUOzrWi
	 8sGCCDyocYMmonYOzinMA/sEAgMT+vln6JcdwvYGCZSIGFIX+3chhsy9SadlEN+DrlEcV
	 /aBt3odeSo8ek4SuofPYSWS99o4jQMZDWLhjD3LFCx+z64FelxEig6R9kjRlYDLeg7rmQ
	 yCL5XIpmfhBeSBRmvfOeuM+JN8sVhiOK8fzlmYoFJ2+9iFzDehGiVWMB+6wNy7SmZmiJZ
	 SVxeaf6WjZqcMsjDadMGIPoyfeN3UYCuwh5ZTEz4JsqXsRsEcjMz+bL2H0pXsUNgaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vMskI3Y/";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A9606A68C
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 03:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524A9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMskI3Y/
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2379150a91.3
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 19:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516595; x=1799121395; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
        b=vMskI3Y/NmDcnm11Xzb73WyDu8fsN6jnBEaZSwDNyrIDZi7wT/It5ItbvcgZWb5Nfa
         HDbb+4i8fdJGVllGJ2lgvLGugpC1hEfmZZ0w7i4esCFFdKirnGUlnipAhF3Xiz+N9NG6
         VZeP12XqReqjj9e4LW1xDWDM6MCHK+xaL8rLHFgzYE12eM4UE2O5kwX9R1burmWc8WoM
         tJposo2PIHm1izgowLPXy6hHhjsJOht8tbsYlwzBtQ+QZWCdv4nJGli03oKUywDFit3f
         bRb8hIG5gya5q6PmMGcikJE1TZmLOLITJDk2F4Lh/590870GlWiUaE8At9k7LY3qq70d
         Ky/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516595; x=1799121395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
        b=Gg16MckRVfB+aX1K6u0h5Q/hCflfwdTmN8eRKnC0rJziQd6h8p5Id6PeImh5XOyRID
         vQN3DpL1P/GbxNRZ2kzGNre0KRFFgsu7oOpC1zVNs47Kn3sKQSP67rn8cS+N0cUhowiG
         Sp2i0msrXNRrFXvhu6whNdZOEbxsfXmvIoy4X4TEjRjStUztQM//8e1UjSe64E4WgkMu
         S8bvtLoNK1qLy/Js1PLKUBWTu33N5GrZVgYJdxlL8CJCzeod7bp4oOpXT+tNq/eRGguN
         1VSpv22lvm0Dz651C8GNe5KfkuVGa2iqc+sMnXPKwOg1E+KmBspJ4lyY7pCUpGcMnTrJ
         tFsg==
X-Forwarded-Encrypted: i=1; AL+hErEwla1btpIUBgnFV73mxawmPilKzDl8MSKSDtv210Xx7PB0zq/mBpErDnVC93K58vdXO1v35W6v8Bs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGKmipvgU3nYJtkv445Hx31oTHwSatsi8frXXFJsE4eYN5Lm5Sp
	x1QPivlaHJJsfqc4ed2xZZXDtDnPSBt3DkhwMOreghT7SkMSzeyvdmki
X-Gm-Gg: AZFdTZfQNG4VMWBiySKrAtBlQg18SVs4JGdMiAsEo3aBJDZWP3PzCADT5+S9ibqJNlt
	lw3BZPAPGmEY57pex+b/Mb+lvgv60eTZT4EJNFEscjDq4d4K6ks81jzY/BBQWEtQC0P8cSZ+l1M
	7DKnZUpwaqldTc8aPnqg0jeye0anvtmxP7ajBf9+mMMMM/eLtOD04zhHn+Ax0621VD5aKYjYa9i
	6eKovCMLe/viT2NqyL+4EYm8PIdmKZ4pUnUXTHBoOgdUKIyI8ZYHs12+hOJRP9tEo1f5wL1OZ7Q
	EWMk6IsGI7tk3+HLICsxGDzbJji2JM2R6RWCZzwtfkIUGqibMk5ue3vmbObxgB0sqZuhlxzvew6
	wIs+9+Gt1dFDJbnmnxMUrQvil0Dbupc9hNGcy5qCSueonePhirv93AdM7inWTV97U64Lu6ugzlS
	zVR1d4F8SUlEqMYBJiyM1gtBv0b+az2qH6pzbkfmmvXXiw4uH6cnLoA3UgDU/d9CXH9HoNqHKZP
	6F8+Ee6DIjatiPS2XvbMfDpzobQD2gevw7lRmLCMf0O6f5p6zonVNbwDn9vPGgGQ8zWgSdi3k8n
	eu00n1z8MSmJpb7LCj0WW6a8ekKWecLE4jQVBrAdB7k4cHP5eKDaXYLz8LmcHv2R9Ldfhf+sZls
	Y5DgjZbHSv+jNX0VfF4RgStema8IL57Z3z1ICNccW44TaLxIdVpK/SX5rbf2T1+o83VHy0GeLAZ
	FyvTSSyymCjUYwgV2P1gCSU9btCAnndlT7NAr1svS+1Q==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr11645901a91.44.1798516595489;
        Mon, 28 Dec 2026 19:56:35 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:35 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:28 +0800
Subject: [PATCH wireless-next 2/4] wifi: brcmfmac: use v2 scan parameters
 for the P2P scan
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
Message-Id: <20261229-brcmfmac-p2p-43752-v1-2-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2656;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=HgZ60PBOabGPD3WFBrCEz3pd1VxX9IyP5hcFdFM36MQ=;
 b=WRk9QmPmuwdNUfWzd1BxN59jABmKN2q13GziDINJqLo6OFOPsIDhNssywy8fKKoUMSRFKvgVJ
 9La6xVz1qAYD559wwT7f4Hwf0Uq5dPI4BHcYC79Yfgjp6puYGAg8bt8
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

brcmf_p2p_escan() always uses the v1 scan parameters. Firmware that
expects v2, such as on the BCM43752, rejects them with -52 and P2P
discovery finds no peer.

Use the v2 layout when the firmware does.

Fixes: 398ce273d6b1 ("wifi: brcmfmac: cfg80211: Add support for scan params v2")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
index 7633849e68aa7a72b44b0368c9abf3b7f424423c..92e9f3c45d66d16713fd36e071ae680e519c9cc6 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
@@ -779,6 +779,44 @@ static s32 brcmf_p2p_escan(struct brcmf_p2p_info *p2p, u32 num_chans,
 	p2p_params->eparams.version = cpu_to_le32(BRCMF_ESCAN_REQ_VERSION);
 	p2p_params->eparams.action =  cpu_to_le16(WL_ESCAN_ACTION_START);
 	p2p_params->eparams.sync_id = cpu_to_le16(0x1234);
+	if (drvr->scan_param_handler.version == BRCMF_SCAN_PARAMS_VERSION_V2) {
+		struct brcmf_scan_params_v2_le *v2;
+		struct brcmf_p2p_scan_le *req;
+
+		memsize = offsetof(struct brcmf_p2p_scan_le,
+				   eparams.params_v2_le.channel_list) +
+			  roundup(num_chans * sizeof(__le16), sizeof(u32));
+		req = kzalloc(max_t(size_t, memsize, sizeof(*req)), GFP_KERNEL);
+		if (!req) {
+			ret = -ENOMEM;
+			goto exit;
+		}
+		req->type = p2p_params->type;
+		req->eparams.version = cpu_to_le32(BRCMF_ESCAN_REQ_VERSION_V2);
+		req->eparams.action = p2p_params->eparams.action;
+		req->eparams.sync_id = p2p_params->eparams.sync_id;
+
+		v2 = &req->eparams.params_v2_le;
+		v2->version = cpu_to_le16(BRCMF_SCAN_PARAMS_VERSION_V2);
+		v2->length = cpu_to_le16(BRCMF_SCAN_PARAMS_V2_FIXED_SIZE +
+					 roundup(num_chans * sizeof(__le16),
+						 sizeof(u32)));
+		v2->ssid_le = sparams->ssid_le;
+		memcpy(v2->bssid, sparams->bssid, ETH_ALEN);
+		v2->bss_type = sparams->bss_type;
+		v2->scan_type = cpu_to_le32(sparams->scan_type);
+		v2->nprobes = sparams->nprobes;
+		v2->active_time = sparams->active_time;
+		v2->passive_time = sparams->passive_time;
+		v2->home_time = sparams->home_time;
+		v2->channel_num = sparams->channel_num;
+		memcpy(v2->channel_list, sparams->channel_list,
+		       num_chans * sizeof(__le16));
+
+		kfree(memblk);
+		memblk = (u8 *)req;
+	}
+
 	/* perform p2p scan on primary device */
 	ret = brcmf_fil_bsscfg_data_set(vif->ifp, "p2p_scan", memblk, memsize);
 	if (!ret)

-- 
2.34.1

