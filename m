Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624738;
	b=lAAV5lSvVzOEtb9iKhpmC4beFWDdoS3MXk/KweU8bqHGcjHx+KGJlKF2nZM/Wg0UNtHU
	 Hg4TPLP9/egmqCxZHl83lBHkXOaraBOuiEr2OGo+IbZdeWZJXW4jkC6cqsy/54JXeVQDV
	 ugnF6iS8yPgq8gypZfnfl1+z/iZoe472zC7uxcfnEUo5XyF8G3Dle+9FCaUyrOrxfJ7f4
	 FCuMyCp9cWfeWq3DVFT5KhmFqxjcvTaowdYkwm1nx5btsY+NOzjY0gRrndvI6gG4VTxCJ
	 lL328B50BmvCUA8M4ECl0mm4EO2uROYvWer1db4rhrTjhxOE6h04fmC+5zwNRDMdCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624738;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
	b=LAn/bxanJN+hZZLgvU0Q66YUPCd7JJwM5IFFDOJfY1F0bHX36P1P3/bOMOmsac5df4bY
	 Rg1KrDXvVT2sn/D4iVPZKQMq5ThScO3b7phDBYmxAOEDK896ASkmeyPx8QhwnnHkYGm9u
	 qoJsk8IljhNoIMZGkpCaXSBtvkYO577HNjFgAJDS4YJonVNkb0yCT4tpEmKJBDbB2Js/j
	 DRddWvcgm7Q0q0lE+mZy+5NCQvT7oiZ3zqgSK+RMdeCQmCWXljV8UuH/QEPT9OMdH/Eyn
	 pDovqpUqXLMyV8mAlwbdX8Wxrp7ulGqiPFUwdwwdAan4auhUgX3nv4fOx0u1NvocwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QVjgoedZ;
	arc=none smtp.remote-ip=209.85.221.226
Received: from mail-vk1-f226.google.com (mail-vk1-f226.google.com [209.85.221.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B602A606A33D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B602A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QVjgoedZ
Received: by mail-vk1-f226.google.com with SMTP id 71dfb90a1353d-5f19b562441so1327417e0c.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624737; x=1798229537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=BjV9StXYmm03XQfmb0J/pPf5+zbHPYg8qNGfeWrI0Z8QEhKO58IdC3YKWSZjxzLZBR
         k8zRAbyqlQpuxxSt/fTgh5RHve4yCmiRdhcPqTnLrY53NVMwYFEnWIctTTovYcjU1DZJ
         jqPC790/dNOapAsjJnCPS7mvFTCfxq4HhIg1i2I783Ly438p70cuiReTbZKGzANKVOIq
         OvWrtXZIfEM6UqcLzSI3rnnEvbx1KKlWIFnEUXczqt+ihg0a+FYSeFNo5M9zIJYPDvcC
         9AK7xjPK+r5MIuMoBV320w/MoxMuTBIMNrmPhaSEo25LsdKHy5w78qATj9YdDQVWjEBb
         jl2g==
X-Forwarded-Encrypted: i=1; AL+hErEgRJWhcoXUfwJlXTnQhgGrGmdGP6WPy9v7HVRAmggrOeSLCBrJZfJwi131me+TXRkuRtZVjNokasc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+RqwbY4K42MhWES9XxS9iHTRNbNjvGsRjXeom2Op2ew8BbCel
	4Md09mxRR78EvB3EJMkhUqd1mPZXm0tA6Qq6X9uagMZcd6sGWVRcI7R7v1n43u5OHxsusEsxcvg
	c+q/bZffon/1SqL6bjCT3AKMcPjBlw2TV7lProO47Ibl8cXdWNg38bJgaKbLJ7mJcv/fTtTB62w
	YNUaQJf/f8M2PaWGn2bLd/HtkMA5zueWn5lbeT0xcYGJ1s8SvLqJYuBs2nm2lJ17xAKRPnJsTjm
	LmLpQr4iVlyJ7NKrZ+Dlw==
X-Gm-Gg: AZFdTZcaCNv+pXrRKWim3x5YrRumOAZwH9thPc+mHa9yCfZMJCSmaQ+r1kjUgjXkiCp
	ZAoKRFmPpjSwUfwTan3cu2JM3esz1RMQvL8G+CJTNomSyDkSLAdWfZ57NWNofSGHyWqFfJQfbOM
	mpBnJH9Ac3Clepji8/68Ot2mcEMTth0jKQ0wBaJVUmTnO5h2dMYCK81EzXNXJcMy2X5ePG043zR
	NqRldt4PCdfAjb/4tMiApq6oWY0fLkmaoqTZN+jOOpi30jNeoFv87ax4s0a6qCCavttwZ+2CbAD
	3SifT55W4xOieriafJpWyI3ml3f8TzzwsyY9J8G+h7xT7dnOvpu8Wyngs6B7g9MiH8Xvx6dcCE2
	oU33IgKwlSx6HZ+odHVxyi1sFrN9UOKEs5ZI4cflmFykn03LODc4nh1siwLEry7yEGsUC6BzLjg
	otIbKJuO3qMiyVnArA3O5j1z9d5Q5a45AD7zu/3D+pv/LKmexuTMA7
X-Received: by 2002:a05:6122:1827:b0:5f1:be80:7535 with SMTP id 71dfb90a1353d-5f1bfb6abebmr3797373e0c.16.1797624736644;
        Fri, 18 Dec 2026 12:12:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f1a1b1e2e3sm243447e0c.13.2026.12.18.12.12.16
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so398071285a.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624736; x=1798229536; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=QVjgoedZIxa1Uk2ZGxaadDGojo9m7mdtvm77UnCjn+LaZd685F1yefpkw9uVSmslt2
         jUmqqypO6VaTypQ2OcAgE7AwiGXLp1haYxF3XRU4VoOSAlZK2FWg5uEHAclN1DDJfP8S
         I90pRbUFum5ypSQUay9knHXphObjRnhRF87Sg=
X-Forwarded-Encrypted: i=1; AL+hErHmAXWaJlNORoIte1OJ7VXYZ/TYnCPyha4za/ieu2aKtfxGx+rb3a8YfJi4TuF3TyLTOBBHnDP/XvY=@lists.linux.dev
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216751785a.57.1797624735945;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216747085a.57.1797624735529;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm733075585a.33.2026.12.18.12.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: avoid WARN on unexpected PNO result metadata
Date: Fri, 18 Dec 2026 21:12:12 +0100
Message-ID: <20261218201212.2234198-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
References: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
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

On Sun, 06 Dec 2026 00:49:39 +0800, YuanZhe Liu wrote:
> Handle these cases the way other invalid firmware data is handled in this
> driver (see brcmf_inform_bss()): report a partial result through the scan
> debug channel and reject an unsupported result version with bphy_err()
> instead of warning.

[...]

> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 21 ++++++++++++++-----
>  1 file changed, 16 insertions(+), 5 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
