Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418191;
	b=iZm5HrjS3SrjqJG3P5mHaYSODtJm+IGelsiJ9Qlg4vBlRVBQx4pcNiDNPzhQ57BxPOyI
	 wz8btl926pq+PxQMmSzkLxTQomgDiewYHqxDn84Ma1pFcvQlCiSxEXHmqfugBu/eeH08l
	 M5dtiDDrqXsJIYDl4bEbuYtStOuSLyuidWnJ9XQCdASgnnDC+lJy934uCu27iFcppLsYA
	 5S99fWny4Uy+7lraGXj7EM/4HflBQOGh8Wk+9k45uGgZ2BgKHVLQfKSUtEwPSCNylAbBS
	 skkfdoR4P0OQ8l3wFLxcPj2iRjGRle2+IyPjl6/GQoYfKkxiUZyWnmvpQy2JD/PUiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418191;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
	b=337reaxXLxR7S8LGCcjAxP/P7WIK5sp2vwM/LAMKxcXSQUZzPoI/sRfKngy5hX/tPTSe
	 98B1P0BT474IjUPraVbKsIFNSP6z6rUL6Is2cPAms18T2E4Oovk9m50V+CasKg8+poEyy
	 IINvxZfrG1cOJm28HL9zHbua7YgTOXebSOe+fg4Lp0TNxUX637B2v8YM3oj7bLmgEroXt
	 e1+84fbz5MCUWG8/1DkJFrse7CeJS81ceZXIzlHA+xXdV7ukR7mUHCepepaV6c+pr/g/a
	 nxgkMEQ6v0pUd5J7NWGaW1nhjWJv5zghTvc+oqSYrScpQHuWyWr7+zAJ9haTBhoOQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IEy87MeT;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07BE606A31F
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 10:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IEy87MeT
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-15ea896ddc8so2253066c88.0
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:49:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418190; x=1798022990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
        b=bdRHLOFSBG4zddm5eU4+BDTdK6nyxr0JJp6H7s+Rl7zuw6VHGnUz5c9w+rwkID6B1H
         qkwCJu4KP31xr4ZBPBlktbDfZYU/eTE565Iv8E72H9DtmIiG65nldl9IGJRe8JFqZDrV
         rO11YmwyAOxRBWUg0M34ERk9nBx8b31cYgKVmGWT1d9Pvh2GoO1V9rNcahO0MGFPr8Zf
         /8DoZde6GvvmQA/H+/e5xfv5je64Q0KQ/Y5qts/GK8HXglxSMDlfNE7zhiOBZ4fbYxB/
         BvLXoMAiuqp96hCmGet6qGEaYxIMz6KmPQL7rRUzYa/LlBH57USD3yoqcqLy8twIKev6
         Nyqw==
X-Forwarded-Encrypted: i=1; AL+hErHL2H/9BkBxYMWs+h68mjnkIR665HcoaBRzaW/ol9poMlXWr6X3JrX0Vdw5Gi7dwHGVnxTU/LzJ7mc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOnnc3N17cNoTbwIcAv9NAGmfDP5PcLfrs5yNi2TTdncb1w7HQ
	vBIEHw874EBswyv1Uol1Q1ymFaARUk2JrfyuUfw7B1Bt3BabV5+ynEdCleRhxIgccUWdAoGymnm
	JGqTvQDJeSYLSjCb0A3fcfJXDw7NxGYZahzxSzcDv4onNOKMLvg6/oDlQGgkBgNT9+vhiJvZ7zO
	2cADAaQni6TwcT7sE3UI6SaCV8MK268RJWMNLnPVGZZN1WZOVRg06fuWHuh/Gp05Xn2qmQ5qPb7
	hW0Q2hGS9rGNHl30DLIow==
X-Gm-Gg: AZFdTZdefwaGu257PGh7BaXXA/1MUOmDhsS4Dwj6a0ipMrpjxVpfVfFySJ8pjKUBirF
	hc9sSN63fb6sXJjh9skXd75KR7BeUc/dif9fNWEAy6Owjzvw732279gKIdh7+ySFcKpC1fI8WDp
	+5UqtZFRFqN1XbycLX4O0BqGzifaTGlLJfzUmMCc/WrS8ADlEQqzmBjdtdRTRUVzTjRTCbZoyRE
	vZsyfXb0BfESx0lqH0J2RkHzbmItgMXs8Z8oJcRc+fTIg30hbQkwHuooxASArrefLYlobCKepyg
	dv+QibuH1Q8NKW76lj2+mtcMlYyAEVZ16WwnQYVZl+Eo+WyxxNIqwZct4VQqWv5YkQfa4+PJYb6
	lZ9c7y8M5/p5IyMuuSKsRnEOgFLycSL56zj3o44gi4C/Aevlr8x5xGzhL4WKykgDAD7/BBC3AcH
	5xyr7dA32mdf3gszsuIOw8tv7WusIeeqKwAPqACVBXPbbBC58=
X-Received: by 2002:a05:7300:aca6:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-38a577bd3e8mr2161140eec.23.1797418189494;
        Wed, 16 Dec 2026 02:49:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a41975c67sm496569eec.20.2026.12.16.02.49.49
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:49:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921246186bfso31530586d6.0
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797418188; x=1798022988; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdg1+nYqpC5z7MQE+HPl7Y/gsFhoYslYFQZ+UjJuOpE=;
        b=IEy87MeTYRoG62C8i2QKAcdaiRRWDCMkdWnP2/ktXL9hkivqwVP99iDhPk0HTV0MPm
         R4jf1eqpgp3jsGS+POCzghE61Xgqk/X7/3UpOdi64yFtZFwK4s9jSsDbqmvK79LRIiV8
         HhxuiuuXEQuCL/FSnK/zvoT9JP4W7kvoR+Q1s=
