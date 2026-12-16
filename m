Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418752;
	b=5f9PmQfOfj4HAYTWPQfY14hdl6oXVrElFJiRXSNUkAi0Lzi01bubnBMC2+TPwH4deF/U
	 Y3Gx6BGUFb3NiZ4cYY5Pq57/rdwdFv4Ea38euzGKJ/9/VobxZp3ayF2T61RMguNMe6hvD
	 NzUp01xG9ylPxG46hAC7ahpO2c78vSDRA64TnEArdH3NtQ/tefri+aZTbTAbyKJj30Ax3
	 +/WRfE+O0nb8ZP6y3fCaLaiHpPPi4ETdsWatNHkimLdyMK2Jd9wTNeF88FJ+ut7rISiF8
	 vyADIUci0SLVQA4129WtsI4nsz1DNtABIJ7+xMJ33CtSiUgL7AWr2+Zm/BTknwk+Vcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
	b=UhsKfWCfU/cHBi7nJaohYLCXQwIBF6o+xAQCdwN03trcZ/lppIIdfgmGHKOtOSPDcDLD
	 Mc4yehSKtPTaynoitSQZ+tLSoHr5lN0JdBgQBU4Ue+fYXEaN4tH/X0K1jOKSF+OjdaM74
	 iVKAkh0M3DocCnmN+RpHeBYt5oN096sC9xs4PqKHmrlElqqS+BIs3GydB7pAPZpgJucro
	 LQ+cGCVxl9lySkIWZV5KGCSV/GU8AzI3HIjkWaMXW1lzYNF6He5Jm3G+4UgryB3+ZvM4m
	 kReYkVfPurzsTQvKYHzDa/yI3NcYE8pCiISelQXwiEfh1zhtk6iUxzgYNtILDq3cL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HsOrnLwn;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320CD606A320
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 10:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320CD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HsOrnLwn
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so122567a91.2
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:59:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418751; x=1798023551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
        b=wOPSoMw3SF0mtODUNvXBrDxTsAja8w8OQQIYXJU95z85NQRkV4TUuMD7cghU8ZikCA
         6fKPPQDIEIQC7VZyW/H3WIyDQci3vDYerDduLQQSjcGImoFyk0bz2VQKPweqM1Xro7s4
         AYpSJeqeyolBJrrjUtNf/Awag8jhcruYkT/x/clDiPSN9AURjZLAcNJBlWNPL9mahWHV
         YdX+4FB4Dw3OesCQFv3zlNVhcLaCB1RMVscEljf3nU0sjqGUiUZYwLEp3UK5g6DHaIBN
         qcfq8W9/slj7oEiuR3Vet1/VCQ2s9GWookyQMbSAMGOG0PZHObM/R6YTT36ZtLiLus/d
         +8RA==
X-Forwarded-Encrypted: i=1; AL+hErFrEdkwZUag2RmGV6VbIAaEe0p/PgHiiKIFebe+3RZbH7OtYS7aAtU1ElrM+1fYzkj4Xii5UhnQLgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIFVQcNBKb+6a23bNeOshNZTMd8DIOIAIUdaGbZUSu4I0kHDT7
	MaGAbMdlRIy/T0xxXwGtBH/uTsZRCIpoaZBcDkAA+AkTQi5W8DkD1hf58b02VavOnZ3WMgWxuoV
	6OgCm2eT0un8CQB7MF6cIvkfVoelh/RIo1hMSaPkzcx5DNKZxUiUxtwxkADvR2C++kkKmkEHBVq
	7cLQJMN0j6cbx3pTBINWgGSUANFQzWRZvAi0iJu6sARUjJIfqQkBjTjZIGMm68xaAROA9iLBvz/
	4q+hcAiFFsKmytAsAnowg==
X-Gm-Gg: AZFdTZeTkC8GrDqAHS8yNA7EASrTjUTT91HanFb95qqs1RPV+2RkOIYFi/m/9DL6ir9
	dVp+35sS5kYWuMIb4+vvGPOw/CrsCYTAdewPHO+O7EtAgqcg07eph0oOjC+V3fMBhkzq8idTdnI
	X9+lxhYEeWliHNbN1g2B0yFxRo4ibWNS9Lp7JH/x/QQq8dxD/cG97vEMpRczqj1OToqDelAV8Os
	RIKCVlpduwnRI0b8uxxC/fQVYkudPBoJj9iv6GjFBIuyp/vRMR7vBfqFpmBrazDoLb0gQsGSn+k
	j+uf8+W6D41mk8kiOYvD9AFjO5yqdzn7blc3XGGVihv+i8KX2sohx+pe0urxroc8MQCaiIYyVQl
	6qE7IYZyqnVhSD8ePav3xG8npgyF2vNSDfeVBXpM5hN01Lb8BdG4DLctO+NxXoGOYiDhAiIxL+s
	7pPn6PbsxHjiPLX5k0JlpybSGlzbur8emWvlTJJm0urZDA6NE=
X-Received: by 2002:a17:90b:1348:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b94c93bdd2mr1553223a91.25.1797418751494;
        Wed, 16 Dec 2026 02:59:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e47007sm640435a91.2.2026.12.16.02.59.11
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:59:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921286add9fso36392566d6.3
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797418750; x=1798023550; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bO329ep0TzBA3oFxLyTMWwAFFTaCfFqToQDtUzVltrE=;
        b=HsOrnLwnyYac9KD2N6LblV9facrO6o/BPWYPASVUShxvVjBJBQhaOmuTHVEWWRlUZ8
         YRyznjQzlWhxjRuyt3Uqnk3/25/GCVzPiKPSO8Eo01o5cSeBNG5QNLsFaqHeWZJD0Yz6
         r0MvP4KOiWqTiPIcAW2KY3QyMFH7QLz7XHm2o=
X-Forwarded-Encrypted: i=1; AL+hErGPReenatpmU1j0zQaDztYntj0ol2gkYbjzPxUgpnhLK3QFZCs4cf/yZHnsBnieTDLvoP+5Xnx+Dvk=@lists.linux.dev
X-Received: by 2002:a05:6214:5b03:b0:91e:9437:95a6 with SMTP id 6a1803df08f44-9243681d51dmr26857266d6.47.1797418749934;
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
X-Received: by 2002:a05:6214:5b03:b0:91e:9437:95a6 with SMTP id 6a1803df08f44-9243681d51dmr26857106d6.47.1797418749514;
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm16159876d6.3.2026.12.16.02.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:59:09 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	wlan-kernel-dev-list@infineon.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Date: Wed, 16 Dec 2026 11:59:06 +0100
Message-ID: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
References: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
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

On Wed, 09 Dec 2026 15:10:33 +0800, Jason Huang wrote:
> The SDIO device table does not match the Cypress vendor IDs for
> CYW54590, CYW54591 and CYW54594, and the firmware table has no mapping
> for their 0x4355 chip ID.
>
> Add the device IDs and bind them to the CYW firmware interface. Map
> chip ID 0x4355 to the brcmfmac54591-sdio firmware basename using the
> existing BRCM_CC_4355_CHIP_ID definition.

The change renames the existing 89359 identifier to 89459; please
explain that correction in the commit message.

Checkpatch also reports that Ting-Ying Li's in-body From address uses
cypress.com while the Signed-off-by uses infineon.com. Please make those
consistent on a resend.

Regards,
Arend
