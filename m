Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852833;
	b=HNpB6HA8Y6JyB9O+qEBu33nAXaZ6zLZMxWd5EfxkDCT2cJaFYl51yL/pV4LcYJrxvbfJ
	 PUXD0BeNldbAJad1kASojlXmpaCYq7c9noI6Z3rf5lrWRKxJ1xPwurpc7gPHxqSC2rlxB
	 KaDRLGyGlYaaQ9F840tZr+GwZiw90W0EyYoPII9sbNf8b1493qWBmRfifRJTC/Oj8UCxP
	 0DwcRsaQWEOGenKbFHvnh6hVthLpzaTC44gjd9tzMUvyEJUvcXRTI2psnM/LjrvM1AqlD
	 S0soCtPz0PFOq9MdE15IPLsIBky9ImdQwEaupzEOL+XxwdQE2MannwxL2QjWE2cVVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852833;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
	b=42VyqxMvnUqT1zNS/WRsunus7tOCcYg+FX6Qh+Vk5dH9/uW7LhCA0RW3zzs1zxIN6f9X
	 QKoe/34i9OtzqYoOqkF0uuEQIlzlSkQcgwe4Lx3218pQ2OKQx9eP7TMQ9yAd3SRSPJUYx
	 7brFwiyis3kIZFkj8odCIy7QNyhONB5+dgmJs2zyZCveuGxC6GtWzm80EXt4TjjEbbMK4
	 4WYyAb0MbAW8RaNyZ9ot4tuzVPvBI1DdIyjfVL9SOrg1I/kYRPTpeivZalczKCYGgMV2i
	 I+irrMU2n0kFz0mQ7Lq2wqS/x4/wr7uDxwzmiKIUagejuE0wp7GQp5NrmZfjvoqNpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MgYDmv4R;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44E8606A333
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MgYDmv4R
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so803719a91.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852832; x=1798457632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=gi2UZHTd21il74K03oj0Apw591AyUcJKkOQMA2rJ1MGfhSZPveOve7KqG2aFo403c8
         BujEuDIbnsxJnt1YVsYovNAhRIw4Z6LiV5vd6s9ReuXdHknYYXDleOoMoCRlKd2sa1Bd
         QmlLWpzR6BmTs5c8RApuEuk4Bj89fbXF0gyu5PSZ/LB4qJMN7tBrLs/vXXZLC4AglCwt
         E6yPCG4cLMv5CYxyXi57Yv13TWI47RRBV8lpuIqEjjEX6PUtj1+X3AtxtkKnYIOIs+wz
         BlrJdUfqAyilHthHdBnH7BA53ajeKbQ+EGBAUY5pTTInGVK7DDZC7uD9IZErFaQKogcx
         4szw==
X-Forwarded-Encrypted: i=1; AL+hErF2cR0oR8YQ5sLWC9BflSjw57iGLxc/GdG3aEefaNm/+i5cviPONIH/re6KB6EqnSQVuFZZmDxPss0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEunIroGFFAF7Ie8uddOqg2yE4gh3tMAJ9efNjpTa+x8R1mWOA1
	mN3VrJeEwRkZnLkh+yuKpgQeoWJlMzpv/GZoVbBrENNvesVa/KXAh0tcJ37ieCyMpaWlQ8N2v1E
	0OBqFkMnNanBMtAUa7Mw4XBhBuw0eAfWm2qQv/LpssleMdkj+xjHMavVl6Ae/M2A6N72ZOoaA5z
	A7gAKQuFEBsyi//PUXwz+7xZvw71IgVkMG4khF/xovumQANHRlrR10Zf7febpkB6Mh4ksZGXQAs
	+WekKsrabuBjdx9cAY=
X-Gm-Gg: AZFdTZfkmkxAGzclTz1Vd9j4LIuPbTUtJhwbrmcMwqJ+PIvRyzB5NHppsYPIX6NKO5L
	0+8HpEwKHf+UJMHi6riMWpvKsFcPYQ+8mC6SG/BjEntxLIzU5R98QEV3vfNOw0/sLq3fyst2d5T
	CxNuIclUOZs26bugvCOO0E4pjaFXaEKDZHnwny/U50G5fUox7NLG1SpKOuBZoxaJbtmt2myDzdp
	u0TYY//4fZPCtmM8hbRD7s4ss7WOSLloun3vf72yHTq/s1uNdeT4yoqHr3r977GlzPnbIR9iIjL
	iuciGJUFRkfxgCVFmY2ukOsBcWDQyuBwVelFEBQB46fdtW4ArnfZFlVgIwkVwrh0PBx3dAqJf19
	v8AJMD/QAK3qWds3Y5M5ahsXX8tkxW4qI1L/KbD/kFoug474JWON5nTndyXkLmBYcAtyVPB/sCD
	2PWAIq6gbeW34g5dAmH8AjQwDlr5ZucX4uCQynUXfVwJt4mFqa1qOA
X-Received: by 2002:a17:90b:4c51:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bb96bbe137mr1355892a91.37.1797852832260;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c5b9c76dsm1580103a91.4.2026.12.21.03.33.51
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so689292485a.0
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852831; x=1798457631; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=MgYDmv4RLuoEYE1bZW0Hbg91vQFCjxdzsmlM2eaZcPJ3PEFcPqMd2QfP1ENNTzrBgT
         /uEj3bNcPSHXkpLRriawkOR/eA1bBwT51Kc30V7AeXl7JCr++ikfNWkoLI3FKDdxIE//
         TmPVn/vLIFhCcLRGsbnEyJtyxfm39RXAvKX6Y=
X-Forwarded-Encrypted: i=1; AL+hErGBzWu2ozWm3FwUN11w6Q3MeFqNGkPAaS+yCudaM7jOW7IUkIpwjFOpS9isv4MqMG7MYImDMKvuryU=@lists.linux.dev
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273113185a.30.1797852830923;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273109585a.30.1797852830358;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 12:33:42 +0100
Message-ID: <20261221113346.3527575-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-3-dev@deq.rocks>
References: <20261127173549.29335-3-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:46 +0100, Andre Eikmeyer wrote:
> With host ready in the host capabilities, the BCM4364 firmware halts
> on this doorbell.

Thanks for the follow-up noting that this also halted BCM4355 firmware. Please
send the corrected v4 logic restricting the special case to BCM4377 as you
described.

Regards,
Arend
