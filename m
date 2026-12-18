Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622985;
	b=uDbrw3aFr0mx4KQUOhAkFgRquYIAsJ1I32OqpbIKOWdlxm1JoClpviHEV2LisJpf/k/o
	 BziuZBRJI9R8pFlyzxhZfn3x7DwQcKxePhmCx18P6ThktvVawK3TPQ++P6URAxad5DPcD
	 Zgme6SCFSQP0gnUxxNDpJEtFJIDm5v7a+H7D9t7nDx6CmGiRohFhI7ine0me0M4P74AVi
	 dCqkemgJNxzPE3W8kmQNGew82LNECDys99ZAwgYp2+Z5jMeGx8zJPciJslXEcblVBEIqc
	 qfkMoi1C151FHVce/IS4fp+s1NJ5epyZLT8pzMxwR+uYaSay9b+QttdbEAaN0xuDklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622985;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
	b=Auyb0p5a5SGadDoDbHDljmyQKrTTPmF8v52GOtb2rofVj8Us6NbWwI3HfWzfTQCprJuh
	 fjomsUMQO8eGOmq8CADM14slgvyIPgjrPzdIIKcnIDfcrcNxqu5HA9Ge64Zmcyrl6icFM
	 xIdMecPQnZe38VZYgJIlcA09chcBI3B7s4Hsj8zYatM1CnkvTb1WDzwoKyELBCOuCzPch
	 09VF8ja/hREm6DXvs441NJl71VQjzWaRbUWpFxJdOJWDdJs7Jquq10oRLdjg3BS4J4pSy
	 7kKlmE/TeN57zZONuujVFDSH+9Io2fpRpicBf3ZlYknd16xHrrpu5XfEF29cxgnqzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JhKi2aHm;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC6606A32D
	for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 19:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JhKi2aHm
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so24325867b3.2
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:43:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622983; x=1798227783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=jldJG3RHAgcGfhv5hJi0lOKNV+h7UGLJUnjLYZWow9MFS0pwOzb6L8hTT4R9hBOIkl
         924o30ZjZ5H9R6Kp0AB4GY535+zRnEoRb6yaC6tmv+0WrhxftrYILdNsd+EIDfIrF8kx
         fmuvm9R1q9NkUUd6dHOqdt36bCe2runibry0PXk2uX/71VbqBykVsEh2arHkoDeTgf8G
         PMjF9QFh01pnkHHO5vVqMLk6Y5hXE88F1TCgyE9cUv4RNjFp2jOvX2+vv5iRVzJ6e61p
         Nurcobe32y5y/Hmc5XQo6M62vT74hNBUWDcyjFBxOOC0N3caH0w7u6FuGGqqLhLm8I16
         U/Rg==
X-Forwarded-Encrypted: i=1; AL+hErEM0+u4FsgvMHGNTTTTCkpSVafx0bo1z704gimDbsqiie0aKsuvQB8+QhP42Cbb9bxmfBtDYbzAwo0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZxP7OLr2EZFJvBgGNfsCMnwomY+1Fo16yAYEDPdrcyoMgdZLg
	xaYPSSpJ4R8XQ7/r0il7BW+V1RCivvgAOVSo1IdXStpUm42TBj8unIKX4EGfo1p1TfHT2XqfrkU
	bOCfGXB88ImUZcWja/FEo4Om8q3ZpIzF/Jb3IGuY7Fyovh7S4aoCAXkU1STAeTFrhY2c8hRjmMN
	LqHmppxcAVMHisN/yNVxBt7XaqATBCG/5/uCp0khyVdiv0ZmaFwuOsI/tonCnYTxmRGMrWj2Xin
	+CAKRFHdbP5hAJ7Ftq7TQ==
X-Gm-Gg: AZFdTZfzPdfvE6d1G7Vog+gCk6lKUKrPyLQV5cd/oa4wf9y0tglUQ9B9z8RzcfkBUmN
	ZjGkWFghtqHM13SzUTJndcE3CXg5/gz0pDhw//kfYosP56VYzBGvGOmObe6aCuNvgUkgbIArHZZ
	Buhkyov6R5SlTSY2En5YEZryfiSylwfeXUditRS7F0qk+dtzSo5uBLzvulIXQqgTBliRtl0giLl
	gOv2oewTgBrXXdp7pqxzYeZcPrzVwi+zY28LI1aOHqmHdY6NMBmkZ9D0OFQSvg8eBlGOM1J4kkp
	4PIdbvLZyhiGt7fbFnxuMNUBxOBk+4tMwd8fnS8E1HSCKdjhPonN0RwswPLSosLGJRPjSOyUutd
	D4JswPynXj01MRdkSiAZIbE83w5CK1aLlELoaUVrph1SPIgDAstu2kF4j5uvESK/xtlcG377tUt
	qb6fj3Mf3aYA2Jl7yrB7Q8gzJmtS04xsFTRTKzWcjxqqNs6c6FkqN6
X-Received: by 2002:a05:690c:e011:20b0:8b7:f009:2587 with SMTP id 00721157ae682-8b7f0092cd4mr14557687b3.31.1797622983338;
        Fri, 18 Dec 2026 11:43:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a843604csm2967807b3.18.2026.12.18.11.43.03
        for <brcm80211@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:43:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so242046585a.3
        for <brcm80211@lists.linux.dev>; Fri, 18 Dec 2026 11:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797622982; x=1798227782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=JhKi2aHmDW9kAW77vr19Y6DiXezrd5AedwYNW7xTeLGdEygnULqu280DPS8WLLi5Jb
         hoBYTRVFjk3R8c/EMiNQjVKs1Q4eIxHneUxNQ77hUSF4I+Nj0nXHnWIA41pHNprAE1Qm
         Dv8OOCboIZhly62ov/q1bivPP9gSBWln27jSE=
X-Forwarded-Encrypted: i=1; AL+hErGMInhjeTr3O9dB3qp5QQ+26YSx1EtEtaLTGqbzggP/dw6f4zriMSVL50ynxF/xq8Z5w0s/XnZC1Kc=@lists.linux.dev
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291855985a.29.1797622982527;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291851385a.29.1797622982055;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm604741085a.38.2026.12.18.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:01 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	Bill Wendling <morbo@google.com>,
	Kees Cook <kees@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Alejandro Colomar <alx@kernel.org>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 18 Dec 2026 20:42:58 +0100
Message-ID: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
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

On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> In preparation for removing the deprecated strlcat() API[1], format the
> complete firmware path in a single snprintf() call.

The v1 code concern is addressed and the implementation is equivalent. I
agree with Alejandro's comment that the commit message should explain the
removed conditional: an empty mp_path emits no prefix, while mp_path_len
controls whether the separator is inserted. Please add that explanation.

The generated-content note identifies CodeMender and the part it produced,
but it should also summarize the prompt and state how the result was tested.

Regards,
Arend
