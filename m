Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222673;
	b=RrrMkrkAa6DxnyQpKaRcxI5Pibs7Bq0OrL999C3WATIsMMBuCkoH2rGCYU8ey9Pq3tEs
	 bh6XzKbl/vSy7sgwiUrlslpYj1aF7FLDD40BzzQQpylm4RYKC5f1YiDEky6NJo1YKIYpZ
	 5Merb76Gag3ixDZeRvpSoM570uzGJJw7kv7MIKTeBLKpE79MSftMhxpFBbhUX3HjbzOv8
	 IMXHQey6TowYM+YVHlx7jFJqVaQ7jtXH0bMp9qPL7bHtvcUIZ3lzDO4EapZdYBsvnak/z
	 bWCw2IkjDjtmaBgElvXjkG1tEWMI4osge50Su5qg8ndeXMkilhjQjA4kN2hWALFEBDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
	b=AcixVsDKOcKGsGuQ3/fDZ3hn2jB6lvHVYvYZyKKjbTxNib1oYZr0xTdgliSKAtq6o56O
	 K82Xky8mz+WgCjRDOHueq5dtdzqBQU96TH0oAFAEuXEQd2E13X0JpEVoemaGvkupendDF
	 yB54+yA6S5SfolJOAhgQG/iMtMtyJIk0oCpeGHrqY2H1QUUvf/uVIP5zxmeiZ+YbrkqqG
	 tXLYz5LnaBEME6VDoaTEauzN448v/fd6buX7vjJlRqKV2On9M9keaGlmMXomDvdE4+Au8
	 i54wvh004UdEKaJ4HRAbAuO7IfIb8CiBl4o8I4tBRm5EWAR/qIRZuNSCzEqWQmwFSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJBfpBQu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BA2606A323
	for <brcm80211@lists.linux.dev>; Wed,  2 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BA2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJBfpBQu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so87286455e9.0
        for <brcm80211@lists.linux.dev>; Wed, 02 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222672; x=1796827472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=ZJBfpBQuAkTrH55QM6oHXf2puhYT9WmpR5iLOjSGIx9uokRvANIUfwuHjjbOY+Qs2W
         0nmtRgwaAjQqwXpVGtHGtRzyGUEJWidQm8fdCpSFFACpJuqAEzgTj7fntPj/BMVJor07
         GojBCJosKRjLIEuBXVfUve9YgtyFnWVZ6l3N70Eh6KDWJdlO2LjOig9mA3CP3y//fNRz
         yjxEUrzX060pD44l1tnmtAfqH11Z9l6YN/M68Ohoi3vlCayDVVWJlaj/zYswm09z3+R9
         XWO1cv4XQqe6hZCY2YptZfqpIZKnkfOG9G7CG0pncqzKhZVgmMe2tMyuzt1NYobw2RVJ
         pFWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222672; x=1796827472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=ux7QJdh9UEMX2K97YNmEwmPXjGBJrlHOwtWim7WBIO6JMDYlH5FisTaiHcpLdtZNLB
         HMYGxIskCeKcA+bIh5Xkl4fLiOAHSFngZRTliR5Capn4xMEbUNVDeG2F6Y0bEF0Fso3Z
         yUNtcl/bSZIYTXRbJvM8CYwTFN1AS+DJCyQDzTq9he6krzSGdmnPLloqzQAJlbifO5TL
         Ga3nTIJ643ZpkxdHJG6dCgoPPRSjhXxf9AR4lBUsL0pLlZUXcZfDBsXARB+bH4IxTlzb
         Ekrj1oI1os6/ZX9SXnYs6aZVBPBr+qLL9VdLv6Q68xweXQpVNUbKtKf1lhvrUhOHgTlx
         Eu4g==
X-Forwarded-Encrypted: i=1; AL+hErFUJnpAwCxpwk2cmB9PLduaTHaG8GrLiIXcR4AqS+MoM6gqbP+PNKcw2TmHLsTtu8yuAS5et8f35PY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8H9V1/epnNOFDs1ItKrOKeVcoh1EWsHYuhtdrdPPd/TuM5AKrD
	RHpfF6T5ZpavGpA5wlk+TdXYa2JPecewSv4grJnZDgdVpEaLr8HshMc=
X-Gm-Gg: AZFdTZceble+ahAOMVdytWBgxwtQSbts8XtmYi1+uWnuZQp8VLDZCWXkGx4BwDnbheI
	gytHcABNYhNWsA8mcZBN6yRBEhQcXV8rl69NN64XUO4Ta9uy/p4MhdszIY44hRawe94+LSuQ0cm
	RMTUShhlue8gxhfXmVpDjXEWxVBa1qfAjWNxYwwgUcflfdNdx8T4NRZVxdTgy0rVzZ1Em7w43+r
	2Sy0jgiPk/Tzfe2Y7kipAQmvQr3HKivJp9I0Vc1mw0ipG8YWIkcLyOMmkFcuXMqtytv4EZebHU6
	KS561BOJQYNVIZf9u2CFJtDdjES4eD4ZJvgimUjd/HHS2iOizvX/h3aszLmMj7AU1YnutkEGt6k
	HCAHUyChdyesSfTndr+aHtqIS9DvrtRNM8GYZAo3vtgqnSZe4YkhOzAlI8M8BQnS+BJ4RQiigH8
	Sk6CaJIbZYudyHVvtcgVNGcL1W6msfGQLh+bg7SSEKXXylpPS78X6vwXMadgWLAhTIe464xLk1I
	A4qJn6Brg7+zKDVucxYgU/MzfLMBmrH8bUMbwSYSFJlLQYrrxJfvwoPdClZyM1mfEsth3cNqHkB
	cBMKBXOIRRzTuzg=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr916555345e9.8.1796222671708;
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm933585255e9.2.2026.12.02.06.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Wed,  2 Dec 2026 14:44:22 +0000
Message-ID: <20261202144422.4187803-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

brcmf_sdiod_skbuff_write() zero-fills up to 3 bytes past skb->len
before passing the aligned size to sdio_memcpy_toio().  When the skb
has less tailroom than the padding needed, the memset writes past
the allocated buffer.

Check skb_tailroom() and call pskb_expand_head() to extend the skb
when necessary.  This is always called from thread context so
GFP_KERNEL is appropriate.

Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Compile-tested only; no SDIO hardware available for runtime testing.
The tailroom expansion pattern matches brcmf_sdio_txpkt_prep_sg()
in the same driver's SDIO TX path.

 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index c6dd4148a44ce..315e64ee206f1 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -323,8 +323,16 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
 	req_sz = skb->len + 3;
 	req_sz &= (uint)~3;
 
-	if (req_sz > skb->len)
-		memset(skb->data + skb->len, 0, req_sz - skb->len);
+	if (req_sz > skb->len) {
+		unsigned int pad = req_sz - skb->len;
+
+		if (skb_tailroom(skb) < pad) {
+			err = pskb_expand_head(skb, 0, pad, GFP_KERNEL);
+			if (err)
+				return err;
+		}
+		memset(skb->data + skb->len, 0, pad);
+	}
 
 	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);
 
-- 
2.47.3

