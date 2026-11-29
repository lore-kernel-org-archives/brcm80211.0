Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985608;
	b=ZvZj1OrT/1d94o+O2b4ZeOdWpmcXxMzcd8eN8xo9yRf2J+xQp1stOMvFG30uEDRGhb7r
	 nEE98J5LUUI7SEqc4rFwSgVCaDZjPAiZoLyOFj1GbG5ePuUX2SfS2jyxYedbmhVEFDirb
	 yUFkk1ObmXmKUlopM8feKO5DxGZHY0rsT0G92+vpk+ghpbJpGIl1LMTklaUrpXiu2CH9x
	 tK0i/2bRestXXQUGy3HxXO+l6S7Z2vo9Qm+TANBo47MVc2pVVaVrBxZKDiNAy6+8t+hOI
	 ZbtClnRbpPoqQyXCrAoUdRq7jzWlKXMtyU8MsIUePwii1enpXlIlk9X3aosGUm2sLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985608;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
	b=B8DtkL1R/XXydThYuZU4VaxPWiEzcOrTXJQltL8huYwuNjO+CW/VShIJugeIuCEOYKEy
	 gkEJBLSo7ctGFDYwnV3XIL4zQ0ys/lm3ifujWuC4XIDNkwSnKv1Dd5LV5+/izWIHjdojQ
	 zmc8w6cAKxI5Udy2ay0vmiQaVPpRb/4Ys/UxT318NkxZsiy4kMUpm2HK1lmqvcT/sBPbY
	 O5FOJEsV9AHuvGWRPs2fVqfIxxwVVWM81BQkMh54FsemcYncVN67oTSObsHZjRKTnoQA3
	 dUmRpm4dlLZHuBR1QqgxqbxYhuhmSiPo55Kh/V2xvy9p04VRu7so3ZISGB6+tCrQPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HrfQp1S2;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEBC606A31C
	for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 20:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEBC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HrfQp1S2
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cde5a7d79b0so4991763a12.2
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 12:53:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985607; x=1796590407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=XA3zcnofx0q4Y0mBr4lRbZVCV0egYmx8/f658VJjgw8neMbzvYCf8qZQxGbirtUI7m
         a3HcBG/7hG5bZ7ErxGf/8mLXm33/zqThb7Kxs0EWukAf7v4iHYYnBd1HidpqvcrNKvXE
         YG4BQNE/EZPRdvURt5oZspIKcx7qyZbNSkmlDDIVOBIdIfA1zqGjw3WmWqFxN8+mCxnk
         HLSOi1tdEnr5hRPMzWv7ZIMI6GzKDxnb/LW00apbcPFR5e7kQtMcLz1FJxQMFAi0alY+
         YaLOAPKo8ke05jHk9KKgH1PNXWsx9jO6e8tmcqKcfvjuGSk3085CJcMzZMv5Eo7hBozO
         m5hA==
X-Forwarded-Encrypted: i=1; AL+hErEPmRy09IurRxmXYgPuk6NQxBG19ys74QFhRGM2bMsjchdSFETa0ZFvof0rCTSP+ON4taR7hFMkLAo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+jjdahYs8Ny+lj74jDihd9GRL6wjAkRmP4TDANV8+KXmkEiyQp
	4v1exiHUgc1/PIg3X73tLEoUnKrzXxtbh2qpNCs1XKLMYCLbrFnYmEbevegJsT67MykwlPxhHBB
	YzvwhexN/l8CoQJMOHjKItoVBRN6xcn2iUMa7yU8JCpEp1bZP7+H3/0jrB0tOWtPRQaXN15MJlp
	tu2W1qeZ4opeos/rI9b4KJNQxT/gsQ1NUho8lbPRQBw2bEHN5hF7YYtyB4PMuPwCDe1lP2EvxBH
	I90+3YCPcqdfnD6IPpu7Q==
