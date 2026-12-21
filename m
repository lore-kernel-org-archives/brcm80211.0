Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849939;
	b=rdVxCn33zqWCNRraqGT+7aQu/Dq9Cd9+rNAEXXxF+dwEGA43T4ooW1xYS5xEjYe2XMsH
	 x7zRq4qrxEcwOJpLkwP5uswa61Smte9qXSIc9/IoIjd8nuuZUxuWkxGj/VYWKbG8dWdJb
	 BQBwtswyAB6jqfACfgFVSoj1x+rZEP2JxJk5I5xAvkAOK2aBzF3GCBqkB2MxTiXX5R/V/
	 Lj+NNF4rtjhu/n/f0Uzk4Z2rtyuGZj6mRRSR7am30eGSuDxCNO4xtHOGRq1piOgtIaTzl
	 g1mJ2Qz9iibGkMBuS9JJfvlb1e6EGtGNQgAhNbQv/A7MkXx36OIVNzq9gU1kL/MJcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849939;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
	b=ubh4CCW2pI1qvV6DZdxJDJ5hFmoemQQ0R8qRD29Y2L2lUQFfG63UQ9yI9ojdth+QIxfs
	 91edggGhC3hRidU+SPIfRWFNP6J73B0bh1lZKHb80Lb6LpRUYYOLXr6kzMyL83xcOygFD
	 2GnuNMeyv6hDtHy7m9a+7aZ6JnFXPBbGk50Z9dgoRsUElMlr63U8uYM9NryJcSUFSq4WG
	 0ilHOB6/50L7WdwC/UR4eBcfwJfhdJfqKncgVPXj22L1TU/gkNk+ugBLpdzqf2/Y9f9+m
	 +LOapvm7ScYW2HkpekUu2PbzKleXSBYUoFhsJxZC0YPbYBt+Ub/JdjAuatVMqAFmVrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BoqiabdR;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5677C606A33A
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 10:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5677C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BoqiabdR
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1ded16011so2406419a12.1
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 02:45:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849939; x=1798454739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
        b=gpmNhLWdNa+4FhKNdMAwr8sT/iGzQ+pKTJS5TE0MUk7JW7wiyW/khjn8Y/xrrgOybj
         BCDTlU8XbKOYKGrEKUaTC+pRKsKmSyObTlYYl9pN+6v8k7pEVuBi8GKswFyj10w8XXZe
         QPqtgd32conhXrEFTEKxzkrmWnq3Mh2RSeyocauLjmTBt1ZT4GweagPNAAOVFrKY9nbT
         rli5G1/HnoiNmdcXR99Xpn0nQZ2OpboWjTPjb5HCIUMH5fDmfVvugO4oV0euzxv5HuWU
         Oup45zxhoUDL5xudA05FxhLYkrnmhpGikyU5nZpU1+eLi2hTV73PGAvY2n1YX2YueNiT
         gbfw==
X-Forwarded-Encrypted: i=1; AL+hErEIFDM6rZF0llQFIdNy/9dwIlCwOfIlnvMwvfNRzYWTrWPDvHSDVP1qX41Ov3+s+AnzKVc5SOPov1A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqh56Q9cgdFC5GbsGsxds4+WWMkUL0/qZ/EIOVoYOTMGobBRZu
	UW2VPxGaUlWjyphZYzHIrmbftg04/mpsnNOIjajitFxU9sCayz+Vt6sMtBpl1z603mIzEBvMphb
	Qtoe4EHLvdICHzQuLM3zFWgjv4EDtQt7mo/OtN79mMuAgmVcY4xIYrLqmzZHF8fHdDRikYhYZOR
	9FwXop2zKhfBEQla55rU+M6Udn6X42ZYXg/XwTC4mDPxkVzq2K3R6KrX8qo9v8c1B7dmmaqyJYm
	mDzDxrgYvwZapG7dWw3sQ==
X-Gm-Gg: AZFdTZf3A0C4tOXLcLbeB9XqHZViqLDXJrN86mqfGUMsXBGeDqcxUEV7+DN+O/FKN//
	Ekc5dVVSCN2hqVdPzPRpUibGbqmICy7UU/TAKPGOd/1xJ+XMI0wk2hwWbqKxZeRiWSBx2CbB02r
	ZzE52ABwEsE6muV9ghL8nP85Gf9McUWJGb3u5/5ULZsgeSQM6097Fg/HIpEoPAda2MY5JWokhfD
	yNf6XQciH+ctpXD5SdgxuJ414shnZ63PtHPxpCxlutygrRoXA12ROuarl11K7zepnJtPYE4bqOV
	ec4+HV0GkCpP2DyMkWzXznlNRUVuwo2eRfp2CuUVDPaKqR8ksJoHF4PIqqBN56LGKAIYM4Fnu/6
	Cx5wb6jOLPBLelKo2iyvuV2nCTQT57XnftMsnfGDCLkCG9DnqEOh7Q1zhp3/b1wpGDq1HD5+Vod
	KO2/QTMUcfNKVUsiUJDFUI73zjLDxjwVN4odFbE0Rccblzk/uM4Q==
X-Received: by 2002:a17:90b:2701:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b9b6a73e65mr4741695a91.58.1797849938495;
        Mon, 21 Dec 2026 02:45:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b090ce67sm4326372a91.1.2026.12.21.02.45.38
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:45:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95306fbeb58so326065385a.0
        for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 02:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797849937; x=1798454737; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
        b=BoqiabdR4v2NfKNDlh8cwtKiXvqwh9mSfK9og5CHe0E598XgQ8J3HdQYMVtOhSvJ4A
         MbmtTPI7bTrM/tDxEY3uAzoVJci1FOt1aJhXF9IaUwQhaaFhswSQzRxZCFChjU7qBGV6
         6hUuXHQUOMOyZMlm92YnV0b6Mu33qBAKHEc6k=
X-Forwarded-Encrypted: i=1; AL+hErEHXvI7Szk2HARixBHXhBZALMltbhw6/P9jwXReoJDp7idPSNPzdqVhRLU1/OYuphG5RJQiFFNilIk=@lists.linux.dev
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36e with SMTP id af79cd13be357-953e4a9f5b1mr553270685a.21.1797849937393;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36e with SMTP id af79cd13be357-953e4a9f5b1mr553268285a.21.1797849937038;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm521643285a.1.2026.12.21.02.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Sergey Armodin <dolph-in@yandex.ru>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>
Subject: Re: [PATCH wireless-next 2/2] wifi: brcmfmac: pcie: take the device down for hibernation
Date: Mon, 21 Dec 2026 11:45:31 +0100
Message-ID: <20261221104531.1282034-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203163046.107857-3-dolph-in@yandex.ru>
References: <20261203163046.107857-3-dolph-in@yandex.ru>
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

On Thu, 03 Dec 2026 23:30:46 +0700, Sergey Armodin wrote:
> Do the same in the driver. On freeze, take the device down as
> brcmf_pcie_remove() does for an unbind, and probe it again once the
> hibernation has finished or failed: on PM_POST_HIBERNATION, or on

The new .freeze callback removes and later reprobes every brcmfmac PCIe
device, including chips and platforms which preserve firmware across
hibernation. The evidence and runtime testing cover one BCM43602 Mac. Please
restrict this behavior to affected hardware, or provide justification and
testing showing that this remove/reprobe behavior is safe and necessary for
the full supported PCIe family.

Regards,
Arend
