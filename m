Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914293;
	b=ALphsBwMVK8PRnzwjVzGI4T6lMBF2V0p4FJ+onje7bRtVefANjQUf/L+QhwMcm2zN/sp
	 pZWPDeuWfPA4UOhwMz34p55NcuCAJI7qTe+cUxOFQyr5ZsZTjvKe3ijlmlEbNMX6P/9f+
	 7GDe5rnk+YgFJFFRtKVGHjKpiF+KtZ0+GKpRtUtstYIcY1DRq3L429kiZV+YuZHdh4Cte
	 f3LgfuduIypYkRd6K8GTqSgSALG2XMfJjm6XCC6xu//xkYCkgvOH1Hp0LVvYN23SCDxf3
	 00eotqMamuwpZ9BtDxcrTnggT1VD+tAj4IThF54bJPcTfZpq+Yb5kqY1oDM5CqXK15g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
	b=kF716ylGO03b/GMBV5HUBfHHTA73Cg9cj8P9rBDNmZO8HYW0djJazclmz7WJRwxlWat+
	 Vx0A0+wcS+zEhCvnKsypDxWIhvnXFediN4aXNwCqJpZJn9WbndE3NbEdsENLCfE0YlGvn
	 PcTpurUBArlznFwFDewxBE7VI9ub58iGGaW2cFuMsKBz1LxREOpPU+djbuauQVX51XJSI
	 RDL04VTR6vQTr3xbBUbzPNb18NAhTR5utJ1+7XEpz1CJ2LyLjkVAU0+EODKEpeD/iFcWb
	 m01eQmD7Eag2/LS7EJP5UWnaUeUyaw4qzQhQEY89CnwJSxPNsdIe5/a3sBx31QN7h6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5u5N79S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E96606A31D
	for <brcm80211@lists.linux.dev>; Thu, 10 Dec 2026 14:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5u5N79S
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a0387fc6so121987e87.3
        for <brcm80211@lists.linux.dev>; Thu, 10 Dec 2026 06:51:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914291; cv=none;
        d=google.com; s=arc-20260327;
        b=lHyKeDNTZUWzG/bgllpeONfu3WNVa13mxbHvOM8AHqV2xdd7YQdoV6p017Vt1qhMZf
         y/g+UhfmxFPD710ADbSsk1yEHB8ugBiHD/L12Pp24oP+2e/BKZ0sbUxisyN8f9gFXQGV
         3VFJlKxgjmGHUVBAiMBkNeGFiby1uG6WfyFaEX5Y2OHxEjriXQKPCWYesUMswK/xfxex
         pTClDD565d5zLvpxIpQtIOkF97Zjz9oC97KR1ecAqMxen376+YlikSY52feW6qik7AM4
         XVge3qrerBKF5U+YjvWOL4WaXxlVxSLRZEwSpne7SHMo3B/RGwkt7R15m+4/qGAbBTrh
         JnVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        fh=9Zb0/otVA1JQ8KL2/264QSYoqyoBuSq7F4HGufRSBUA=;
        b=jRFR5//XV9VFwcG30R7kpYp6l9ACPdI/BjqhhmbWyQZwpJ2pifvZLMVr5e5UdfT4/l
         vQpjTqrLVRHfraKMOyTtX3kDp0obsenIP7LAzzGXbsMvJh3RT1FQgILnCbtE7/09eW8N
         2PHyNkgpBT8blaW7mWugAj6kM2NlKjQ569NA7pHcmS5f7WMISsRJPEt0mU6Dj/pgbn+C
         aSK2dbx7Jdg3qtRmP8Yo83myOcbeqfnn5qtGiB1wgI3j+BJGMOtHBQbre1DBEQ3APilu
         FFZKnQ1GESUPxUdYrQMzHI+Nrn6/jxTTC2uka+rvf14h/N7ZSrW8w5GMHzjpd86i8J8A
         vQ+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914291; x=1797519091; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        b=h5u5N79SKoB2zhQtuE0UiJCCYbz79G8N8ZwLy11qGo0Z/aNryDdSgJeIoefEZktN/Y
         liMkHlLZRlsdFMZ/6Tr1kr8tq5kMLp+GtBLF6P4OupMnbvR8U8KOBOdlDsZ6sCCI6Abh
         38oD9Mfzjl/blhMu+tEmEhAybZUy0sM3LK3YrRyNB8gDZM0cZ+1UfXlt/sqLoKoZfXbi
         E1BbYenxDZCpna3fZ/3k2UbyAP0chrqYKEnx+eQ9Us3DkrYZbHbIv+aS/ffKmmIthk2J
         kOkrqU0Gyj0AhDZJfHllnWH7L5HdecYTj0HdtEyPJE/fdY9diGAFd2f90307B7O/wDGu
         oIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914291; x=1797519091;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90XxJovt21J43fYbhNUbTagPSNAzHFz24pxewRkXQko=;
        b=TlMM+eFfC/JZILS+/O+HAT8XxZx1EnvEIiKQiug7dnhl8CXwularRjaODqG4L8v2Mi
         i/T/sJGMSUdHFn7ksA49UNsE6NQm5dfyL1Gel1UuVugvj32+28u0XXrz+JmUhZzr2mbT
         iZWyoz2mNOP3gaWdGCdf7H/UQ1MK9xmVoi3uBi6K/4qkdn75Zl8etogSMRncuh2cAPay
         Rc2bHQQ9kCBdLC0pP2+SXQiJR5jCSEwXIxJ86mbum8nEy7IkMnhUdtOCcw+N3CyEcdX0
         TngWLFc+B8HM3cu2FtdU98SIKBFkW9HdN4Mtf3lmvjPnCJgnlBb+rv1TweOpwtsagzSy
         +B4A==
