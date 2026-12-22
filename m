Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945987;
	b=nfpFDy9m0v/K49cmkNkY1A4k2/QaZRj/aWAwb34srHLQiOHyBdjD/1O48Oc7Spt59jgf
	 zN290K3kMEfzrDHIWxUfaDG2EOmEoLP+OjBDulKedHpJJUV6BamQyrBvDAF5TXSOT5RQ0
	 TGvTFyKoDaKlGr6KNCFVn1eYy2LZvAwB6SpwhHy9V/mzOBdn5fNtO79kepKhXcNpCNyTT
	 /FCyFPHurcVltR9gUeaMgCwVofoNkqJeHdPcgYSUGWGYKUmwMHL6FWgJ3ynlHO0a6tx8y
	 J9LBVR61QZIKRwVQkvfHFOVYYURa5m13Gzs0fOzPPcRour8l7SE1hRJ5i+dDUyxRJUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
	b=ID2XLHqLcjmwmgElvVTqHcdc9H2tRd/Gnqd+wgetyxzmoMIt9w8OOiNZ0w5bsEXrT/9J
	 z7bQjHfOIa3RgFS2keeGiteLGo4LXVKdcIKTwJoAsAsEyx2iYZMxmcq+HtI2PIY3p+Im0
	 BtAVxb/APbZsK2Gh8KOePhNuwPLs0DiVd5g2vZ+c57CNCk4BBOx1xYrEP6ks1f3ZrVVzw
	 LaR9gmoLRm91fme+efmRPpHnOLTXhzJaRGJe1on2mK9MV1U3T5xj4h+yyN1xqF27kLYCF
	 tSLFkfUQVsumfKWUt+rMt0+q6vnMBzJPoq9l/F1H1YKjLAoVuiV0SfIhfFt32zUxG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI+e5l2O;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C60606A334
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 13:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI+e5l2O
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so437281f8f.0
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 05:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945985; x=1798550785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=uI+e5l2OGj5HWAnREJjSrynoT0YQ8khfQOGKSnGdt35AtoaUedq1lhmoU3X2hm2u5U
         YietCqx6jaObeStK5PQhiTQDE0JOJZWEKftS14q4a2+yPltpEII+NUbqFJqGEiEm49T6
         9gzdZgb1RpuG+x3jntvoxX8XloqjtRW/0wcuUfQ36XdXVKCoSvoL2bhXJs02VkymFMV4
         DRlfmOvaf/ocElyN+5Y3vJQ60dbC89WKwIMyhEbbnNoP14cGmPpi7fqPP3BLtR1UhQvU
         w3NtcqS+KmXqg40xLdQrMwnHk5/QQ0/WJgfuENY7Ii9EYevL9WmPcGLiBOnTXz1soPS5
         UtJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945985; x=1798550785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=huCibgO9rH5/SLSt7N19ReSHgx9ZbVUmO3vw3yIFYx/HsqIugFKqGqOdiCQXmo8j10
         vQyymJQuInfgBoqdboRefC54XZqE4tyDnXAvIAE8Q8NGXUD7UQKnw8cqMGq7Cd0GYfEN
         E4DhmBblo8FGRITnfwMr1YqRXaexTxfOm5nqFnsNsbmgzcy40w5OWgGal4vmAqHvq9y9
         W3Dt5vGU6324QupDdx9GiAyfBjZx2ATeReSuefd4v7Ou8sN2onPwu1Nmev+Xq2nI8UzK
         Rocs0H1mzaXljwj7ihRo+ApFbdCdgQDHOWK935+Szv2qSvQlZIJSnmPBGRJP1cyT0sBr
         lqZQ==
X-Forwarded-Encrypted: i=1; AL+hErENc/vV/6tAjfmTiv/g0uJlj2BdPs8S9sKdnQuVKiVlfRtKpeobECb9JH0Q7FuFIKtjLFdwr5fjcNs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFEoNvMF0FtN9H9KC/7npKI4FB5rzZV63nqWGdfaQL//c+jgzya
	P/qxT5nOguhbZ8HtJSN4lKIGvx+M/fiAq9+uUSRvAB9dmjtuWYLVhc7c
