Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774091;
	b=TPIVVG3I/vhvRNcyETMeA2N7UUEv2jcYPgJVvN1dwuWsUx7CZP4VZwMCZd+Ya+SGl67s
	 2tuCC0MCKnVak3oyfV1d/zd5js+OnGjjgudrKiJETJc5I2bV7sFR4UyWgydUtDeYZWI/h
	 4sybL8vfA0FmGZdRNuH9Ttr1hsrZRvusRH7A/cY3dCABO46TCnwq5lduixVIKD6WYXCL8
	 B9tHoa0QZwXhDhAYiUPEHnuvI/ivzglr2l9e3A6jCbwrSKZiCnPbwKcisIohs/hRxdPjO
	 7pI7xq4oMqlGqJhRdbOd/11kw4kq8MZPMnJ5XV+wsNuLb11dm8jSzdgZDxjo7p3h4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774091;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
	b=Q1TB6AvzGh7FoAbFKBzO+0wCl2EgDO7QXXrHepYOdx5FzHuj4eFxDBfr9qf67DLnRlFu
	 7puJqnsm3hk/EaASSLmZzZMOM/XU2gAhWeoVf+e1cBNDUF8QWOnj0ZVTzb4OUA7S6EvUX
	 YxkQ0AnEqAxv9edTN55DMZobz+O3YE67Q5BvnQxNP5y2XpYitHwpmi8O4+dO4u5YM5g7h
	 zR4YZrNepi9kgV8vCDaP2u1rxmIYodgNHBg9NEHNR2PXDN8bUFdbdNlxK2VTaJfRvGlQf
	 LffPlKYRrwrNZUd0I2WqeGEaeolHe34oue/7WLEHkPL1ABg/kHLXc8jU1jBH53hOd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PzTviIGl;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E889D606A32F
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E889D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PzTviIGl
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f5675d6bc8so21207715ad.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774090; x=1798378890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=vw6G0AmX35992wKmwBYZHOujVMbS0QivfxY4SlTtru/37ZrlDPoKmIo6yctILEFkGD
         AhXauj86PGkLv7C1D+QVRUjrr87xjoJ0uYBwwyoyOU3biATsg5rrU1id+L0jshWhmcZ+
         DD8cx1yUMHNFrWQmT1o/mIk5HGhh5JnFNrWACstOw727TymLyDm7+bt6QQhPcqU63TiY
         7J04j4MQOI7U35Mqa6P8VnpYQMkASOe67+xuN2msr9uN7A5OsWiDZIzEE75vRnlnDF0q
         PSW9rtUN8f1a5FT3jNvB0qdQRt3aQOb7gnyAvXZs1ETlSG/iazzD92PeL+cLdQ8q7MOB
         X7Eg==
X-Forwarded-Encrypted: i=1; AL+hErE7b6Kbf6KBDdmADhbp1EceK2ttq35VRt5U6ZzC5T2wpSnLXiot/6SGZmd/SQmPwbd/FTwvtR2FeJM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEq1FT7CnW07nTwsL5tPuAXLQ6hvSRUZwP9VKUqqj9TKfawh4UL
	FCaWtmU0vG3P3zcSWAkrwzjKz1c7d4vmnMcB4iN/sXKrIirE6oEHthffkDh0vfziCfZE//kVg7Z
	Au+ofJRaRdlA0Yd1jwDmtLrGQ/xLb+ASMvhD6DpIay5j4eLD0bqVVjXdDYh4SxAb7K29lru/C6+
	CYMHuF/33h/7Y3o+0SPWFa1ypUJip2V1jLH6yeKra1EKemKN+dHmcYWxNoqqF7gbXu8jiMuVw+s
	Oxc54rC1ZHR/fKKDVoGYw==
X-Gm-Gg: AZFdTZc9oxd3IhmnRQi3tmKB3PMBWI7FU+Nq93wJfWIStMCh2J1X46Wv295BhwSWHqx
	wn7p/hLm60MHkfZWINdfzG3CDe7nt/+EPaplZ59GAUiOqjZxEM6nWj8Wpl6+lkAI0lDIN1t+o/W
	Ry372RWt1Y0Z5JHapJ3JVAV4FcGQ49v/WXoVrSLN522uaULIwi2v0t9GWKUX76OFBPpY+wPY1Wz
	JalZVxBCbmhKLqgZd7mRq+xcRuV8PTw16Gb2ieiRyS3SAZKyaQ6iduKv6NAN+61T7B+N3bOSdrq
	vjIUlfY/YyeR6u6eCYgtNUwp92+rCwS3f5Ucl/4Flhbvkejn9+aTc1EsYEZC5xFZNbWpcLws+CI
	gvK6VPxkCloUBcFktuAaTIpwdFiaYWyFw7LXUvjljHBAjyOHiJFSamTcOx070CJdM5zqgXB4X5V
	wEpsU1cJxdTtFxvBXZdyQzRBR1JdbK/tNIJcZp0nxL9kzCdTe43g==
X-Received: by 2002:a17:903:3d0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f590f09ed5mr34494455ad.54.1797774090281;
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a21b522sm1719875ad.46.2026.12.20.05.41.29
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so6438676eec.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774088; x=1798378888; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=PzTviIGlGrqsFZv1ZcGwuEUNOce589JGFXuHo9jnDoPplk7NpSzkx4wwweZVvNowuM
         7406D5t4ciQgjKiCKNEsjszJmMXITkKaVaR1TeHnbpCGRiOgTZ20KuQCwFUoMAaiKhTB
         0jdx3KlRK4OZCdcqtOuPu2jazE8Drzr5Rj9BU=
