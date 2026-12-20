Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774088;
	b=3teBSwwOCXwAWfngLvXTdq3nhed8evcLJrhxdRlqrrW4fAk6r3OF6dpzJIR3WUWioPmD
	 nyd3gFsbuxEbslASxLREl+fLKsgTl+sSEGoaMVA/WtnJFTu3j2bDtg5OqHGDUwZ4Ciunj
	 Z/VA57qsPrRniVxPUHT0WDgyLXRTyErwilP9J8BBHNgjozKSz/FwzLKwbalqW/0VttTt3
	 89nvIzRJEQQ39/ADTLpxE7vu0Xb9M2je0+4v+2+XCGh0loJ+TaNJPk/aZUg1hCOJ7FHpX
	 egbxv/iW1OE5cMpmfwzJUtNkFLeeDRbNDDvlL8UkGBy7CKyjWi/6tuGMTICtl32L0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774088;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
	b=IFMMN+FES/ZG/eDwNR/55GEXlOCadDoEh6AWtEX4aIneZh9Kt2E1pnkTdv9Twi4qPKJ1
	 6/iVNoi7sEdx7c9Md100Vbv5hEddSEMI4sKDU2lhvEf3azgFoEL1WCQ2+ApIs7vm/sr7a
	 7kTxZT6548PA1c12EapCQfgVNms1u9ETd0DGXkFDFig0TDqrWir8Mgvv/E1OoqhsrI9rr
	 dS0pluKaVRpT6ZRXRzywe8EQYvvG0JcNunH7abXK/OQp5C62ysQJatZGyexPtsB2yzHzw
	 K4I1a8s4/Yra3howgSmdmerUNdhf2tITrUJpGbw9owMetBH1ossfPJnNmpQNZS7Y7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A8dNm8ee;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411BD606A33A
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 13:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411BD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A8dNm8ee
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1c00498b961so3235618c88.0
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774087; x=1798378887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=iHJeaLD4SeAeR53cUu5wW8GZo5/R2NY9vUXJVVo364G0KdhGnTbM6fbZrEaMOei+LB
         y3G1HetkJxKlLqEC7YpvhY/fI4MZjw6IxAEslg9IkYa4YRH//JUx7pAW8EcfMW17c1Dp
         hR2/HYStM+4QPjKdwYVWNGddfK8ABJ6g1Mv0e8oyTxZ2Em239PmuMck7IeDNi1FZtIsG
         hwhGTGwV8iAxY7Il0wSNlQjqQ0N5+mKMl3R3+10xALTqauluu4sjrt+72HpRWZ9tYtSq
         4SSfD8fwar9o3y3ZhZJMcc/U2lTpr8VSy4hMLFQW0oY/F5hDlb5MxHEfzabENLly9mGU
         xxLA==
X-Forwarded-Encrypted: i=1; AL+hErGo2py9liP2QXHTZML9+LHqoXyJsam+e6RPrtHXkAWoRz6CoRVA50tsTCZrNhvT1P8x7N66GMzZhJU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzS2T5D5uTV5D7Q/DRbQ2cYc8Agz+XB8RzHWIcEVuNeG/VlkAt
	e2UpSK5RBRprDF0xf9ui6EZi2YQb6zRT9tmfreJIFjcw+jWWXujEoXNwnI7Q4n1DfDlPI4sb0ac
	oIYkj1RB3UGIuVD3qHSnmHnWUSj0M/cP/JiNYtMVKCSnLsPd8VyrKPaTfE5PLkpP9MfWuONHucC
	5KKsUyZ3ZTArGO0GeciYIQriqW1C3I64ORj1+pJnsB/UfkwyjK3lH91zya3B3MwkMaH+hSkOnL5
	hhhaWOw5QbwKpc37XUw6w==
