Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825679;
	b=I3+wavNcTtljU6p4c/wwNFspnKliut/pUh0wi61eE3b6to4I2ZM4wsbp/KbsNPrv9dn2
	 uOaFb68bIAK6+oav99ao52a7aeIYVW310eOo6rbA9673r9B85WHxASjATjmREVf4ekPPr
	 CobiTDR8n/j05YCgT3C1IX4bgB4veb/O45YAZlyfhhzkMneMe+JtnXoHaJ/O1JpNXLWS/
	 j5Lvga+IYECX5xkLmQKDqX1fYXC7fGUYrFjw8mNWjXqIxYm47aDwAqUbA1efoV7b6AWoq
	 8cDmvbcqgbFznUqAFBKiQtQmJN4X36w0+rbtmQ+5optX8Gklqaw+RUhiSl1S7mXXCyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
	b=M1Bb9lSTv6CwH8ADfePkDIJWvGosBVPtiF8h9Ot7ThKmQ6Yun7pv2mIX6eT5XlzVMjUU
	 OMklOYCPaZEV609e/xZ9IejIK6cTeA1OdwoaloMv5xpy1qQm1bcI0kmmIH6fGUHDqAxp2
	 ulb2kc6KHkxBiiawEVOvGRjKHnGc85zY4MwWrJBc8Sqr0fCf9zVEXrD+HmF+1+V5YK2Yr
	 2lGCC+tHzO4Ju6ybwMLa+OvGUZXZIlZDj62lxWK66uJ5EBKPrl9GhQ3XA65fTEEY8uT2o
	 7qLJegcfOljOD1bD09JlKJEHoyY3/NigTqzYNJp8xCe1iWNs/xnhZemcDNNZH+4AZnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuY9s3ll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0878A606A31A
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 04:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0878A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuY9s3ll
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3beff02dd07so7476001fa.3
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 20:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825677; cv=none;
        d=google.com; s=arc-20260327;
        b=o0+59y+0FEQTxbYjFipJUefRgtmcRvvrKn9uNcfgqzjGQmUF95k6y4LJgaMDWYK8Lu
         azhfuy+FhJmA/qwt5z9WzdXJHJ0LT2/XMDtqUqB9MqLAfG7QpH6w1EuAB32WSn33gVbN
         L9Hnw0RVZkoOTTkJBW7/JmKNfqKS8/YgadJwSXxijKn5Aed7dSvwBxGAzs1tN/y9T18R
         K2eBQCz710YXUX1uu5AqSZ3E1jKlVumMAYEqicJ5VHJsBxHjfl+mc1ja8zafykrdpcRx
         Z0avEqG89joyvfNDjNyMgSFKaqE1B0GCb7liUg2DgW7g5ZBHOSGr9SHzGNSVORsO8fAf
         /qgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        fh=+963+kBlCqnve5y/dNb4huNXLzlev3z1W9EBMQJ+gdY=;
        b=HZv224TRd88dn9h9AUYpbEMNQeGxR/KaDDZlSg3ogAA1mRFOgJ0eyRMUDN7pxO+Upz
         WghO3zuj16ENJ1EUYScb0JwdfsFJVExg92MuHk8hvYdl1oeki2aazJT5nL1vv+sTrH1P
         5zOQVYvTqjeWQgcNjiwsKRsjqmf10gwTxeLtNhGFBSPYNig4O32BPfpOLT0P4lKFRZH7
         stBReYm+kHZEcZdU+B5GaHx3K4j+xG4dvw3f+7v/WAtdJNiDmMGmDXEwAdOJVwZH6sPO
         4ApnhGKvpf8yxlK/HwJMMuUUZDJjLyuu8rJqp1SBm7MxvzuKar+truYdBgP2hi+TPP3r
         xM7A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825677; x=1798430477; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=tuY9s3llPQnY5WpePTmCAQJKiKJFsycuiP8W6UA1bBcUkl4lH7xNl8S4NY6Yyh7Y49
         mTjLo5QXbB49tRFwg6tyl8XElW0gNAVYiraWpfAbWhmSJlt5ZiI1j9b9OFtUtWeVVbV/
         ps4osJs2jALUm0a0MnAiQ9PeCGl/CPGwNR1kYMUFNZV5RPsC9kkGnbkgt4i6escgqGvF
         bE8pA8NAOeByslI8YWApFaF0EqfSd0jA14WMPZOOI0CL8b2uRVtEWaopros5YtYO1lAN
         FhapiCxg8a4sD3PRvfoUfOcIO3VUqXYvsmRVGoSKocRJ/4alPg2zg+SYdCN4fZqPlkM/
         dJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825677; x=1798430477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=toA5yuj+YQEMB2df3R0920QUn3DcbbfrrtYWi17rnx5KS1J2kKFKK4ySqcIUjBq66v
         dYDnH4FIEDGKvxkOZCAAdQ7HrOqjsTMFeKxGsivjCS7ErGNIH9YW8roskyhPGETNMQfp
         TnmfiNxtKSbOZlMEL8EawwfQIUlgMXP01DlfiP3Xa4T7nEDSskZMu9P1PwYcB6EL1o2E
         AaL5WMi4vSnza6h7AF50tJhc1T48y7cRJICoupJcBTc1SxQzV3v+1KLaaI4V66znndCU
         PfgWDIppcD9wa9Umbl0KU6n/Naz4rv4qnQP/Sh/PKbF1/YPmybRTG/ntyf3vTJun8MgI
         djLg==
