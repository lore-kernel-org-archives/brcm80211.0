Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431501;
	b=cCji0h7nuSqAYsviisqzDszkAbMzEzPogCPap1I4zKdaWnD6hs9Pq5utDS9tU53VRrgd
	 Y0nLF7TtR/B/d5qpjxNMXZW3sWELwdFXAneBJinBHLgaHb81KlRt/g0YtrhbUo9C8G55Z
	 2fZ0rV8VQIvyjWx+OwLNxfyzz979NsaTghAAYzwlBsq3Z+H6Bd0VOQtxqgjzLMC98E9Ru
	 cGnisWhYFThd//6HaJ5Jv1AnFk6Nxb1JFT2nAJ4mwKEFXkXkZfl+0i0WUMo6+sgmHfq9r
	 t6BKME3n9OHt6tuWRpyn3cUg3nIozaue90sP82ACuEB9oOcoiv5n4SEcu2dRi1SIQ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
	b=ik9plFU94E9ew8Mb/HwqZSOPxBlf3StgPpLt1E7axVlnYxFurvtxIUcx/JfShtizLUny
	 Bzht4+KBni0uAvU7gWUTMhtnFEsWQDiz1mgSW73nkATDy+MXQuLbEv9H0JM128DStjhJg
	 +lK6MdF+YCYb4PFSd/jZT+Tx4ss7+qIQvMAGDXkOF5swh6XxC634hEgfTqIn8Mef2gcGk
	 00g/7fEdsWMmKopR/AxSPLzpC/7FCUJIbw9Ah3M+OiQXaUvI09iygHhzDOzywUcK2g+fx
	 qUg+xeTholeoVwxmBrWpCZNUgFT7vujq2tKZG+Ym/r3fDzdIbRMSzPv0vE/aOBiWGaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B95Rj6iP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A145D606A320
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 14:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A145D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B95Rj6iP
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5578d07096so11981166b.1
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 06:31:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431499; cv=none;
        d=google.com; s=arc-20260327;
        b=Ck4yFnj7SeKehUwpjaJd/EHRMAL5eo4/Q8kXvlIhfA4KilRLSa+50GhTcIFc5jdXoC
         WE3IYetfs8+htMvk+wRsz3IqpFLHrBzWT8dye+IKP6IjJEnM2HFKxA4kE/J/1pMpkypd
         /LWFPtdZgYgdj1lYtVR5BjJxA1V2qPL+nuQ+QoiAv2y9Z7on/LrPK3o1yTxjchEiUqTh
         AKULUTVMteTasbRjbMHHtR+n0LFQwPQCoUENTpCIGlUvutKIEJMHqdmcv2OdVZzC7g2i
         +njWEHiRgaQRRwMhTyfGHrQXDDmwRqUF0l7XoNpVCS35LAPF6jRbYtoHix+AhJAtMOFg
         yAMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        fh=aZn+NagUje8bFwHkNSY4ljAKC8ayDZpkdAxUkei/vng=;
        b=Z3W+rSxJ8t/mwcx0wBkK0Uc61MS+zsYBIsXnicV+xa951ocb6G8Jert8YkrQ8MaJ28
         3E+Au26B/gc56+zPuo2GHrHhOdFbi5FG3TcYuY/DFWs4aTXpDxhf6SG7MMXUU0v/zZZG
         zRzKs6zU/jVmH/PuMf5t2civSqnufUy9BaO7E4BFQnO+xMSlAQ2RoY12HBaXUmMoFquv
         drg5uQKHbRWSr9n/3p/Ts3Drx1VWf0pnNuukMDTzLeqja85hI1uhH9tKciu9ipFjt22W
         bN+Ets0F6r78HHuRwYmUefv/NhXVXYymWHUFbShnJzSFKYiOM2m4YQDbhjvuZE6N17mr
         KlkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431499; x=1798036299; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        b=B95Rj6iPORgUYhcsgsrmrlFgeJMAlWYZULSMdX7GuAtVNvg42HrL9S3dJ2j2mVlBRy
         +VzTMOVlfRvg0ME/fyqiql0gVVrmTR+VtycdIkGZDFY6my7C/Y0Gh+aUTYmdlOM596+B
         LtMtvyug5FdqDFYnhKD+4qO/ssQhR/6eFriBRXlKprO4CQDBHdb8vxfbfeaa/gQASnvX
         q+74CG2V0v+BqxrBMM9ywFfu3g4If4KRJBxSFGqtpxyVTXvF9Bcfb7bLDLtq63yn/111
         JiWhec65dczcmYC39tIzF5gg1n0DQqgMDA++54JLwcovIC5lfiS9g/oomlFMpBEPt0ws
         7WDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431499; x=1798036299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hRpESXHdFrdj4ruaHr1VuUWt9FujI60oM44nIuA6uN8=;
        b=DD1aY07NLe/sxH5kIu2lCp8e/aChUpHMV2pYWNq2Aziy30aXmJCPQ/f+ngvo41SE32
         waQgSZD8iZkcESSqgUrV9UJ17YcgfFAcmupc/tfJAGKk5YTm+nnmaoKlnLo9KazPORpr
         kZTyyT7Kl2hUDHQRvq5OlmOqW1NXC+GK2SBoiqdaUwjVYIY1blVEqMFMxf4RiyPgE+gd
         VdbMiQderr0o4KO87J98l7lNN9h/gwGKbCMErr49LT+b6qh2cQNGp5vhMlCeKdfXcaqH
         Uo5k5Lw3fcm7NzEhnqM6qO+L8aiKWnK4dalOp0vIrVM52Bz1aJ2KImWhcM9p9P4hc+QV
         5UgQ==