X-Forwarded-Encrypted: i=1; AL+hErGFc5A4VFe0ydedLs/GJgLdEmTR4VnMWN7095Uwv27adZ+bd2BGuZbJiN5QWSk6EDnKgU+iYS7HPfg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBzfav2eOktf/zrYwxCoGjxZurUISEMZP9Oj32pi6HNhMziKee
	RMgx4G9NHhG00F6+CZFP4++j9FLrhLfhLTKP33BySnZVUQdwQR4PR76NDrxdKoMVPwYz48gEJ3p
	0pH/2w5/f7UOk9DNz8lgxMMbx4ZjiEHk=
X-Gm-Gg: AZFdTZddOX91WkFY8ElrT9KGNpyX445pP5jAUM/h8WcZ5B3nsj9bD4ipm+/qVsBi2Zc
	Z6xFl0KhbDRRIkzmV8ufJTnpisLR14W2D+PqV9UzZzboFfXRKdRH0h912t1rS+rQ3anyooBTJF+
	aOFtMt7Xxj8ERYoZ3l3H0MBjpV/sDkOp+DttFeLB1pm7QE96BxxaWGOKfJvpSckXvZRUmuUsdcQ
	0dIlanz8toWee/bOhMP/VBHyQIBbALslEc9yL7ZabgFAU81RPEy3/iQnMJBtHv22lHKihEriF3X
	u+/LGZrdoSpJ3rqQxtKQEsclh0xUHOXeousvPTPiAShecpNhtSb2DO3HLMm1kiccGBv2CQUQBA6
	LEiyUTtlFpWRtpwIxdVnHOe7LRnFXGwzaTH+MLOMUbsaJzttVB9kJElykUzvAeZ0RK9HfE5N6mY
	7hXScbmehtkMP2QTo=
X-Received: by 2002:a05:6512:2507:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c3b4ff57c4mr1903162e87.4.1796914290492; Thu, 10 Dec 2026
 06:51:30 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Serhii Danyliuk <daniluk.devel@gmail.com>
Date: Thu, 10 Dec 2026 16:50:53 +0200
X-Gm-Features: Aa3M54rvPSSlFOCspdMmY20qkju71QW8PRxmGMBu6sYTwVqpONVLsf_4sPQVg6s
Message-ID: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
Subject: [RFC PATCH] wifi: brcmfmac: use country revision 1 for UA on BCM43602
To: linux-wireless@vger.kernel.org
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

On an iMac18,3 with a BCM43602/1 (14e4:43ba, subsystem 106b:016f)
running firmware 7.35.177.61, the adapter associated on 5 GHz, lost
the connection about a minute later and subsequently reported only
2.4 GHz networks in scan results. A second device could still see
the same access point. The regulatory domain was UA.

When the platform supplies no country mapping, request UA/1 on this
chip. Check both the firmware country code and its revision before
skipping an update so that an existing UA/0 setting can be replaced.

With this change on Ubuntu 7.3.0-15-generic, the adapter reconnected
on channel 44 (5220 MHz), found the AP during a subsequent scan and
received all 121 ICMP replies from the gateway over two minutes.

Signed-off-by: Serhii Danyliuk <daniluk.devel@gmail.com>

---
This was tested on the Apple subsystem and firmware identified above.
The wireless-next version was checked for patch applicability only.
Is UA/1 appropriate for other BCM43602 boards and firmware revisions,
or should the mapping be board-specific?

Codex (GPT-6) assisted with the patch and submission draft.

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 576890265..ff1758f63 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -8171,6 +8171,27 @@ static s32 brcmf_translate_country_code(struct
brcmf_pub *drvr, char alpha2[2],
  s32 found_index;
  int i;

+ /* BCM43602 firmware UA/0 has no 5 GHz channels. Use UA/1 and
+ * let the normal notifier refresh the advertised band capabilities.
+ * Preserve any platform-provided country mapping.
+ */
+ if (!drvr->settings->country_codes &&
+    drvr->bus_if->chip == BRCM_CC_43602_CHIP_ID &&
+    alpha2[0] == 'U' && alpha2[1] == 'A') {
+ if (ccreq->country_abbrev[0] == 'U' &&
+    ccreq->country_abbrev[1] == 'A' &&
+    ccreq->ccode[0] == 'U' && ccreq->ccode[1] == 'A' &&
+    le32_to_cpu(ccreq->rev) == 1)
+ return -EAGAIN;
+ memset(ccreq, 0, sizeof(*ccreq));
+ ccreq->country_abbrev[0] = 'U';
+ ccreq->country_abbrev[1] = 'A';
+ ccreq->ccode[0] = 'U';
+ ccreq->ccode[1] = 'A';
+ ccreq->rev = cpu_to_le32(1);
+ return 0;
+ }
+
  if ((alpha2[0] == ccreq->country_abbrev[0]) &&
     (alpha2[1] == ccreq->country_abbrev[1])) {
  brcmf_dbg(TRACE, "Country code already set\n");

base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a

-- 
Regards,
Serhii Danyliuk
eTrans Solutions Inc.
