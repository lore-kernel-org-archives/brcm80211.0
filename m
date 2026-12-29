Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516598;
	b=qAf0cUghwB9b0+LLyKjCE3O6gcU7mc/X3pQWM+POioGAoaWu/coFnvSu4kVJXktPHEoD
	 EGdqzJi7Enmfg+R7PlnjrbOdkW5YZURnpc0a6Nv9q8BX3ucg9NnQJXTJ5ylih5QDtShKa
	 FfuVaJOeXdFXVJoHSxcQ4CT3IgHlsRRIq8a20FhZQdNuI3BbtCLiP6XxhEEw+V0/aP/x6
	 XYGB85xmPQ2xStOgUWd00hQGca4fpOEcRDg+EJX99NlbpgeFeVoBx75mTZO1r1TD3mOWP
	 GvvzrhDDEfW6ZsGDPuw68Z3C7exGes5XRy4HxpMp/3kzLhp/D1Ppur4zmgl8Pl5XTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
	b=cghQiCTH79gbeRcA9LrAWtaYtftsOY8JRJopYYwxNbHxnsRyG6lFFwiI9I8DFRMNU12y
	 pZPtYXHtLipLWL0jWo3hn/CtiO+Y7UDgS598q4CYnQzdTWSTo9Qtu428AZJPLusGSDx1G
	 Dlk0qFEWYXvdV7rkhX6Xo75Ys1dtC30VH5EigN77lG7taN63GXDQHyOVE/PcBWDBKBhbh
	 U+dXJFI3kRAWcH/3JGE35knsTeleLs3G/ziigEkqtLUgkyOiB3ceaMpS/LKCBW7WLjPCN
	 QVkw9WQRXCIjabeOn4aPQwymD2MWCz4ayVDSgApvH0P0eON3RsbJHlvgN1oA/ErsqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA3o80em;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727E1606A31F
	for <brcm80211@lists.linux.dev>; Tue, 29 Dec 2026 03:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA3o80em
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2299714a12.1
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 19:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516598; x=1799121398; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
        b=fA3o80em1n1T9X+l0HWQxGmLoBf8C23eR/OVzFkhc/sVbFzRrhYE1qRdN5G2WtsCo6
         SXZMo9z7jcd5xHeKPxSf3/wmisdyKq785QB3MF/+MSB7jnddi84MghgMtoupFod8v/1J
         djGhIKr4tMlh0T9bHVij88MHBoBeRv7GQl20gI11tijLe7PQQ+YX4JIoHqUiv/6Tr8Fy
         L++PgMa0jgv/iTMWiZrhODL/Wvx9aHozKYfsrwANrnKlUS7vseI/bTRFx6gNB6TkS19e
         xP0OmY0uYBupL2mQHiP6ya4a7j1lcrunA34RpSldSDrg04VC/MOkxWwsLJ8LssxcgRT5
         7Q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516598; x=1799121398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
        b=rg25Lp3xTQ4wAJ6or0PNkE50m47M3yfkn2kW8zjzE31oCXHiDyu2lcceT3LOZSqAAI
         +2P79hfA2oBIkSCv7xBACIGipFGrClboLckfE1m24B6amyxhNCZhJdhJFdxGWwxDYi1H
         /OO+/U/oJgQlyZcg2c4w7qJfshOCwPkEYLGLJU9uc5k33CVKEXhHDNhVXQwt76arOzH8
         Fe7yYRK3wJr7A+Xn0s1zjJl0fsYcaSGmW4hYBjdc1Plwb39YonIiySmzD0gk8wtaYN9W
         kzwjpDV1hboXw6FF2bYUt7Uq67RrhK08rwcXQxPqJRc4lQBMERPAaJw8SJ67eqwhXNW3
         6LWA==
X-Forwarded-Encrypted: i=1; AL+hErHj9HA31jAMdEIxGeCOyFIme/XPKlcDtNsgOceWu8CODh8aL7Fj8aDMKHCRnO/DxebOnKbfHkf8qVI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHze2k7SqN+mK0Rjh6MwJgIH8739k5H5u6k46qaWf0AB7toALrB
	Kt840ebat5auYrKHgk6M+Qa/X4oYlD3VBkHyeDBRii++zMdYR9d1iUIE
