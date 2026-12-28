Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474239;
	b=ao6qSEVdTQk0KVxngQyvcefLNOWESRdJ0a9fAdw4QALgsQyV7GiaTXH4e8YVYBv1DKXT
	 1SGRYHUhBmg0LYF/xJWXAFCNkx7LOPrkks3SoUQ+hjA9lXnyoz5m8XVGsP8GITqDXr9Xw
	 MwFXMVEeF9+hBwnjvgvwhd7qKH+HtJXdjNlfqctHsHsDFTn2ZG3KDhXySHN75zUvA69vP
	 FmQgC87WSIA8+lFniB8a9K0Ib/ZU/BhXQYpkLefygFwnSnZowBH9gZ9/tyR2Ii/Wmq/SF
	 vBjSUrSm/EITmaFkSajMUasxQtUzV5b2vrauqffnEMnfw3bUDPquScHUcjaZKoM6owQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474239;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:CC:Date:Message-ID:In-Reply-To:
	 References:User-Agent:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
	b=pQ/pCx2l05b+zkQVpomGOcQWrnudIwcKEni8uNsXXmQsS+j9+udxWmfefs3UYUxfPdFl
	 q4pKcYIu5+a8eC3fRNiWz0xFDBTfP9V2mllEe7KIJDi/KRaMzx9myHzklqXHgjMKPEmU+
	 OVlATh9X/bJnDw+lowmrfeeA4hwmn2CCIR5yMK4Xfkr6dyHoEmtyG9lWYo/iVD5DIAMdk
	 kKcRr05jAcSOEPviqGQSjYLQoIKhcIPPgP2y2TdPNykI4YEmEQDy1mUquBpBOVzG9O5Tq
	 wRp05muZG6VvRbrwgDd2TLDWwGCcbz1xMqPEJJgFitIhkjqamXEfGa+y3epTtURMUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KHuNc97H;
	arc=none smtp.remote-ip=74.125.224.97
