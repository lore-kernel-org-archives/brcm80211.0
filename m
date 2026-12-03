Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289301;
	b=yy0IuIhWeJYjNB/VrcosBmef8OJm0RhQZBMPY9cPVRgwrpqArV2KrPw/2swmftoClsM8
	 EgLZWMs5tDAvBbrl+IOggU0ZYx4nn787aVROIXP1IevLZQN7Ht8HAjm2VtZMw46TBcJf0
	 MXsW4ZbLmfmouu8YcsuMxzL81yIuKK7NdfUgA+ebrLmh2/Ko9RSAfeL924a+h8POwI7q4
	 Nkjo12HEKRrw0aCLSUsm5Wiz3quH1sMvjDIWYWRbvuvQVj6XaZ3e+kTX1OwvPtpxa9pyL
	 cg1mjV14Kt1q5f9AVkfNxBrK88xp5mbrQtfAhSxDxGY4+8SYN57/sA0T4NAZipMu3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289301;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
	b=jPByFzePf2LZ4Q6AmVNtsN1dHM+5ihW3XZ5SfVsiFZwzMshtPUU9qeGF4wBrkm5ZpKYp
	 NkBlRSIubxam7eOV8wR5QycvUbhKEqGqfOgV45Y2oT71G2geFltzrvBb4579v87w+Tdd5
	 ivpyRc6o1yFyhTP97uaX6Zb0H0iGlhYj/nxuR3N2we6F47S9TOEX5+kvgGYC9bZ3xC7gI
	 z2adMizKazdod95wEa1Th/eEcZUuWSldFD+ymn+ApMeq4xjrq3iDEmQLhGO3Y/tURko63
	 b14hyg1+IAXaxcAmvQbVwxeNDqXkpAyFH7yQxUp9V10CHukCBUOdqzUQi+eQqiaKePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OP4iT3ey;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E543606A33C
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E543606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OP4iT3ey
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7994835a91.1
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289300; x=1796894100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=vvG6ELs0qu0FUPExZVxHoI8N1unr6O9rEDx8JVsCmmhyz4/K5M2BKPVlbuEQIiPBTi
         FkV+azcA953/nCgWsYp+3IctY5bqUA1I0PyAeRsnLJdlJN1G5WuEv9mQ0Or2RCRpabuA
         e2g/Xwq39LQv3S3c2jJMqSIKA6XkA54CFdHp+64LlO45ocS8At3gNydvIGvpHGdHftG4
         Jy+08dZOAvc+AvYHqNRNfsfEQrqJPVXiOAPM4kHFMUPQfblFP60uXBmLWGzYUC7P+55L
         RuqUtkraa/Jp2zV7CQ3mmGus64wIlsXO15CJ0aGfXC+XqyJbpk38SjRA9Mzcg/oBDetU
         CBvg==
X-Forwarded-Encrypted: i=1; AL+hErG8WO4tCvQsqT25Bq5GsVfiaQyFLmSeyd4HD4Cs1D8Hm01Xx2rB/OrfNOxMNushw7ZCQIUnOIgZFOY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8UekXNbv3LY2M35kWBXUpQYtyiYm85rVJa139zkd3JbTgcYWx3
	ZtoMCElYWr8ZOUETz53TT4upKhwDXsUPFZ8oOycJqXAkcPGZ/BWQRbbL0yxJyGGh8jlltZRM2Yl
	1txWERkqQVaSmEoILft9D4Un0PCdTou/ys/d2rKM9ux2q3FrBGQo45wO3EvujIsVPDWNVdaKeRZ
	xKyb2sUGvcJD33CbgvsOsFBRrwNeXesiGVWp34TtV8Ef82Bncv5dRZH5NXyO5YmML3i+hkBOXMP
	Z3yw8WpmfyzJwVfjQanEQ==
