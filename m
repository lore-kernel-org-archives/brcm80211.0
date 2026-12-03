Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289306;
	b=KA5ttnjHCZsNL2n97YMpoxTR0XaDve8tLsCvg5H86DLFjLkN1qMBJTXfwwrTvFsvpBOp
	 Y9UVT+spc4BLkEipTQb4dp8JVLnMwE0wO0o2jSgC3rTuODCiR3O3xTyIMoXZOk5uYBYae
	 gWqCHkcalS9Ek9rGzanVoCo5UHcBw67ZU3BfC3tENWmYMWXfajSGRkgg1SrhfS5yINTV5
	 I/qQgwwBYE8RdJoEX3AeMzQz5C0ICKmoV9DTEbzp3Ks8UtbX+FR6dXfrMUIyikn4F0KiK
	 7e8d7QYZ+5kXg8+YnnP37arVbAgHbiiWAtedQB4jR+sBBpYIACG+ruE+SOZ3KsC9n/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289306;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
	b=4ypeRzeUt3sQ9MHaYjmzM0asfA81MDkFT4elBgcEUMjIbqP3HWbjny0hFvaTvaq9w4kT
	 Z8a8IQr8FRjIOaNsYbVKoVsskyvJJ2+WNqNAD4yFDvoZWgpRHhpnNnrko3Cfh49SiIW4S
	 XwsPfeR+48N6wNasXlSn2ImQ60F+1oMEBsge7j34zZWPm8GCFbhL4octNG0oQ+muB0R6C
	 8fPZH1l/HdWbDh3tLpZjLGZ8OE/QWYYz0RNqUhGfYsabhDIXK/njHVwfPlvu6HXRNA9Xh
	 N1bl8OOKdYkv+50JthPqQlD6hJZRNaqfQ5BOxCRqoeQNzGyB0rirU8YAvdIBYKUZ8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=O+KyGxA4;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A449D606A6AF
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A449D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=O+KyGxA4
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so558839a91.1
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289305; x=1796894105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
        b=qYj4lwBY7BryHz6n2H2f23Q3WpRy8Dv6lDi8lYAVDEtARMpBzsEQDVnP3NcC1M+itC
         H/m2NKcbjL9xhbtzKyyhEWv72umykukhy0X81P2cPBhVKl4OgwhkADdwSX/lXADDRKj5
         2pzfVpe6EFNWKHUSq47815DMR3HI1WYH+EbgB/Um+bQm4VhK04xhQkJOY97EbtdcOPeW
         3r9LD61rfeJzF55N3WtoPPivH444l0xb460cGr0TrkHlWAfHMKS+S33FO8/KPlXkRwvp
         CYFWwwCbqN87xBoN0PeKMdHIxpGRsHZW3JRzyAminykktYsrlFyqAX3zzPBQVW8PZQJA
         0hCQ==
X-Forwarded-Encrypted: i=1; AL+hErGtcTaEQzue5Nl4EDSWn+de4diQZ+4z9ZFHT8MvekJq1VaJPPss+E3xDHsWQ7dtH11OHP1UC5CWCUM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+VD829yvvWj6edlKtNwJMUwPm/fdX1UxX3N3CHTweTvA3/autV
	LF+uO86PTgy/qtjhN8TFqAWy+jt06uSF3BPBz7J24RDItkVD4gosFfNgEvaVbAgi3pK/9p76+jl
	71vok81NgNPPOJ/Ai/c62Ql+wcjBpU4Tzi2oCSCC1LuI4tTbmn8gaaLqF2qQehbX41mfuOkXAR9
	PiFPVXn8LjguXuU0/2x+wyzmBCDEuP89xqhYiay2QnPGyK3kQ83IyDZa7obAhfUP2R+HfbNWg2k
	1HFep2edf8YBWiHQ6gR1w==
X-Gm-Gg: AZFdTZf1qDYMsalGBjDmoHO2P4QkaGzBEFEs8wfPRNYZYtLy33iaznoFzfrWRr8ZTNV
	75D396Lc6gBW9yHvIryvGbF0SSNd1e5dCslTxE+dS8jXgZARlIBSJtsgQvDG7NK5KUynDveIPWQ
	9zlonEEJ4OQcD9QG+o4dqhVOarvoCTcrzblQ/yFx5D85otr0C09p56Em/Ui5Ot6d8wUOxOgGqEu
	c8AxFM25i1+NNqZ2HmkUWZUeQw74lor5uOBQocfl3SEPF/0scboSgQXZaLy3ww3tw96oCfU4pyy
	tvbQYkgAVyscDtds+A34COmdhzbMn6TkREv0KhGdCISvwfcE91ssufj5MZShVauZ+tggGE+i2bf
	mazpeJQczojpfo62ecwzd9u07bWggwqXmfMqKO9HmUb6yF8QlMSHY0IVp83DHnKTnbG1PQssRMK
	g0Xy5Vt8k7qVf9NFq0XaK8O0E5MMbEmV56pZuUgdo=
