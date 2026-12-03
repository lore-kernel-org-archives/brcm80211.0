Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289312;
	b=ARbmWjHvjrNUSo9uBrAFccqNZVDoAP7rP8tVUZXpUiwS0UjO534W6FlAiKqiWOPXHGqu
	 FvugsYEEiq+au7tL2/WznS27hxOrA11t2X0CxpTM0OkRTIKfJxkiQy+56oatw+w47XKVt
	 dKSlCu5h42oTxQo9FTHdzItrD9OnJvC1KEsiwPI3jOJGnTO8t55oXMXQlJkC9d1ypGEh6
	 9YZoSVFln8dluW27QAVvJ5JZMmWTfHxyUfdzfe16Q7ta3elDOFSMDjMVZYCITQ1h93GKA
	 zyxlIsqgOk8vCFnoU1lZpzVc7CaVU8MSQOiMhHW/903toA5R5DQvTBBkK1YP/CXO0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
	b=KdlMcxw7RS09KFVUtSebi6WERsQzC66kHFN0aqDWgIfKHnTpiEONbgOGyY+Jy2iF049N
	 EFdqidmK35svcy9nXOEBIKTCvWZ7LHKyjq8BZlAi7pbuMLZtCvZzmB/FmQDxEdyu9i/QJ
	 6ssy2Kqnv84br9+GI7RY0odVBlZm4fNuRrWapp+E5k90c2D4H0EiN/OcFdZUTBVpghc5m
	 PRCi+/tHQmMvfEJG7mkoa603cHCpVNbWil5jVGPEBHyhndRIG9ThEV27bjmbljakDGV6Y
	 SHtBv2KTahrr5QLFZf+cljnhzu5LCGsnHO5DDXgLlQQBKBZwl1fd47K7ieCzquFDLrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BZBn7xf0;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B260160A2608
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B260160A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BZBn7xf0
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso8564087a91.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289311; x=1796894111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=PMCiqzry2WtCkIpbvyO8tFkkkmyuUlT+jQypxgkkYgubI/NN0PLNMzLg/qjFoMzVXf
         TeLVYMcHp5PRGoTamQez00UHotuhTxSXD87HtSkemS5WptpuGhwpUGxxIU1GDBA1VfxF
         qouPM+xJ38fB57d9FeNLkWQgGcGw5KB4WWmV/0UygT+fPoLCWpIrJ9yIs/z8qQcMMjTt
         vsFFniNBl64TNvS9gMuD+Dp6foLZe51tb7gNKyuUiSgjpPKEre01AFJ4cl1rEf8nriMl
         yx/9Su4dsHzzg/Dqn6v/fV69sawSORkIrM2/Kq000J6Cj66fQWQhf3xed7iwcTAFjy+W
         wYvA==
X-Forwarded-Encrypted: i=1; AL+hErHUxDHs9rRl1hCCFRLAaTd0K05DMIcEdCTCWpSjlTWmtOBlEErQoHoldFm34dSuYNItxstb9zJD40w=@lists.linux.dev
X-Gm-Message-State: APuU4Z8l/bNVkXtOom+SkgpgCkX6Jc5r0TtEOXsNuxdV8NNa9h9aB6KP
	R6mXsSO4OP/aSCR5bzxJCFYPB/7svlZBxd2TlZO86CwVI1xhKOQVXEuz8rCHq6sER69Abn7zSf4
	7EdfrVMnqZru/dsxByaVY3uioBtvLCSA7SeZ4D/aol9u5X5jnYZJsIpaPSpzaAsdnlLOSwcPL3y
	1XfiHX/LbSG7sHFA8ttotj7Tn7JxouYYc932Cj4kP/9S+GUiO/otYeJqWtx/Ja5Uez2BDjg/ytI
	ATtqYJP8ktoV05U0UPOOg==
X-Gm-Gg: AZFdTZe+t0kl1Ck2DhVtY4H9nwduQXc/Z+3Q0luaceQREsF/C0VO42DDGKkTITl+4ex
	F7Gu9CDv75P2V7OAKUMIfcc2t513f+jBoy5uZoMklDipIoYCHJcKlKzg3kRJeEOSYva6M+VWBkD
	LRZzt9B9OrSzvy+sg88rKI9cBGaAiKF1L9tVH2iIB3rukP2KgBme8oQU0BM+4dgdL/9mTncjTR/
	RkXsWHjGSOFjUTSPP6p27SvobUgYNAKwu0bAri79uKnZpvrvQq7qyojz+xMPouchQRWhknH3hCo
	vAGSlnuFHtPXkZant0YOlxMb55WW/4YeJ+NjBhQpXZEC7+GaqhbtNcJZ1P0k32YBlwUdi8D2qvI
	tU9tfDK+pZaJyupKCEBgKLkkgVahJK9ijTBhuSgfUAwF1KrZg3v4DUCYtx/w6NQsP7ekJ7nopo6
	qmT6koo8qM+V7zV1KRiOX/1m7zrF8ASB0XUwb8AsQ=
X-Received: by 2002:a17:90b:524c:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b4fd896c87mr27257394a91.44.1796289310708;
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783c75asm1425694a91.5.2026.12.03.01.15.09
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so154888671cf.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289309; x=1796894109; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=BZBn7xf0QwXrS6P+lUklw0AbpgI6LMY8/jcFg2seXOkSTbKlsJQwFUvJL5in4/lb7P
         tCJN5Ia52Ys7Ms1ncgKRxZYHkOIScljWiFY7uiC97nujEXsxWWL23T1hi422z7QF14LZ
         Lzn9NA1zOIUU1l8hO9/E9al0A7MdCt+bv2eA0=
X-Forwarded-Encrypted: i=1; AL+hErG68YNqzrav4Vg/BjzLE9UuIMGdusOuV6W/4QwqU7EILKxYxYEf1YMuk6NK3tlx7N6SNDIdO5HRwJA=@lists.linux.dev
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632451cf.37.1796289308815;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632221cf.37.1796289308397;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 08/11] wifi: brcmsmac: move the RTS rate selection to rate.c
Date: Thu,  3 Dec 2026 10:14:43 +0100
Message-ID: <20261203091446.3360602-9-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-9-ragulbaby@gmail.com>
References: <20261127061147.506129-9-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:38 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the RTS and CTS ratespec selection of
> brcms_c_rspec_to_rts_rspec() to rate.c as brcmu_rspec_to_rts_rspec(),
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 62 +++----------------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 49 +++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 10 +++
>  3 files changed, 68 insertions(+), 53 deletions(-)

The commit message ends with a comma and appears incomplete. Please finish
the sentence and mention that BRCMS_PHY_11N_CAP() becomes an explicit
PHY_TYPE_N/LCN/SSN test and that brcmu_frametype() moves to the header.

Regards,
Arend
