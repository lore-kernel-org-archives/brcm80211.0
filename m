Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839992;
	b=oclfwkiIZn93ZHqo/TWMSL4SZjdWLzJzuAYA0CGd3hGRBdLugJmycQz/bFa9ydkaRZD2
	 S+6jQpFxT5PKCRolU0L8AStWx3tXgXxdwil2KfjUtgKLnJZERlPM9R5qjlhKdpz14R6V2
	 mi3c0qJ1IiQJ/EoPrOasYd2OpeS413QWSci94WZ8mlbsaT5pl3sLOqQMHN2y0xTy9Z9n2
	 vMUfv0a3osmR/RKCQ4ohTkTyg/wVAhcugwvOEIgjxSFporRTfXw9+hs0znNkn0VSIm5e8
	 KuqqKO3v8S5lyH4/tFTbI/8lZICO6btVSwQM8by3tqYZg6mA4uiId+Uz05Rl2iU3ECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
	b=Ik8OjcIFoDaLBeuYWPdnpRog2rgaau1qGaRyN6KfWluHCKbv57bQlo6B9ZGJga16bxTN
	 tW+s/cLVbr733vhvogj0qd62G/e1WplXO4udNOk78Yz9A2crPPn/wkRdx7MkZltUNa4AE
	 XOJEtJkrwWZ6l8msSZPGFbU0GgK9Xf6OIN1uqt8phhBRSVDfpLkWmqieBG5yuXmsOoj5T
	 X02l4Ihjfaeve6EqzrVDd/skoLKWV4hMmSkj/SwvQ/jWqqBMQkFKKzOGOcEvRkdnlvKeK
	 3g1+YFgAWkfP3sDxjeaYNZrgqESd+sIhPvBtYxuxA3555yIs+ZU90UT5+o1q3cDVLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYselvmZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD0D606A334
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 07:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD0D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYselvmZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2300427f8f.0
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 23:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839990; x=1798444790; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=MYselvmZgM8CzSHCsp6/E66xduM7B/smCbiiCSLr58dPHsHEpI4ryomQ0IEx7RXpq1
         52WbGTpHTx5U3qn7XFro20UxOXX+ZB3SFRVjtgtcoO/ce71+nD7hb9fDjZLuzTTg1mpU
         cYAa22Ev4vDcMAjB523Vygb0lOxb8+oWSaEnVqg4C9wq2XYkn8dYRssblynbOUnJQKxb
         CsEAh7+0orgEXlGXBJOIvRraRX5E4BuXu11ZxGdlE0iBa4Z+kPest8Vp4Cuxq7N6ZH6v
         iWAkvwx+0bGUre9Uz9Hq/+P3WWxIj/aTi70Aso6YuT7ODUxI4EBi6YWIWqevOeRNQT8B
         wXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839990; x=1798444790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=CjtkTp+WILDvItYlFyjnN6+JXolEoEDgwGKJQbRUrLIey4rbhN2PGJ8SFxaT9ycK90
         ZUFRmPj3KIZCH7qmk5wSId0lk3vmsjn1rH9sQVMYmHgskuEzmSjBxDmKNuDAwdPuNifD
         oDMFiAPwgaQiCgXeGrRus9SwOoEYSaQHL/+EtrVNkq47bdK6Jux7EqdORSrZGv4Eh/0j
         wFNsIZSdkb2STs1+2wAftuvnZkLftFLrNAV72tJ9jxlEhwFg76Yfs1pVmuaaoxPIJRb5
         CxvsckBd4FtdreUOwgeuYfJm/DDzFCtTilmgfkmzkae9E2sgmPWi2q+lO5reBBgx6QUH
         e1Xw==
X-Forwarded-Encrypted: i=1; AL+hErGlHUJP9OJm/mQwb6OE/9cn0ZwMkBNwZkOq9Lhi6FJfuXLeLA2E1AerebknSzAG7285425D5poX9f8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGuvIZDZJiHAEsmkdF9UltcaAtA5kYKMcgTFzzgpEpCKMYq12+1
	0VuxHApIZzjncg5Aff7C5jV5bD/tz9lCGFwZPFQMeNdWEM5VPtv/3PbX
X-Gm-Gg: AZFdTZcIyj/G0FK9++39dw29Q76A7g6zL8xMuZlF31Shx0xC0m7PgYqrexJ/JWnwCgp
	7r1TCYGhOOOV3qPYiUEPKG5PP6nowH9CWCcfxC44R9GFwVlhx9TWn2KrIVIdFXmBiBPLCZb6DXc
	tB2H3KdbM5xhWRwvSySz52Apq2VOpSrkN1uRouncN4B6/tWpXB6Qy+lvW60YNEoXRpgKhlm/LMv
	rSp8ajSZMpByJ45LDAP5tsGwRKUULC60i7oyxKuXOxpv1xelczYNhhQlKDcY7Jl/TvZAO8WgMH+
	SEoODjz9aBUGlFX3LRqMK9w6rtIEuvautznNtNR2MFs+f701zSETRnIJDlssPiuC1ZBvJaYhYPY
	I5hJkXv6u4wqOTisnJj5fiK6Yr6ydwCZnajmmSjeWmkHNI1vU7nXnl3prjh7jHzksK8a7j+A7Tb
	RqUlaFjdreGczGuTCZsyZMr17hyKyslf0TiS2pvEguJA/Af5NMB2tLjSQTPkOYsX6gqLQhFNKop
	4WA4Uyf0ZCJOUD3lliFomYD8+Ck1L6BgzexXH0dHtMbc/QmAUH2SqRlx0gDUFhq4OWJ6A/yAekD
	VUq3A6HkKc2lGS2kB6s0/trc/TT1KPQldSdg5oGHHtk=
