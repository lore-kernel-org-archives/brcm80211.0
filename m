Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955710;
	b=mUmKI6oHuQ9lhk5/PlHC39W2prYq7HPZWNmdShP5OGNiZTF0o3nlEAlaNJUjf1hzZV5u
	 JHx1I7ph5mpYsSj4JjFbe01Wq81nFrW0QhmzIOBcMGvPE78n91GmMB2Qxn/yslXiZsm/f
	 dfV/CkXqHRuVte5Cm78zv4/DoIr7Cfrlu6AFURWGz6KfTinPNOjUf9unNsDojaS5QBG+M
	 AF4mJsmuBAl+tus8MSoFhge0mb2iz2DPDYXVPGee/z1SE+XkJKsCTABw12GgzvjXwfFZj
	 hVgDhdBh2Bohr4iV2sXc569LiGigCrjbUMLnzU7f7oVZBKTjFZF9QLIvFU1mOeLK4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
	b=0vRDUzpSIHFpLXp/nKG+3OIZqNb9kL974rdJ4hlc4QtIH/C7O/LZahNGrLaqVSM42LKC
	 ViMhnjgfBPnRuqGIN3fLXEN9E15K8oKwaohN2TRFkKHMHWVPVKvKlFEMxvOaQedTSJmwr
	 HhJf/FVuL9laC7QjhyzLwYt57duDBpN4L6txfRqlDyqJIc2GTaNhYSGoT44nmVucFT+V7
	 Dan0b++lkThaCdOlYrK5aNKlTobafcwpOvGysHoEa4CJEFZUM/hNVMLetF4SMhXZnSIPo
	 mN2LwcxGXrpankS5FY1TO9UIKuzPrhmCFKXIRk8r5pugR3lIz5AEKhrJCQSGrBCu8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqebyBjo;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BEB60A3813
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BEB60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqebyBjo
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1102528a12.2
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955709; x=1798560509; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=aqebyBjob6+uT4jeLHfpVrVFQcaFhpv835SV3RLLXehDREIwZ5X13a7GSaSP3z0xDc
         INI2Yi4nyU+u9XmmvzFev6OptnR1msJUYBEA1twtuI+X3tZyDckskOBMKWiPN10AWyPE
         gYlOec2Gv2on2YPtMrqXZxS+fXDXDYQJYRyavWS1hnfLrZ5J468HtvUcCVRVmhwmRHMb
         cBCOunoGEkFBE59MXT6uR34lfqo/0EXppPRkWyxm9QaN0cTktWGKZ2P3qz/3Jonqv1WF
         NgfKyk/lmNBSUBtoVH8Sx2anEUvV07wKZlc3jK0BemzE2Vmc97f1usL7tT9Addz4MwZf
         xSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955709; x=1798560509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=boq0p3ZhwsRLljz051bMFfcCjSAr26suW2gJsTGGhIk=;
        b=AZaEGi5sVJOJi3IIrP3GBY7ZdnyRHrUl2HHWPIGajVeMr97ZKBso9CrI0mhqKPNFhv
         tHHd5NZqH+9x4jyUQchC+2qgBeMnflnS6ZX0un25gSqU2IWLwlwQZP9DnOoL9CcHglV9
         WAVmNUfxzBc2nKevllNW9azKaMDL5QvtDyycsAgia3qUkrycjRn5eswbthJZXlqPb7wY
         n0q5sJG2A+r08Bx1nisC4TVqEup1l86rw90/RCb4GPe0jD4QWgrFGPoGAWS9U5yNHoEM
         isb9B+rW1ROCUUmLb5Gv4eiWiZXwZ2gnSRF3BnlDc1VPuksl24sL4OUaOMH2tt9hmNLu
         BrEQ==
X-Forwarded-Encrypted: i=1; AL+hErGBw5flG8YhH5tDy1hdwGt2F11icB6+RbpuuQHndqqoHELjb/nXkwJGlNJHswBl/8hRxSwygkunfos=@lists.linux.dev
X-Gm-Message-State: AB4q+uF6NLNsswMUXGpGWkIMD4VoxOUGT3IcY0ojbkrOcLUfPL0P6Lyw
	m50df8uYgSiTiykuVxQs8PAOnmO8Yi0ypkRIhPTEdrMMQeGssjQ6KBI1jFaLhJABlIg=
X-Gm-Gg: AZFdTZcNZSFy1OlzAje6VXcINb59YIKB7tr1sfT6hA52euTqAH9SDExfjKV9kSxkEPe
	WydyN5UXMf1gTaqoueRbVEsnyPa+hnoL7171XkbNm2e52GbtyEvnaMpvq84q69/ssgVnuR33GoH
	fn8nO6/FRPXFpG9Xh3yx4LQMHCX+3FwTxArRsBrpd542pdbIai+HpSl8bHipwtwpTmJo0+GpsYN
	lWFm6blvNBmQpKzzo3W+UU78djEbT2v3mzdzDsC4v1ROnnLsYWBw7hqd0obnZT+bLwVgodJPzGu
	03fRcaM+yEI1eDw/fdwrLlaQhmTxiRSNN+5rWtlLr19QjbcYVr/d1p8xqN5Vlp4Eymu53KmdMBQ
	uvTkaYS8yhaOfsClQQEl0z965TV25MHM/y8xULt8gjQyD9srRhf1QlaVTSxQp5XieIg2JldWQqw
	G7gM86kgjqxcb4vBukYGS20V2hCjOowInsq0vbIDnsvtlm7BssubojnKb930Z8FaBYmBqUwOb7q
	eKlJLj2kPIeOntaCPyvCT261mm9JBZ9HUL7Pd0ZkkYTRHpS+wptZmthlYdLc9bDNbAUiwDSuhh+
	Qp8NNwqYcx/jNsiJNl08vDvDM023VGPJtqewxmLLiDPNzPFdnnvox1a352jmTqnSH9jyQukx41a
	OGQ==
X-Received: by 2002:a05:6402:11ce:b0:6d0:7a88:6a62 with SMTP id 4fb4d7f45d1cf-6d2fef25ec9mr1503779a12.9.1797955708648;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 10/13] wifi: brcmfmac: msgbuf: do not free flowring memory with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:13 +0100
Message-ID: <20261222160816.946121-11-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

When a flowid is used again for a new flowring, PCIe-IPC firmware goes on
reading the ring at the address it had the first time. The driver has freed
that memory by then. This shows up when a station reconnects a few times:

  brcmf_msgbuf_get_pktid: Invalid packet id 1423 (not in use)

Keep the memory of a flowid until the driver is detached. Broadcom's driver
also allocates the memory of a flowring only once, so the address for a
flowid never changes there. With all 511 flowids in use, this is 8 MiB.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 0e1cdb039775..18af6518d730 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -646,7 +646,12 @@ brcmf_msgbuf_remove_flowring(struct brcmf_msgbuf *msgbuf, u16 flowid)
 	brcmf_dbg(MSGBUF, "Removing flowring %d\n", flowid);
 	brcmf_msgbuf_flowring_next_gen(msgbuf, flowid);
 
-	brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
+	/*
+	 * PCIe-IPC firmware goes on reading a flowring at the address it had
+	 * when its flowid was first used, so the flowid keeps the memory.
+	 */
+	if (!msgbuf->ipc)
+		brcmf_msgbuf_free_flowring_buf(msgbuf, flowid);
 
 	brcmf_flowring_delete(msgbuf->flow, flowid);
 }
-- 
2.56.1

