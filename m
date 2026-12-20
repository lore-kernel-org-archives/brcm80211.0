Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774085;
	b=zyyoGovsiGLKyyj8ib5mEikJ4F4vEBEDEhcliommQ8xaVUuK/qnmLYOmGSgiM2ARYjYe
	 CxjUIj2aRCCkv7y6gWjRIejkRyVHndmHEjfuOlmQ09dqSp4oAMBVilAEQBZLd6OotKdvG
	 8lCH3wJQlP/v/iDKm0nqVwyW3jH7wBXT7GV/pSJ/Ut+dyd6CRNxR29LkbQQ3kAMyTZrP0
	 fz2/V/f3HUmRqYvDAcWqaMJVQlndz0TKd6bQ8GzCVUc41YNbY8EbCBAMLCntDfdU07mk8
	 hJfy1RxeHQcCDIZmoAqpaUvHOLm1ICWiZqdgQ7bzZq++jCtyKvzDLAWvPRzj5finLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774085;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
	b=qfl9GLEM8SnYBBwIcBuuEr7aSrCr91DTA6IqW493AnpcuT1d7wvVLsnmSPeuAkpkSXdL
	 UeIsM2U/n3XCMyZhVr6Zo4wPBnhxh5KupMRMNFeEeCJ9q4ZikbnTTpwwAchUPkaNkWkf7
	 oafZkocMoTqEYjWH7G739Dsn1Vaw0lnVuOBpZRfUY1BJR6RhSdS0nZmaHROM3L+EHh2Ea
	 6Cfia9ytli+ha/6b2Jb3vVg0OteUdTxlbfQzmRJCIlc0uHSQt9EesdUfleox+7dA/BUVV
	 93Wm1OzU7ruff9Go8/dp+RsatILEr6zRaCBvRMDs6kKvDsRvTc2jds33HrjtAFG1o8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SkAIvdhj;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB18F606A33D
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 13:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB18F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SkAIvdhj
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so245996a91.3
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774084; x=1798378884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=Rq46dajQA0obG3CWJ4fAMXPvdrMWwXaLJ38O1GlPGXbNiO8jDO78IYBAbytZEa86tz
         7a5bv2QvfItgXLfzRkNCr3J2sgdF8P59lLshXjqn8DnoMw4tQov8xmAw6HEpzex5kRKp
         JEfVNX0wFJOvD3ijy4lYH1/+7LQ1Zj9oSG/UckPaS8VxKMA/g6W6Ted8+rFyxoAGe+DL
         d7cgqDXD0lmjlFmcG4/ReDAE549adCf+wxbM3lscbuEVvEx9ogg1nBPh4l9BRvA0TPUf
         GzSrqeGuZwbUZvANog+9QQ9SJKCAlisqiXqzwZs3gITJ8E9DBcpJ0s6UvwrCbotUCCFG
         jhNQ==
X-Forwarded-Encrypted: i=1; AL+hErElKXheW/BidkGK/V+tpOhtBkxDrEmNmDTokuHNtNFrm0ijEqUM9ZQCmVZ730NiHuitebZD6K6foxs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGxYB6+2Sk/kVYsBqfNy0akmqNZGToTEyXm+Nx4OhUgzULqOUK2
	62+dVpWiEfieitA4UwDP+QeEkrdrYWKTOAS0yJFwIL+oAC0OGFVG6tCh/GY/Zsea6ZiFuWrE+bO
	XWDzGlR/y4+IKVAXrtOEaUW5WqH7EKERiCTBpS0hqVXEghmAlz02FIRePRESmANBbk34szZdEyu
	WQk9fU3/lewD4k9zac4exBdVOtZpia4vXH2qOzSUmi+7sdFjLHM4WoCcj0l2dGWcpLhguPZuhV0
	1XtaHMDD0lENjbmV0U10g==
X-Gm-Gg: AZFdTZd3rgLUzOY27QCa6WKLgJB2dRYIFpNZ4DW+U01l0z6ZLAYItAeYlPmPbAxJ520
	MT8T8BMm5pp/U+WRi7RVxBvcgNh0B3cW5kM4hY0IWgCCgZka1BQ/Y/X1hFJfUW44bcUAaCkfpF0
	E221N8IdRD3somn8T/5KNe4ccIXEG/+JFrKEAuUigp0ph3gzqgA1KxQ7lT+CbW8tXs2W6/2lCSD
	uUaWCgaLJzoHA9CdvwrlHYBWx+hnzEdJr8ve/HYWPgx676uGug3kDGQWjgamwV060uZ9Kd9w2Df
	WvA3J0OQ5DElhIbp+4KDCieegmCWU/SnScybrdes1Ge2dMxmrMm7prHVnkEvba5QzzSp+4bZ4So
	WfYQWlILWmlmtzkWKEdqXSIN2/X3yJHEd5MO9xk1oVHv/JTf+dMuhfiphsW/vNPztHYGJcEt7nb
	rsNDqtT3Tsa0qWjKRuaUABDqS5mfXmZonHp8Mp8UVDVSkTUlOYDw==
X-Received: by 2002:a17:90b:5291:b0:3b9:4bc8:b1f4 with SMTP id 98e67ed59e1d1-3b9b421bf79mr3823523a91.24.1797774084096;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9898faa26sm2126767a91.1.2026.12.20.05.41.23
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so2247551eec.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774082; x=1798378882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=SkAIvdhjmmUZkZSNo+q+FXtAKW00IdcH6n46LNhADO4Dz360aDYYAByEEou0hglmyH
         leUuoyWWEd4zz/RohN5Lza6E3TLlJJB3Viic+U9IzcmYxxhBF4hbE1SlAmqaVXcSZoeA
         Hnspzg2qSayEMNYwczGyPlzJzWhhpmMQF8J1w=
X-Forwarded-Encrypted: i=1; AL+hErFb/1vgUiY87COCvhtAdq3zU9Kz5xicsi11Jnx3XPyWhaIps8ROLc3Kn9VMrKW6nDexWdb7wBXbAwA=@lists.linux.dev
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557182eec.20.1797774082188;
        Sun, 20 Dec 2026 05:41:22 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557150eec.20.1797774081647;
        Sun, 20 Dec 2026 05:41:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2 4/4] wifi: brcmfmac: Add support for PNO version 3
Date: Sun, 20 Dec 2026 14:41:10 +0100
Message-ID: <20261220134112.1913270-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:20 +0000, Michael Reeves wrote:
> Recent firmware versions introduce version 3 of PNO settings and result
> events. Unlike prior versions that only provide raw channel numbers,
> version 3 provides complete chanspecs, resolving band ambiguity for
> overlapping channel numbers (e.g. 6 GHz).

The configuration path still drops every 6 GHz scheduled-scan channel because
the pfn_set channel list contains bare u16 channel numbers. Version 3 is used
for the parameter layout and result parsing, but does not enable 6 GHz PNO in
this series. Please align the commit/cover-letter rationale with that actual
behavior.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
