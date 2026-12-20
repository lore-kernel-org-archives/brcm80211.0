Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774082;
	b=TCV23xQ5GDmR4aTZySrLMv0/qNvhqyT56DJDGgqfxokuFXJG/ZNeBBVVBxQPxTDKfMXa
	 GPIYqJR8xJ+Vli2DC40BHIEBeRe15xsJgCpnjj+Ffb0OVLFc3z+gsZqVDQg5rf0ZAZAx4
	 ZlWaheDsxINWaqziNPVEtY4AD4TRRTrj4L+5CoGE2+Gqy3VSgDTgGenHalF1wcLipW0g1
	 qrQqfkmQCtipMhs2oBN5O4p9g9j5if0pXDmjBhiMGZ+ilBdNqFl5bsy7E0rJN2Z6RxyE2
	 N5kBsd6pgneRDEGpWn2zMqlZ8aytZJCbHJm+KdnMNBexywkbmaeyqx3t9f6nc5PVIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774082;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
	b=4FvrQiufYsGtP6d1REgy/WhRn10CpVz90f5wk1RR5ndkxv0A6S1ro7iqxVGhgtBSoDd4
	 PDchVQWCV6mMjuVRW+Q9PuCueAZIBat7q/hkrzGWZriXlH6Qyv7x9Iqo/lo3Ute8wIA6z
	 BtYLepbE4vhD4eMSoGhJq9lSJGYkO+10gCLH2LXJ8fdOLb4iSvbWD9SbJVNpN6Mhw7jof
	 TH68oGT2jJIPEGkJSQN7CCxz6Z/APk08Ihz6q0G7q0B7s9EL0uaFPveH6pCilra1Mci5x
	 +CfJSJxXx3tqzoG8ZWn21DU4cRa+S6K7QyZ+nFkfMxH8irQ4fHfLqdP84W598xCuOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dvyhjryN;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C743606A332
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 13:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C743606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dvyhjryN
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-3282db206d3so8780523eec.0
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774081; x=1798378881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=jZOrahH25vFYbX0ruF8evq9tpzHMp7+tMqw/KqXg3mNNldOI5MphFAWLwpNv2sm2BA
         NpJvnooWZsbBlVtNA1rBg5bgSHFuCQt3VdxFLqbRqUkRMc0uGClFeNkHKEAUUBCGvquS
         HiTcTCuIEouy4+ed+o0gpArVGUu8rn4jcimgXHOtq6h9lNSKeBfkQWFSYmO/stlEzC52
         MjHcZfFNG+B7dzCfd153plpawQMaxVQiAAfcG6+DbOiFQR1sC/7ye4cXCEByQleYKN6g
         MpzT/adYm8W8LL32ogir3gJykAVivFZO+MsgQNQHqnvXkZjYDeE9FKEz4T4mWEtmtPpz
         f2Kg==
X-Forwarded-Encrypted: i=1; AL+hErGgvpkDcdfgiF1+aNEpoeGQWgEpJ+y88IhfJVS5HPtS49QvqcCJASPKBpNM+dacJR+SyHYtKgd3yKA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWQVPxqAQRgSE6X5UcSFNV43Pjm56HOpKsDR6QXPXmNSCtpblZ
	mlTkxhfvOv+/k2VwJYqKeGI31tAKZASEb8iDOcRHvgpmkP2BWFiiIo5ByMgeCW3jdLMwAB9eamR
	ykyUNHmQQMPzi7+R7DwG+I13ms0airM945C4Wj799b9WnZ0rIpIQMys+h29i7u4VMKknaYT/PXb
	MGFnm0DW424itZLt5x3jTKJwzPRyj2OIvv0P7ACpfWn1bJJlqkvFFoBXalqfMSmhS79O2NKubrn
	pdfxR9ThjCUOuu7b3klvg==
X-Gm-Gg: AZFdTZco7xOMGPR+b46g4eBre8Nac/4gMvycYrllU/RuHmwPR3bv817Cn/ifzU6vfIA
	m9sZ7QaIUcSnI1KNbrUKZ5ZjuaBweKmRzOuf0iDVivj8GxWGmfcD5nb/gFZWHWGpmLsZNUfC0lI
	y/US0QVSli3AsD2eAfTrGPuOoSFyb5CD6Y5IXzlT6CyHAqDZ6/TlcVqwQpmLNQ758uj+oEfT6uD
	4UG6HWbiaeOVZintBn+FTukWGeLgwNQ0aFqp284n8gW3Bfb0MYymjOWsBqlqLRnEsztPtewI1lz
	JpeZ0goR3MLsxo/PkSV5xkLfjBENMn5kF5kD4cTxDqVKi3asi4MFnTvTiPX8zPCIhvmhJFCb+/A
	Fg8xnHv+/nqkk5bK71cLrKiZ6slvJsMmEAQd3QytnK9e7P7ooJ9NWGmkGZ2kXME7TDRt05L3fCw
	66oEUN6EWkfIYhZrVv1BvlU879LPIlxQbUM3pT45JlRbbG8FapCNqT
X-Received: by 2002:a05:7300:e68c:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38a9a4c71e8mr7144729eec.30.1797774080602;
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a37dc74sm225891eec.27.2026.12.20.05.41.20
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aad61c18cso2429898eec.0
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774079; x=1798378879; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e09QNpTFihu9q9yVrmiiqckXR9PYRLp1ZmhPrB6CJ1k=;
        b=dvyhjryNLE7rNfQCuVAkxI95/ndp5c2HxVi9iMpv2uFc0C+D9lIwJuNWjdirEJp/Vs
         rwU3KnOZwcAmvTWaaFbvhQ6TfTjyT002zF9x7w6wkKSD+Xmk5Ccu+HqdNpCnDtpt2fbX
         +//LxCwAj3qeOvmhjXp9W23Hc/tS785qY4dLA=
X-Forwarded-Encrypted: i=1; AL+hErFH8mVCab7Ie/BHOfnrdhq2s6fZ4FtY8Nir0fuVAsw+GKNoalsNIXdLVRVIM2otB+TTgFFTX14np+c=@lists.linux.dev
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407677eec.25.1797774078809;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
X-Received: by 2002:a05:7300:6c9f:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a9a3a7380mr6407643eec.25.1797774078208;
        Sun, 20 Dec 2026 05:41:18 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:17 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 1/4] wifi: brcmfmac: Add support for 6 GHz chanspecs
Date: Sun, 20 Dec 2026 14:41:09 +0100
Message-ID: <20261220134112.1913270-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-1-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:17 +0000, Michael Reeves wrote:
> Although the AC chanspec format defines a band value for 6 GHz, the
> driver currently neither encodes nor decodes it.
>
> Extend the chanspec encoder and decoder to support the 6 GHz band,
> replacing the obsolete and unused 3 GHz definition.

The 0x4000 value matches the current WCC and BCA firmware-interface headers,
where 0x8000 is reserved for an extended 6 GHz channel format. However, the
Infineon/CYW brcmfmac tree uses a different interface: it retains 0x4000 for
3 GHz and uses 0x8000 for ordinary 6 GHz chanspecs.

This patch defines 0x4000 as the global D11AC 6 GHz value, so it is correct
for the tested BCM4388 interface but would encode the wrong band for CYW 6 GHz
firmware. Please select the chanspec format per firmware/chip interface, or
restrict this support to devices known to use the 0x4000 format.

Regards,
Arend
