Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775752;
	b=RX4w//xhTqWMhpvEu/VAxk55aTqhjoisg75P6vAXUByQTAhauNAF6pXIkpvd6bLTu4mo
	 EO+WmVgmY0ZZ1SQML7x1OvAKCY+jhvSa97zHXiewjZ6E1o8LFbeVtYX4xqQVBSwLB+5kF
	 zomU3F2UNwWw//iY/GSTEN2OSTQ2YAxbVsUVI6nzXlg17e7+HvBUp8IRD6v6V6mq72I+l
	 M67ig6aUPONNzrS/1TylU153mabGsRqcLkvobK4nHDOURkSUnYOx3zqaNvLJGaXvqMI5n
	 BXbxnVTtVILylfjagnkxi9Fj74MXuGQL5kbCHzK0y0YHKpdfDbuTHGnK9irIQYK+uJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
	b=orMg+d0IlqpvPdZTPKajDEfKf0+QMbUVdQ4dyZ0n/5eF1zcuTl/XH0mvzFFhi70qeyg4
	 Uq8Y1F1+SUGKrS1uC9/DzKbtrnHjQ5iql9eHIoUi4M3WQzdBE1YVWwNuj26F1c/EIagci
	 unmYeLxC5PRFecB3XeYUkO7QY8z156i1/9tIIlFzXXehh14b9Jd1cl+u1muSb4Vo8NYm9
	 OUZiZDBchpbbXcuTut3cgM6978qODlX1dbPh3XAVhfUrfNOnDwCXjMPQe88gjzCoSTjvP
	 gYkYId4Qi2ByWF4LPPfIkXdxUezabZiGcrPVpnYhqiUZ8pllY1clK1faC21PDWbg/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R3wG/QU4";
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37B7606A325
	for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 14:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3wG/QU4
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf2d4996so12482605e9.1
        for <brcm80211@lists.linux.dev>; Sun, 20 Dec 2026 06:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775750; x=1798380550; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
        b=R3wG/QU49yVzFGKagX+LLDgvFurKdjJt+yhJLMuRnIbw9w+FtYN/i0Nt7oDhlX1mId
         3MhtOXww/4OmrRW6QyhKOqPQSxs0SejuePj0R+bDQ8dlewRtPXGz8h0A1LGRCOqj3OMG
         d4NETsJQ8E5yP1G1nmCCqTh1UzgbqDDDZohub0gnH6BMvUg+JhWGwOYtJBoeS+ETi61w
         CIIkO7m6EPBUYaIxjQDU/Iu2OFXkDLe3KrxKOoGcgiDcUtD3GogptaQT1v3iGJVFkDau
         iFVNgiW4V4y+qaVhSeLvfIwvGrtzYKcN4IeiI731QnssWdEwINDWxAAqlNwNc+UnwBK7
         MiVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775750; x=1798380550;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
        b=uug5cklrSYrU/IaxIo42bYKitMev+9vwr3k5+B4sefB8AkP5DewQalel4iVdDuHW7G
         iDuei4qWIYxE8D+l7Q3SgspZo71WmlMm/kJU55V6aLRmT6esJ6A1+1xDXWIwSwUdOddL
         AZPV2G1sa35YOVlGvjYWHmV2Adk2/GkBRzNdMjlXhVMGpkoFCykumfBJf8aL0Ke5/Z6b
         7RD3hdYIiXUvZxWCa7ShpWwcsHWx9YgZ53fE4kDd1qpjYde88QUpqgLqpcF8DAbuoeEN
         klj61QK/VdM2Y/RvxCxtlAl7ntsp/UseO42brHzUBC1593UObVfZRp1oy4jy7pgzWY9I
         FWuw==
X-Forwarded-Encrypted: i=1; AL+hErG65bvU7q7YjcX0oZ/DKyoc440zfhcfaQJuOvB3/uuBR0HjlofdpXMEPFlblEfTL9Q/lF2sjmC01Tw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmSitNzCmtUjzwhTmHS6Q9NTJGDCIFjwaEn8v5G5eeok7eYGnF
	LuWzLbIpBl957dWEVNXqgaX53vQ1OaesZQoRsqrPb/t7+v8qTzbjlia6
