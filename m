Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415960;
	b=oezFxLFSP41YYDpWotViJktcdGA4mDxU8X+gAXT/6p1lSlqd9m+BUP0WYvN81j/C4h/s
	 eytAZL8QxDJnKuHssFBqOulkQEnQ0jMpWKmO7P6gB/1tw3yQecCahV4/ZCkwG+CBJyN/n
	 /Mqd67nU7eGQdC80/LcCXon5hVFwzpt4FByI/UmxuJRSI12bPx+qKlqW5NyF3uPlJ9Ygf
	 JN3M3+MwuN9SGgTsViq7BAy3T0L1YY41jG3q1kltfRVHGdprgoUzlLlg1JGSWbsCdEBV7
	 E4g9p/pb2PMveXtjQPXxGmKbMrahtNm/eK83O9Mhxv7bm4vTf+YfqiO+OorRKESrK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415960;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
	b=YjXL/rrHPsPvHlrlkUpFQ0+8HHxG5rMxCOYA1ztyLIpLQ8SPEy+2sALybJGsBWwBNIfC
	 JOCSkVftmW4zqLVX8NFr3V0nvuMJ1+7HPMsncgGnhhDYz389h05tE29kDB5VEjz4l9Fae
	 F48z18widspDbT+o8TBcFgfsBm3RHd0X9E9048Bi96u7B+jZLG9rVV+VpFcEChMWC48qf
	 xB7FuntpentjTJB7wQHd4DRkCMiuJdj0ofbY+d+m6l1A1NCuZa8DMbt8Bgry1696eNkN1
	 1BpsolNte62lHEHfws/NE1w0jBFxSGWuraZlVsTzmBzWP88m1+io5n5NQJSUGjGdXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="e/UzIpX0";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE0E606A32F
	for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 10:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE0E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=e/UzIpX0
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so947698a91.2
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:12:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415959; x=1798020759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=pUc5SPS2Kf8Qdw3m9hvmXdPf/0g30WHshkXdi5/OH9BOBJ3x7Q0meCL/2j5Vf1TJI5
         uVgYYk72exaV4ZkJWl9jSgpydInBMwYbypQYFxf+uNMy+DU+Zkddaka+E/Vn5ExQxn2B
         Z/DQKtkPMGjZN1/3fI0sGBQnP8tFoYecEwNOvdf4mi6bXdCHZEo4S2IOStY0NoI4/E4z
         JNDT1chAqPx1YBlg9kzGmQfwXxP7vbMJLzqw6Q2o06dFAY058zHomP0Hna1Yg/kZ2+il
         XOBIbgrqMFBP/qTRpzXGPKRzpk+tbj5bj5gjdU8RmANkPGMkLT+3tvPoTa/mf2wuxTaO
         y89A==
X-Forwarded-Encrypted: i=1; AL+hErHF8DhPOSerrWPcIcrez9qQSvDKM9wykHkYVSLYZK8o35KGgz0EwoWnTfON9aYRD2osOcJjCa4pja8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGvbafpdXtV7KGNEDM4vnkPKruWz4gZ405ZxDlZ61Q5ihmzH3E3
	PqlZoy20cYZK8qTsSS+J/1OWLJLSsKrCciA3iyvS3BEw1CZuL+nysiG3Mts5hJOU+6Pid3RQZYK
	M0qGZJuVYenWWWhYLHskA1iCqAUAiFFlp5HYdLq10/uNp8G2XXwJX13IayWNZnEBMIPmyrKOcwA
	yp1zHEe5wJW6ZeOPXby2jMcsCrlLfQTAWhR5F9EDyUSknfcZ0VIMwEoKZMTkrscIWlltiTWXzjG
	5qvui2ocKtcIPsmvEw=
X-Gm-Gg: AZFdTZftzc8OjAWKg8oiSC6NWAwbdPcVvEKSW4tEKARv8oqpegOqyrC5BkxjuDIeGMT
	Wtjqt+O2qDYJOwTFvvZxu2xDEgx1ttTGxwCxHp/+oArXoptcnXYdxh+NXxLW2f/+fOPaBv24nJK
	kDze6cquKaXdCVUP/LjFaWZS9/p25RVt74mH8TJ49z/494RQ1Tc7YU7JkIS8Ss4SPChJJkuNC/8
	Pw68GZ/f0/n8D9zhvl/zJ+C37IbU1LBoNq97bglf/PTep5bJTpMyAslSq1lYEkBdXuyWL70Ywaj
	O8+BMJnkAjqkDqsmXqCEf/BPlZqayR+E2mnxC+eZGxA0abVLrgIV5bLyOEZXeB0s0U1ED/0YjwL
	ZCaHpiJRQXuHT1vOJZ1DZtxOEm0drhemiDUftjRDDt7FH/h5WL9VhKkdtmQxLboHZTgDuK8Nofw
	==
X-Received: by 2002:a17:90a:d2c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b94c772f01mr1253468a91.1.1797415959328;
        Wed, 16 Dec 2026 02:12:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9350dad09sm1954235a91.8.2026.12.16.02.12.38
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1872361eec.0
        for <brcm80211@lists.linux.dev>; Wed, 16 Dec 2026 02:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415958; x=1798020758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=e/UzIpX0uOYmOU3m0JxrG9vWj/j+Vc1WC27iO9syr6y5JcHuftPtkzjf8jZBWSPi3M
         lJl6g7yI8/nU5ecL0092Ri+Bpkc7I5W3tgoGlin7EYsKWo8xiALHtbKdTTnqu1xTRyFo
         3/Nvx88I8Bs6SRvE1hVfCPVZQttlQhcdQBaEY=
X-Forwarded-Encrypted: i=1; AL+hErEWrEnPrgDCX5LFbHp6FdcVayaiKzHRg2b0v/bkknmyWkgTV9hhoijF3Yt4BHfMsn0wZqdzThA5iYY=@lists.linux.dev
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602058eec.10.1797415957655;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602023eec.10.1797415956872;
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 2/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Wed, 16 Dec 2026 11:12:28 +0100
Message-ID: <20261216101228.1677134-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-3-kudzo51@gmail.com>
References: <20261215144412.31778-3-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:12 +0100, Kordian Chmielewski wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