X-Gm-Gg: AZFdTZe1oqxsVbhun5YWk0B9MP0YfWH1w0zNRFoR+jmcWkgWtP1vOPqVVrywJmpqia1
	A3T7Lfq4hdytkJD5sv/UsXb8rxrO0SXPQeC1pO+4CBCTGosy2P+KlacS5mILCmsw2AfeaWH1FeP
	9yDdAPimZRVStSQydKtuBzT52jZ0k4CzdFW5o980mFe3zE1Tqo/lSRtP8UkLr+PhPvtfJv0prRv
	rBH1S02KrlpSsyuahvPmCGpm/i3iZC8SpbmimHCfiUwvfRnW64z/XZgTLn45P2RBdqCROWyg1GJ
	28V6W2JEfU+xgpzDG0+Y2qKMzA2EJoM8DNkVzyPb25n4nPCajnNoQ8AtNcds+yHTHlIadWPMymT
	rPZrdOx+CteS3+mt8iZhdjjZkSVpo6jvV1REluhSHyrRM5C/YEzsuSFfi8Ugp2w8jWaM7NOl76N
	1892KCNjnbfqDnc3iDREh6I5bOIpiH8jrM5LmzSGOR/w==
X-Received: by 2002:a17:90b:1802:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b41cb5009emr42753114a91.63.1796289300320;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72f63dcsm1510619a91.0.2026.12.03.01.14.59
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so279534926d6.3
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289299; x=1796894099; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=OP4iT3eyhDHuZtXPg7ZySOoWDsTV6T2wDZFTeLg5iCA/h2Jr3hXwQz4HJTySQsew58
         +pu4fAYx9oCOYG9WNob6V4OjXBy/ciHVDfd/W19n+CqJBud4X9f0QGnW2mcoSEhEoTHi
         HRDP+qGaAAkTinwyZdvS0eD+SN0LZvr4SNxNg=
X-Forwarded-Encrypted: i=1; AL+hErGW79HfEK7uYMLfKGdpWJVCQNievtJPXvm8TOmL4Zs3oj1zgrvRTyzSkq4O/Qd0uDfHzovZB41uPdI=@lists.linux.dev
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934631cf.70.1796289298971;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934411cf.70.1796289298614;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 03/11] wifi: brcmsmac: look up OFDM rates in rate.c
Date: Thu,  3 Dec 2026 10:14:38 +0100
Message-ID: <20261203091446.3360602-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-4-ragulbaby@gmail.com>
References: <20261127061147.506129-4-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:33 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the OFDM rate table next to its only user, ofdm_phy2mac_rate(),
> which leaves rate.c independent of the PHY code. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/phy/phy_cmn.c | 17 -----------------
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  2 --
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 19 +++++++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  7 -------
>  4 files changed, 19 insertions(+), 26 deletions(-)

[...]

> @@ -266,6 +266,25 @@ const struct brcms_c_rateset cck_rates = {
>  	  0x00, 0x00, 0x00, 0x00, 0x00}
>  };
>  
> +static const u8 ofdm_rate_lookup[] = {
> +
> +	BRCM_RATE_48M,
> +	BRCM_RATE_24M,
> +	BRCM_RATE_12M,
> +	BRCM_RATE_6M,
> +	BRCM_RATE_54M,
> +	BRCM_RATE_36M,
> +	BRCM_RATE_18M,
> +	BRCM_RATE_9M
> +};
> +
> +/* Convert encoded rate value in plcp header to numerical rates in 500 KHz
> + * increments */
> +static inline u8 ofdm_phy2mac_rate(u8 rlpt)
> +{
> +	return ofdm_rate_lookup[rlpt & 0x7];
> +}
> +
>  /* check if rateset is valid.
>   * if check_brate is true, rateset without a basic rate is considered NOT valid.
>   */

Now that this helper lives in a C file, please drop the explicit
inline and let the compiler decide. This resolves the reported
wifibot source_inline failure.

When fixed you may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