X-Forwarded-Encrypted: i=1; AL+hErFiqoX1dktnq8G9rF99AVLwY7Hg6ozxZT0vw5fbfv1RNyDUHXfK4fSd7pyyCBqwEJQ5Fb7lzuEjlog=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfRG1xfNZGIDEu9P5vmGx3yQGOsQBKg9V/KBSCt6CWNHgONtLT
	bDt42kKNT/7r/slp/QRSsEM65IpqpVdAG/N7+pWxMiLYJxsHYwo/UUtDtw36dUocgw7OaRpw0Up
	pIybRiGazx3oRDiXS8kKYXEles7HKsWI=
X-Gm-Gg: AZFdTZfLqL/RHMiik6YgUmuQNCU+4elPHhaYzjwmW8HrdSbfx8LNEwVrc9u1VBspTKc
	9VYZV507+mzzc9DyJgjWcqTLUDMZiiGvWYSEB05nRwJ2b9cZrusFJvhv799lCT9SWwR8NCxr+ON
	QUKS3oVFDahs0aQ4T1W+jcYI6aZ6QDbTCANe3OqiXMe7oZImvEM+U5sgQFy3qS3Ev7aN9px+wvZ
	bGjCWOI16JukupaafUqRiM4Lghl8rtHy4nYBZvz2ZSCUmq/EzKGS82QlEfNdmhFrlFzYLN9TIqs
	eEynLAhflV3S2FfSOQ9W+n1LFkP8K9B6gMsKtdUiJCPxA96pEmgSsZ1Hli5CmDqpF+4oxQSeD0d
	Yk5sxkl+93o8q8qiIFqsFUAjeyYQoOJu/MsMh0b4wNRj6IScnSvvn6qUW/g==
X-Received: by 2002:a2e:a5c2:0:b0:3b0:4264:9886 with SMTP id
 38308e7fff4ca-3be7271520emr11264061fa.6.1797825676923; Sun, 20 Dec 2026
 20:01:16 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com> <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
Date: Mon, 21 Dec 2026 09:31:04 +0530
X-Gm-Features: Aa3M54ovji9xLDbHdIthMIR-KNLTGvEXP9ucgOOMlav9UhlFb5zH3D__4eO7vXo
Message-ID: <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, linux-kernel@vger.kernel.org, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

On Sat, Dec 19, 2026 at 1:20=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> > Decrement msb first and read the second bit only when there is one. The
> > dB result is unchanged.
> >
> > Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> > Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> > Assisted-by: LLM
> > Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> > ---
> >  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
>
> The code change is correct. The Assisted-by tag is no longer part of the
> kernel submission process. It would still be appreciated if you identify =
the
> tool, briefly describe how it was used, and state how the fix was tested =
in a
> reply or cover letter; this does not need to be part of the commit messag=
e.
>
> This long-standing issue should target wireless-next rather than wireless=
.
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
>

Thanks for the review and the Ack.

Tool: Claude Code (Opus 5.5 model). Tools used to analyze the UBSAN
report from the launchpad bug, locate the negative shift in
wlc_phy_compute_dB() and draft the fix and changelog. I reviewed the
change and the dB computation manually.

Testing: Build-tested only (W=3D1, no new warnings). Didn't have
brcmsmac board, so no runtime-tested. The change only reorders the msb
decrement and guards the second-bit read, thus the result is unchanged
except for the masb =3D=3D 1 case that triggered UBSAN.

Johannes, could you please take this via wireless-next. Thanks.

Regards
Yogesh Gaur

> Regards,
> Arend
