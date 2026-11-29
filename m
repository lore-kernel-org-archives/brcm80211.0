Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966709;
	b=nMYBZnKA8uMBzBj5uGAA4N+fU+Q3fTbGqqVaukuX7T1WddVmGhrTk5e/n17kB14A7SiT
	 SWOTU6b0OdZJqEVnxX0deNSCfNHrxZFB55ChjsXD9jyUMoNBe92g48tIdr2ioG3e9+Sti
	 fMqU8asP9olgBtaIhWptfYRHtX3sKjPA0X7RI4ieQmpnJUFmOvqVOPjtCh+yddM8r5bSW
	 u6Sm4dYrQPBhmg6ran/rKY8ZXyM6A43Q7l8U807xMm7fslNYr7LJyY6Cc+Z91+2Yw9buR
	 TViRmMutJInyUV9jIo46mMfXreoIR6mTY6t/mWOgC6f4y02vP5PeKB/JEPAs84zuIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966709;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
	b=15FSqtK6mPMO4an0T1I5AplhZz9YnRqfEkgS2t2iUGabOWshwdLoqsEj0MdpHycuNv90
	 39qhQy6j96N/Enl4D8v+vyW2puC0WxxIg3jjpKR9/koyvdkdsrcoCMDQV/8ZjzXCGBjEh
	 u/Vzi+jYtvO1Ykm6INFDWpBn2h0mH05rH/7s8usj/tPqFTy9xHCSGwaF02uzos3nbaV1t
	 yWHc0JgG3gqbXyPiXm3r20AtRcuv29AO+yDyqIjXeIFDKt8gd10evRSC/9rxtyP6vlySY
	 s8l+ZUhbAzU1uI6MJ9XVQ4g5/JXdYiKudSnDtQnuKfteni/U0H4lCQQOKljuLuoawng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aw4UcJP9;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3782606A686
	for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 15:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3782606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aw4UcJP9
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1243127a91.2
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 07:38:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966708; x=1796571508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=EsxBbDD9Wiqa3HqSn4w4Kgd4f/N2q6te24cNs2Lb+UnZMIGBi9jMYmNsd/o8lOMYkj
         wnVBnkbNSZrcyNcR0lP386Z1EU/fp48IO7tcO9edx0IS4BIaNIPVZVq6Esu+eUr8ApfC
         5PEWvorCudJW6IrJpkk7OAyu8utXG4W0GQpri5hiptKJOuduDMlix9islyonmdYECVej
         BAhEfFST7WHJ8iXJZ5mWffbFUZ8JBLb9SJLp7mruD2zw1ozayBeJELWD4CSWjeD24R0j
         bSIruYATCNh+YhQZyQtEZviNrl76UmOjU3uPW117oSEKM7EFadFHFD3dGxSyi7/6Ks17
         Zs/w==
X-Forwarded-Encrypted: i=1; AL+hErF14v0V4pRrEDWFb3Nv5XDjxyZErKJvPtVxC+glXmiy9ohD0u6SL3WXwsKmFFU/13VZ02vNrFSBaYQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9xaeMaTl/0brfRcr4+dKnr8ij/N6R+4wWyu2DYVUqkEfKv+HEp
	Zq9VcOTOkZeZN8/S9LFRe84TUNX4+mAyvT3XG09aR7y3whUEqoqPyZ/Dv6ztvBCmFLKmZ9odYkF
	bHnJOmzo4+NHtiZNtaudJrnIankTHfu3VHqm2W1k/eXzy1sAdtVJbfaRMr91k7zjveFORrqDAF4
	fYlY0QuZL+cWyVZ/yOLOS83bdgBxnr4y1kR8EmLJAbwIZg1Fgrt0SjF/PQL3Tm/6SQzTelhrR4J
	3yf/89TIYZdVAW9efk4Fw==
X-Gm-Gg: AZFdTZd7+YlbnbJx9aCpF7cBA9fc2MNaGd5RZ0/x2rcB+aZmLlL4X4FmAk14IiPAWGC
	tZXBqRtKArC9hcZNEMA/JFumsVq+rOhVbUGEKVKhNh5cpYZIHdRIIxC76ioSsi9Nwqx8JqXZ21r
	6y413gHFDmGQEzqM+6x8c4KijnqGz0nEIjeK2XCsVzF00ChCqoMx1oyUdrrjtSAC9XH5jH1Il0t
	dzyJU8g8fRBVhKnpUISujQfKDRqUUH3dyY/gwaWNs23gyWUdspola9eK0qCqhdhdib2sGD7zoP8
	Afl9ctA0MmHZoMr8SNIrScAbdgMeuTRgfb7tLUoHyQAwpE+K2VcakcyM61j0A1Xq7hwct3fLiZ1
	184BEAUZWW+uc9PNCA8CrvSlZ/nDGYMY4zXoPCO0fvCaIaCc34OyKyXXQsj7Eq9MYGzYj80hr8z
	I3q761+hmoL9RqONAKJ6VR6Vrh4bo0FST4zE47MQR74A==
