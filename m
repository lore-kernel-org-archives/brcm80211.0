Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849939;
	b=Zdg68kjnku0nn9kt+O1yaFWBOcaWBKSyo7sPuQPnIqSu97TefkrnGMyVv7CeX72xYqIm
	 OfSmswNNiZXJdG0bbNYN7u4p/uWjSCLogOK27LjAGjNIZS2hc/KdR96c8nPll519SeE9v
	 h1tvcJzn7d6t+/N6TVPzKKs8oJWPOxhZRHCNpq25UrXgeZit5CAplCOKWmcW7D0EPP+yH
	 ZpQsHPYcp2novlcKzcCjGLMWAPgn5gKFy5qE9bwLZd7jXUClj6lCMc/rmGRytNjtxnb5M
	 KjNEF9jq5f5Sx1N4rmkjb2kHJCF6tinHszH5+reDH8WM80GYyBnSongddcAKREs/S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849939;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
	b=4NVsaFr48AhrCO6NnxZWtj0G6VcVYAPSlyN3lzbVrWvgvFWFd/NfR9d1MPy+FoI1z1Vu
	 MWo0VJP0cak0StDf4lz8N+j6cN6WPR/KbF2hrevro9vIvOMYGhjAB5D39TVDSrhbsVcb5
	 CaDGnDIpOz9WI+t+pY9C5ePvnb/s7qoCSKHK1yOUp+6Hnw1E6tt4OkhfxvGZoPsWK8xou
	 dPOgODGffng6jx8AQ0Dp/MrvNSdQXMYBBns9DVHqjYsAcsG5MJkVR3nqiKOcI8OUX6sbc
	 k02/SUpCqwCPh8HBnZdCBhMlt4unDBhD5e82AgniRIQ4yEA30J3MPRKVW0g9anTf9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DyInXp86;
	arc=none smtp.remote-ip=209.85.210.97
Received: from mail-ot1-f97.google.com (mail-ot1-f97.google.com [209.85.210.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3475D606A337
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 10:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3475D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DyInXp86
Received: by mail-ot1-f97.google.com with SMTP id 46e09a7af769-85a5455bd3cso2339630a34.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 02:45:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849938; x=1798454738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
        b=DJQhS/PS9NXLSV2+6gn8BXbLOrkTR0HtvrH4fdZvhT5nDu7QsGrNC6U96TL9PzMZhb
         hBpaUtxK1TMTiOSxA1+4DodABlwu5aOOdWbqMbLRurt24PGKPjlFqB3pFhZiIsNUaaz5
         QgcqPupa5D6E/5jmkERn4WwBiW4iEJACxWcCbbRK+qw1ZoxHKTXu6u/JTo7TQnVZkKE4
         HxIKPinL3drbrqqb3ego7QNIy6UfWDL2CFuuKmr5tnhfCbrjp36PmsY/9Bf3J5D7jwKs
         PRaUlkBSHGC/JuWTDaZ55EPXSaNS82GDKXuhDqJz7GQQqXUTy8MX0UPc4QY6nJL2NaFX
         wAzA==
X-Forwarded-Encrypted: i=1; AL+hErE2wfrg+Eg2zQMP+GS1pJD3XZDk8AelNcj3/BIXp4ZchmBSXS//noBJ1isISegoEmjT01wHh6fjcOc=@lists.linux.dev
X-Gm-Message-State: AB4q+uE756UiYenaYkQv+qL/UO2za+B8j48FEEVgaaoH2GKnEdmBTdAV
	LRCjvppn9pcjUWZicpzTaVf0DQ0YeR0kXLrUr64e8+VeeEJgXI6JPdVovG8uLARd9P/jKl+3HHv
	tT0yVVbfiOkJV8pGvOe46bPa1OI9TnpUbBitrmcWWod5i9ka1A1uCH2bNrg6NJc/zMCQOCmZGdH
	d0LPXrul7o0EOZKPQXVTQvwsD+UVIP4Ec4/uzQ3BT4Hd4/qhFSYZekRpRLQUaOjBgcRQavqXMUU
	BhqM0MkFUL5iNa25QR34g==
X-Gm-Gg: AZFdTZfbH+4zGjKxOpXEIaJXBZnN/Fu3B4ZD/82jVjR1Dtrj9/S2Z+PBbH+wFMFgzdR
	T/ieHbZDX+n1zYpkFJh+TtoH0vzReq6OCkZLbRafdcKW6X966tAQ22phFwsCNxohXmvx5Lzfs7z
	Azvuj3fH0N5/iLYjG9T0ljn8vUcRKcWJXAutmtA0zlhEwbrVqUWdbg9airgbtc86ix4kSfDuGGq
	Ea1nrgv1z4yDoJ2tmsQscDkWrVL8zby9Hz3SexfxWo2oK+mCcGXBqR0eVrl8cRn/TSk61ut8bU/
	ELiwdP9yaiYNW/OEAxhsT5qLy7AOq99c1G3fFyo5QuvflJGNoG2r878MgHu8/ZJMivIP4Gxv51b
	Orx0JLSO51skBfumYyCM9xI+o2SCJE/EKt221c8JzCAL3w5nLJfCfHLZ2WGINvCw0CDXgYF6vP2
	O4y1TfetaKgqF55JEmb7zCcRDc/mQEIPkY5mie/QZ4K/4ljCL/0kow
X-Received: by 2002:a05:6830:4486:b0:862:c685:84b9 with SMTP id 46e09a7af769-8664ba3ac52mr5570567a34.10.1797849937927;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8665bd8510fsm222609a34.4.2026.12.21.02.45.36
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so733684685a.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 02:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797849936; x=1798454736; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBVehXssUXiJ/5hsmNCOkc7PGj2ZLIFyGY2iNCCNL0g=;
        b=DyInXp862s8xeG/EDbtwY66ORUo16wDM2OupP+FqK9z5zaPOqWCwOiELXncbdaJnUO
         kjTiYIHiBcVamMzuyti2pmhFIr/Iwpw9ax54S/qypW4FeBmdTBsC2n8I38vN3NCwrIdW
         F5V/C1luUsiNxrZzFCYqU7tlVkIcfppdHAUjE=
X-Forwarded-Encrypted: i=1; AL+hErEDmfFBoa+pGiOukb29QpiZZfmAPbfhaEb3C1mLCSskgRw2vWAmuZqf90MYgok8pPVeo+9JlFTpXYE=@lists.linux.dev
X-Received: by 2002:a05:620a:410e:b0:94c:b358:f6c9 with SMTP id af79cd13be357-951dda9812fmr1226143085a.59.1797849935967;
        Mon, 21 Dec 2026 02:45:35 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:94c:b358:f6c9 with SMTP id af79cd13be357-951dda9812fmr1226140085a.59.1797849935534;
        Mon, 21 Dec 2026 02:45:35 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm521643285a.1.2026.12.21.02.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:34 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Sergey Armodin <dolph-in@yandex.ru>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next 1/2] wifi: brcmfmac: pcie: clear the driver data when probe fails
Date: Mon, 21 Dec 2026 11:45:30 +0100
Message-ID: <20261221104531.1282034-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203163046.107857-2-dolph-in@yandex.ru>
References: <20261203163046.107857-2-dolph-in@yandex.ru>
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

On Thu, 03 Dec 2026 23:30:45 +0700, Sergey Armodin wrote:
> brcmf_pcie_probe() sets the driver data to the bus it allocates, and
> frees the bus again when a later step fails, without clearing the driver
> data.

You may add my acknowledgement in v2.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