X-Forwarded-Encrypted: i=1; AL+hErHV82sLqPEkpdKTblYtK/48l4uE5QKlZGEmZZJw/TjYpXjNzqTNh8nI+dwPQ+CPGoUCQoo38tzOa/0=@lists.linux.dev
X-Received: by 2002:a05:6214:3a86:b0:923:e160:7d8a with SMTP id 6a1803df08f44-924364a2e3amr31272486d6.2.1797418188163;
        Wed, 16 Dec 2026 02:49:48 -0800 (PST)
X-Received: by 2002:a05:6214:3a86:b0:923:e160:7d8a with SMTP id 6a1803df08f44-924364a2e3amr31272106d6.2.1797418187543;
        Wed, 16 Dec 2026 02:49:47 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm16130196d6.7.2026.12.16.02.49.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:47 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	wlan-kernel-dev-list@infineon.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: support external authentication v2 requests
Date: Wed, 16 Dec 2026 11:49:44 +0100
Message-ID: <20261216104944.1810811-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208070347.3731555-1-Jason.Huang2@infineon.com>
References: <20261208070347.3731555-1-Jason.Huang2@infineon.com>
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

On Tue, 08 Dec 2026 15:03:47 +0800, Jason Huang wrote:
> Firmware-initiated roaming can select an AP that is missing from the
> supplicant's scan results. Without the target AP's information, the
> supplicant may select SAE hunting-and-pecking even when the AP requires
> hash-to-element, causing authentication to fail.
>
> Handle version 2 external authentication requests, which can include
> the target BSS information. Add that information to the cfg80211 BSS
> cache before requesting external authentication so the supplicant can
> retrieve the target AP's capabilities.
>
> Signed-off-by: Carter Chen <carter.chen@infineon.com>
> Signed-off-by: Owen Huang <Owen.Huang@infineon.com>
> Signed-off-by: Jason Huang <jason.huang2@infineon.com>
> Assisted-by: GitHub-Copilot-CLI:gpt-6.1-sol

The Assisted-by tag is no longer part of the kernel submission process. It is,
however, appreciated if the cover letter or commit message explains which
tool was used and how the result was tested.

> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
>  .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 67 ++++++++++++++++---
>  .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
>  4 files changed, 78 insertions(+), 11 deletions(-)

[...]

> @@ -245,23 +245,68 @@ brcmf_cyw_notify_ext_auth_req(struct brcmf_if *ifp,
>  	struct brcmf_auth_req_status_le *auth_req =
>  		(struct brcmf_auth_req_status_le *)data;
>  	s32 err = 0;
> +	struct brcmf_auth_req_status_info_le_v2 *auth_req_v2 = NULL;
> +	struct brcmf_bss_info_le *bi = NULL;
> +	struct brcmf_cfg80211_info *cfg = drvr->config;

[...]

> +		if (e->datalen > sizeof(*auth_req_v2)) {
> +			bi = (struct brcmf_bss_info_le *)&auth_req_v2->bss_info_le;
> +			if (e->datalen - sizeof(*auth_req_v2) < sizeof(*bi) ||
> +			    e->datalen - sizeof(*auth_req_v2) < le32_to_cpu(bi->length)) {
> +				bphy_err(drvr, "Ext auth req bss info truncated. Ignoring event\n");
> +				return -EINVAL;
> +			}
> +			if (bi) {
> +				err = brcmf_cfg80211_inform_single_bss(cfg, bi);
> +				if (err) {
> +					bphy_err(drvr, "failed to update bss info, err=%d\n", err);
> +					return err;
> +				}
> +			} else {
> +				bphy_err(drvr, "External Auth request bss info is null\n");
> +				return -EINVAL;
> +			}
> +		}

`bi` was assigned from `auth_req_v2` immediately above and cannot be NULL.
Please remove the always-true test and its unreachable `else` branch.

[...]

> +		memset(&params, 0, sizeof(params));
> +		params.action = NL80211_EXTERNAL_AUTH_START;
> +		params.key_mgmt_suite = ntohl(WLAN_AKM_SUITE_SAE);
> +		params.status = WLAN_STATUS_SUCCESS;
> +		params.ssid.ssid_len = min_t(u32, 32, le32_to_cpu(auth_req->ssid_len));
> +		memcpy(params.ssid.ssid, auth_req->ssid, params.ssid.ssid_len);
> +		memcpy(params.bssid, auth_req->peer_mac, ETH_ALEN);
>  	}
>
> -	memset(&params, 0, sizeof(params));
> -	params.action = NL80211_EXTERNAL_AUTH_START;
> -	params.key_mgmt_suite = WLAN_AKM_SUITE_SAE;
> -	params.status = WLAN_STATUS_SUCCESS;

For both branches the params.key_mgmt_suite assignment was changed using ntohl().
However, `WLAN_AKM_SUITE_SAE` is obviously a host integer already so using ntohl()
here seems wrong. Both the v1 and v2 paths should retain the direct assignment.

[...]

Regards,
Arend