X-Forwarded-Encrypted: i=1; AL+hErGKUgSakNLWpGL1E9/3uzBueK+aWY6WLR4xQg/GITwid6pMl49HNIcOn/m13SAZ4W6fE+B7hGID9LA=@lists.linux.dev
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059429eec.3.1797774088318;
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059390eec.3.1797774087533;
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 2/4] wifi: brcmfmac: Advertise HE capabilities
Date: Sun, 20 Dec 2026 14:41:12 +0100
Message-ID: <20261220134112.1913270-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:18 +0000, Michael Reeves wrote:
> Advertise HE capabilities for the station interface type when firmware
> indicates HE support, deriving bandwidth and MCS capabilities from the
> firmware limits and spatial chain count.

[...]

> @@ -7508,14 +7508,128 @@ static void brcmf_update_vht_cap(struct ieee80211_supported_band *band,

[...]

> +static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
> +				struct ieee80211_sband_iftype_data *data,
> +				u32 bw_cap[], u32 nchain)
> +{
> +	struct ieee80211_sta_he_cap *he_cap = &data->he_cap;
> +	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
> +	struct ieee80211_he_mcs_nss_supp *mcs = &he_cap->he_mcs_nss_supp;
> +	__le16 mcs_map = brcmf_get_mcs_map(nchain,
> +					   IEEE80211_HE_MCS_SUPPORT_0_11);
> +	bool bw160 = bw_cap[band->band] & WLC_BW_160MHZ_BIT;
> +
> +	memset(data, 0, sizeof(*data));
> +	data->types_mask = BIT(NL80211_IFTYPE_STATION);
> +	he_cap->has_he = true;
> +
> +	elem->mac_cap_info[0] = IEEE80211_HE_MAC_CAP0_HTC_HE |
> +				IEEE80211_HE_MAC_CAP0_TWT_REQ |
> +				IEEE80211_HE_MAC_CAP0_TWT_RES;
> +	elem->mac_cap_info[1] = IEEE80211_HE_MAC_CAP1_TF_MAC_PAD_DUR_16US;
> +	elem->mac_cap_info[2] = IEEE80211_HE_MAC_CAP2_BSR |
> +				IEEE80211_HE_MAC_CAP2_BCAST_TWT;
> +	elem->mac_cap_info[3] = IEEE80211_HE_MAC_CAP3_OMI_CONTROL |
> +				IEEE80211_HE_MAC_CAP3_MAX_AMPDU_LEN_EXP_EXT_1 |
> +				IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
> +	elem->mac_cap_info[4] = IEEE80211_HE_MAC_CAP4_AMSDU_IN_AMPDU;
> +
> +	elem->phy_cap_info[0] |= brcmf_he_phy_cap0(band, bw_cap);
> +	if (band->band == NL80211_BAND_2GHZ) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
> +	} else if (bw160) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_160MHZ_HE_PPDU |
> +			IEEE80211_HE_PHY_CAP8_80MHZ_IN_160MHZ_HE_PPDU;
> +	}
> +	elem->phy_cap_info[1] = IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
> +	elem->phy_cap_info[2] = IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_FULL_MU_MIMO |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_PARTIAL_MU_MIMO;
> +	elem->phy_cap_info[3] = IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_QPSK |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_TX_NSS_2 |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
> +				IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER;
> +	elem->phy_cap_info[4] =
> +		IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_ABOVE_80MHZ_4 |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_8;
> +	elem->phy_cap_info[5] =
> +		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_BEAMFORMEE_NUM_SND_DIM_UNDER_80MHZ_2;
> +	elem->phy_cap_info[6] =
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
> +		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_CQI_FB |
> +		IEEE80211_HE_PHY_CAP6_PARTIAL_BW_EXT_RANGE;
> +	elem->phy_cap_info[7] =
> +		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI |
> +		IEEE80211_HE_PHY_CAP7_MAX_NC_1;
> +	elem->phy_cap_info[8] |=
> +		IEEE80211_HE_PHY_CAP8_HE_ER_SU_PPDU_4XLTF_AND_08_US_GI;
> +	elem->phy_cap_info[9] =
> +		IEEE80211_HE_PHY_CAP9_TX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;

Bandwidth and MCS are derived, but most of the advertised HE MAC/PHY feature
bits are hard-coded, including TWT, beamforming, UL MU-MIMO, DCM and feedback
capabilities. The `he` enable result alone does not establish that every
HE-capable brcmfmac firmware implements that feature set. Please derive these
bits from firmware information or restrict the table to hardware/firmware for
which the capabilities are known.

[...]

> @@ -7575,6 +7685,28 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)

[...]

> +		if (he_enable)
> +			brcmf_update_he_cap(band, &cfg->he_iftype_data[i],
> +					    bw_cap, nchain);
> +	}
> +
> +	return 0;
> +}
> +
> +static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
> +{
> +	struct brcmf_pub *drvr = cfg->pub;
> +	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
> +	int err;
> +
> +	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
> +	if (err)
> +		return err;
> +
> +	err = brcmf_construct_chaninfo(cfg, bw_cap);
> +	if (err) {
> +		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
> +		return err;
>  	}
>  
>  	return 0;

The regulatory notifier calls brcmf_setup_wiphybands(), so this reruns
brcmf_setup_wiphy_caps() and clears/repopulates the registered iftype data.
Wiphy capabilities should remain stable after registration; only the channel
state should be refreshed there.

Regards,
Arend