Received: from mail-yx1-f97.google.com (mail-yx1-f97.google.com [74.125.224.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71122606A335
	for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 16:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71122606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KHuNc97H
Received: by mail-yx1-f97.google.com with SMTP id 956f58d0204a3-681ed7a1f78so3734175d50.2
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 08:10:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474238; x=1799079038;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=DUbbUF6oVyXN8Ro5pUMV7nDo92/Ov7eamKPW5VdD/nEYqv5d0PJkDhakuhrutYuwMk
         B7skFnpDJc+yF31SIRPyx5CXvdIvC6lCW7tK+ETLs7aQ3d3EkF4rVqSUsZWFTEDl2Ho3
         PtiHgCi+x3OCwXJYeTsqPC3y6yypodxGOUhfFvDcWa/uxY145CO5hKwGREhkMb3PbOth
         PeIZdAo/zZULUras2VBmo397e7qEQlC8dFLF3pSZshHwjLJ+0IGZoMsle2ekzZ5toQGG
         uA2i2YEbb/RFWBPLslrwS1qrvsop9oSoGNnSaDwl0DloQMt5UYIufzhoUkQDUz7NJvOz
         9KYg==
X-Forwarded-Encrypted: i=1; AL+hErEN3CCCKsUgjjktocF8HpdZJfb6LLSylMtNKO7HCqP6KxfmaQ6gVTzWi9r/qKil5n16KiQkpmXDN+U=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOXPzvK7nNYbleR+TmAM9tvZix4CQc7C5V+6R16WvX8f3cJlGm
	5w1DyNLCfdzgchF0zCQA6r+6jEOZOt8WIVBiaEt454lZpdVRnwVIKWoB236h7esPrGJOp15pDAm
	iiynyFsZcBQcKyyatH29nJAsfyfwMWdzmZ/2XdmaIe986Ztd771gPcx6z+TerUph01lkmlgkIr0
	3JbKyTHXFRhMdvk98rUyxLf+QSCWaPiEYiAnXnD2dBN/2UkIMQpnBuyTCHWlQijeGwAlS5V/9Vb
	Xu3e4hS7XtiTR9EaJHHBg==
X-Gm-Gg: AZFdTZe5VUBDYaWU8JYshIWbXzws9BERlciWaq1VCV6Cu8bMoAD0lQQBAPpbcxmN+yE
	K129nWdXD6P66T9OESJvbaIRPhY14JbhB2sUdj8k/y3hOgGnwfWNe03z8eh5ytOiqOvxyljqlaG
	rXrIghnjBmPsNkA4sopGZn+a/IgVDRtD5PRrSFskO5WGfJUT4yIvbyWgjPDF/PszaObg/w0QXj0
	tZCr/VLB08wa0yRoBAITWLR3MFV6VGLxIavCLON782QxltuBBf0jU7BP7s4NyZDsPaWSLB5ljx3
	KMJ9cl4xXuS3w3nLgyNoOkOQEHXYsyePVjeCRUT4LxLjvkC8buaBGHZklgn+aQLfmlvbL4anAvC
	1Q6UClF8cQle5sn4nLJpnAr4/PaJrQq3ZKvbNYf3xlxyIufvIHkc23B3pX40HZGf153/YCO/11J
	xsn2XeoxE0FbmLSGXOWIdRGjN2M3CLokt6wsF7bDhxtE6WF1xGZg==
X-Received: by 2002:a05:690e:c81:b0:682:5b0d:b562 with SMTP id 956f58d0204a3-6825b0db72cmr1587567d50.26.1798474238182;
        Mon, 28 Dec 2026 08:10:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94d5f49sm817793d50.37.2026.12.28.08.10.37
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55d3b13b11so545403566b.0
        for <brcm80211@lists.linux.dev>; Mon, 28 Dec 2026 08:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798474236; x=1799079036; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=KHuNc97HEU0K6E6d2QGDJ0uxY9jmNwlHF68nH76AXR5hEo4kgDQ22HBkn4He9lWa9V
         K+AW0m3/1xlMDLia0/5Aw446Lm/VfJ6KdppTCHEREPN6bQH8WLiyDweWzjlnHIIxUXbA
         OsMEvEO0kAL0G3HTl833cWrfnDmmgZkCE4sek=
X-Forwarded-Encrypted: i=1; AL+hErEe6Nd83TS+hrthjtSHg3esQHVewyAVxVhYJ2/ryI6jT1WmqWXgpPCJaqC0yeQeMmetlPxyEVPmHRs=@lists.linux.dev
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161451866b.33.1798474236693;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161451066b.33.1798474236302;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
Received: from [192.168.178.59] (f215227.upc-f.chello.nl. [80.56.215.227])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm789080766b.6.2026.12.28.08.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:35 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Johannes Berg <johannes@sipsolutions.net>, Yogesh Gaur <yogeshgaur.83@gmail.com>
CC: <linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>, <linux-kernel@vger.kernel.org>, <brcm80211-dev-list.pdl@broadcom.com>
Date: Mon, 28 Dec 2026 17:10:33 +0100
Message-ID: <1a2bd6af4a8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
In-Reply-To: <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
 <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
 <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
 (sfid-20261221_050122_600170_D3BFA0F5)
 <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
User-Agent: AquaMail/2.8.4 (build: 200804039)
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Op 28 december 2026 14:14:48 schreef Johannes Berg <johannes@sipsolutions.net>:

> Hi Arend,
>
>>> This long-standing issue should target wireless-next rather than wireless.
>
>> Johannes, could you please take this via wireless-next. Thanks.
>
> Until we decide that it's OK to let LLMs apply patches unsupervised,
> this really doesn't work any more, it still means I have to read and
> review every patch thread related to the Broadcom drivers.

Right. So do I.

> I think there are two choices:

[...]

> I'd really like you to have a git tree, I'm not convinced option (2)
> would be very long-lived either given the amount of activity.

I guess that could be arranged. Does it matter where my git tree resides. 
We used to have a Broadcom group account on github. Would that be ok? What 
are the requirements for sending pull requests?

Regards,
Arend



