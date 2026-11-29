Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966709;
	b=iA+i57Yx34JLkRMsG5KOuTTYfi8JfF1laFwZdWfQAicK+ieiQ7jSgChRl4ohc64DpwKu
	 t5FUBM/D5ajbnkFAqn30cD7FQzK0p40e8N4Ke9td5EpIyeb5ayJNqI/+cj8vZwdn3hYxt
	 7eSIFxeWMNwaHul4dHtT2h9C5aHIYhelaSxyeYg7ho4/sLiMgBEYeDNT1NLC7+WPXKbGF
	 PgU3Zfpkka2/OBw50Rz2Yhe9jf8buCI8jgiIsw6/kXj2hgREZMLBRHNYOSnHFm9NdaBdx
	 JitJxQgjXCCwRqq8thDEmbJYTuKwcAPHX5wR4c97ZnFPfJGrD4pGbEgB5cSSzzwwAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966709;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
	b=npoosC0zOiJBxL0oM+CTHurGKmqtbk2IUW727cGTcqfdY9O6eK4HikKwr/5FF9ZDoUDq
	 uiCV4gQTU7tigCCGFBLdHtlBMUNDhD10yt3/vt8d8MkrT3l2JgUr26BPHiZD5oLnw/ooI
	 qAiPxTjLcA7NmP0i5KgmLD38+zpSmcqI9+NzH1ii4rK+/pWNE2NTcJadUUiXm10obETPv
	 SrUE4pb5vVlKHvldZ+EY8MnsYP9H0WWH45eJl20YbK2GB1WTRvzxIODmLLzMpWoQlWDdG
	 0OP+JlVzMhSZRgzQZ4bEvbmJ72ztydt68eqRbquQJ+VbfU66q3DLMK3JlQqql24EKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NJ9N+sbS;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99097606A33B
	for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 15:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99097606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NJ9N+sbS
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5ece3ab2e91so3371730e0c.2
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966705; x=1796571505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=Imyot8L/aYBvRwttPsv6eIdORM8hpbyxyabzOzq1pTuD2EqazNzUP+jzaBNXL/Z/lc
         cTAkzbZDIKPdjt9+zFBGNEUYQET3BsG1vPZIZVEJHaPwj9koejxFZnPO1hvjoEs3gwzP
         8qOwMhRqntVxu+MUHzxWn8Umpqp93lOli/BctqI3sPZ3EKBdOS8oZYQK4njMYEqUah+o
         Eh1LgxT1zwnT4VwiiPzbtsDAjUJU8Uq6i8qR3sT1im7zD/9ZTIdSkZuk09uXK9VqptC9
         6TJrB+F0XZAUaYNjaYsRUWTTapZ3Jvnr1EyV3AajVJRrmbgBj976QSrdljuprNQ6qpqP
         b35w==
X-Forwarded-Encrypted: i=1; AL+hErGvNblnJpYwT6uB2V3gMcYxI5xlctE8SAP4RRG/1O8OmhXJJ/1p4FfTy0RL1gWY8Z5w740BJZLxrPY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9/wzPQd52jL4WKxR0mOBQZyxT3SOKD0xkSBjk/3073RotuDTuA
	oHZC+HnNaI2FRz+GV2Zjn9u2pYhpy/BTmzRjWi3FLtWqlZjOk5Ew8xdlvZRCieBFypPGwiyz/uE
	sKY549k/I8YHsJymoJqvcqcrtmZAuvOQD487fPV2Mtr7iot6M0JJ8etkCMckJpLqVSTM8M5IZYe
	uQrX22XrFULUWMmFnExDVCDkCsSDsJ4MRVmUJlhQN8bJqwdN/5eUaeyZuFq6E0zd5uT0tRKXVfQ
	oGiXVi1mGDLYHmRT5WfLQ==
