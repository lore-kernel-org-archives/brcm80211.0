Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415958;
	b=J3yldCD5UCIkUClJAF/PhBVS8h3qsjYP47lVOp/EuFTNBixAryVQXKa3OAWWo8//W7xC
	 g9sXR5v3HKDy+LAlcRiSOaBVTcI3uoRhwxt3sqH1sZqOAv6HDOVaWIknt5xDeiuCm5Yfo
	 ZfZ9N4e0VC2RAqJzYJKI9QmS6qA3HAWQZl0NmdbRSWWKIfum4XFPxmaSHQzENkCzQXRFq
	 pPjlFroWbdGoiM0idvlWZ5mSomhWyo35A1SPvpums0tBlMBbM89vawtIXSY9KcPAzUmg6
	 AEVX0ohNg+so9Y2OWljv7zCdWq8ynknA3pOmLUAKe/L+BGLbO40p/radataN81TZ2Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
	b=NrzQwS6KxJOdEt+xo03X/9+5e6uIK5Ug9tLSc11/eQBKgu8gSMmYKrLrPohy7LSb1C9H
	 uFtE2wiM2mkevNJKd4tTU8hXONNvqZnm8lAjCxrKsHZ+T/0kd83+Y8lOZaWNUGW/ml74i
	 hJGeA99Mkm1YBzbw+rDJfC3ecOj3LPmL5wj4D+b3qLl0Dfb/Dfta2cVz1tfimmUSvXw66
	 LW78UVLzNGOaHVEZsMDOncL1dPDn30Cecc5fhY0VpvzX5YUCKNU5K0Zsz8pP8BHoxpPSS
	 2iis+Iv/cEISymfxcYrEZqGxibsgMCn5Xjz8gBP/kFBvZiSFARkfXb9DiHfkPAfo3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a2AO7A8y;
	arc=none smtp.remote-ip=209.85.210.98
Received: from mail-ot1-f98.google.com (mail-ot1-f98.google.com [209.85.210.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8D9606A326
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 10:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8D9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a2AO7A8y
Received: by mail-ot1-f98.google.com with SMTP id 46e09a7af769-85a5455bd3cso1051086a34.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:12:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415957; x=1798020757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=xA06FwRog7jQuhxKe12BnwMpQt6n9IxDUM+xrJ9m3txDvcRwH3w6a+dBEj7R+VtPoq
         jw7H7zJ/F6JnkxvNv+x/0ZQ4Rrqus8kDyQO4ZRbw1I3Upa2/iVoAFd618Jzk1A5dCNQF
         +TGfWBkBVHeInDszloOJZ/Rv1v7gCUJDgxFSiMOFO+Eiha+oQPkLYp4yE7HAkl3EviEv
         vH5pJ1hES8PakWGYxco87FBR2D+K4blLWygbh1EYzWEYVu07NbBWNwZKDQ36bbT5whvR
         xZbiF5PIDdX5IXk/EXpRWdNRvf1ca5cZoTKJDCxysPFo+EMt3nhJLHJU3ogPQjBv2lzt
         AdTg==
X-Forwarded-Encrypted: i=1; AL+hErHFKDUZuEa3kUoW9ScZoDxHJ+/bphmBxCwnx7NUIf9VTbF/GHM80VQgkuz7ratF6puN5y6Fc1Y1wZs=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6zDXEnEJK0Z4zQthJ2dvlFFzabcscYN+YnNTzxbJnFxpBNCma
	W6/13twbpWoYTMFFst01Kx1buj/r+ULJ9wdq5X4jnihLJYW8Agbb8byLK2ZRH0AdQhh+aslkX5O
	S5nMoMVtdW1ZeH+qdci9ZQ5fSE01p6F+XehkCGP25zWaZv5CNd448why+N13hmBUmP/CzUlxHiY
	q7Mqk1vXVH6pfSPhcVxeSwBtF7rEtkKGYfySkp/rbJ4ZueE0SREdSk2BW97pYxkZE0hhXkyrUVE
	UaHiRwzyCHbriXLchihCg==
X-Gm-Gg: AZFdTZdiNtEAXM1BRrCHiNw3NWiRrey/V2LAa4kOnXI12kzHT2/qKcUWqweypkgNZH8
	fjjlLPMYepFPksYxmvuunUYncB7FPPNlCz7zW8T/7M7qYE/onkWPIvNv4/FBoArcnvDJIIzu8xF
	aT05jDoi0LOuGUyM15YQCA24Qcu7Y5NriR2CTAZWqk3yD9MZ0M1XvfcShSA4CD61fKP9bQcS52t
	5PvhO1jl1KpHAgWYl9qNKOMBXu4wVaxO+xzAB81vvb0IPx8i+cUOhAqljUrS/MOCK5qGrcwI/vA
	e5Kyw5SKLEtepNx4IQ4mzbBRtz2MLup+Zp2E+vG9IdeghpVjZgoPWTC6diwGOrvuGV6+2ElFFAK
	8+SlShwSPKh7Lz/VmuzaLhAg+ifuJ1wJ/GeEKBtC0XkD22A++RSfCLyXbIU8dgfwp+RTz+koXB9
	2BrNSorVvfPPNuf40TvaYl3ZYMKfB7hGfd9fpHqpAVKcI8v8A=
X-Received: by 2002:a05:6820:f054:b0:71a:f64a:2fe2 with SMTP id 006d021491bc7-71ff32886aamr1242109eaf.48.1797415957452;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506b62e13d7sm115066fac.2.2026.12.16.02.12.36
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so1429954eec.0
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415955; x=1798020755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=a2AO7A8yV9j0mYpJXWiA7Fjm511S9TkxjeU0VMxmos+KgIU2K86+Odim0Bj6Owd/bs
         kuhvgsifO/IOjA94boRSJolov4w7vDU8rHEFBwrOeO/o4XL0n64PMDoGD/1nMrCQvM6y
         qAsYF1vwfve9UCmb9sLi9NMb94WFvM+KzIpOA=
X-Forwarded-Encrypted: i=1; AL+hErEKt3pw+A961lTHsLT7WVL5aJtMhLH/Hf7/5a32ewhePE8BNgsbz+GhPdK0NLxGxKWUF9pRz08gs/g=@lists.linux.dev
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191855eec.22.1797415954935;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191815eec.22.1797415954256;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:33 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Wed, 16 Dec 2026 11:12:27 +0100
Message-ID: <20261216101228.1677134-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-2-kudzo51@gmail.com>
References: <20261215144412.31778-2-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:11 +0100, Kordian Chmielewski wrote:
> Add a lock for hash[] and rings[]. A ring is added and taken away under
> it, and the callers that delete rings find an open ring and claim it
> under it in one step, with a new flag.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
>  .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
>  2 files changed, 64 insertions(+), 16 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
