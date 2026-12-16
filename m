Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419825;
	b=P9iDoaHZg37kCGfN4WXoTUYSOw049IZUhft8A4NGwhvZ4yxRkKIyqaw2ULEMrvKv3mBG
	 oshnXgYH+ucELNo7H/OhkgjxGP1urCAFnGILZ6MLTCTHV/K8LrJV4qX4MbEaPxy529Jtz
	 Lz/2BxVkzHnMMjnFiKfr42JK3p3mfU7fssQ8Muz0YItCKosdJieZ+qhRq96RbHrFHYjyV
	 TP1L3VaF+PAOxfyNytjlVDY3f1Vbo1CFe/QBmVpg0lDqSu2YrzJBgLconzwoianIa0jIV
	 wFQ5TUpIYkM4HABrowRRA5ZYoaFuBrwWcGu1eD1yqCELLakvbJ/1up/jKOhQVUMSSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419825;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
	b=rsAhNRThveCyTY50gj5SI++38p4rEKBscoa0mx8fhHX3IyNWe5BlemwFSDqir/q9TaTo
	 66+d3SK0akEwexfYjpGTHh3ttZ/D+fosA2wVTHzE/GVcYP7poPLtZXbVvNlSylsrYhCaA
	 eU3s2HrnJzoUPNxrK9RroDfsol04oihsdo9F1dU49+BdnndniTclK/3l1tj3VQFvWFbTJ
	 Ftb/xiFD8+mXoD6xTAYTMq+fw0j++HDo7+lMWnZ/4nbIxskiGUGwkqxiaExYloSIDTUkX
	 VWQq52+sMvWVW3orYUy7/LQJ1s2hXcaVTxxgut4tRuMzU5LOrST2tdmH4lmFRxu56zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="MVn9S/Xz";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FCB606A31F
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 11:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MVn9S/Xz
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so283333a91.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:17:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419825; x=1798024625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
        b=ZtuIf5VD+wEdto3BP/zLN2/yXu5j6iR+LxwimyCdWzunovqxCT7F2YTAO9BbhKSs/q
         sfjdO4WgF4+G2C3p4Mzio8AqW8RkmLe/p+KqwxpxTvCyTZ/tvCr2y4ku31RT6K/3j/NV
         sZe5/HRhV3kYevJOWIuaC+IqDj8SMiQbaYywR9Yvrj9dqf87QOjn4RA2XByOrvrH3BIV
         cA8FEINsGFvcPVw2A5aLcaK1D2M0hSWahX8Wxm0g2ougCECxVhlAmDmIPiRWQM4Qmaa2
         5ZxWj5XEtn9UeIk0CIULorjI1uAgpnzy2N9aJ6zCnj5RWTjTpKY8RhXiicUeijcTyb+l
         Ap8g==
X-Forwarded-Encrypted: i=1; AL+hErFDTcyR4/ay2x80IpSJTqwPFNRO1TVmevOaD7SC2DH1f1Q8uBPu7/2hEDYHg7m2NXkxGEpZqXfMyeI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEV0G0jaM0tK3nGrOREK4TbidSbA8tXnp8EHSNhbc6tc0uSAxxm
	/xCNQFxSEPz3Xj3sq4TtECYDsUd7eVlXYKgQIKE4spCX6Y354DXhFXVVLalAho6Zne2mY/U8N02
	Dc36WgIH4Om/Rq5A0GhviQCM28QuA63mGs5bBRCcpmhyJVK1GNdzrBUUr79dlSAOEvSBtKBPRKs
	XBIzocJK5eg8dvZnwlg+1ytiEL8y3CcrxkbIx0kELwq0gg4hQuOosGj6rQ7t+s8OB4l90FBRSLR
	2C/2Ko7nwRbWMRUWX3gdA==
X-Gm-Gg: AZFdTZc+t9Hu8XIVDa7zoz+FadMW/OICPD9FA5TXb3GE7OoOdCW8FpGXF1btv8lpdWG
	/Tj+tqBsWwUFoZb+XDU1h5+mHV6x5ZLiv1CUopm1kIR5tClgFnc/Cg+aazph6zw4ZHsYEjmld78
	o76m7BsKvlftpP/xHTr32VTvv5PiWfcVtuImeC5ImWMYws0nn/IwN8BlUvL0m8DVWJ1yxhyoyUO
	WTcwReXYBtDAEnbQZYMPsw4jjhdHtd0jdmPSpprsXX/6lTd7TAvfm5LORzy8sec06hRnDOtiaG9
	M+G1F9rppY6+G1mKpREwWhY++Fmg5et/14ryebyfJpn46ytZm/ubn2QHugqnvaltpfr5dJj/d5F
	HY8rO/ldS2Zd9+NXNsfBpZE21BzbwNb75Pk9Zp8z6EUAxX2prffYhDLhdAlvNPcCYWL2NLYlrDg
	==
X-Received: by 2002:a17:90b:1d4e:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b94ca60ff1mr1470135a91.54.1797419824305;
        Wed, 16 Dec 2026 03:17:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9457f6c2bsm549264a91.0.2026.12.16.03.17.03
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:17:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1621826c88.1
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 03:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797419822; x=1798024622; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
        b=MVn9S/Xz0e7wywaRl8ubfFatpqQWRbCZdaIEvtRBsdsbuIrGS8jKmqP2J33MIsggm/
         ofQ+cKpTh2R5xexB5Ndh1SFN+ctxoxAgQB+HhbWRmXG2a4UXwQJF1qccYHgUP24W3q7q
         74BqfZKMeO5voTURfdCDKfScBTBD5PgwdJ/7U=
X-Forwarded-Encrypted: i=1; AL+hErHky1ZEC6Fh0DMbVtrg+V1v8PWvRx0LWWvmditiDNBOrLvP7bYCNpHyX/CWwExMVl+OtONZD//ylwM=@lists.linux.dev
X-Received: by 2002:a05:7300:f691:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a577f772cmr2277816eec.31.1797419822473;
        Wed, 16 Dec 2026 03:17:02 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a577f772cmr2277755eec.31.1797419821621;
        Wed, 16 Dec 2026 03:17:01 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm3500569eec.21.2026.12.16.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:17:00 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a ring index from the device
Date: Wed, 16 Dec 2026 12:16:56 +0100
Message-ID: <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 01 Dec 2026 17:12:13 +0800, Maoyi Xie wrote:
> These patches add two checks on values that the device sends. Patch 1
> rejects an SDIO glom descriptor whose lengths add up to more than
> U16_MAX. Patch 2 rejects a D2H ring write index at or above the ring
> depth on PCIe.
>
> Both bugs were found with a CodeQL-based static analysis tool that we
> are developing. Each bug was reproduced in a userspace harness under
> AddressSanitizer. Not tested on hardware. Compile-tested with W=1 on
> next-20261116.
>
> I used an LLM to help write the harnesses and these patches.

These are long-standing issues reproduced in userspace harnesses, without a
confirmed high-impact hardware or security report, so they should go through
wireless-next rather than wireless.

Before I acknowledge the patches, please identify the LLM/tool and summarize
how it was used to produce the patches, including the relevant prompt or a
prompt summary. A reply here is sufficient; there is no need to resend solely
for this disclosure.

Regards,
Arend
