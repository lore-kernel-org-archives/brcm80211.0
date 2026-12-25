Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221959;
	b=HMk/ieoAtPGweS3rdyYZf3puldBfMbNLPeZ+OzxYKILxeiIFYAM9yIZfcD+3jZn4QvyI
	 P1VsZvV1EzEVkowR7Zmnn8t1WcH/Vzio81e5OIjihDYyxbC8LZfqXKDDKfKf6STaVd3+u
	 vfOmOMDno50rzstSMoWY1gw5LpVFgSu7B1YjR14BOftIOngotgA1EjwhqMJ+wvEsSeLH5
	 VCpi6VqVfnUUC/nFn64C1TMEKsRsKNewcScHpLfglht0YZLWE+7CIjYWTYKa7a5kelfjg
	 bmEbSaS8l6uzh/ISEpyPuGgjtrfsEZy/xZ9P+J+gnmb5Y1OM2dsQqlInOAwx8mMSIrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:Cc:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
	b=SLgEgqwkEk7Udh/0D/W0P70FpWTQwD5zTwKyPDl58Dc6t3cciUF8mg3kvzvOepq3XZ2N
	 2JEpzTqQF2eO5Pd1sAiv7mWCRjdgJPDx00D0H8Ykoc/IOF7F73hSbS7U5/cMAtPY1PuvB
	 +BdTVTeruXdaLp5wsEUMSXbbiaIAugcfVg/Y3aERpvi1AlUXiOAl98CNwcJpZe6BIhVVl
	 Ov7xCMAHotbYHVMg+iCLpW4u+mN+4tLwkYBacCxy5VWb2Q5XsZmSIeSkYzSMqvi9ZBisb
	 /g1+mOss9RSsRWFpoXMsF5I5csCyoxLpjfaTmzbgTd4KvYjEHZ2fqwyQWRJ3e7668JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbHyQpB7;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A358606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A358606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbHyQpB7
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa42d64daso5974202eec.0
        for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 10:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221958; x=1798826758; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=dbHyQpB7oSwIQbZ2uQlb+8ibBAuXIWU+FqjMl8S7wm8AYBf52vk22kI1IAqayWd8ai
         xhjx+gSyPXmWrmLswhDmUDg61zL7mJi7C7RJV7o6Rae2+SQJWOfw4R15ZunVF6gnr0zL
         kmu6BoezJcVqN16DcPO65xV+kM6dI+ioFUES7Vfn6XUwROYyPU1WIHHvhshcnfnOeZSG
         wlchIHRD9GwZJAly8x5yegDe6mNB2vjmSrT/vzR+duWkNW0d+nq4lf7bi1RemLk0N1ft
         Oj4mn5RMY2dOQF5wQ7J6AGaSN5EO6wTeLZAVTiZS3ELsP1lC8UhX3aptfdHV5q7ZEojc
         oJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221958; x=1798826758;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=lfwbVanORocxUXpei5BurgjlND2zi1KRYLJA1wMQNDbmFY3E8JEmW+OaDPAzmw5IJ6
         wXTYVrNo0/Khi+9gtFopc2Vp39to+Il2ooaYRODgZrL3ewFb6dSRMv92Mz5HSytJiZTq
         l1xsZ28+ey4xp3i3XMenvtU8fTio1cBi8Q9wEqu72pREGnXmOlYtCazAfpsAP23mcD4L
         2cU63urH8mDpFjZD5N3D8sOrOOdkhSNzbOBn9oYdlfuHBdNLJw6YB2u18glVd7nLM/AK
         /4UrpFZY1o7pJ9/GGHrFqsmZqXmbd+w3eLv8Dl2nNiZ2pboBY8IsEY5dOg4NwdVHl2gx
         BdRw==
X-Forwarded-Encrypted: i=1; AL+hErEqUZADBEZ1xxTD//KXz0vwQZMKsQlp5NML3pqHfHXKHiF8ovAQU47nSF2EUineOIARCmpA4QlJFUk=@lists.linux.dev
X-Gm-Message-State: AB4q+uETdKQfbNJtTyIt79cn7v8DEmQf0iVp0b9CwLWZrzNThOSJ0mrm
	HmeuaCv+a2cHrCi7trr5DwFXaHradKJm9RQ5hs6nI17RUOLI5EqieFP7
