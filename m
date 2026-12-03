Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289300;
	b=rsl6NKRt8NYVoBNKqo4a9i5xG/hKBX2iEVidmdumLMTv6VlcThk+4dzoV+V01TbeogK7
	 DQVARm7eb5hvPbp0U2XGVvJOB8+JjEaKhUeAWSJNfdGADsMrUjCKneJJHjhOGvIxy+N5V
	 NHZt2jvmvUKaAEcGGNn5IU0rtmK2zW+J7YIVX1QKip5Vp2rhPt6GcH4UiG5LZ6Gb6JcYx
	 X5W3OsLWRHgMt837JreH0pIIEI7gDOp7egmg7GG4qxe5xlkEZFRz5S9sUMunebC1FWBPB
	 LefPPH7DhbntYvlja/Gdna/JjC9kcLUwzKAD33Bnyeasc3SsGnmqWn+RlLEWalC1dAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289300;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
	b=rheWlL8435bBfoqIbKxpr8rcLTvyZwmiCSoHp6Lr+EpebMa6fo8D/hI/lV8LGPg38aos
	 7JDL4HwUiDpl5dLp2Tsp8w3bInwWFGsO01g91baWMHYtdDtxNZu5DL5roy7PpSX4SwWkU
	 QT3/Tdf1MRwtzmFRQbneA/muCAwlqbbkKgWcvARYC2KkvSNCtZTIIt6SPC43QW2xC1VXu
	 +5U0L7KlZWP2wecWXzLAObT783aZMioKasfXBZ8pCT+K194BWyokOASlHqo/WcoXwHHWV
	 JWZlu3UkG2Y+2Y3BRSgs7c5uBQQWt9QjAf9mQTrGHjItbOQvVGmkOGhR3VC5Ia5Sp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cdGcHJNj;
	arc=none smtp.remote-ip=74.125.82.99
Received: from mail-dl1-f99.google.com (mail-dl1-f99.google.com [74.125.82.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A2A606A334
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A2A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cdGcHJNj
Received: by mail-dl1-f99.google.com with SMTP id a92af1059eb24-1a3c08d6928so21770306c88.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289299; x=1796894099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=bN5tcXh+HK/TtUwlSZ1nVDNL9dAidSORRsL/u92ZLex/M/+9dL5HRdhI1zGNSX5iGW
         xfY9lpvnnkz9BU3kVcAqTooXVBfPLMcWjvxkamW1dw7Fsx34UI986MqrzlGPDW/htxYk
         mtMPVYUeD2HIqe9RlZpvvxPcoaPGgtsVwUoYgDq8fhLqVlIxnaNfbYw7mYuRHuhgvpBB
         7dCn8rENaFRakdHo6Bxd1EvgrN//wbLWPufnXlXnEEj3TXGdOhPT6UTBjUlsozvmRUZa
         DTaEtN5eVDDfu6LbamDo8VhxBD3bxYhgXM2iidjDtmrFm2VQPdOa459fankHPlQVsnar
         CAwg==
X-Forwarded-Encrypted: i=1; AL+hErHNOpK36AgNFwULBbhjOP0vYe/SzkXXpYVzZ4bW8XsMq1lEdQAZ4RE52gFS4dIlsrB4pey7rOgSHJo=@lists.linux.dev
X-Gm-Message-State: APuU4Z8wdPUgZIoQ1KtnwicoSM6bPIXF9FPPMEH3RamT4lgrytdAUSzQ
	l2h+blNBXOcPFIl5fdYhhKQWhS+40jw4U5rTwpYhcX5duOXpaNfCiDmwq36WSdT7vOmYE47G750
	bGKOT28zxKi/ngwI54BWup+OSzpHThXDnLkGbtMnpX2RckmHz21mx2MluyZkljMMJvgFevJw/7G
	mUYQra4LuTtCgxWgzYljwDGxuNPhjOpeFd+1SZQx4I3d0B1LJAMOlrDbER9tZVQtGnOZp7JtunM
	7CVVz982+u64NID915Bvw==
X-Gm-Gg: AZFdTZfU5rEOMvWzaJis5Nu3q8ACNOXBO1wmX48s7TlSZr4B/5/+pV0rX/XI5F+QNE/
	mHFPeEtw5Qqwm2iKe8Gyl50I7pT8NeNUSO2r782w05lEb5XEDRLAmTgft0bP4Fjj0FnA5AX3kjw
	LeDmd3oKn2rv1JTOKB5JWhSXx5pOynG3CzWGFDEJqJifVwPETaCL0Drrma9PbMz/0CV0Ps2MHP5
	sl5wxBRI3uLpTwLa55jiUmZYNrY5iuJoos2JdaRrS6Mc8PUGFek1Nl5lBfVM2bp3kl334GtNA42
	NCAzbJLR56wRzX432VCtv8X1CPhKS9RB/500Qpss4RKsiFF1WedbwFqyzeltszwDJR8UaxteJFU
	qXKlBZKRZw3EDRfWP8fH09CdFMeg03VavR59e9HHilAniNz5iEIAHZDHVFsq7fXldBMD94GuuWM
	EOltQsTNw55h2NsDPTVWB2J9WhqxbKFDjGeIjPeW4=
X-Received: by 2002:a05:7301:6908:b0:381:1926:dba3 with SMTP id 5a478bee46e88-3856983c0ccmr35398159eec.0.1796289298762;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38567fa0a44sm6832879eec.28.2026.12.03.01.14.57
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3e7ba879so262699661cf.2
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289297; x=1796894097; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=cdGcHJNjh6q6M6CWYU5pbRy1WUXoeVqH92XDtYlBlOKNOw/JJbCHCALTrkHQWd3Rkn
         nWVGVvZo0+e5An6isy3N/uLenO2hoGv6/5IGVPCcrkP6AkooLc9WW14OnnPitxE3I5AF
         WKVf76Ek7U14N+E2+imjltS0Lydd7JIJCTiGs=
X-Forwarded-Encrypted: i=1; AL+hErH8Sq6ETSIRPXnWgy7zBoyStJPH9AYqrwog8Of58BIkwStLpgvtjys2l7n06jCWE8JCIU0P8PuYOKY=@lists.linux.dev
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820494101cf.72.1796289297023;
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820493911cf.72.1796289296537;
        Thu, 03 Dec 2026 01:14:56 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 02/11] wifi: brcm80211: move d11.h to the shared include directory
Date: Thu,  3 Dec 2026 10:14:37 +0100
Message-ID: <20261203091446.3360602-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-3-ragulbaby@gmail.com>
References: <20261127061147.506129-3-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:32 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the header to brcm80211/include, where the other hardware
> definitions shared between the brcm80211 drivers live, and include it
> as <d11.h> in brcmsmac.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/mac80211_if.c  | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.c         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/stf.c          | 2 +-
>  .../net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h | 0
>  6 files changed, 5 insertions(+), 5 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h (100%)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
