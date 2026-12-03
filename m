Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289318;
	b=a0zARfS4+D4fgcm8TEbY4WrG0zEW6KWNXnrMNyeiD9p0NvxTslwaislUDyBtZQeaAhAG
	 PNcWvvb8QQBa4rRJg8a+yfOvBJzzTyRJTuyvn3t359LPVSnza9uEyYuLT82cIoWUcaQGy
	 rdX8CAMcMm6Gr3U/kY0Z3IkV28TZANm+PigsxCDt0oz/6Ey8AWCY5Do0cC1dN3tsilb2y
	 LbmAv9DRzw6NnSDzSAru2wK7kYXH2aNC/429S+BMVUZhJ2jhGXNCO7hOxaX4I/Q0DlRvp
	 2rDJwQvvz/XBBEVUj09/qI4ZFyVn4Z6sJ89BV7+W1jjo4bk/F4w8KEpsWY3mZ+QqREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289318;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
	b=oztz6Tzhhilh2y7V4mCEYGJx8NKDLJPEE8Cn+rEqmZCpETPHDpW0R2GqENSmpUj19En5
	 8UzsAdWxpjWExo/z0c37cdc5P8sB611upcntSEc5qE2yoEbXrqOojk7EF+PO5G2xWrfEE
	 ZKTNTA9HWrk6W1tmkd02Z6tHurpbkeYfCF/KreYcTPLgJwPTJxYm1l8YiXJf7f4Hvks05
	 8x7da15IFJ5Fo7XBnpHe8nVvm2wFFAo5MyOQ0ti69WSn+EV4NThMfAoX9R+7tVVSRqWiU
	 2UFnVQu9t4E5gGCry9VBDMAQQvl7/klG1+YJJ7ONDajrnIaA2c9/f2+Qdxp9RsWgImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SlNwN+mZ;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFD2606B2F3
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFD2606B2F3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SlNwN+mZ
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso5599562a12.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289316; x=1796894116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=Cn2R1eVKBwpm/iXVCwbbrKp4JEbq13HJmg5s9Mkfo7kpm4jfMvXI2AAsT9qdRYH3Ll
         ZZqNudV4GuQ8whnmu4tJxQNYO+JJUso1uUy25SNvUIO3Zlw4OM2nfFcY4Nkc1HJb5Wgl
         SV6Fd43h4FMtPJRBiSAIqXGeRDs9gGme3gf7Jo0nXOtOLtZkeHV9E5JF0mORO/QVYs9Q
         P1Z7uwEFvPGw0W4uxBFJAiQpQEdVBvQf3AoQmMrn4R83J5p9t1GYuI2wcVyCohX6m88N
         KrHUlJ7+pAdOT6740bj80DGeSvjGVfFNL83hStvePAejL36GU4eKPLfotN5c44y/2jU9
         Prxw==
X-Forwarded-Encrypted: i=1; AL+hErEdnu4oTinxnKbSVTNHFNlecfTbG32CZWL/DRM4SRqIzFY5fDloxrgxcMfp7zw4qmCGYfkdxRjdFTw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/fQmAOaEJZbndmkgMDFmyKd3VInsTj9JeLlySaEZ0gUJlw0r2T
	rrp2CO90/SHimI6JQ69inVfWPiGw62xLg1cv04hgILGMnUQokISozzMpyuPhyuX4DerLXq4K1zQ
	cN/BhQR4DgfPdQ2cX16Aw0QA0CoXy9cWBF0NXE7v9eZKsdNtab3asfMoIE1b4t23pK5xe+J8+E3
	/1LkuUQh/Kv6ksJ9Da0L44PWSo1oJGaHvlS/IMVa/RqTb+BdHbEpKlPHAIsNaeZSoIROlgCLeNC
	SKgAgLE4hCWa+Po8IM=
X-Gm-Gg: AZFdTZfuI1j0n7EokLPXYOVThogQKx73vn+Q7Pcq2cSLo9OoVYLuvuVrBBGMfi7UC1G
	vPuSDl6HbF+5Crzef8YW1yUR9NqSvH4RfPmWl5i1WLWq0r7gBLE0ElcjDhchXrY2rOQVmVpHW9m
	OFrdZ7mDLZJCarS43b0PyeffMP6pUjRXfGVCrktzxxJ8t1Mm06Hu4jK+QN8g2562pRzEZqA0wrT
	R1mkb7isu6maFY4e46hKt2ZfK96TAFC6zbjYR9+vOt2aKOlOSXnPVfa+KB1Bvlu9cXxDRyerngZ
	B37lOAS+aAJOwtI7Q/WF3/SdvWCgs/Esa4zXZCjgV0y8xIqsYQzP2Eg0O19MRPsxH5lj6yX7TDa
	e+1AHtTBf2WItMbE3H5jrObRTv8gt5YzKCizyPmV7JFtsg5cZ938cjn4QXs43k5IvLo+mbJbFxN
	4jGfflHO+PtMmq1k5d54tRa10UB5bXeYW7sny13yW2NQ==
X-Received: by 2002:a17:90b:5806:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b535eb6000mr23448393a91.55.1796289316297;
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cd9998sm543976a91.4.2026.12.03.01.15.15
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c16eb248eso236954581cf.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289315; x=1796894115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=SlNwN+mZa5mHLKjA7kzO4v0yZmCp0EcXcV+3h/fW1EFlHkxmx5EfECIRxC7bqtqxvz
         FDEyzkZo5WsmTN8HhTmwNnnN0ayHp5Eg2SghMYJ3Gyapvjzyj62eycqplrzYT+7zBbWX
         b1m+HGGbdILrOUWJmZUgtcDVsM+4dAWScWjM0=
X-Forwarded-Encrypted: i=1; AL+hErHzKB/kIRv/QdGVxU5vky4ewrzx11EJiGPoKMtVVl7TEOBBoSSs13uTdTZwIynDEhbQ9Mcm/LAk5xc=@lists.linux.dev
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640781cf.10.1796289314817;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640521cf.10.1796289314418;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:13 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 11/11] wifi: brcm80211: move the USB bootloader definitions to a shared header
Date: Thu,  3 Dec 2026 10:14:46 +0100
Message-ID: <20261203091446.3360602-12-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-12-ragulbaby@gmail.com>
References: <20261127061147.506129-12-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:41 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The Broadcom USB bootloader downloads firmware the same way for other
> USB chips than the FullMAC ones of brcmfmac.  Move its commands, states,
> firmware header and response layouts from brcmfmac's usb.c to a header
> in the shared include directory, so that other drivers can use them.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/usb.c         | 68 +---------------
>  .../broadcom/brcm80211/include/brcm_usb_rdl.h | 78 +++++++++++++++++++
>  2 files changed, 79 insertions(+), 67 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/include/brcm_usb_rdl.h

Thanks for combining this with the other shared-code preparation.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