X-Gm-Gg: AZFdTZdXqqT07fTR583Yr1YGoWRs4QpiLyxNHYBQavztui4BfqHPwSlbHcruJghyj6U
	1VzGrwfhZPoFGqKHrNrcHx2j9U4RIMt/JQgeM7zju8XXZVeTvrdW7lGAHmHG9fFgWqKgKpottTs
	HC+g+QTUM++y3EvRxSsLbP7TzN62NQREnyU511JJGUoNlbs3y8w25/frOWRCQZ9FhPw4+LzilUI
	Zi2R/z8kS0OGePOH8Tdrtnosv5B/Wg79uKCb9vHCW+d/sSl9Y/HOOPoh6rzGyeVi8Aw69ttwbdz
	1XmH7rLJHf2mO0J82dxu5eRJQ3kvh2qkW4opnSk29kp/Mz7mngHQqldbmaJQcHzGxaZOqWjmV3Z
	DrOQ26gcBv/FBuAI6s2wpAqIxveymBXnqRUVMQ95c30jgzbx6l4g9rUujUxaom1OuwhkUs8UGIG
	0ypjIguubfuUmzDSD6M1aukhGoMzxvzDaDFUiqskF+5JrqEF2NcLTX9nsS+lo7SRrCI/JAYaYr3
	S+KY8qTMDq4089K3uQrGQRsi9dpFcdah4bYDRWMT2v5HNMYAdJvO0uVnCNgq4bj980j8pHvUi04
	WuL5sTHgLihPU9gPN/WRZ8PB9v6KTEkbwAsBbHH03DnjSMSSIxkWvlYq7wxMQfrDBTf9s2sWlmK
	iqRGN9yroqsxng6G04b8tUjg6nMOq81cXc5rozX677paBbMxZUcqGadEAICRNno9WJjGcGY9hAH
	IEM5/IkuIrNXMoIX0rjD8jSH4hUvflxiye0kXT5/EKDxeDehcR2f80VF5uTPgi9oNGByi+gg==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr18621296eec.3.1798221957555;
        Fri, 25 Dec 2026 10:05:57 -0800 (PST)
Received: from ?IPV6:2409:40c1:1020:42c:322d:3b66:765f:8445? ([2409:40c1:1020:42c:322d:3b66:765f:8445])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm59981802eec.4.2026.12.25.10.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 10:05:56 -0800 (PST)
Message-ID: <a733c8d5-408e-4502-966c-1046bfaf3f49@gmail.com>
Date: Fri, 25 Dec 2026 23:35:52 +0530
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
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
To: linux-wireless@vger.kernel.org
References: <20261220171539.53547-1-surajsonawane0215@gmail.com>
 <sashiko-outbox-280565@kernel.org>
Content-Language: en-US
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
 Ulf Hansson <ulfh@kernel.org>, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-mmc@vger.kernel.org,
 Suraj Sonawane <surajsonawane0215@gmail.com>, sashiko-reviews@lists.linux.dev
From: Suraj Sonawane <surajsonawane0215@gmail.com>
In-Reply-To: <sashiko-outbox-280565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 20/12/26 23:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] wifi: brcmfmac: missing 256B F2 blocksize for BCM43756 in
>    brcmf_sdiod_probe()
> --
> 
> commit 203334500e273acedac3ec75afaf16aa11e78c18
> Author: Suraj Sonawane <surajsonawane0215@gmail.com>
> 
> wifi: brcmfmac: add BCM43756 SDIO support
> 
> This commit adds SDIO support for the Broadcom BCM43756 wireless chip by
> registering its chip and SDIO device IDs, firmware mapping, and chip
> quirks alongside the BCM43751/BCM43752 family.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> index 72dd43b6fe44d..fdbdcbc838535 100644
>> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
> 
> [ ... ]
> 
>> @@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
>>   		switch (sdiod->func1->device) {
>>   		case SDIO_DEVICE_ID_BROADCOM_43751:
>>   		case SDIO_DEVICE_ID_BROADCOM_43752:
>> +		case SDIO_DEVICE_ID_BROADCOM_43756:
>>   		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
>>   			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
>>   				  CY_4373_F2_WATERMARK);
> 
> [Severity: Medium]
> Should SDIO_DEVICE_ID_BROADCOM_43756 also be added to the 256-byte
> SDIO_4373_FUNC2_BLOCKSIZE case in brcmf_sdiod_probe()?
> 
> This hunk sets the 256-byte CY_4373_F2_WATERMARK for BCM43756, matching
> BCM43752 and CYW4373.  However, brcmf_sdiod_probe() leaves f2_blksz at
> SDIO_FUNC2_BLOCKSIZE (512 bytes), which brcmf_sdio_probe() propagates into
> bus->blocksize and bus->roundup.
> 
> On the sibling BCM43752, this same 512-byte blocksize versus 256-byte
> watermark mismatch caused CMD53 scatter-gather block write failures (-84)
> and halted SDIO backplane access under sustained SDR104 TX load, fixed in
> 29ab31f3f271 ("wifi: brcmfmac: set F2 blocksize to 256 for BCM43752").
> 
Hi Arend,

Sashiko pointed out that BCM43752 uses a 256 byte F2 block size in
brcmf_sdiod_probe(), and my patch doesn't set it for BCM43756.

Since 43756 is a sibling of 43752 and already uses the same F2
watermark, I'd like to add it there too for consistency. I tested it
on my board (AP6276S over SDIO) and Wi-Fi works fine with it, no SDIO
errors.

If that's okay with you, I'll add it and send v2.

Best Regards,
Suraj Sonawane