X-Gm-Gg: AZFdTZfl5xciL5zGl2F/VtPvT4cP0KdJCNRyeeza+YihmdquK/hglS8mBC0PcQIU6mz
	zehjzkrEl1MCYefD18nbCqV8CHZMKLgbMHnP09jjCkBQ2rnnBHOFRhpKXqmSOU4RQo2FSjpKKUv
	X7EQCmMFFyQZz5JRlm/zhfCuTAPs9PE6fJq4m4XiEfDhR4pl0UjiQTBwDFN9Md0ry6MlLq/UAkY
	wNIoauiCquYM4ioADg0vcq/otqAsD4IJQljfWNERRh7w74WnESydrez22ulE1UwHlTpU20OMx0E
	p86vK7cHrEQPPgzOUCTuxuAgfnR/9wCn8jE6fQtEDwIxDSkujsW/Zjj/JkQqrNL/sm+rzBeLvie
	qTyL3/UP7ijabpkSYdk1csmkrs+Rm2+Z9WqHQkUcBMwKA0gGJwxDhBLPiIURih0VJPPczZR9fHu
	zfTjrEGzA07ZwAW/k3gP5tDeXKjwM/LHFAGqJklbR2qAPpXdXA8AQM
X-Received: by 2002:a05:7022:b152:10b0:1c4:cf99:8c41 with SMTP id a92af1059eb24-1c4cf998eccmr921355c88.12.1797774086951;
        Sun, 20 Dec 2026 05:41:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1c1586169f3sm169523c88.2.2026.12.20.05.41.26
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3639717eec.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774085; x=1798378885; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=A8dNm8eeYGMxXRjTDUjDkVzaqYykCSi/YT/FFTLgMeyyxTM1Wl/GIi8cxnik2zHFkb
         SZ+Uf6Mky3zDLUivNZitLbjDRY62XX1EjlBfoH0qXmR4PbNYIdNk9XAos6QXTF04kE4e
         Gx3YL5PxPPGMJEsKWC51cZ6pSmn0GOuBtMI4o=
X-Forwarded-Encrypted: i=1; AL+hErHmIcz6sjhV6prmZ5zJtBzyAR65RaBwIEbnfOypKwBLKrUhf0EpXD1v8TRLpCnFEwCa1hOeIYgLmMY=@lists.linux.dev
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858078eec.19.1797774085178;
        Sun, 20 Dec 2026 05:41:25 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858049eec.19.1797774084581;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 3/4] wifi: brcmfmac: Add support for the 6 GHz band
Date: Sun, 20 Dec 2026 14:41:11 +0100
Message-ID: <20261220134112.1913270-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:19 +0000, Michael Reeves wrote:
> Enable 6 GHz band support when reported by the firmware and HE is
> enabled. This includes registering 6 GHz channels, populating band
> bandwidth capabilities, adding regulatory rules, and parsing 6 GHz
> chanspecs in channel lists and scan results.

[...]

> @@ -234,7 +272,9 @@ static const struct ieee80211_regdomain brcmf_regdom = {
>  		/* IEEE 802.11a, channel 36..64 */
>  		REG_RULE(5150-10, 5350+10, 160, 6, 20, 0),
>  		/* IEEE 802.11a, channel 100..165 */
> -		REG_RULE(5470-10, 5850+10, 160, 6, 20, 0), }
> +		REG_RULE(5470 - 10, 5850 + 10, 160, 6, 20, 0),
> +		/* IEEE 802.11ax, 6 GHz */
> +		REG_RULE(5935 - 10, 7115 + 10, 160, 6, 20, 0), }
>  };

5935 MHz is 6 GHz channel 2. It is a 20 MHz-only channel and cannot be part of
a 160 MHz channel. Please give channel 2 its own rule with a 20 MHz maximum,
and start the rule allowing widths up to 160 MHz at 5955 MHz.

[...]

> @@ -7608,6 +7658,18 @@ static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
>  		mcs->tx_mcs_160 = cpu_to_le16(0xffff);
>  	}
>  
> +	if (band->band == NL80211_BAND_6GHZ) {
> +		u16 capa;
> +
> +		capa = FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MIN_MPDU_START,
> +				  IEEE80211_HT_MPDU_DENSITY_8) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP,
> +				  IEEE80211_VHT_MAX_AMPDU_1024K) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN,
> +				  IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_11454);
> +		data->he_6ghz_capa.capa = cpu_to_le16(capa);
> +	}
> +
>  	_ieee80211_set_sband_iftype_data(band, data, 1);
>  }

The SM power-save field is left at zero here, which advertises static SMPS.
Please set IEEE80211_HE_6GHZ_CAP_SM_PS from the firmware capability, or use
WLAN_HT_CAP_SM_PS_DISABLED if SMPS is not supported.

Regards,
Arend
