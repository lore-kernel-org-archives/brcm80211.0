Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044205;
	b=GG9G+Gku2GAvFFaeRXn43nxkDnis2fhb24HfJpiw/CESU3BJV6EzEPrF+pIkpHFnc9Cw
	 VP9gSF81GhOxb4wha6KF0wasqwsGO8L/kPcrkrAQhNg1Yztft3MVA74d2XxEhcgvGaOLC
	 uNG5rKDuUYoBk8cfGNBGgLpXfrlj/Lc7iYfNMt7pWjVIjS5lEVxo64aTgBJqFso50lu75
	 UsCRZ+CjaFCVRO1XGct8afsFxVlwnwpMcjr5MB3WmlGrO7YmCZi2G/BTQHxpQ6yxIRcsE
	 lPG/BZFAeNsWkL+G6C/RwWI4vkkLoeDg0Cby1sSIs4k4C4R2VWEwsYAoQjRTf22aLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044205;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Date:Message-ID:
	 In-Reply-To:References:User-Agent:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=gGsUdbss1VTdWRkwD4YKVziCOQMoxudb+cXWy3/6KWU=;
	b=m5zfjnv2m0DtFu3ao0nk6UoXYdblbC5RQUV7aBrnEAVmcRjQodB9jbsTlbwDsuMNhtu5
	 BT10fxmgkBsyirjkue3NgcM80v3o99g3YlTFktN9zc3QUe2PPnT/OiE92c++96lD9zNp9
	 ksmriwsq7warVWtHKiMmlY9rgodsW6ifxM9gb/M5OESzNS9JHnuOHLpZuxic0W4oH+exz
	 8b2ppd6ZNzxN8fYrEC/eZc7lt8Sojzt0vK5bHoNfa9c2DlLZUKwyCcKysrFqfV+h9235G
	 lsCvHr7nnmd4SyPu7gp4ze7jTY35HGRmxeopaSbXsZVzy/AhOFZzZY6ZbxAwtDJnuaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="LqwQp/iZ";
	arc=none smtp.remote-ip=209.85.217.100
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com [209.85.217.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96908606A31A
	for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 16:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96908606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LqwQp/iZ
Received: by mail-vs1-f100.google.com with SMTP id ada2fe7eead31-78fb1fb9508so1733755137.1
        for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 08:43:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044203; x=1798649003;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGsUdbss1VTdWRkwD4YKVziCOQMoxudb+cXWy3/6KWU=;
        b=2GTH3gib2SG5cGXPlA4U5LJQ0V5j3L7DrTO3KRMCUQqaX8qghj1fRo3Kgw9o+Fp0v/
         xNwPzdEOjDOzjMaJupsD/TVUvhd1bvbAVxb/TPAttuj76cLqAhBk+czHM7tqgeEjnY6b
         rPFNYtv+LEmdLX4TdWjqh3oy+Ow4rPWquTKCfrlF1lJ3P2LEYiFOqB307w8A44LtYKGa
         d63Dh0C0AmO1F6Jiywsb3qEqEDksH3tyVcbp8GqLfkJ+tclRjKcj5DXzTF018Mx6rI6i
         EQvdeGYctYHH9yZIYpBb6h0jkAodMx5LP780YMPVJ9dsbrQOPaVFYWFxivuil5TrAGeB
         THKA==
X-Gm-Message-State: AB4q+uHU3TywQPynRvBN8P14xcCCGy4Qqn1RsQK33QYDpy/hJMJ9BPQq
	v4heafWeRATLC2seJRqg2WQeYXBJxyiPRRymqpljjUbexMwql6NvsRGMdDbhX7Zrks/Lr/e+Cy/
	2Yy/OU3OHdpVecaaaw8NqmBQKvHwla1c4Nt7DiEEl8nejaBPVOJYItog9dIlcXfG2yE6xp41PjD
	GT54D53JK2eb8ZumBAStbOV9D4llBdJS0Vc7oE0t00Mc18QPY4DOD8vOtyHYWHvBz17qN91VseT
	AnZpULb3gsG30F/mDubDA==
X-Gm-Gg: AZFdTZd/a3DlyGdS9PckmDtMFNVrpgNkbfdN2lYe9oilMjRxUt+Kxju1CB4Sf/oRizU
	peqZLaTCZqc0xvmYZqC61ZCePtaZGlHo5Hlw9+SR19qUIPMRTyzfOymUOZp0xaFXB9ouYk6X31z
	DTZMphvO9biN9yF7nV0lDrBBYMoU3bkBEf9/X55OD/OAg49DBzzRSmOj7ooHVqSprKJ4lIxbdPi
	0qZ1Zlz4YpuTLaveHLrbvqKMCgue1/1YEtdZ6cd8MLFaiWS3Rh9rXetbdfzUUQ/glq2dMQOJuwl
	arIamu5Fvy7J9g564imkR4hFu+RXj9FrUQwZQQBvV071JkvY3Lv8E1DPEn0PRxU77fHB23SB1Xx
	USUX+78I5oppococQodG1CZGqJa7tkz5itIzLFRGaeP4KxJYkh8S1Ay26JyMi0feaPh7cHjJz05
	hwau9lJ0h2/Un+0b2MTLsaQxPcG12C33X96u2gI9+8j1ZwPdi4UI16
X-Received: by 2002:a05:6102:3911:b0:7dd:7f71:ac87 with SMTP id ada2fe7eead31-7ddbc10ebacmr1827354137.29.1798044203223;
        Wed, 23 Dec 2026 08:43:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a35925b9c3sm698437241.9.2026.12.23.08.43.22
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:43:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6d124bd5d45so1917180a12.1
        for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 08:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798044202; x=1798649002; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gGsUdbss1VTdWRkwD4YKVziCOQMoxudb+cXWy3/6KWU=;
        b=LqwQp/iZO6K/KA8To8UOO4SDZ176Np1F8IFqzBz+KGtXNbLfykciOOqYG3I3srfZ45
         9Zxw0Tk8EYKuu4AEUphnVR3MHO+yvtZLYRLGjq+1dMgCvaSK4Ijna9kMTARHEaoMSG/K
         Ys+2ikWn14ILpo9nEIhMFr6D91blJthbtVLHo=
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr3856213a12.45.1798044201611;
        Wed, 23 Dec 2026 08:43:21 -0800 (PST)
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr3856194a12.45.1798044200996;
        Wed, 23 Dec 2026 08:43:20 -0800 (PST)
Received: from [192.168.178.59] (f215227.upc-f.chello.nl. [80.56.215.227])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm1260812a12.3.2026.12.23.08.43.20
        for <brcm80211@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:43:20 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: <brcm80211@lists.linux.dev>
Date: Wed, 23 Dec 2026 17:43:20 +0100
Message-ID: <1a2a3c92c40.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
In-Reply-To: <1a2a3c5adb8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
References: <1a2a3c5adb8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
User-Agent: AquaMail/2.8.4 (build: 200804039)
Subject: Fwd: Christmas Holidays 2026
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

--- Doorgestuurd bericht ---
Van: Arend van Spriel arend.vanspriel@broadcom.com
Datum: 23 december 2026 17:42:22
Onderwerp: Christmas Holidays 2026
Aan: linux-wireless@vger.kernel.org

> Hi,
>
> I will be out for the Christmas holidays so I leave the pending brcm80211 
> patches rest as well. Back on January 4.
>
> Happy holidays to you all.
>
> Regards,
> Arend



