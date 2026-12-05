Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796488061;
	b=XIIP2oscNOSiBfVo2BzmrBEVB2fwHXVTo35Kva+w1z8BsNj1OSPGoHST1gWY4Fph15UP
	 KOZ5FhVesgYS7+Rb3nBbFW7pWntF1OkYZym1LeQ5+CQNCfKt5VdywmXw4RgoIA6SCgNEZ
	 eIMR1EcRJO+fPtrEJWuDq1/CqZToiy9sKrKbfoIAv9yjUl2pBXUUC/bMKl/xQmRMZiHBm
	 sXKazhmLQobo0VBP/2WEU4vQHpeQXeIS2mKkoefrAJcSxuA2AmU7atekBtX9WIVudoi4F
	 bL3VPXz7pbNC/IP71vhP3dg5jg7/To1m0/6zSXNKf7NDFeEMj3x3DSlFnA5jaAzeETA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
	b=146e/svrCrxSzl+idOAg3BeWlNXIkje5M0T0jAA16wMqrqqK0nyC7C0O8Rr7+kM/snNm
	 CvvWfZdOgTq/Y1ntOTyJUOm56S+l7nc/YTePw/jeSzQzpPB3p8kbENFC34VMlgkps51/g
	 D543LLw+c51YOVA5ZaHV0OJ3m5K1hLMQWZHE+oZqKkQKZjj1zPE6Ox+MbFsWuWAUKdsgl
	 CuyX2gcOIJbS1J/EfKBH/NJJXTvd9cK/rUvBZxdyb16+QEPRsPg4Z7PirlSsds3cpyrJP
	 +Jg20NPw4X+9RdvlM2NA340eQbQuzCWEJZ5H9fybqTeQryeMh3wfEJItI+uxaja1Dcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gcfs9fh9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B606606A31F
	for <brcm80211@lists.linux.dev>; Sat,  5 Dec 2026 16:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B606606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gcfs9fh9
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4b28d7c729fso1586764b6e.0
        for <brcm80211@lists.linux.dev>; Sat, 05 Dec 2026 08:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796488060; cv=none;
        d=google.com; s=arc-20260327;
        b=cWpbURaJq6IEDXX8gD5FJcWyk23xO9cgjtrKwvhPmyOxHaSPclejGNI5xSSoUuVad4
         StGvvnsFa3PDBXVsbPKZPrZ8RLMaJVq7PHCsXCcNvk1kQov2rI6EnOhHBYbr2V3NQo5b
         YO4v+JI+eP3Cc0jFt6KbHdvVGJiTCtHxGNk7Hf9hEOjZlT3+JSt3ycDnP6dvzxINKpUU
         VtEECkfywMVwwHxkaWtaX3pxhMYzw7EIsi/F28Na07txkfXoqGm9XzRvx7b1N21k7Suv
         pybQzvYpJAl3JXvQG72ODumaP4+VK9ZqV+UWxx2HsHpeatIMKuBabJ69FAX6HzYNz9R2
         MyuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        fh=lbtlvYjZiqndf0RvH2VvS4oyvHNGhDu9m6DrycFX75o=;
        b=a75nOHgGnFGKzwCpDnZj5bKWEa+N9PC33RWhD1CpTclqDDEP4b+xZ4mzoWVGI3JdAw
         UKgiNUgX9wDBAXdK6qTfHm9SsnLYcmZrnP6CxHLAOWreFELmvARli+xEpMHZ+c5uFGjU
         iNoUVh5XgwHDhTha2gHtP1cZc7YuDmWb8Rdnk7zLCsTW/2R6QwpZNqZLZ7DRpbOaaHZ4
         7VidObrHXgKMD8g8exhdOMA+bViU+V5vOwcpO3AAemZYrTrTovMmHSfc/8+u7vUmFNwa
         v1gI/1s+laKB+W2dbkIbXvMJYCFLO9z8cO8IjtpBojMuGQO33MbT1uCRs+RfHsoVH6US
         ebtQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488060; x=1797092860; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=Gcfs9fh9s0vpMsJIjR+AfL1jepVvfwf8R1seDvMXZBUMsyxK35VJaNM9UtGOa8JJQ9
         nUr8Rydw1nchokOYDrFbai0itZS4OWCwN2D0VBYYPeHoYWml+rv9evr3KajxmoebPiEA
         kNZ+un8QgHQ6tcu++jJ20S5WS4bWQyd0eA9YZQKty7Xq+Toa5U0eO7DbErKQjQcXyaot
         Kv/X1XwmDt5PA+3ex68I1hvHgXlJhfB5TZmSDRLWNHw2RZ0t9UZkxABLYwb+oj/3R6L4
         rQF0e3Qz6aQIzvtJsnpLWDxPbTWCX+MQUgEHMOPQEfuN3yVD4oRBMHAeyajXlK7GE6l0
         7MjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488060; x=1797092860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6eOkNOGNGL3GQTVAOwv6siIQHqjm/j8JpfR3r8OuI5w=;
        b=xqPGn+sQnJgmGGwVH+z9LxOJcRqkGe87kCjxuoIjk+GkQPLNnnfUN6oCOeX/K0yZS6
         Uu0GjPt9iZc1BnL9HGqAncBiIepCusKrPq99n/KT+XGD3z/xxNm2IiEG/JxU+HHTwsZ4
         7ckSIM0Pfe07wYevtycspfLZJBH9zbUfENCdI3Q/ULoNpSiAo3zAr9X8eCaaRNSF76gJ
         qCUaUtoljW+6dZbxskcRza2M0lputTGRJvslCR6ssy4PkeQJutxBQHqB652cw0c8N7Oj
         jE1QDXXlN2DQUmaX7gHSNdjMUQvupyDrTbY7lAe25L8imXy8KG9Na4A6BQQsLBfY+nBe
         Gc9A==
