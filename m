Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624742;
	b=zoYqAw+apUSv+TAxc1gpzNF91+eKlYQSQ/FOODXZHVi+rDA+Fmn3rNn5qJjb1vEebrXI
	 6LXamzd5w6wglQ3kQxId6GkrXjQua2uCwfnG9TbOd+15Cew9+6CdzpsE1FYQWRakGRGIQ
	 CpVGvTUMj06DM9JqsQjiO+EQvkYWHdwT1/tVaWOhIQzVmkocpmAGDhoCpPLvNYbvaYWwl
	 2ym2mqUWrs2dqil77zFzN4ObGONuXTv7Pa2zTM+vnJo91zVWje/dqTF5uYB2/iTVfNqRg
	 ULsC5jHD4cnI9qc8rkDCC8p7O/UmRaAZUNusgZ4Z0rmPo8WF1T1x46dBupBMfBc6NQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624742;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
	b=HMDHWG3FX2c06OK0jaC82NlpYlep3Vb0isulSX7+/YiW1+jqoUv4baFGXMbH8wsvdaKW
	 F7RHa86C5IgXOnrSh97QIk7xaWSICvG22NDKFy+P/9aF+n75/HKjaN+a68Yi2I3rCx39+
	 sQ/zQmaPAgUufp9hVInDZkGzuGVKI20OUIC2qH9eXVL7Riysnrz9VfUmm0BVqLmdQCAQQ
	 GeqxCbR66cveMo/x+o04VchDzBgMydFH/QCNRN+JAzno1IobRkY4YFnN9S3WeqlBTByUM
	 Q3Le1/o5kSQlvKexCSCHqlyb38G40JxubSOCVCvxPIdkOvbxmswqLNZQa7z4YcYcEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=URT+wEMU;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5996606A332
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5996606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=URT+wEMU
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f045b921caso13432235ad.3
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624741; x=1798229541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
        b=0OckUGs5Gfnkto+d4Ox2HXHXhIz/mxG3U20rXW4kUAhzY+pBnZPJHgxts3sPHWHKeP
         ibJyEz/G7is+LNBZltxB84R6d5WZlgMveGECbNA6k8voQQRbyofN8yBsC7d5UDc/hQ1x
         nhngOZAkPEfXDVB7lUjGz2In8vg+P/RB6jGonzFF9d3y5eKLJkSsZYcMFnd/7Ptnv7CD
         SDU51SU0XrbxRYy5IfiWV8q2v6/SODmamvsjKoz3WXARH6HOWNvSkyddFXImJlfm+CkP
         SJozTJ0gczO7NC0pvyriVjtFfWqF2HFA/vnSrxDU4F3Zo5ZQVohFcX87iShcfj3geCzI
         wXkw==
X-Forwarded-Encrypted: i=1; AL+hErGk111Y1C8aSmD8sydCKBm/eOcQAsOq6vjPrzd14heQXCQOT0JTSqXVcfAiQKBmJNPeeJwOBzDL558=@lists.linux.dev
X-Gm-Message-State: AB4q+uHAhLixaRnncOAoHTnD19phKDNCuMK379FI1mub2iaz592clIjc
	dm0cN+gp9mQ+btDzE8UFovxmzd3uJDOQDbezkarG8DSLdLU39Ytxx/lXOk8kNcNkVZ+nBoqdn1Q
	E/rTJGAa1mZ2uZTTO+tCIMFpyN9Kp2OsmJDSVzZKv9I78c9jV9l3IMr77KUmDg201juwL4Om+El
	XRKP3w7y8cRn4jPCKc9dt0bZLbTSdmHWfIRJXdRhjUkjfogp32Vs/swLBwCi01QoymvACjWPq2Y
	JYkXqaNaLVCfzCFGoDuyA==
X-Gm-Gg: AZFdTZc8tBaQVyuN2gJTTDnI56fs9iCon379ON1Q6rMMzRyZcv9T/3HBjnYPjimjf+6
	+w6FaOUJFLLjYpFTSg0Vd8jNsMEow/ur6MqDSdZVbbq35dDjuUwNfNWh6C1d8FZQwj5lsPVODmR
	bAsYE19/l0GLbM1Ev5JwR3geA3BhOgzE034jz8V8xe1C9GNmWSJUw3Nfaa/M1kW87gKkXUgiPM9
	Ku1lkgxH6iAF/exd/CWIp6qCEecQo/LRh9VfRSipc/bHELOEauCbuZnvC+q4zk+0+qWhgenMOQh
	6UjNRl5u+0bZq2HWXp/zamHHEMQY34IbrVwocDksa2gcwicomn4fIfEyaFIZgjV6e0f6uSju+sK
	SC453HtOWTe4Z5Y6PGvCiGqV6v+9k+v8id/Zu7I0ZkZhNNKcJESI+nf2YIQ4SLwttri6rQG1Yu/
	6kfO4exl73uh/4TviTJ5PQWH7uzMY5oP1Ggaxa4RxaZDLtg6lefb26
X-Received: by 2002:a17:903:2305:b0:2f4:34aa:c07d with SMTP id d9443c01a7336-2f548ed4778mr63521765ad.16.1797624740947;
        Fri, 18 Dec 2026 12:12:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509cc9f4csm5825755ad.51.2026.12.18.12.12.20
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so514076485a.1
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624739; x=1798229539; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
        b=URT+wEMUlebQTanp1Ov6LnJpiTdIcdYtUZoZmvudgTCkfG8NU127BUSvcMj/9iwd0e
         eiQcxQEU2Es94/1pTm97E4W045WoX1ZEiejlfXs480kALASnazp3Rtqug8QIeF2r+Dub
         iRqjakorMz77lRo89mHrXvUpS2jpqFI8vLADQ=
X-Forwarded-Encrypted: i=1; AL+hErG1ZkYNJtb4mYKQcqw4mEzyusV2dou5sHnzP2lGYZhMWYcq7iYPUsJ+MIAC2x65di658/OR+hsZgKM=@lists.linux.dev
X-Received: by 2002:a05:620a:a813:b0:94c:901c:85cc with SMTP id af79cd13be357-94f11c0e439mr975659685a.30.1797624739489;
        Fri, 18 Dec 2026 12:12:19 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:901c:85cc with SMTP id af79cd13be357-94f11c0e439mr975655385a.30.1797624738969;
        Fri, 18 Dec 2026 12:12:18 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8c53asm735119885a.32.2026.12.18.12.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:18 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless 1/2] wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
Date: Fri, 18 Dec 2026 21:12:16 +0100
Message-ID: <20261218201216.2236228-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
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

On Tue, 01 Dec 2026 17:12:14 +0800, Maoyi Xie wrote:
> 16-bit length. Sum the descriptor lengths in a uint and reject a longer
> chain.
>
> Fixes: a413e39a3857 ("brcmfmac: fix brcmf_sdcard_recv_chain() for host without sg support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