X-Received: by 2002:a17:90b:5745:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5cb6e6c6emr914917a91.25.1796289304700;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72f63dcsm1510773a91.0.2026.12.03.01.15.04
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so15993671cf.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289303; x=1796894103; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
        b=O+KyGxA4ghLFA2DWNU2h1E0Dp9OZW/pQULScC7fvo6TpaBJ+Oyj5ybh1Bro4MzPDBU
         tLin+y9zNQZ4RzDTTiEnViP54Jk/kQdZ9ExDrkclJoiSG7yYJ1voVrZ6nK9e5Z1h/YHw
         bnm+ZGx7tHXLNBDy2DRNY+6urA7hRKq+BkrMo=
X-Forwarded-Encrypted: i=1; AL+hErF9Bk7IcN3KaxCf1VWFBgzElQSBCAgRlrS5bqI2UcdLv0LDI/RfzxS+V0ci38PDjh/h/8QDbD+yHk0=@lists.linux.dev
X-Received: by 2002:a05:622a:3d0:b0:536:6013:be8e with SMTP id d75a77b69052e-55e280318damr23200141cf.1.1796289303038;
        Thu, 03 Dec 2026 01:15:03 -0800 (PST)
X-Received: by 2002:a05:622a:3d0:b0:536:6013:be8e with SMTP id d75a77b69052e-55e280318damr23199911cf.1.1796289302610;
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 05/11] wifi: brcmsmac: round short-GI L-SIG lengths up to whole symbols
Date: Thu,  3 Dec 2026 10:14:40 +0100
Message-ID: <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-6-ragulbaby@gmail.com>
References: <20261127061147.506129-6-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:35 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The L-SIG length of a mixed-mode frame covers its HT part in 4 us
> legacy symbols.  For a short guard interval, the HT PHY's TXTIME counts
> the data symbols at the guard-independent bits per symbol, then rounds
> their 3.6 us each up to 4 us units.
>
> brcms_c_calc_lsig_len() instead divides the bits by the short-GI rate,
> which rounds the symbols down before scaling them and uses the rounded-
> up rates of the MCS table, so it can count one symbol less than the
> frame takes.  Count the symbols at the long-GI rate and scale them.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)

[...]

> @@ -7114,9 +7114,8 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
>  		 * the payload duration calculation matches that
>  		 * of regular ofdm
>  		 */
> -		/* 1000Ndbps = kbps * 4 */
> -		kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec),
> -				   rspec_issgi(ratespec)) * 4;
> +		/* 1000Ndbps = kbps * 4, at the long-GI rate */
> +		kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec), false) * 4;
>  
>  		if (rspec_stc(ratespec) == 0)
>  			nsyms =
> @@ -7129,6 +7128,9 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
>  			    CEIL((APHY_SERVICE_NBITS + 8 * mac_len +
>  				  APHY_TAIL_NBITS) * 1000, 2 * kNdps);
>  
> +		/* short-GI symbols (3.6 us) in 4 us units, rounded up */
> +		if (rspec_issgi(ratespec))
> +			nsyms = CEIL(nsyms * 9, 10);
>  		/* (+3) account for HT-SIG(2) and HT-STF(1) */
>  		nsyms += (tot_streams + 3);
>  		/*

Please make the commit message more clear with a numeric example, such as
MCS7, 20 MHz, short GI and a 1500-byte MPDU: 47 HT symbols require 43 L-SIG
units, while the old calculation can produce 42.

As this changes the L-SIG length placed in every HT short-GI mixed-mode TX
header and A-MPDU, it should not be part of the shared-code refactor.
Please send it as a standalone fix targeting wireless, with an appropriate
Fixes tag.

This change better be tested on brcmsmac hardware. Do you have any devices
to verify this. I can have a look what I have lying around here and give it
a spin. Capturing a sniff would be ideal, but my setup lacks it.

Regards,
Arend
