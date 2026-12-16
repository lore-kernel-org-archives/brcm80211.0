Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413739;
	b=dWcCgsysGzkDYLnTotEUvrWUnq2MPJIND8N0PZxA95rE/bD3VOo1LTZfYt+Tbe7gYNhv
	 zoo+zmkq5RZxlFtytU3moR6IbVj9TmdNEmMeDNLN3salUxVxAutboVjxhtLpLOOPXhOOo
	 j3yRcUU1drs1Qip6YHvgv3gqY/KgU3VozTT63BTjtJ22DaDCcfeGmpq/xdGRUzaaFehEm
	 LHURndAIbE6i+NAFVcwi/YsBhiEnZK5dEu1DZxzAC4aOM4AAiczQdkoPOYRV48WZrLei+
	 hLzD7YnOORZe67QkdEYRjpDtynlgOcqSMaiZehYQnMLfJVkzLV7yPiNWm3AQBzIlfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413739;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
	b=1/1CF7f0QsuL03j0m+1w8C8DUDlYzB5BQ0rpR+YZ+vjSpBd4N3fuT5vn/YRIs+IRSrQU
	 0dHH6V4PLuoJdtGlt1MvDUOiVNSjfEiOGS91RCHbyma2vlB8zG7SvgmHTaYl58wpFp690
	 1mXGK5dGsqdqdj5GvdK1twQ0BnG12cj2bcIODpQgfJuT7dhCoigrwsBfCdqzf+/NDkiUJ
	 XVnjyN6gXxIhHnUj5eGaxoLXbIJ4d5v0a5veD9eLISeSesHH4s7wQuls3Zmt5idYtzZ9z
	 UzOczbDR6JJjXVdUlgtsFgVgce1Wdlnjfnkw47asQYkQTAelDWcGqfoysusMmyJEG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Zi/SZVhx";
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5393A606A320
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 09:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5393A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Zi/SZVhx
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e9316550d7so893496b3a.2
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 01:35:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413738; x=1798018538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=twQC38W4yMLayixSV/xGqvf5m1pXYW+PEVxStWgtWVcD+HHHVrdAUDWNMCc4PJTfV6
         PRm6zHtVoehDcnmlz7bTwqg1VSzPYdrWCOofRqw1XIoTTEkEyIabZ2eAoOvwZRlZAK3s
         0F8NEWK7Gg64SLBnmehmbnh0vGFyND2DLjzCCtDVNbFLtmkun5ZVUfoIbP5Mjh7KqQh2
         nGFBfqLC8qDO8HYSHQy5NOYLKgo1v6pq4o1pR2jykMS19vgq53EHI3ixF4V5djCr7S/l
         58bq1D1VQDfpam6jEOShDGVPlQY82cnBT/uECudBRUEJB86/W9mIKxXe11OzzhaCmtAI
         d99w==
X-Forwarded-Encrypted: i=1; AL+hErF/Dws0rDXes33M0jem4DklvTygZBuyzS5LsjIGFZgarfgTVPoYrY0JAPKZJV9RGzod1k1AJ6QPQ08=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6nBhHVLpyqJa1bAv7GHHKw14dEQuDyGfFuT1SpRIbLmKy1QmM
	JVZ0/S+RrZIAP9iE7dW3epf56AcUwWu67NnMUeDGZ23UTkhoBTJyxKA3vhZ5daQ+oVn8v0BYCxk
	VpK/2FPaVIMc5eSP2dc0NPpEx3XhJfNe7D06C7CbNh9RTQC2hyYGfMZrGywKYuAgx+QQQcDJczk
	Nz4rEYaTUCxT/eI15zsXQeic1MzIEsFC4mvcdILes387Tl3AOX0oF+iZ2Su14Sa0/ls53kA7XTo
	gfl21kl3e8ABTfJENjktg==
X-Gm-Gg: AZFdTZckUX/VXRa9LiMF7QViTizyDsNdfTj7quWr5hDDpj5YhdUySF9I50niJAelXd5
	PFNpPeWEiF6f8jsQaHAkplsB01yjDVhh+i2Ro6jHd96HyFtseuJeGax81Acn52ThrObuxahM4iY
	PPC3i06Q1PPFhsS99ux5Ld5lz/tpOI4FZG6adpTnetBQ+oMEqjFdI8X2441rHoXD4LSEXHAUBvB
	BmCKXUHVjYoM9cXmrsEjlXkPQAUIa8lc7zqnG11gkbH3tyqIbrm4z8HTGQzEQ7BV4DkIVAIyhdH
	G2eYdoB4Jfs521F+ile/0j23V6YfsbnQyaF5yhvU0LjPqPw6KsDYSmqNdkmVaPcAxx5LRNeefFi
	SL/gjdIh1x7pShR5dNEXdpHGxedbrxf7qxcqxGcnyH6yTfgG7ZHtmSrC9Ilz57e3AQFsjKioDON
	tyNWoiYZzjuBI+Zrm9pe/icXE829lb6rROs+dclqJucydYikri7g==
X-Received: by 2002:a17:90b:4d8c:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b94c90845cmr1346560a91.26.1797413738412;
        Wed, 16 Dec 2026 01:35:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935096477sm1991951a91.5.2026.12.16.01.35.38
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:35:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91256a7b7b3so23281626d6.2
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 01:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797413737; x=1798018537; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=Zi/SZVhxMC+VFsgHkGJT63TZZpWN+wMsimVG81AYzFeIdfFM1ybB58YJnkfKeG8w6E
         9IUWs8pKjMiUWFyDviNDdFTKKKzIMFxSMAJZqhRBCSBSDCJDEM7qzuQYkdL0fI3PdKtN
         plLc7k/GihYAqz/FBl1RNU9Y64Xxvi87nxxTs=
X-Forwarded-Encrypted: i=1; AL+hErGcgIOgZuIVmRTBlcRtXm9ezaOJaaQXRMVUAb3Agy7nMGgRMosaW5BlvEpE+u/yB3OXHCbPzlnrs50=@lists.linux.dev
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33023006d6.3.1797413737297;
        Wed, 16 Dec 2026 01:35:37 -0800 (PST)
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33022816d6.3.1797413736763;
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435297a11sm15369276d6.0.2026.12.16.01.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v4 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Wed, 16 Dec 2026 10:35:32 +0100
Message-ID: <20261216093532.1570341-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-4-dev@deq.rocks>
References: <20261208122902.176043-4-dev@deq.rocks>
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

On Tue, 08 Dec 2026 13:28:59 +0100, Andre Eikmeyer wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 300 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  54 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 443 insertions(+), 9 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
