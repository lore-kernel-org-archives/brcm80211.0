Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116342;
	b=4Ijd/rA6bEc6yPLzKL/A20TsIxYhu6AcKY2wtHzZwCkpt2KWeGRZd7KlTrsCvVvzdJ5R
	 XWsdMn9xFHhsEA1iWhnoo17oSVgsN/feljz4Vk+tj9r+NjHKJ8+8bPlflWHBijcsSWDH3
	 w2gvz/yte0d/Fvt0tlHRW0ThlzYO/hWWMMMFECu/zm9JBtlq/OtGAfKlFE9V8vWjPhaf/
	 b48gb6ML3K+b1RYKbUq32nIUDgNneJS0klOwkaKz5xJmXaweBDVhz9GEnetZdFfk/digp
	 jg4q6Vxy1K1/jBeUzWDG9D7HMyY5sd7MrGs/Zbiewsy/wKuZhS2hyO9R42kGwTQSqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
	b=tzpQ0W6db4OxOkXfg/JHCunRd5vF6B2WXsEwnrNDTVHu+W/ecJCn3R5FHVwgJdp1Kxw1
	 RKLGCgRB1dyHZT7VVL+bNAu6iu4mBXbTAKpVUNq88WnucIRZDXubEK1NlNGXPlfpEtpMp
	 Emx3ajpRKACGE9OMl//8+xdW62I5bkc9dhkDZGC4xWVDFwhaUo1ku+RJKhkkabgg4+zQS
	 kw53CSrWpsLQsTDKuI6b+yhEIqGx9aPl7AdLBZZSKzD0RqOy80CIYZbBXlG2hM7eikCjQ
	 iQwVrsTEpt5oeXijTHHT4kSMozmbBEE4HBjEz4uODPK0VZW979o8R/TirGn+Xnm7F6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sO/sORJv";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF78606A320
	for <brcm80211@lists.linux.dev>; Tue,  1 Dec 2026 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sO/sORJv
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so18841425c88.0
        for <brcm80211@lists.linux.dev>; Tue, 01 Dec 2026 01:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116341; x=1796721141; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
        b=sO/sORJvJbDHphAfAgG5pIYWYUG9OBKgBCMZV+OMfu2YbOR+SbrggZiU7kyh4SM/qt
         4OU8nF4lGfdYuZR8X+uPzGrp50ZQq174vmog9vZa6scHfvkQz5dT8nFA108NyB7J/8mm
         rnFeF9LcRYOxL0fRF0w9UybAwewluduHIlxMMobTLJOhPp0CK6Zb6Aw40f24vsRaKfrA
         WGrcG5LRKkc4/VUtkxt6PGL+devQ3b1Hod2jtJjIo1MmAv1C/Bo2oGw3mHYJDDtwOeQ8
         v2M1hu1s2lrCE/0oaJcsEdwvezFTAfMaJmtEwIVgraQj8mg072EaYl4FH13ztXdm/NLH
         aHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116341; x=1796721141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
        b=k5ZaFQrhmTnzqfpROVgwZMw1AKk2IAuCQhfW4ZwLF/O2APZ0HXT766EZwUKrswksq5
         cx6DzAeDvV365Wk5QoP4sUTxeNXNCIuNsvcZRuT7k36nUq3SJIcU55Ly5EeFnpoxrflt
         xxCLnnVY8pLeyIAgnohL80NWtvyGDxrHPBZq4ErdjUCQexFAcYphRhowrVrkQ7F9SLjp
         m2ydeIcYI0BKtEmX39ufKLwy6aosSFSYx4bqtBpntLK8kKXYjvnMeo5HY+GFXM7j1ELs
         HJ50PLgEX+QmJ2vYAH14pwwZ0JWx8E1T7LKSD1B3zV1IPu8MQEM+gXmVeg5WMBxeHTKM
         1orQ==