X-Forwarded-Encrypted: i=1; AL+hErHXLGFGKQAcaW7Xe4r41stHbGZp4TmYqnynttIDV4+lGVWXnW+at0aYDT4sITmWd1PK4WOlGdCYI+s=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd2tO3C/cRUNDW4UP3f5lCn5KM1Ds+ALlfcnWq0PBqcreAqeX3
	t5nwoka/XdLcvoTVr603+P/p+U3wg1b8h03NJa47NGLTWsF57U0ViBhjHrrFLYPuYtJZsLsEx/e
	4hqdGGuRBV4pXgJJYkgd9/0/iE75H/S0=
X-Gm-Gg: AZFdTZdVzKZs+92YtDbt8b785vdAQ8Cihp6T36dadNGB2BWBjaAQmQxUOHeZ2ZMAOVO
	CrI5/EUyPmd1PlnMS85Hfg5t6otyPEVprfkNhzihL0n7UO2NJERhl3FVffqMvfuuaSiPMdHfueo
	cOUvEUwUNZgwkjhNwAM4OoHpTP12LwfCPadAYRIPUYvYLXU/XzTWU5rxmIhPay9PGWEgWMq5jiM
	d/EprPGQBgm7tOY2Imab1uaoTKcg7B52Flw3MghUJVvBXc/S5FI10+m7n2XkPLY/QL4AcTk75gS
	35zpRlQHjsCYAlLf8Hm3Z3/RPrFEp3pUgNQVttA6N+FEieutipjDx8veOHKPTaXIin0LIFG4nVz
	qtDSCLIXmZwY3y7KyHn3U8hqPRAbdwqtR6+cQfl6mIy6GzPu5nbluRZojGfmJ0OrXYfjzDcTMjD
	ktVX+Rzw==
X-Received: by 2002:a17:907:3f96:b0:c54:e227:3f69 with SMTP id
 a640c23a62f3a-c56918cb7cbmr11125766b.23.1797431498626; Wed, 16 Dec 2026
 06:31:38 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com> <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Wed, 16 Dec 2026 22:31:26 +0800
X-Gm-Features: Aa3M54q_vPYXEBVgB56YeIXBT9UP-8KLPNs68aD-lu3K5nNykQjk05A7tWMKizE
Message-ID: <CAHPEe=Fn21fUdzYQCFTeSXcPS1oz1T06oPzQ8xErpW6+Ap9C5A@mail.gmail.com>
Subject: Re: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a
 ring index from the device
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026, Arend van Spriel wrote:
> These are long-standing issues reproduced in userspace harnesses, without a
> confirmed high-impact hardware or security report, so they should go through
> wireless-next rather than wireless.

Understood, thanks.

> Before I acknowledge the patches, please identify the LLM/tool and summarize
> how it was used to produce the patches, including the relevant prompt or a
> prompt summary.

The bugs were found with a CodeQL-based static analysis tool that we are
developing.

The LLM was Claude Opus 5.5, used through Claude Code over several
sessions. In short, the prompts asked it to:
- check each report of the tool against the driver code
- build a userspace harness from the real driver functions and run it
  under AddressSanitizer, before and after the fix
- write the two checks and the changelogs
- compile them with W=1 and run checkpatch

So the code, the changelogs and the harnesses were written with the LLM.
I read both patches before sending them.

Thanks,
Maoyi
