Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014360;
	b=QoZHndM64aR8M3QDEf8dE4b3YOnK83a7Ab8pIbXzORLz0mBo36Mj2G11a5QUzQEiTkkR
	 RB8UlHc0uXQqjja/LqXdLGrO3bVL4kYxWr/eCKueCo/pSsPss52G4NGf9lLuVcuy3Zca9
	 eZeDiR/JVbx2f2mXRbhqQfvmGFgba6mUBhh0s0VFqJvL5J8wkeA3FKs7T36jwFSVE3k74
	 WrPYyAEOMxq2YrJ1jrotvfsje0GEdN5kCMOlXgQEVUZLi8TExNhSr+FkCQ1iNfbocAlM3
	 agVMtyM5X0o/WI9rRAXObi1RPf9HNdAL4GxRN2JL5b8F7bHB0VQoTJFgnBUoOeBiyOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
	b=uvzqBVrmU0hm2MrwiTHUDbI2RhYqiWnQmvAfF/l4OzY1F42aUTTl6/8nc45YTlN2L5js
	 edM/B9R82wYUWY1ZoFvIfj/OjMko5U4jA4DnLA82HrOAaiibHluLNEO0Nr2ERT54fsgnB
	 pYKgu03vgaZQWdjN8ALCC2Dhs8k/CbMnSkxaKodhv07DgkpfC6+ZhqiiRIeGUBq+6u28Z
	 EohnE0qKE2UPrUwL2xBTsVDdHxhtzjA3lR4Y+zbYYAEGDOKHQyL5drwa0nCFphFm8x6VZ
	 Vh7YGDSxKthqOYjdmrqOyHWF7KENbmR0WRnXnyHYQROsaL62mI3fD4Wxk07IEzyXTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGLUeh2R;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2837C606A334
	for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 08:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2837C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGLUeh2R
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso15382765e9.3
        for <brcm80211@lists.linux.dev>; Wed, 23 Dec 2026 00:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014358; x=1798619158; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=HGLUeh2RKaZAjr9ioLWyTigSGCt+ykbeXMjiEoNgUfOdivn+MXKK7ErhL5bXa4sjCf
         hXnHuXCa3QB2DVhs4xLVa/sBlfIdGs5q3E6oMLRBhyM24qQs7n9m+spNesKjRP+q8+5u
         d50/X6K1gWLrN8S0QGgi2qjFoKlcAj8OoC5aTM0O+deeB3WuYY0q1uEaDMmiypFKGRV1
         S/pn4zAn9T2XTaIO/P0ypd2g14IEo/KYi3emzQowHcDS6Dh+cMOHAt1lO0sZ16l8w23Q
         2hx7mzqbyFF8CN2dVJei6Xeut9Wc3e0lyUc5zE0gSzxBQMWrvoa8EAHUu//JoQ0VG4Mx
         cesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014358; x=1798619158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2S/926ocfp5JTNL2X4+cUToB34xdlcVNBl6GWq5dmx8=;
        b=FSaPVEj7T7YPDMh30YrtZZHhQGGDp1wK3JbvXF2QtXJB5xG9D2vPt27UOMA8bLHhkq
         DF6ihrHr3OBIsKm8ubrRAQEZzQG637BMGA1DhxSe0UidNJJE6z70ycJWvdIs7BBC7md0
         DUJF79km+vXDdOS4HPC43SgC/c3A1A1Sl95mPLIFHDaGUj0rceYHL3rwTAkb4cnyLcNc
         V1zWr7oAmsAaIVs9oaajxF6+3WaEQKtC5kcENO5kks2MKgsoSYSCxfQ5dgjMqqaJ6uPp
         E+N3+/FEWpYsDcbBEGtwLF734bELx0M7BmeyuogBhOe8344BUActXIaK/Dj1DC0HZiC8
         z94w==
X-Forwarded-Encrypted: i=1; AL+hErH/gmvs33UfDjJ0oGKedBz70heDNvXkrlPsIcbFAzXvjLBrtLx0I96xt7NHLn2Wuiz2mlguyct4xAo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGyYxTpJBwdFTOxzkAiQvXimFQIxyooGhYbZmcbmInGw1wDX4cp
	oyF5EC2zHlzQeQqQhK1hGviNuQT/xzadWbSaxEX2DT0UTwryXINOjbvZ
X-Gm-Gg: AZFdTZdkFXDYLTdVsWrVhBgcAIMrio7aMWWmAdmzQpny1ZLR1aNYLYQsAdcNLJGlLeL
	RaUOC7e78yG8XeER5kCbYDWBMTcJAJAXkdifdwCMlumeaudAJEBVhDP/kC58SXvSUM93hUwMy8S
	hD7uG+YXexwwm2VoR7DSNfiYZjxd4D/Lai2brO+CRqUiintkZO6rqJ0o1jQA5iXWB3C6uaER2Gg
	9azLLLUvoN+QT69R2jgh0unwLPRivwRbTCtXiXJ7aWEBdiCPBz6KIKzYE4/WMndV3dzp8Kw0GIW
	C46z22FZBHHN5VrBqDiBh2EHU3iz0UWulHgrfufU4Z0ZEKBCKcsWZgPWQEYnoK+MxjRD2PtDEoq
	aF6JLIpdYDnHpjAJ5qVF2whJZbh/h8hjs8Yp/0KDI3biZkYT9dXGCUVrgpbf/GULtbdIvF/Sv1o
	uUwoyHanP3Bv4Ep6QAU76+V1iRtKLZCZnE5DeF2h4MKjJrMv2W1CXeor0Z0DP1uE2Ta/M6yWS26
	GqvYsHr3JL9Y1IZk2JtSEiWTkaVPhUc8eFGFNJJfs+gG8AAMB5t3fR+SNHFSXJIxkppf+OR91d1
	EMzxAHr9wzFwCCvlyHH8XMLCjNQHCoJoTq3/I8eKP6I=
X-Received: by 2002:a05:600c:e554:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdcf85c832mr69144725e9.4.1798014358315;
        Wed, 23 Dec 2026 00:25:58 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm7804998f8f.55.2026.12.23.00.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:25:57 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: dev@deq.rocks,
	arend.vanspriel@broadcom.com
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
Date: Wed, 23 Dec 2026 09:25:34 +0100
Message-ID: <20261223082534.17271-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com> <20261222132556.118349-1-igallaecus@gmail.com> <BA311C63-11D0-4209-B8E9-CC47742D6E82@deq.rocks>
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

On 22/12/2026 15:02, DeQ wrote:
> So I would be grateful if you could hold back until this settles as
> long you don't see any severe bugs that break your WiFi/BT
> functionality. Also please remember we don't disassemble Apple's
> kexts for copyright reasons.
> I will refuse upstreaming bits and pieces of which I can't prove
> clean origin.

Hi André,

Understood, I'll hold back until the series settles. I haven't seen any
problem that breaks Wi-Fi or Bluetooth.

About the origin: I'm aware of the problem with disassembling, and I
agree. The rejections and the error code come from my own tests. For the
awdl_advertisers part I did look at how the macOS driver does it, only
to see which calls it makes, what it sends with them and how it picks
the peer to follow. The proof of concept I mentioned was written from
scratch. In any case, I'll keep this in mind from now on.

Thanks for all the work on this. AirDrop from my iPhone works here with
v4.

Regards,
Ignacio