X-Gm-Gg: AZFdTZe4AX8koSTFJJKAvb6kBQsTdif3106AMgw0bp/kb0dCP3a69I4/fx3FOoBsW7b
	MtD31T59pRixFLmnl4GD7D44JLzwjtSmjtWNwOXWr2SEJ1Ebn3z5w9WWJT/Tse2YRRbXjg3fSjp
	ms8zSoqQrIYsnFxbJi4mfaxkFnLpIzMjMxP3rw2e2ErtYMiAajl8VmuCHp9lX9DlyEn5XXB4aiQ
	bcMB0sEH1D8tjwyj4xIk6NsXG7lHoH2v8QIy6ce9BT8YUJkSC4Vqw9/JZzj8ki+bIa04RPAD3oW
	AEEWtuadWBKIm4Fa/plsD/CxR+/uz0+H7/nLzNIPIeaImNmnMNLjOQhUmlMrl4aUDhgAuEHCiyS
	to6JMJl7IrDOGK9PYDb2a6yJHF/jO/A3yrpNLCDfkfjPH/oDZYS9aKgFDLMjooS40u1O4PBCQW8
	MfRQVI1a+EPuE56MUOdBMtncxdzFLch1SqA29d1eA=
X-Received: by 2002:a05:6122:c8b:b0:5ea:bda1:76a0 with SMTP id 71dfb90a1353d-5ee8aebc983mr17008229e0c.7.1795966705359;
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e1b27b8sm2517190241.18.2026.11.29.07.38.25
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92101559a2bso154481776d6.3
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966704; x=1796571504; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=NJ9N+sbS3dpK7dGmyuf8kQ4pAhyWdjRX6NT8IrSsHY0taYccV+YvSs1+i/HfwfPgR2
         pSWjo6en+P244z02lQh3XBfdZF2bD+vZMr5QZANpaHdWzTHhHl96JO4eAibw5Ma9Fshc
         UiTcUweskEefcDrc6bMms2Am8G0oMKyIldEaU=
X-Forwarded-Encrypted: i=1; AL+hErFZpj8Sbm5p+k29EJCw91mkXZ3bTt5NijWeImIONElRjhmGcqGhD8uSepxJlzI5xD+uyexSu823Zh4=@lists.linux.dev
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730496d6.25.1795966704525;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730006d6.25.1795966704010;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:23 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Sun, 29 Nov 2026 16:38:18 +0100
Message-ID: <20261129153819.1017394-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-4-dev@deq.rocks>
References: <20261127124104.233236-4-dev@deq.rocks>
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

On Fri, 27 Nov 2026 13:41:01 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 292 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  53 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 434 insertions(+), 9 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.h

[...]

> +	spin_lock(&awdl->lock);
> +	own = awdl->adding && ifp->ndev &&
> +	      ether_addr_equal(ifp->mac_addr, awdl->mac);
> +	late = !own && awdl->abandoned && ifp->ndev &&
> +	       ether_addr_equal(ifp->mac_addr, awdl->abandoned_mac);
> +	if (own) {
> +		ifp->awdl = true;
> +		strscpy(ifp->ndev->name, "awdl%d", IFNAMSIZ);
> +		/* Keeps udev from giving it a name from the bus path */
> +		ifp->ndev->name_assign_type = NET_NAME_PREDICTABLE;
> +		awdl->ifp = ifp;
> +		awdl->adding = false;
> +		complete(&awdl->if_event);
> +	} else if (late) {
> +		awdl->abandoned = false;
> +	}
> +	spin_unlock(&awdl->lock);

[...]

> +	if (awdl->ifp)
> +		return -EBUSY;
> +	if (brcmf_awdl_ifidx_used(drvr)) {
> +		bphy_err(drvr, "interface index %d is in use, no AWDL\n",
> +			 BRCMF_AWDL_IFIDX);
> +		return -EBUSY;
> +	}
> +
> +	spin_lock(&awdl->lock);
> +	ether_addr_copy(awdl->mac, mac);
> +	awdl->adding = true;
> +	reinit_completion(&awdl->if_event);
> +	spin_unlock(&awdl->lock);

A retry is still allowed while an abandoned interface event can arrive.
When the retry uses the same MAC, as it normally will, a late event from
the first create matches "own" before "late" and is accepted as the
retry's event.

If the retrying interface_create returns an error, awdl->ifp is then left
pointing at an unregistered interface. If it succeeds and sends another
event, brcmf_add_if() may replace and free the first ifp while awdl->ifp
still points to it. Please do not issue another create while abandoned is
set, unless the two create generations can be distinguished independently
of the MAC address.

Regards,
Arend
