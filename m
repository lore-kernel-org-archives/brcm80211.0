Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858187;
	b=RH6lk+ylhKb0e63PkkoMPxg/t745Tt+J52S2PasYSdOmi6tVAeKBsVWIvnlAqCz1v2Lj
	 +3ddP0YK1yyDBtPRNsO9UkT2WJl4+Lj0v04FX4n/PfEwiaa2cffofIt8oxWQ30nwN79A8
	 iqen5V0FuJApFO9xP3yGubuyByW5B8uAux8GE31Htm7oIG9mLbAqBTY085A30Qc/youRm
	 GGlzmIEi4QUd4sn8K8TfoIfYU4mt0EcVWJ3A3gMEu8n0rJoSgS1E2rwMb8EC2O9zyDRbU
	 DNWX75v8+xUQGOHmQ/DPjwYCDSBp6QlrOzVIzhgQi8VcYqvIwp0L6pPLVSvvAc4LTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858187;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
	b=Qu0tBtMzTHzHRSgALPlJQIPzXFcKpoDnGZIma0Vq5aUKivIbm/0jnTjuQaofrDNovlKo
	 9zqJrb4zE+gEXV+9foVituIL/GaeMxq6/VeUhToAJ81fc/DgTrAVEAdgVsmgfV26abOCo
	 juuNamU6Ox7bacTRe7jwJ9DFJgv71Rwzrci/2zCGdcjTj9EsEKbtLntqGA2zqOJNwydAK
	 523TO+85saKEbhqYJFR4U+gLHwGTYzbphe/d/zih0T7YADQZnpTHwCU7lFlhBEzFASEx9
	 MWvuROEDI8fb+jOXdKStVGnnQeQ1L6F12c4hUggAmczzgLJEDQMrnOVE70HI02sXFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Tg3lrbL5;
	arc=none smtp.remote-ip=74.125.224.97