X-Received: by 2002:a05:600c:1993:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdbb06cademr53986105e9.8.1797839990269;
        Sun, 20 Dec 2026 23:59:50 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc30a8da2sm60935725e9.0.2026.12.20.23.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:59:49 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 08:59:00 +0100
Message-ID: <20261221075900.222907-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128191906.37151-1-dev@deq.rocks>
References: <20261128191906.37151-1-dev@deq.rocks>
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

Hi Andre, Arend,

I can reproduce the FW HALT on my MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94 FWID 01-68d7ff80), although it doesn't happen on every
load.

I think there's a race between the two doorbells at init. With v3 minus
2/5 I got 6 halts in 9 loads. Moving the host ready doorbell (DB1) before
the first buffer posts (DB0) got me through 12 loads without a single
halt, without any chip-specific checks.

Here are the numbers. This is brcm80211 from wireless-next 18d0bedbb5f0
built out of tree for 7.3.6, testing module load only.

                                                     loads  FW HALT
  base, no series (DB1 in brcmf_pcie_preinit())        3       2
  v3 without 2/5 (same DB1)                            9       6
  v3 as posted (no DB1 at init on the BCM4364)         3       0
  DB1 moved before brcmf_attach(), no chip check      12       0
  no DB1 at init when HOSTRDY is negotiated            1       0

When it fails I get this on the firmware console:

  TRAP 4(29fee8): pc 16e2b8, lr 16e2a5, sp 29ff40, cpsr 60000193, spsr 60000033
  dfsr 80d, dfar 0

D2H_MB_DATA is 0x10000009. I also measured the time between the first
DB0 and DB1 on the host side (56-188 us), but couldn't see any difference
between successful and failed loads.

I had a look at the RAM portion of the firmware image (base 0x160000).
The first doorbell of either kind does the host init (0x167b80), reading
the common rings and host_cap from the shared area.

The interesting bit is that the wlan thread processes a snapshot of the
interrupt status and checks DB1 before DB0. So if both bits are set by
the time it gets around to handling them, DB1 does the host init and DB0
is handled normally.

If the firmware has already processed DB0 by then, DB1 is taken as an
actual host ready. With inband DW negotiated the DB1 handler (0x167f0c)
tail-calls the deep sleep state machine in ROM (0x192a4) with the same
event as DW deassert. That is where the halt comes from: the trap is the
halt routine (0x16e298, a deliberate store to 0), and the return address
on the trap stack is 0x192e9, inside that ROM routine. What I can't see
without the ROM is which check fails there. Without inband DW the handler
checks the in-D3 flag instead.

In brcmfmac we ring DB0 from brcmf_proto_msgbuf_attach() when posting
buffers, so by the time we ring DB1 in brcmf_pcie_preinit() we've
already rung DB0.

bcmdhd does it the other way around. It rings DB1 in dhd_prot_init()
right after setting up the common rings, before posting any buffers.
The macOS driver doesn't seem to ring DB1 at init at all, only when
coming out of D3 after D0_INFORM, going by the HOSTRDY shared flag
alone.

I tried doing what bcmdhd does. This is the fourth row above, on top
of v3 without 2/5:

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -1888,7 +1888,6 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	brcmf_pcie_intr_enable(buspub->devinfo);
-	brcmf_pcie_hostready(buspub->devinfo);
 
 	return 0;
 }
@@ -2844,6 +2843,13 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 			goto fail;
 	}
 
+	/*
+	 * Ring host ready before msgbuf attach posts any buffers.
+	 * Some firmware can halt if it has already processed the
+	 * first H2D doorbell 0 by the time it sees host ready.
+	 */
+	brcmf_pcie_hostready(devinfo);
+
 	/* hook the commonrings in the bus structure. */
 	for (i = 0; i < BRCMF_NROF_COMMON_MSGRINGS; i++)
 		bus->msgbuf->commonrings[i] =

One thing to note is that interrupts are still enabled in preinit,
so we're now ringing DB1 with interrupts disabled.

I also tried one S3 suspend/resume cycle with this change. The dongle
lost its firmware, brcmfmac reloaded it and reassociated in 4 s. That
reload is included in the 12 above. I haven't tried S3 with the other
variants.

I only have the BCM4364 B3 here, so I don't know whether the BCM4355
hits the same race or why the BCM4377 seems to be fine with the late
DB1.

Andre, could you give this a try on the BCM4377 and BCM4355?

Arend, would you be OK with moving the host ready doorbell here instead
of adding a chip check?

Thanks,
Ignacio