X-Gm-Gg: AZFdTZdZXOcTXYFtdu3RIMjpRVtx0vx4JiGLvQw64fAD/IRsVSsLHb7cLO5vtQGGU7a
	N9I8lXcll7Q077UPQE0BlslIwQ+iPPegCRkFC1TUWgui9MptX715Sal4zOj+lIntnJ0F16BLwey
	d+gQp2P+fRgndz3Khwp7V+k9M1I8M1zmndkTiuoRfL4B+HactUTRX33C1z6qqxwp6lX95Ed0CW2
	8K9ndS46WXuSM5dDg9xzSF0pV9HnLIwgAymF31Ok+5Oj7SwL7h49nNFieM/ZBpA5fflJlBCHWaJ
	lfsvsb4NQ2pIRih/FLXw3GNc4ruR8VGMVILYYe4jNJUsSH8qVMH8kSoCHwSx32RGg8VDtSSt1Uo
	KXnAzdO54NOQ3nybXYXtpMOcuKqqdccYAZqJR49WEcwyL5gOrhEvSzewhq62EZBrpjG61/huRNR
	ZBiYXD+6QMDUXDtLWz0DpPU3mF1TWV7wK7wR0tc9OSOw==
X-Received: by 2002:a17:90b:4b86:b0:3b5:35eb:5e94 with SMTP id 98e67ed59e1d1-3b535eb5ff2mr10177753a91.41.1795985607139;
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062a77f5sm21406205a91.6.2026.11.29.12.53.26
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso11709111eec.1
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795985605; x=1796590405; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=HrfQp1S200oXpCq+d+hKLnpvBGhCmnGm5K7FEEdSOhVIhKVPsiJpwXv6EmR9FcP2wR
         LPYPfqhdaO7DxskAv95phRComx6k1uDwI9l494ThgHx6QogyySPUJY9byf3u5xbjI4OQ
         6vS8MFM8nvfdPxXDca6Jdy9wEXHQERXbyo4PQ=
X-Forwarded-Encrypted: i=1; AL+hErGTbUHdVKtCMHTecqK0v9U1wKfpj8KkpvxI1kS/qux8F9LMBy6h6sXz03fyPlUcMezxo/WEyHDIGbg=@lists.linux.dev
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372342eec.9.1795985605314;
        Sun, 29 Nov 2026 12:53:25 -0800 (PST)
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372321eec.9.1795985604636;
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm104191786eec.21.2026.11.29.12.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Franky Lin <frankyl@broadcom.com>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH wireless v3] wifi: brcmfmac: zero-pad SDIO write buffer to 4-byte boundary
Date: Sun, 29 Nov 2026 21:53:18 +0100
Message-ID: <20261129205318.811743-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126212416.1397643-1-tristmd@gmail.com>
References: <20261126212416.1397643-1-tristmd@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Thu, 26 Nov 2026 21:24:16 +0000, Tristan Madani <tristmd@gmail.com> wrote:
> brcmf_sdiod_skbuff_write() rounds skb->len up to the next 4-byte
> boundary and passes the larger size to sdio_memcpy_toio().  The 1-3
> padding bytes beyond skb->data + skb->len are sent to the wireless
> device uninitialized.

[...]

> Fixes: 78b3f1c5be8f ("brcmfmac: replace brcmf_sdioh_request_buffer with brcmf_sdio_buffrw")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---

[...]

>  .../net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)

The original patch was already applied to wireless/main as
f935e48bd9a6 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary").
That actually was my mistake. I acked it, but left it in my todo list.
So I had a second look at it. As a consequence this patch no longer
applies. Please send a new incremental fix on top of current wireless/main
and use f935e48bd9a6 in the Fixes tag.

The version history is also off: the original unversioned posting was v1
and I could not find a v2. Since this is now a fix for f935e48bd9a6,
I suggest sending it as a new unversioned patch with a subject such as
"wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes".

[...]

> @@ -317,12 +317,23 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
>  				    struct sk_buff *skb)
>  {
>  	unsigned int req_sz;
> +	unsigned int pad;
>  	int err;
>  
>  	/* Single skb use the standard mmc interface */
>  	req_sz = skb->len + 3;
>  	req_sz &= (uint)~3;
>  
> +	pad = req_sz - skb->len;
> +	if (pad > 0) {
> +		if (skb_tailroom(skb) < pad) {
> +			err = pskb_expand_head(skb, 0, pad, GFP_ATOMIC);
> +			if (err)
> +				return err;
> +		}
> +		memset(skb->data + skb->len, 0, pad);
> +	}
> +
>  	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);

The tailroom handling itself looks correct, but GFP_ATOMIC is not needed
here. This function is always called in thread context, so please use
GFP_KERNEL.

Has this patch with pskb_expand_head() in place been tested or do you not
have a device for testing with this driver.

Regards,
Arend