Received: from mail-yx1-f97.google.com (mail-yx1-f97.google.com [74.125.224.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC56B606A31A
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 13:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC56B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Tg3lrbL5
Received: by mail-yx1-f97.google.com with SMTP id 956f58d0204a3-681efff34e1so953275d50.3
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 05:03:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858185; x=1798462985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
        b=048GIoEvqgkKrmXbq8LqlHwsVke229YwE4hsean4pUXgh5vOz8iEf+M6iNkTw/7UKG
         3z29upXcQK1VUfHZhZJknG2poWYTsugXGe+40jhjCQ+vi/zO4V2F6bgDSYdSTMNxq6s4
         Ef0Whc1Jp9Skpwctrlxy9ITGqvXlkQftcTKLZIOLh/owQz2RgtPLaOVmxDk2sMxw+RcJ
         eCJuacrXoSnvD/lK7rtyEqNo3tyhYIRdlEEZxEkXCaLADZ/b1RdsYeSknGL+QlMHcO4H
         BP9ghpLbmTIkM1BKtYlKJGbnoEn5uNcqg7xK3IclJm/atKgmRmpRmVaigXZaX96M2hwO
         vOOg==
X-Forwarded-Encrypted: i=1; AL+hErGOYBU+Po/69n1TuS4scoLWQqMPkJ5g5nEuuX2Z+TZLvI16erlSYyJT2tDl0pp/HCH6oXvWtk6lHBo=@lists.linux.dev
X-Gm-Message-State: AB4q+uENfeKdQqOfZ74gKjv/IsXq1nKQhPZqmPZvc+fMYbGx5LwPvOwn
	/xYypljDMRKICsugBLTDZi08HIyZgjJwEx9OwHei9uWhtSeB6B6PbqL9c7wI/+hRyEyVBQovTRA
	T8dJsAfFssbxVw9/tyatIjHpD3J3p5RzNsNeqE83lmVxNGLvEyfXZfDWV5fL0T1AQ2zZtW17sIA
	PkLSszLH7mQ3AZSFF4cp8bHW0+1Zg6amb5WPHo8jFHFQtjaeMbwIBM5Yco7gOXBbHlMfTWTIsSk
	H2xIdQKQrjju2oE7RLY8A==
X-Gm-Gg: AZFdTZcsiirR9K6Qz6hQO7uMz8W6Rzx7g8E4Wjv4/uo0aseAcimCgWi8RzPjLgwwS6l
	pddg0/U5jhMpKmVImaV+0wsBSoN7Lf3s2okWM5Mjp89A6+xz0QDKMrUIiU+x+qb+kcOaGPRZzjP
	NAioaHKxuv8VhEZn9gqkfuY90zAkKY50s/gq/ZeXJfyCrPCzGTHOMA65Op5kThM3oUQIxBSI1Fv
	NCrE6rFJw4YYnGZBqZTgtkCH1GnSmW5lFCZpCRPg4tz5q+CVVtRz2Swz+X7mUItPKXUcQoMnHLT
	d4zS6YREP81oFlJgCdQ3/5KQC4ra96+GJ4Jtc3ejIdz2FAWmh/CHoC6V+GzKzX6Uz+JxE2bN8uA
	TgNn9mDFgnZa8ZJJ5pZKHWjXsnnFDvm8j9yJ7JJhMQZ+I1IQIhsDKIg1xF48TRUs+/5YilDaL+0
	iRNJKuh8X4jqMI7XI8IfFplg+ESsi++fsYnlFLMlXOgaMUabKzww==
X-Received: by 2002:a05:690e:4796:20b0:681:fb9d:870f with SMTP id 956f58d0204a3-681fb9d8bc3mr481118d50.26.1797858184684;
        Mon, 21 Dec 2026 05:03:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5607bac7d98sm693311cf.33.2026.12.21.05.03.03
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so701877185a.0
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 05:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797858183; x=1798462983; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
        b=Tg3lrbL5YRTrbRneX8UxKXQz0NJg3kzkI9swpu/WkK9qOI1hE+J5OE+MqXwZx4THB/
         TldsL6XDJIeZ7NlwLiKBHXfBVzHETc3c913ngjruwRo0JfDh9cewVzZRzKsJ7qMfeLsu
         OdLJROhyO+xsKSKLQhe3eZpV/0S+RUwASgg/w=
X-Forwarded-Encrypted: i=1; AL+hErEqbl1z0m0xRPC++OrZbR3JkGJXEvfA+1Iv+bf48gskgwZGD8n7Hqp6OFg3TC1WJl+DUT9R37pVLLI=@lists.linux.dev
X-Received: by 2002:a05:620a:298d:b0:94b:e58b:f89a with SMTP id af79cd13be357-951d9cb416dmr1252263885a.1.1797858182508;
        Mon, 21 Dec 2026 05:03:02 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94b:e58b:f89a with SMTP id af79cd13be357-951d9cb416dmr1252256585a.1.1797858181852;
        Mon, 21 Dec 2026 05:03:01 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm541867885a.3.2026.12.21.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:03:01 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Collin Rose <collinr@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless v2] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Mon, 21 Dec 2026 14:02:57 +0100
Message-ID: <20261221130257.1496714-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218212621.42563-1-collinr@gmail.com>
References: <20261218212621.42563-1-collinr@gmail.com>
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

On Fri, 18 Dec 2026 16:26:21 -0500, Collin Rose wrote:
> Firmware that predates the interface_create iovar, for example BCM43602
> firmware 7.35.177.56 found on bcm53xx routers, cannot answer the version
> query that brcmf_cfg80211_request_ap_if() sends after interface_create
> v1 and v2 have failed:
>
>   brcmfmac: failed to create interface(v1), err=-52
>   brcmfmac: failed to create interface(v2), err=-52
>   brcmfmac: fail to get supported version, err=-52
>
> The function then returns -EOPNOTSUPP and never reaches the bsscfg:ssid
> code a few lines below, which is how this firmware creates an additional
> AP BSS. Before commit 1562bdef9251 ("brcmfmac: Fix AP interface delete
> issue"), that was the only method used, so adding a second AP worked.

[...]

> Fixes: 1562bdef9251 ("brcmfmac: Fix AP interface delete issue")
> Cc: stable@vger.kernel.org
> Signed-off-by: Collin Rose <collinr@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
