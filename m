Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374452;
	b=A+it8eb6wFMX7SH7Izg5myvIBcSc/jHIwCtUGL/iVrhZbqwaZ/QnzXLg6gzuCfZszPLn
	 IFOtcNzIvCjud/LGWkUQ+espBUDIzw5zAOJfg6BAGg1/vWFBIUOHNuEZuj0zMJr9C8C2i
	 ea1nolZ7azai1uOdkBWhKt7f6v1ezv5HdqbqKaCIOJuEpmSf54QF++UTJyOPVXKWwvhhJ
	 ezyo/R8JQYark1HavZlPNP8gj74QCmSMMRsZ5dKZosIPevOVn/YaaiHoeOlLqlaYLdPcb
	 /eZELnOjLZJebh6XSQ+BBkUq2wZr2QMHZgrEPMR9yrA1ihYsiChMIPEAOKH/yyNoRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
	b=47AHLKGkmlTeQdGqxiBTVvMHoz4+C7wOQXibkeskH3jTyXIWFo1lMbcNZzDUMwQaQ9Jz
	 jHlUztZ/C9H7YhTEYsxGElONfXmo6+1A7V8bjrpuy3b2WwqQdFBGSB8VdtJInPk8St/uO
	 rGKn04IWTX33HdtgicLRmNYzNDOv4DbNi/iUpBSHtgh5PzG3lH/eaRE3q6zEM2nVBr/li
	 5m8qscJ+EzHz8sr/Ki5lXDhB5nu98R+sOKyJ99FcTP4A5txdaQM7FkxzaOkvIsfAsiIki
	 Idup21qtbjNgogUNhCVK2Ur/CfNGiideQrXK7fm8e4jriuY7EFlA5GHc3OkiroP5WjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rTS7QT/R";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C70606A690
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C70606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTS7QT/R
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8090485e9.1
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374451; x=1797979251; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=rTS7QT/RPMRTZQeYfKZ2bSf89xFDQ9LZ0IgfA3oUrvkrSEsLR1O4RTi7T6fX1OqtpC
         BgwECh8yvcPZor34ImK70NB4PeKVQPUhbgwKdkrLy6AA7zlj4xJ3QUjebgXncQPGxi5u
         W/VyzmEZHXZeICPMq+V2w8m97rU9vYiePalTruymgNIMcD21lSkf2fSpGdG+OEuYF3kY
         djEKdX1ys8QwPHO6smBGAlaJyT93PHyA+y57T+wDqrRfS92bztAtXLPs1rteYNRqiPQV
         CsBDaFxfSj3Xs0Z2JuCWrzF4E6lxTLD05vCa6t9inOEGvspfQUN0xuUHQpuiytgxkqhO
         z8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374451; x=1797979251;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=LUm+tfyIvOcCq2/vsPMOrKF/6b4M/6UtHuwxAlm0CGYXpoYhUYRdqTox1BUxO+7dAT
         DRvSbsAUZkI6rQNdpkRM7ro6uQ/yXg5bFKwbSw1TT7ZEXDIryaX81rO12k6pZaJpWNrI
         4emho42a77bMepqMu5VQBH+NujeIKOQU/75glirOIupEuMD+AYbsv9Zvz/KqpzpQSZ15
         21SJYP5daGvpG44y1/RFtzLrDz3vCRm5NR0k49Zn9yw+UW8BbchIFuHOsBkEVv6XkaUn
         wFibIG7nPJDYJd9HUWCNnQ0a++owlDet6ia7RfAErIUVi162wexzPCMaa+R2yoy495TH
         5UaQ==
X-Forwarded-Encrypted: i=1; AL+hErHdKV6tzeTaMZiGkuu5M9gnLwkFHnRDVo0GkuuEnNFtgXGAMYju0dGQEdIlS+Qx2FbAk30MYXk/JBw=@lists.linux.dev
X-Gm-Message-State: AB4q+uElG5jdsJm9EAz2392umG6Ir4+wWggHyp/TrQYBCBRoH+rDcR6c
	TwfeSKTYA4JNtHKp5nmY6HoEfHUVWGOhEkSVyEcXIoeV3rL+TQCA370d
X-Gm-Gg: AZFdTZd4YKYN1ICZ8vHmPhZM9Em5lIAym11gvZmndLOsje9nZZfma+8+I3W7s7LxiNa
	78UlJn46sBRP5Gtxg3RwG2o1nNMoWVFnD8z87Xflq/4ExVeUVS+ySUscVDS05z7d7AYu716dCGb
	YJNUVUS5chKcq8JS4ovSO+GIygoZ+xatEflWxojxnwN/F/nJ0prsEsy+AFS8mfkn0Lu+o1YXiwG
	Lzam3wb7Tr1t0/Z+YDvR7elsaU701AUVzM0dZlCjyMCeiVp4jBVG8ezM1uAvQVn7ETlTiIML2h2
	jR15ojgewRR5BDY1JzSab0coWYERR8XErioRsMrEYsmEJrhIFm45ZaNGD+USIocfuEbZwsFTBLC
	yEfEZl/xTF2nVo/luhszC7VIFgZsbPrhu/pepcmNfqWpBhsm5BIPyj6IutBYkIUL14QeSTTARYK
	sbTmFI/iUjM4ta/mHfeUg7UIJGy4V4sA/Zp/mHJ21G4Lua5jY8HVnicNoz/4UGLSIiVRXoV4VSD
	Ze/1YgthmwqeN7mQVI6bPe/kN1fcbl+bcPrBHILVJ3jZdP+kYpYEWZ92tf4GTd8r1TXxFXeYnxi
	l/Pxwh8076P+k/bKKAUzu6iBlss=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr13779415e9.34.1797374450732;
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aae6sm1426451f8f.5.2026.12.15.14.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Tue, 15 Dec 2026 23:40:46 +0100
Message-ID: <20261215224046.182871-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266744@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-26-wafgo01@gmail.com> <sashiko-outbox-266744@kernel.org>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, both fixed in v2:

- BRCMAX depends on BCMA and BCMA_HOST_SOC, like BGMAC_BCMA.
- brcmax_tone_load() keeps the phase in an s32 (max 92160), no 64 bit
  modulo.

The driver v2 comes as its own RFC series; PMB and bcma go separate.

Wadim