X-Forwarded-Encrypted: i=1; AL+hErEnrYv549u+Yu/7TQYpXirZaQw7JT1ftTCXpMr2qeWiUWL8TuLRBoUeHuKwRJ0lRR6V5TWj1Pi5h40=@lists.linux.dev
X-Gm-Message-State: APuU4Z/hAoS/rpeiCXv9kql6bNd136mKjPJLxoePDsoIPT9RlFKQnQLi
	tkMIXJEjYidY8QemYvNcjGcVi0ZXHBVBpiD4RormBqbdl5ahjD26VwM10480JA==
X-Gm-Gg: AZFdTZeoKS4P/FP9GEaLFyq+3t0NmV2FOOSR7vzUc9mOBwV6AM+FItNF4U46kdgs2g1
	cmTzfMDabw5w1uOrkcegrO5vfT85ffcZ63zHMg1GXnDQRbzxzQl0Ks1Gu6HNEfe9Tyc4ZUWXw5n
	ngwhilY4PEEvtvlrbMP1PTroax1tch49HOVHQoowpqy9Kt5LBdvv/XIDU6tZaz2UvvwoZTbsOx+
	GmaO6UcxgMww9IdsOW91aq3S7pG3gkOuEcDmzqP7BulmLTWgYnFl1e3C1SInrR5svUPpP31CkW1
	EOPz830altd9CAB0mrfg6Z1PTfjt3ZQRdSYzLfp9GmEa08oWe5qvm7Su6CQiidwjY2LlAV2kfcP
	14YHu8950/7FVRZpuaXiWztrMkXGftknpMP/cmioz2MXctSkx3GvPr2B2/wAWQucXTW7ad6DVQu
	ZOfS2nN1gQgkiRvscxh6HoeAgoUr67x15sbTsBwlhABA1GWMKZvgAonJnkLiauDCalFAP3cHRIy
	aQBAwp5ZlLcLvAx8gA2RBXEa3ycx6ft4I8i4GeQ+g8JM8kunatS5b1sB8B6FgW+Wy0Hz6cgKGIH
	9lCiDzEd8vnw1++2d5odBGXDJSqL+Lx2d7vcEE929v44Wro8UPRT9g==
X-Received: by 2002:a05:7300:2202:b0:36a:1e9e:ae61 with SMTP id 5a478bee46e88-3857170afa1mr49909296eec.38.1796116341009;
        Tue, 01 Dec 2026 01:12:21 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:20 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 1/2] wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
Date: Tue,  1 Dec 2026 17:12:14 +0800
Message-Id: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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

brcmf_sdio_rxglom() passes the length of the glom chain to
brcmf_sdiod_recv_chain() as a u16. If the descriptor lengths, padded to
a whole block, add up to more than 65535, the length wraps. On a host
without scatter-gather support, brcmf_sdiod_recv_chain() then allocates
glom_skb with the wrapped length and reads up to 64 KiB past its end.

A valid superframe is at most U16_MAX bytes, since its header holds a
16-bit length. Sum the descriptor lengths in a uint and reject a longer
chain.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: a413e39a3857 ("brcmfmac: fix brcmf_sdcard_recv_chain() for host without sg support")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index d30468cac360..d428372bddd3 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -1514,7 +1514,8 @@ static void brcmf_sdio_hdpack(struct brcmf_sdio *bus, u8 *header,
 
 static u8 brcmf_sdio_rxglom(struct brcmf_sdio *bus, u8 rxseq)
 {
-	u16 dlen, totlen;
+	u16 dlen;
+	uint totlen;
 	u8 *dptr, num = 0;
 	u16 sublen;
 	struct sk_buff *pfirst, *pnext;
@@ -1566,6 +1567,12 @@ static u8 brcmf_sdio_rxglom(struct brcmf_sdio *bus, u8 rxseq)
 				    (roundup(totlen, bus->blocksize) - totlen);
 				totlen = roundup(totlen, bus->blocksize);
 			}
+			if (totlen > U16_MAX) {
+				brcmf_err("descriptor total len %u too long\n",
+					  totlen);
+				pnext = NULL;
+				break;
+			}
 
 			/* Allocate/chain packet for next subframe */
 			pnext = brcmu_pkt_buf_get_skb(sublen + bus->sgentry_align);
-- 
2.34.1