X-Gm-Gg: AZFdTZdOmH2ngVxkbFtelAfVfgdV/hHA3R2Ic4hGj7Q98GfMp5N7sRRWXwM6MuMx4Gu
	TbQmY7i0zyrcWN2J/jltuKLla9weSFycQlcffuBVpOMqS7s0VfLzHif8qVleTaXOdKu5Nv38ikE
	DpxAUoJ/Y7y27aZ99QUh92cm9v5YZzSV4PeQSvF9MT1GmLdj846KrU9aq8VGoQk1JnsLU2MYBLu
	CFdDHpMuUZz8LKVtxdAJYDhJ1+0IqLuJO9yrM9LltSTkVzdAhoj2KPmOFxGMNNgy0wrl5q2YAD9
	8Pgv5A4vYXevsR4NBvzU0ASmmThbujpx36wskV2ACybFB/DFyfHSzmdYAdHEJUjspZVYxKy1KTb
	s1MAqGoe8nb8MNB3EWoC7uVx7WvNZ55rm+VFe1Lxs21RTCPrI3Oru9lvlb8zWh2qUbdG8gtqWKs
	IP8au56bxqgwvYySr71blhs78POYC7KBclffFYMu5y/2Er0l0rttdXvtPZKaBx1RSEO/oQl4SYL
	wZW/NFp24XitMnIosZGH6lqvFJ60ZBSE+vMu+qn1GD2pb148m9vr/g8HI/xACrm5viqEA6uQ7ZF
	V410ntnwuf0syUj17UPtMy30oeeL7F2gf5FWVeBqA+uOiqvjNhuX1dPlQjwASqWKSSDqzw/nXtD
	oVnAUmCFZS+ltiRJq8umMYf6AY0ii7NyjsZZ/26nUmiIN0VM6O1+dy3IcfKveltX525EcUf085Z
	VXh0dp+daWq78WH7kIDA0K
X-Received: by 2002:a05:6a20:3d26:b0:3fa:c74c:756d with SMTP id adf61e73a8af0-430dece5c12mr19418652637.73.1798516597825;
        Mon, 28 Dec 2026 19:56:37 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:37 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:29 +0800
Subject: [PATCH wireless-next 3/4] wifi: brcmfmac: skip ARP/ND offload on
 secondary BCM43752 interfaces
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
Message-Id: <20261229-brcmfmac-p2p-43752-v1-3-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=1217;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=r7CBZPR+IY7b4whTYNoL4//cTHETXhecEIeVjCyaa6U=;
 b=E6U+cS/6+eZ6vBs4hOiZk5H/3AmXLAsB9FHPxyzTq5RAhMjrsRQBQrKsWoBW/fJ81RniOI2ef
 zRz+VT3lzyBBbqK29TLbuI5/F7+Yw7jZ7FtNNcMfXT2by6skRA8/XxW
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware traps when the "ndoe" iovar is set on a P2P client
interface, which takes down WLAN when joining a P2P group.

On this chip, configure the offload on the primary interface only, like
the vendor driver (bcmdhd) does.

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
index d1810dcf4a74367cc7822b36ee28d44fd1767e4a..da5189d13f164f055e86494f3a9350b44d9f992e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -115,6 +115,10 @@ void brcmf_configure_arp_nd_offload(struct brcmf_if *ifp, bool enable)
 	s32 err;
 	u32 mode;
 
+	if (ifp->bsscfgidx &&
+	    ifp->drvr->bus_if->chip == BRCM_CC_43752_CHIP_ID)
+		return;
+
 	if (enable && brcmf_is_apmode_operating(ifp->drvr->wiphy)) {
 		brcmf_dbg(TRACE, "Skip ARP/ND offload enable when soft AP is running\n");
 		return;

-- 
2.34.1