X-Forwarded-Encrypted: i=1; AL+hErEkWue5snCm+D/W60BsMvwAJl1BFqAHbWAenZSa2zqRNNO1slxBRylJ6Sj+oUBtMfu5vHpYruYaxrk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+VlenBIho7NCmj+1YJllRdRC29m/l2AvBn3JejqSb3H1I0N/YS
	UCTCwp8t6MgDzE/4fjsnpjZov1jCHNxxCNzaoUswKusVoxU/ZAQAI/4C6FZtCo62tUO3SFlfyLs
	pgGeCAl6yXc3ccCluROvIZ2jeRbIE91Y=
X-Gm-Gg: AZFdTZdOuEytdlZVbU6br0uL4gibnPcVwYfJ9Ezzf1q9ZDjPEDN+gABl7KlMA30d9Uk
	RZsf5z8CyLbBUtEMg/kyuTnAJwc/mDKCPoOcb6wsYUhNbkXcI5PX/AednS6vbjzoynfGvYZScxH
	iPhRfFZQbGD5WJ7xZxbz0C9R3gziX03lRErV6BlUngE3Nkpr+AdJFbgKC70d0UbGt5V34StOjs+
	ijx4PVcJaEWi416lTARlLF20+JHS8UMCAl8GIVlBmwCCxo+gqH05VP2zKXjaf+5ULirAjA0Jaxi
	Zi186GmMHT6NmysAG9uEQ9sQO8EnbFryYn6MpaPWl46lR2V2JjIC1gnQwNGYkz5Ly+d+j7mka98
	UcNnlyg8jgI3npH95aTeyqc5pt6diuaHhmbVvbmHowFCSmFzWbXHXF63jJk/lMD0Y2hne00QcL/
	YRl/Au3vZIYRLg5pxlBDjg3YP1eD9pQfw=
X-Received: by 2002:a05:6808:c1a5:b0:4f4:9314:af39 with SMTP id
 5614622812f47-57f207f56c0mr5181884b6e.28.1796488060069; Sat, 05 Dec 2026
 08:27:40 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127061147.506129-6-ragulbaby@gmail.com> <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
In-Reply-To: <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 00:27:03 +0800
X-Gm-Features: Aa3M54ru2EH-uiYblZ9OikM3yDDLEJ5K5LwTrdFoskn9b_fm_THXH8fY1CTKzA0
Message-ID: <CABOQOSXu3gkGP4GL_caT4v_LA0UmDDhiThga0rtOvLR2N=cgYg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 05/11] wifi: brcmsmac: round short-GI
 L-SIG lengths up to whole symbols
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Ragul Balaji <ragulbaby@gmail.com>, linux-wireless@vger.kernel.org, 
	Johannes Berg <johannes@sipsolutions.net>, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 17:15, Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 27 Nov 2026 14:11:35 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> > The L-SIG length of a mixed-mode frame covers its HT part in 4 us
> > legacy symbols.  For a short guard interval, the HT PHY's TXTIME counts
> > the data symbols at the guard-independent bits per symbol, then rounds
> > their 3.6 us each up to 4 us units.
> >
> > brcms_c_calc_lsig_len() instead divides the bits by the short-GI rate,
> > which rounds the symbols down before scaling them and uses the rounded-
> > up rates of the MCS table, so it can count one symbol less than the
> > frame takes.  Count the symbols at the long-GI rate and scale them.
> >
> > Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
> >  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.c | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
>
> [...]
>
> > @@ -7114,9 +7114,8 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                * the payload duration calculation matches that
> >                * of regular ofdm
> >                */
> > -             /* 1000Ndbps = kbps * 4 */
> > -             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec),
> > -                                rspec_issgi(ratespec)) * 4;
> > +             /* 1000Ndbps = kbps * 4, at the long-GI rate */
> > +             kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec), false) * 4;
> >
> >               if (rspec_stc(ratespec) == 0)
> >                       nsyms =
> > @@ -7129,6 +7128,9 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
> >                           CEIL((APHY_SERVICE_NBITS + 8 * mac_len +
> >                                 APHY_TAIL_NBITS) * 1000, 2 * kNdps);
> >
> > +             /* short-GI symbols (3.6 us) in 4 us units, rounded up */
> > +             if (rspec_issgi(ratespec))
> > +                     nsyms = CEIL(nsyms * 9, 10);
> >               /* (+3) account for HT-SIG(2) and HT-STF(1) */
> >               nsyms += (tot_streams + 3);
> >               /*
>
> Please make the commit message more clear with a numeric example, such as
> MCS7, 20 MHz, short GI and a 1500-byte MPDU: 47 HT symbols require 43 L-SIG
> units, while the old calculation can produce 42.
>
> As this changes the L-SIG length placed in every HT short-GI mixed-mode TX
> header and A-MPDU, it should not be part of the shared-code refactor.
> Please send it as a standalone fix targeting wireless, with an appropriate
> Fixes tag.
>
> This change better be tested on brcmsmac hardware. Do you have any devices
> to verify this. I can have a look what I have lying around here and give it
> a spin. Capturing a sniff would be ideal, but my setup lacks it.
This was tested by me in a quite roundabout way, I managed to add
BCM43227 support to brcmsmac and tested the changes there. Some other
bugs were found, but only this one affects bcm4323x series adapters,
so was added in. I can send some of these in as a patch series.

About the BCM43227 port:
Most of it was adding register accesses here and there, and totalled
+422/-27, with about ~350 of them being lists of register access, the
rest being quite simple new logic being added. I can also send this in
as an RFC if anyone wishes to see it.

> Regards,
> Arend

Best regards,
Jie Feng
