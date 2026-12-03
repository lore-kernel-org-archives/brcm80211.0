Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289304;
	b=jil6qJE5C6CExG/7y2mJ7rIh+hAqJAJbpnkWy57isVTPwCOpRn1nTEEX8rf2/bUJNDjC
	 KXx6KbQQpQVGRsEVAsQrB6D3LM+kH3HW21by6ME9/f3wUPo3r4DU3fEKISbk3WOuwLrZK
	 9kZzvmoUUe2pi3JBCx0BbBzgfZ+QwmtAQlDKOvxPqxuoY3tpo4eurZQTCJORbclPhdnW3
	 eTKrQVe2t9ko6UCumw250oO+BtmmALsEkWsQNxlyT/zRcb/K2rKqQXZR2D6r0HIuWTFx2
	 ziqO4ZOfuzlo/bBEgRu1mtlxAo2U/MIHOSSBZmLPg/3wjtnRbArfGf8iwtdPi1l8Muw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
	b=oo5lrdFYYYBdIB4cH920Nvn0MxwBpMDe93gcDTMeajD7RV8xuTVxsCmj6tgN307UVR/F
	 nS94pLDnQchFMU9EMknYCx25F/6ORu+OniLYbDS02MWebNKK8C1fuqmQg4iLTRR5TQ7EF
	 QWJrYl6BcDb8rk8ebTvtSeIGXwuNStM5ITR/8zltpjaIPV6KFvJ2XP4qnLW7XHE3Vusd6
	 fNS7ByIDLjxns22RqxmWqE2+96pXIrbNQjxD8UsOIRNNI614su/e7K+AjBNqukHa3OYpG
	 Rg2IihL+xBi1SbBRkZbhoUJ9X056ki+5nxvV+uTN6uQxHfvi1wVWskGtetir4c7FMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="A/mveZQl";
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08C1606A33C
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 09:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08C1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A/mveZQl
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-387486ad5abso279502eec.0
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289303; x=1796894103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=pRtABIAr5oviGVDYMPmLSAub+L/VkZO+OhJVlNdq24+OHR2lPTJ8/piQF5m+1efhiD
         PfWbfngH2bNiws1sYtK6ulXyrJ7YZNw18FmtsCy68YHJ+E5xav2PnbJ5LyTmrt6M+nKr
         dnUkdZh08gEMJqBJkTSAQJrjyj2GXE0JnuJaMy3QacIPVCM1WiWweCDTPe01bcUYvrrb
         DQLv+V6c0al+vL4stecr908uwMZN0+3r5xABC5uNATjDJvj8/2KCIfiT8UMuz88hTmHG
         d4WTVOvJCF92EfopR0DXzt4TR8mu0ZsslHK6Ur5KmTlu9Q40qnRoD4kJUg05jlxKpvNz
         v0mw==
X-Forwarded-Encrypted: i=1; AL+hErHwQq7VQQ57NrXNpUMkNfbp9xFR3PXA1aOlWZgZqivSrnBqoGU2Y194OZrQNl1Org2+KFXMHEwlwRs=@lists.linux.dev
X-Gm-Message-State: APuU4Z/k2GduIRjW0aB1TY9++e35hOwe+o4eabuQ3oZDyQpJoG+EVoM6
	lt2dHYx/mgKSz+mBOM19lKloPJ6Pkn0UBHgDRZ5fQtCEZZ2Fq9h2PoFZo1rBvJEoSfLqgPwy2T6
	BIh8tbetiETIAhFd3hwYnb3llMvMeiOirMDYM2qOmC1fLKzmTPqzazloddxEzGaXB40iCBEjqDq
	g6x85uZWkzcVjwAKFe1h4/iebKz9aF+N+Q9iE4lTi/leaO2t8AkLsYDUgm9t25IHRasR1tg82p9
	IKb2Isjfgeswrwy8/ueMg==
X-Gm-Gg: AZFdTZdZZXrEHE665oYle0BSaJYKdvCZYWc859lvZ+kqBGaRX8Eq/dml1b8F5gK4VOA
	hfrT+dVsD1VY6XmvamXGZi5JNsR1ObLDEgeaiC8nVXXrM7FezRS/ohagrKLko+mqABq6cdvgqOO
	/lxMmNMi4NGRuzxWn4zAyLY+CuAOAg8gQsUkjpt8lAEzkkn2Dznx/LWQ/DzXgVUc4Gd7CTMqV1d
	LRj6O12n2E9ybJwIW4kbAWkfsS9PxJgYQIgOTkA/lRJuHF2e7nUs20n2vorwthtVQ6Txr5fp2mM
	vpdPuruxvAEJhD/JmkniSI8UiGs9YW05fvQAVtKnabur4YyF7lrns+bJOoh+ZMq5BgZVcoSohbz
	HoqOgAtO8KgxIA8ltIv4xtY0CQQmP1sicnacUrvk9sFIkvfybhcjBTCb0uI6iQvM+nwDHi34old
	dWv1mxlD6+Spf24sfObpCMtGTOeQH1MIFs0zHxFtsIuA==
X-Received: by 2002:a05:7301:4298:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-3873b28275dmr2497484eec.9.1796289302741;
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385665f2112sm7172481eec.6.2026.12.03.01.15.02
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92109408212so79934526d6.1
        for <brcm80211@lists.linux.dev>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289301; x=1796894101; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=A/mveZQlyX+CNt0WPqh1DG2W1n38zswZQ8qeH+gxkC434t1JZZeTRmD7ev5038rZxa
         BahUX2ZmGE3qW3inWfA2wQXDrQ2IsR1TZ8n29ECCYnslQyzQZkTQN3gYw2YBDprnSKBy
         GRVjj3C8ghjpwJDxWLerHNoBYevdgBoZJ9I40=
X-Forwarded-Encrypted: i=1; AL+hErFTx/V83qR0pYd8eS6VCN3czxm7R39AqdCE1CxjpkZ9qa/Uil2JpMvTOA0xd1H383ThKQofWl0GCx8=@lists.linux.dev
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820941cf.51.1796289301079;
        Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820671cf.51.1796289300674;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 04/11] wifi: brcmsmac: give the rate tables and helpers a brcmu_ prefix
Date: Thu,  3 Dec 2026 10:14:39 +0100
Message-ID: <20261203091446.3360602-5-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-5-ragulbaby@gmail.com>
References: <20261127061147.506129-5-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:34 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Prepare rate.c for move to brcmutil, which exports them.
> Rename brcms_c_ to brcmu_.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 87 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 88 +++++++++----------
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 68 +++++++-------
>  3 files changed, 121 insertions(+), 122 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
