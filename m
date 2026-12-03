Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289295;
	b=bZuSul6N2CSRwolqwQ8NsYo0p/AdwEXSaUBcKbYlF4pPf1MquuODQ3B7//SwKcC0ZFob
	 qg37LIc682e3xaAM9dK6DxO64rPzKIUTpiV+3lIqha7XjAYec+18pMF3xVJcxLRMsgMvc
	 S69P3evIVr/rZHVhV26E85aCN99PowTsEjhtxZxn1+7ilWU+wqpPxdlEqw4ggW3ly4COB
	 fi4KyrutHyCp7DcvTYHq42I44q8MtknccriSdHLjYGJ2W+zmcOl2gMhz2CW1ei/Cz9H6N
	 I2pnjRKWRr3iVhMg7EmOVm2TQWSI+PKL/JUh6/H3kkggM7Z9hFD6UyKyJazvGkO71jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289295;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
	b=EWuDtNqDbN4WF/EAHgOUeREUECrEUJia1wvNRx2Fine1Pgf6YggUl0hLOGgNm0Jt3BZh
	 24xVOeZ1IX+2idC1cg6F96T7st5DI9QYaM2Xq6FHHFX1oYWxPBzEHL2M1EmbV/3iKpKjN
	 Z8j16+2u2LQ5gjdyAdnryEVUjybSoIdU7YRvviuyozkhqCedSJiH/R6dj94dS8zoxKcVx
	 ZY/MXzWcZLVm2DgBcH8d5SjSOvJsdsnV68JMIZnHy9U7XoVfCAMVIW70UpTAZDQJ3nU29
	 SszWmF86C6Ur3IgN87WTyJQGN5kvCgseRa3TYAaeZGmGbLqypVxJ0YMwSqTCXbleExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a62Q3loW;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94384606A335
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94384606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a62Q3loW
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38431138772so19134310eec.1
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289294; x=1796894094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
        b=PRj88K8ruIRYzTbF/If7KdIGyqwGzQnkWgbKSXCkOuN3EUaeGFt4weSt6mjRFmRWAS
         0RcmEh4HIE6KN2DPS2wdVGCF8UKWTa37iN2tc8xeBvnvTBRfXUEaL1LeFCDbvcn9U0fu
         WP/CsaHPTHjTyBeKPjS/uN6JGh0galk40iIg31a6mTSZVr7wF9CNw1y+/DZs/4FPQ+Gy
         Ux0+LLd+PbXxnGEgNlFHmnyjJz85qm3Lmbtn6LfUd5UOtQmUjLjpLVQPFVup6W1olgdG
         6tUJCSyxDZdCe8qsL1SBDWim7kB254zSg1/Zmb3XFfrQO2Ew7ghbiL1CBypB0U8rmuDi
         wA7w==
X-Forwarded-Encrypted: i=1; AL+hErEDu/rMq4XP4Mcgq5ugJdij0uB1Nzo/lkTdXymtJa8Nqe5/mII+8ekrq6AQBo4CGuZ7cpochnSgZo4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8VA0e5ctUTNZo8Jb3asc9Xtu3VN7EOpx8V/Zc8jz4bGILhC2VV
	ew8XBL+OggF8iqLJGskBjWSyOklvs6OHunaAWTAX2xe66h3JAOeCsfm2WyC3yXtoxAmx/sbmqnz
	xQE9a59AUN1Au8Dclk/0mVJPpcWCUQK/5amhAFa4MA0xgODNrVgtOSMjlKVNhais1putpC6lvx0
	b2ceFz7/bxZZVK9vNX833J2fCR2a7ocsGavqH/+AT9RWgJ/s2gQi5Jc0fITiO+6caBzSdtHzX7I
	x8KwASnSxA0WVQqcA9+AA==
X-Gm-Gg: AZFdTZcNJ/0S56CvdlB0OFjFp9K0/VfVOrkhURm3s+pjpm6q/3JxI/3bYXBTpSq80bj
	/dZI3KEctHE8iFmbacTPSkDcG2rF9t5AWOJp3Q4Ti6F8V4yoJUTp0oG0Y+zbGKy2ov9QrEG5+j0
	H73yIX3IZpZnm8MzNBkOO2csXnB298xj1OMyv/FU+/YrNgeP/vFPztXMm+mz0vWZpXmbfNa2JF/
	T2HpTSSDIE2Q8JKmdc3nOG3VYZeU5G1Yfa5DlxfdbOEEGugtV79PZrYzyXTcWRcYhzdUV5Wfi9S
	EtGVtL+kTsRxjx5TyBJKjHsM+mGTiKH8/hOL1nA1LQKXmASDB1WMjWUXRBl1oJrBQ/Pi33FUusH
	Ji5es2rZc3Oe1czT1WG3Saum4wqduj8lPCY5NnC7qzpn4nuz9pfJlJzIueluv83iuVugrptC4cQ
	9b5LfdWVpR+QE00Iw1xKi7s7Z9WoZfbsmy+ycOvoGPiA==
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr5248077eec.21.1796289293364;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385666e7f75sm7184134eec.4.2026.12.03.01.14.51
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-542fc61841eso267823181cf.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289291; x=1796894091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
        b=a62Q3loWK4hX9hT6SG8qzwrkqDHR7N13PYXErDWJEqtRzW8vpi508fJf48XMyEgmMQ
         j4UN/TNvo12W297lUsvEt/2f6MXC7ozdt1/i7UMv22t+w6/2uzSD1fLWvCQ2YGkKp1hB
         CbYO5jSBEaFdAeRWNDH3prwtH+2bt+/nUPlhY=
X-Forwarded-Encrypted: i=1; AL+hErHZ1KI90f5EYjHR9ly1Snm8gFUaXGqJwr9Yw1se2eg4SO9BaPI1VfAGw9R+9PlITJofpTTL3cDtDXw=@lists.linux.dev
X-Received: by 2002:a05:622b:1c7:10b0:55d:80af:ecbc with SMTP id d75a77b69052e-55d80aff067mr593444881cf.49.1796289290937;
        Thu, 03 Dec 2026 01:14:50 -0800 (PST)
X-Received: by 2002:a05:622b:1c7:10b0:55d:80af:ecbc with SMTP id d75a77b69052e-55d80aff067mr593444701cf.49.1796289290532;
        Thu, 03 Dec 2026 01:14:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: Re: [PATCH wireless-next v2 00/11] wifi: prepare shared code for brcmbmac
Date: Thu,  3 Dec 2026 10:14:35 +0100
Message-ID: <20261203091446.3360602-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-1-ragulbaby@gmail.com>
References: <20261127061147.506129-1-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:30 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> These patches move brcmsmac's d11 core definitions, its rate, PLCP,
> frame timing and RTS rate helpers, and its channel and rate tables to
> the shared brcm80211 directories, so that the brcmbmac driver for the
> BCM4323x USB adapters, sent separately, can share them instead of
> copying them:
>
> The last patch moves brcmfmac's USB bootloader definitions to a shared
> header.
>
> Apart from patch 5, these patches change no behaviour.
> Compile-tested only for brcmsmac and brcmfmac.

Thanks for combining the brcmsmac and brcmfmac preparation into one
series. That addresses my request on the original USB header patch.

There are still two functional changes in the series (as stated above
this involved patch 5, but also patch 10) that should be addressed.
Probably better to submit them separately as these are not related to
the other refactoring patches.

In the earlier discussion you and Ho Jie Feng confirmed that this work
was co-developed. As you submitted this series your SoB should be last
showing the chronological order, ie:

Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

should be:

Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>

Regards,
Arend
