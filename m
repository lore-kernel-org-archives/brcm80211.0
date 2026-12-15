Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374431;
	b=ZGGBTlFeuSHzeV7pMD/i5Pozu7veSKelSflEhYI3UvCzfLg4ho5VG2uIXFDrPgqlbect
	 9Mz21hheZBxW/lbDKq2ecwjkS9ajaYBK3xx1vLkwh2b06FgUAyVg+2OMxmrjK7qqyisNo
	 mswSBB1GUrVQB20tADpEw5rge4BghEqDjuOY5+ZYsjKD+Iyy5C162PMkQmqKJFX6yOxDF
	 k8zwgqbEGUTKrT3XGuNfxWzwx0BGFohoDe7kWfBaCdW7axhxhAhkQaEDfSTBIJ7b0YgZZ
	 LQwPIuVMkpXwFdmUC9hWhwlpMMxZ1eHnb0YFnl/h46n8UGjsHuUI0rjvKmAJnV41Zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
	b=YUfNosN3ShT5djjiz60sMX6APwe5YzJqY7niiWQNJW93cUQCT6emHVcG1XTjXgo6WpiM
	 l6rwRVQHY8Cl2h+pyNd53PTrsCVWXw44MFHGZ5z+4GFtY0ePcW0F5G6ZCSPdWTwKEWBSX
	 3i6AHtWhXVfgyAyyIBEEU/52xk8dnMnCswSKrGyl0K3ztIAfbTBK9hU3UQ41b2Z9J8pD9
	 qKN/7xDzxYqid8+SZsqGYAmFMvhjPSZhkJoK7qLXnyniHlAkKARxTe2ucqebv+LGyPTaa
	 /ipkzespSYnqZhp+pZ34ShBHpsRgr8OpEG4OKRjaXboM/plcd942VRd4JT0Pme+vcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUJFWHvo;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5083606A321
	for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 22:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5083606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUJFWHvo
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so975543f8f.2
        for <brcm80211@lists.linux.dev>; Tue, 15 Dec 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374429; x=1797979229; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=xUJFWHvoV8NjMqFrpDNYYL/JcN4wuEePeSdPQ7ly05GVwjrem/rqH2yETqc0mJBZhi
         LCVZiTRKJLP8hgkI9+gY43ct5VqYVuEj4VoxQZU6laBSf2gicpJaR71Bdo3L0Wa7ieo9
         APmFRRR9ae7WCKrfdf7SgDnwD4paOSGgEgR/CPaXPclFI26CajMcrrA0NgcAHAceSC5e
         /lRBrTE8SbksfiPVKtVre6x/iHF6yP8BqgfqlxiykfFAiVq+dHi6RPCLgLY/IZwlUkE8
         BjjcxxoMQTYSyhYYJffAGwamPiLENKIS5eI6R49mrp1PzCO6toQmp2qKbN4zk7spfitI
         xk4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374429; x=1797979229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7zXo2sHmmQtazE9y6RfUaZjue081ND35+1SHPtHZ3M=;
        b=pKYe/Cc4L5N1SK2b3zWj824sDBLJ1yat0bUBtayXejzEIQR5GG3oz9+wu2uPcGuK7Q
         XUEy9fX+W1FBIl03iZjJrSGsi039BMkkMI2fDu2ppBnVhj+/jF4Uu2+bLIlvG44HvWRq
         r4mMbAaUQHFgSCxrxVgX/SVKmuNRJFPtg/h88HUBpn9fOQX7r6JW/S+P3MvEeOV9KmQB
         pDg+esIj7vxVEUC6pAONZJCzJ8eEnko+jDaGNZeH2qAmgsJ7pm5A9wxEH3JP5MhE3AHc
         TemLK/jE5GsplSENiN4Fm101FRS7scCeyizdG3cMjVj4hKBLDwQtekaCjnkc8D3+rKfQ
         N5TA==
X-Forwarded-Encrypted: i=1; AL+hErFQbaG2tvqzG17pg5fMpJt49m0pNmmpqt37l52982eV3xkj/trrkl890LPuvl3Iz9oIzuLOLyh54bc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVd4z3M25aKl4k9YTgfI60lZfIH/ntDPRQ3kjOXlSyjr9NSCtG
	umX14kgQh2J2Eoru60O2FZrp79Yujg71maam9Rl1xK/YfznWGQOsv/lJ
X-Gm-Gg: AZFdTZeL7cQW8fbA1qOHXn0w3nx4IwjdlsNhTnWYHozzNJ4xMJ9wEVJylV7RlbIRQcv
	SpU7iWGPqIESZcNjFSOio5SIKBx/JqPjXoFmAaSWmU/eHGdi/v6pVh3uyd6AAQ9df5uUmbdKeRI
	6R7ovXPRa564rKBWgqoPafS3ru6qNUrnbD3F2rolFvq8THXqmrPdDrX89wdj/kZYKHvwYmqK9lh
	o4jCyTS/zUb9ERLnCXLzzWkFLDu4rJhe3wajCD6RNlXqYs7Sto3Dl5ceK32om99OLNn5Bp//8gw
	VznF8TolxN+Px+f0ts6JPyKg1TNCQlyT0PEtotZpbY8NaR9+XXh8DndJwFCwrDIFjjaQMznnU3t
	GxMpk5WiFHAg3N0PSF3Hmvt2SHnQAVRYAEv7g/wiNbpteYymzr03W8rl93RhiE3szX0tNdrvpAb
	ETDLvNUp8krfeOOVrnGSgMZW2VMX2f3eV8nch8lhdXOBT1SL0HMVzgccSlCF15ItDvBd+TBNUZ1
	0XeHWCKcnixtzpJ/JDW/6yo4046JobTY2hBIZXsRmFrPsb0kS9ZF0nJmE7ryvm5TDIX69gMfIFq
	bQ3uCI0vVY16sMVv169S6SX6OcY=
X-Received: by 2002:a05:6000:4519:10b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ea7f2948ebmr363030f8f.42.1797374429236;
        Tue, 15 Dec 2026 14:40:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm1303770f8f.10.2026.12.15.14.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 20/25] wifi: brcmax: add TX power control
Date: Tue, 15 Dec 2026 23:40:28 +0100
Message-ID: <20261215224028.182489-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266743@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-21-wafgo01@gmail.com> <sashiko-outbox-266743@kernel.org>
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- brcmax_tbl_write_stalled() is gone, brcmax_tbl_write() does the same.
- a * 128 instead of a << 7 in brcmax_estpwr().

Not changed:

- brcmax_low_rate_adc() still clears STALL_FORCE. I tried the restore:
  the idle TSSI then reads 0 on both slices and the TX power loop goes
  to full power. The vendor driver clears it too, so I keep that and
  added a comment.

Wadim