X-Gm-Gg: AZFdTZf+O5AZARbSolh8sOXxl4OsZz/IeAQ0c/D1Oo7Szh0nAs+E/8WUv9WJ7o9rit5
	TepZEt1z8K7Bqcq7hPQRqeGtzAk++tkcdiXzCfo52AzCwI1EiOxI6vXVS3cAQFcitFgQYoGLhqk
	QHolQGEaJourbKQLOQaGzG404YzKlwHT7ht9oC+oL/8PBN8qsIumFi905L6fqd6n2kSLqCEN1cH
	OeXEdAbLkei1RY4d7tEfRn5GvbSoDNWidkEc/U8B+T/QfPn80GwZj3LD7RLfd0THhHb1zdpU1fk
	nNL/DsfEmMNdc0ldrYgqqcyKmDy0o8r15IgSFd0trjXOsCRQvGCFypQdBS3TR7tBPMOBo920Ok8
	P7MBDtPX2KmMJ76EWkPK7y0H0fdMkPOwkAlB2o1ufOpymgw2/mWS4v/HhYVJtMEj9diPsKh1pK+
	YXXMzyA6md33z8BFepxm6i4mMHoeSOw8PNkhRU7JLa03HEYNJjUW18yugqCnN2FBv0QqFiQTCZD
	VVLc+ODj0+lRoi9l0cVncb1hon+/NeMNpNQwQ2Xx4id7rPS9QjJ7RMuhWjilRLHMxc9Wm18hqiR
	gbGSTBWUjdWzyTtxFhWzvtdNB1kGa5seOYS8QmwtP+W+3048csj0MqVkqQ==
X-Received: by 2002:a05:600c:8b32:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdb28e2648mr67166765e9.33.1797775750027;
        Sun, 20 Dec 2026 06:09:10 -0800 (PST)
Received: from [192.168.1.11] ([31.94.22.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm103334725e9.3.2026.12.20.06.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 06:09:09 -0800 (PST)
Message-ID: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev
 on, BCM43602 ISO3166 fallback
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, Hamid Zamani <hzamani.cs91@gmail.com>,
 Kalle Valo <kvalo@kernel.org>, Hector Martin <marcan@marcan.st>,
 Michael Reeves <michael.reeves077@gmail.com>,
 Jason Huang <jason.huang2@infineon.com>,
 Carella Chen <carella.chen@infineon.com>,
 Darren Li <hsin-hung.li@cypress.com>,
 Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
 Daniel Berlin <dberlin@dberlin.org>,
 Johannes Berg <johannes@sipsolutions.net>
References: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
 <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
Content-Language: en-US
From: Richard Lane <richardlanedev@gmail.com>
In-Reply-To: <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Arend,

I will drop the runtime probing approach.

On x86 Apple iMac17,1 (PCI 14e4:43ba, subsys 106b:014a) running the
brcmfmac43602-pcie.bin firmware from linux-firmware (7.35.177.61, r598657):

- There is no Device Tree, and brcmfmac/dmi.c does not currently populate
  settings->country_codes.
- With the fallback rev=0, ETSI country codes (GB/0, DE/0, etc.) only
  expose 20/40 MHz channels in iw, whereas rev=2 exposes 80 MHz channels
  (ch 36–140 with DFS) and works with the board's NVRAM calibration.
- The 7.35.177.61 firmware also appears to lack clmload support for an
  external .clm_blob.

Before preparing anything else:

1. Could Broadcom confirm which built-in country revision(s) in 7.35.177.61
   are valid for iMac17,1 (106b:014a), and would a DMI-scoped country_codes
   mapping in brcmfmac be acceptable upstream, or would that require formal
   RF output-power validation / newer firmware with clmload?
2. If upstream isn't feasible without that validation, is keeping a
   board-specific BRCMFMAC_PDATA_NAME platform-data module out of tree the
   expected approach for this 2015 firmware?

Thanks,
Richard

On 18/12/2026 21:00, Arend van Spriel wrote:
> On Thu, 26 Nov 2026 01:10:48 +0000, Richard Lane wrote:
>> with no 80 MHz channels, probe ascending revisions (1..15) for the same
>> alpha2 and compare per-band channel bitmasks via brcmf_chan_mask() to
>> select the first revision that:
> 
> Country revisions are normally selected for a specific board based on the
> radio front-end used by that board. The proposed runtime heuristic instead
> probes opaque revisions 1..15 and chooses the first one that exposes VHT80
> while preserving coarse channel masks.
> 
> Channel availability does not establish that the selected revision has the
> correct transmit-power limits, DFS/radar behavior, bandwidth restrictions, or
> other regulatory parameters for the board. The cfg80211 regulatory layer does
> not provide the missing validation of the firmware data and radio front-end.
> 
> I cannot acknowledge runtime probing for a more capable country revision.
> Please use an authoritative board-specific mapping backed by the necessary
> radio-front-end/regulatory data and output-power validation.
> 
> Regards,
> Arend