X-Received: by 2002:a17:90b:3843:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3b5029e144emr13600184a91.61.1795966707765;
        Sun, 29 Nov 2026 07:38:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41add899dsm20253049a91.3.2026.11.29.07.38.27
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92135a58c91so107965646d6.1
        for <brcm80211@lists.linux.dev>; Sun, 29 Nov 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966706; x=1796571506; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=aw4UcJP9fo23gdY42u0QEcrTM/am6ajgtjdJ2IZFXh8cyS+KVM9E8ycEXUlRPmg6DB
         d9VjzWOyKczCRT9HjXRghZKSezzxOu/T3bXLc6C+Ym8PEjUBz5A4fnUCeDmNu6y3FXPH
         fT3AzCs4ZJB3GwcHhXu7BCch3D2nQCUXctvuo=
X-Forwarded-Encrypted: i=1; AL+hErFcwwbyMfy8SaDp97wxpp3JcKSM1YFe1ZOM+Rvecv+SP9AD5BCwyI0Fb8lwv2Gty6fYLJaFYapLifY=@lists.linux.dev
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833396d6.5.1795966706694;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833146d6.5.1795966706352;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 5/6] wifi: brcmfmac: add vendor commands for AWDL
Date: Sun, 29 Nov 2026 16:38:19 +0100
Message-ID: <20261129153819.1017394-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-6-dev@deq.rocks>
References: <20261127124104.233236-6-dev@deq.rocks>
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

On Fri, 27 Nov 2026 13:41:03 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> AWDL election, peer discovery and services run in user space, the
> firmware carries the AWDL frames and data. Add vendor commands of the
> Broadcom OUI on the primary interface, described in vendor.h:

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 726 +++++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  64 +-
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   5 +-
>  .../broadcom/brcm80211/brcmfmac/feature.c     |   6 +
>  .../broadcom/brcm80211/brcmfmac/feature.h     |   5 +-
>  .../broadcom/brcm80211/brcmfmac/vendor.c      |  82 ++
>  .../broadcom/brcm80211/brcmfmac/vendor.h      |  97 +++
>  7 files changed, 959 insertions(+), 26 deletions(-)

[...]

> +static void brcmf_awdl_remove_work(struct work_struct *work)
> +{
> +	struct brcmf_awdl *awdl = container_of(work, struct brcmf_awdl,
> +					       remove_work);
> +	struct brcmf_pub *drvr = container_of(awdl, struct brcmf_pub, awdl);
> +	bool gone;
> +
> +	rtnl_lock();
> +	wiphy_lock(drvr->wiphy);
> +	/* After a STOP, a suspend or the detach there is nothing left */
> +	spin_lock(&awdl->lock);
> +	gone = awdl->ifp && awdl->fw_removed;
> +	spin_unlock(&awdl->lock);
> +	if (gone && !brcmf_awdl_del(drvr))
> +		brcmf_awdl_send_result(drvr, BRCMF_VNDR_EVTS_AWDL_STOPPED,
> +				       -ENOLINK, NULL);
> +	wiphy_unlock(drvr->wiphy);
> +	rtnl_unlock();
> +}

[...]

> +	if (awdl->op != BRCMF_AWDL_OP_NONE)
> +		return -EBUSY;
> +	if (!awdl->ifp)
> +		return -ENOENT;
> +
> +	spin_lock(&awdl->lock);
> +	awdl->op = BRCMF_AWDL_OP_STOP;
> +	spin_unlock(&awdl->lock);
> +	schedule_work(&awdl->ctrl_work);
> +	return 0;
> +}

After an unsolicited removal sets fw_removed and queues remove_work,
AWDL_STOP can still see ifp and queue ctrl_work. If remove_work gets the
locks first, it sends AWDL_STOPPED(-ENOLINK), then ctrl_work consumes the
accepted STOP and sends a second AWDL_STOPPED(-ENOENT).

The driver state remains safe here, and the two events can be viewed as the
unsolicited removal followed by the result of the accepted STOP. I leave it
to you as I do not know whether user space can handle duplicate STOPPED
events, or whether the pending STOP should be coalesced with the
unsolicited-removal work (have remove_work consume pending STOP).

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
