Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624713;
	b=I8iMyI06+gzfzc7Ehb9s2WIuR7LIrpi79eb492mRpEIDv4/DxMMYhRf8wrPearbtJLjw
	 03EI/CJuEa0rckfL6TJScvTnAOmwxWSQCudCxbil5hfoM0HFNsImqoGte5P2p/KkbCZBU
	 z/e1wWNy0IVn5IZnKus3Fr1xPX2oPnM3owBkC0g+IV8LXAW486JK67WMjGmOS13jip3Hs
	 aDTxo0t5F/dBEqOcg/1VbC1YRqX5yl++oWx1/Qp45pBoRb7qz5PTBnkMYKfC/IThU6RM+
	 nGY3VC4EKTZ6oOMDF8u2/ihlllTExqLIPuSh6lRXvYHp6TGNJrLoBH0q9HV/+kN3Lkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624713;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
	b=jNWfhwOSdqfO546HDlb0G4zsUrwaUCqtvJL7otwVIuUyFmKqVj0DBXRwHPaJNeQAnLpB
	 w6eR0PemKc2kM704nDoMkUfs75ol/R/nlF1yY2CGSuLRez0xNJeG+CPBv5yxkXWKvuNtx
	 lCTN/LnhFPrPdLev6vl93fs0DN+JRmOqCGUoc+G0/LbSYTyA5nawzIbshkzKfALYLKAvD
	 DDYle8+7iAO/8mmHUm7pnYOfsKkkHjNK6a+ejj/pQDzNLz7OOOX6f1Q6KNSdrvKAX04ko
	 aBJlUEoVxUuU8q/AEF7K7bOPzN26jLVgSV9eC+BZhCtbdugOvFxH9SRQcpU05qv/jbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GPdooO5u;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1917606A32D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 20:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1917606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GPdooO5u
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-5365d725440so20311981cf.0
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:11:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624711; x=1798229511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
        b=s7Npo8shqDXNY3uLIXGhevfI7T//wkH+ML4sjyRKPsDHEXRW8TL4FemUZxnE6oPsOA
         2HqA01s8AqHQ4C1lHbWvecHs6KQ459OKJ/OyLynn9kppUdA3qU8uHhpzqnh2DtNPqpDj
         3zYwW2Xcec5T4TnDzbLNr73VgfQ9GG8YS9Csl4Wh6wRy+lZQTJQeV3ln8Omq9hi/fgcx
         CUkWmUXVHj3l7BDBRdFpLRwg/SBRaQiu0WlOjrF2vV9rSbWsJpvNx3iYm9kYR82JmGaE
         vzP2wOdrY4t25gyTUpd8L2VIBtNNvNfAHSbPT1skrJ/cg1EdjfmQVVEhCX7IdCyBRJsb
         O/xg==
X-Forwarded-Encrypted: i=1; AL+hErFO9DzMbM29vKH9X9yZz7ulN5XmG4HrRBORx1Mqa/uQQr/jGyt17FNgJXJpfjK40g5hCb1+hQEAjAU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQZQDvj39rPL2gSIa3K3//yZgsWCEo9/pXo3EDk8quSNZ6Tp70
	+dIUEnJtY86EvTgzctv9igr42hx43Aub4w2aWq23RviZliIwaXTKYveAuN+5d8JfqrFFJwyJmE4
	QNovRUneS8v71A8+IWhA0qvnpXZ8MEL2lE1wE6EUeiLfT5KEvzuJDYR15zw3qNW1mDgGcQ75nCQ
	ntWUwW45KNqj8PBYNwioJQpBkiSd3vlfsEWbkIegus8Wcar2wMjsIhIYHV/jqPuyR5W2LoERZa/
	LSUaLgOWt7Un1hCBXcxyA==
X-Gm-Gg: AZFdTZceRQp0MpXQfzFEmQng/kFBbOqnkeyTpU7GZ1wV8bQsAey/21+eXyITEDBJNYD
	ccl+sTo3xHJRJ1O54/DSIscyzwhwFyg+sCz1RCE2QMKPtb2tZNNVRtfseZ5WLHizx0R28P88+fC
	oHhXRiGTTHJUjftOf2po35aJhqMCE6C9lxA6ZMsY2568cJwYzXl1CQbyxfT0UWUg4RcLFt/tZZu
	m/6QahrNn1chnT1uhgFx3Z2ADSucPFa6rXTLL0yr5P0OYArLfLYWHCv52CLGykjVY1LuKNEV/HG
	sM1SzeUz5Uf7WVC4bhtcBFlnC1J50cKLE5cr6VXy8m2qtPHpZOfIB2teoHTiHjHENIStW20uGBh
	JaYtTU2fnWSBYEOouYH+90MiplxXUUMaL6AzZ2givqhZ6Pcsio1Pu9ZGu/Qz+GnZ2LVovqiq73o
	HXDAvR7Zgky9YG/Q6NhIbDsojlfWT5Xo2WeWV4NpIzfQccPZ5S+B21
X-Received: by 2002:a05:622a:1aa6:b0:560:1f2f:d190 with SMTP id d75a77b69052e-56050a11b01mr123088431cf.18.1797624711369;
        Fri, 18 Dec 2026 12:11:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-56052e53d8csm544551cf.50.2026.12.18.12.11.50
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:11:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91256a7b7b3so31835876d6.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 12:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624710; x=1798229510; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
        b=GPdooO5uqZnrUi10LE1m1rUwO+utuaqoPSU2pzcvDZNatPMF09g/Q5vOGjWxkTDCZH
         Xt90vz7y2qRLEtANsPkQmcnx/wEHB8sxY3HWHCc3UHe3IqKtE5rIB9VQY/MwXvT2U5DZ
         b1YGxmCkBZVhUdd8KUO6F8R3Z64gipgR/kAmQ=
X-Forwarded-Encrypted: i=1; AL+hErHY7TUAqTaTQvSs7FhVuyzt19D2DwI5Hf+rGWHcLTqCWmvCGG78jsT2JC+w4DueS0X/Lo6Rm8XB3XE=@lists.linux.dev
X-Received: by 2002:a05:6214:5296:b0:921:7f60:d54f with SMTP id 6a1803df08f44-924533670a0mr115707376d6.25.1797624709689;
        Fri, 18 Dec 2026 12:11:49 -0800 (PST)
X-Received: by 2002:a05:6214:5296:b0:921:7f60:d54f with SMTP id 6a1803df08f44-924533670a0mr115706776d6.25.1797624709125;
        Fri, 18 Dec 2026 12:11:49 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm76259146d6.3.2026.12.18.12.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:11:48 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: fix allmulti fallback when mcast_list is rejected
Date: Fri, 18 Dec 2026 21:11:45 +0100
Message-ID: <20261218201145.2228615-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127150422.64483-1-tkdkei@outlook.jp>
References: <20261127150422.64483-1-tkdkei@outlook.jp>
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

On Fri, 27 Nov 2026 15:04:26 +0000, Keisuke Tsukuda wrote:
> Keep the original count for the fallback decision. A rejected empty
> list still leaves allmulti unchanged.

[...]

> Fixes: cf2b448852ab ("staging: brcm80211: add fullmac driver")
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

This is a long-standing issue rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