X-Gm-Gg: AZFdTZdeclacIsmIEo+baaUp2+FxxVtQdIX9j3u6u8BpSW5FBtGBKt6Hu1u5cqQWN8i
	WzdMjFOIsbvc6PK+OeZBfU85gQ0d4KJQbQq6Z2LW3DkWyjGbkIL0t8PgRjB3PtRpmholHD7dDud
	yDt/IlvolBhuhLAmw/JaJg7OnZplqXlDak70utMeoPRdpzPXMc20enxHUsLbHUvOHtklZsntUzX
	3ALc/sPOvWaVPFxt8UhKO3c9N7Ju5ssPO+KJbPGWb3KOBj9TFq4LE+Wjn6V6Gg8E/IrRE55+Thb
	9NoXrUx7R/GgyEp4v0z5z+gTI5ZMjD3lx9W+ktQ43AZCbtsrf2BNdpuHGLOmnC6umsLkInPcMv/
	vUi/jml/fRW4OyIwACYHG5Wmcs5xiRGfdkjEobly1ZKXlkut3A61i3gQ7p/FQbf1WK9wDY9rczJ
	oM/YjyeH+t0VsiKZwHxvyy72wpvA6sCeSgBAQlAPW+/1mtv9FyiJLvYDckxnSzY3bz0tDAhgEri
	0xFkl5XbdkZs2A1gozvZybqDqbq+B8V4auaSUNv7c7IsNGMCoeNuf2sg+xT8ZuIU7eB1IShiBgK
	weutr9ZM2oXfDTvq7eZ/T/8y7n9E4q27XLIiBto9wNfgbg/41ZFcVk+8IIz75KSd
X-Received: by 2002:a05:6000:2c05:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4effe7bd083mr3964082f8f.38.1797945984704;
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm24700081f8f.20.2026.12.22.05.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: arend.vanspriel@broadcom.com,
	dev@deq.rocks
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	k@chaosmail.tech,
	sven@kernel.org,
	j@jannau.net,
	aditya.garg@linux.dev,
	me@dawidwrobel.com
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Tue, 22 Dec 2026 14:25:56 +0100
Message-ID: <20261222132556.118349-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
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

On 22/12/2026 10:35, Arend van Spriel wrote:
> Any iovar sent to the dongle which returns an error will show -52 error
> message. If you built with CONFIG_BRCMDBG you can set debug module
> parameter to 0x1000. It will show the BCME error value received from the
> dongle. That may give a clue what is going on. If retrying works it
> likely is some busy indication.

Hi Arend, hi Andre,

Thanks, that shows it. It is not a busy indication, it is BCME_NOTFOUND:

  brcmf_fil_iovar_data_set ifidx=2, name=awdl_opmode, len=28
  brcmf_fil_cmd_data Firmware error: BCME_NOTFOUND (-30)
  brcmf_awdl_set: AWDL awdl_opmode failed: -52

I think the driver is missing a step. As far as I can tell, awdl_opmode
looks up the peer to synchronize to in a table in the firmware. macOS
adds the peer there with awdl_advertisers before awdl_opmode, and v4
does not send that iovar. Without it a peer only gets into the table
if the firmware adds it from a received frame, and for one device here
it never does.

I added awdl_advertisers to the driver and proposed the five devices in
range in turn, first without it and then with it:

- Without it, that one device was rejected every time, more than 100
  times over three runs.
- With it, all 116 attempts were accepted, for all five devices.

With t2-drop using it normally, 95 of 95 awdl_opmode calls were accepted.
With plain v4, 139 of 198 were rejected in a run earlier today.

There is a second point: macOS passes awdl_opmode the peer it takes the
time from, and only awdl_election_tree gets the master. They are not
always the same, some devices here followed the master through another
peer.

With these changes the transfer also seemed much faster, but that is only
my impression, I have not measured it properly.

AirDrop still needs more testing with this: one photo arrived, but an
earlier attempt in the same run was cut off while the master was
changing, and I don't know why yet.

I made quick changes to the driver and to t2-drop with the help of AI.
They are only a rough proof of concept, not something to merge, but I
can send them if you want.

Regards,
Ignacio
