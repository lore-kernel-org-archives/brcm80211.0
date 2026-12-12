Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059956;
	b=nuwnRL/5J1LvBi4OXU/YM4Rhw8y/Bxn/qs91kMdXWUmsc0V4ALR8sttnzSTHPAZzkeiy
	 /jETZhmlWSu7TATajNhbAc17gkJ2hfcdfjIRoZC5rggKmIdFkhkUrzYwk2hM9VwdqfAnb
	 zCUqfqGxhtPb1U/5TXFf+7R5a+9rZTdJil7O9pN1L2jkthiAkqv5o9A+gI7GYqOAzlATQ
	 CNqRdFJcF1VB1A0Fv7dDYrrBQpZeqciUQwVFlD+NbRnd8CYyLHv06AaxQymOLfsaBAiDO
	 KYtGLeENGPA1/ceGJpz6+gSKgJ7WK43AMaeYDYIxrm25oOO1TsO1zbI4To0QnDooEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
	b=EkBdiBdf6mnlcg26j8IaP4BppodLFW5qn7s7Ut60N015Wvma7sLP5AaRw5nDSVn/gka8
	 CTf4Eik0d2MQVkVRjMrgAwz/qR+bO/t4zoD/mnYKDxSDEYOCA0+BMsua/qjQ+ljkHH1fD
	 pe8xSqAoOQzBNzVWxV/3XJ2lT1N2S9W7ITR8z9d0DlQfTCHQE+4EA9vcf/Yv1GoNKEXAR
	 mB+vTOrsznYqoRwiM5TG37wrLZVGy156VmEWetTcyS/80cc0eyZJFIT95V87uDLXM4a44
	 GtQTeopm9yxE79y4cqrPTszXvp5dPhn5vFU5OqxjWe0AuRDDm36D3lGuKZOQFGLqKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnlxqeWR;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C78606A31A
	for <brcm80211@lists.linux.dev>; Sat, 12 Dec 2026 07:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnlxqeWR
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3272402c88.1
        for <brcm80211@lists.linux.dev>; Fri, 11 Dec 2026 23:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797059955; x=1797664755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=CnlxqeWRglJ6uWzn5kgZn1ZdbtgICP+YQEuWD1fjXTz6JNONQo2YHUXwspFy8Yt06v
         PRlqX5LY3JTM22LjWtaKBTaJUTJrNTHKDAcNq9c8TU7GEdSLDTCoh36UbpJ1Lq6vnNaD
         QQMD4W2DJmxZkSAyYKYfxpWtgnXviEevhW4+jzTEk07RZSooi2Qa2NIzwdR9N4TRsLof
         e3+Bw7t0qnGcw4ijQ+Kkir5BgZVvakoeNfMTjq7PKdLm9fnPXgcvc0NZDCIkHT7Tk24j
         eixs3x8qLUEJA0ur6qRTdtzP3i1Y/lYLn+XzwC73gn2w2Oh7R10iSh1Am6oPRT5Q0acV
         6Cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797059955; x=1797664755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=0vwRrVZTMbccuFRE2SHtCdXGERwadimRI8A+FOieFpUWk/1hTkEHL6yGdYV9JuNNKi
         cKJhP332e7SRpFnWOOePM7mwwa5+jVqCYNIPMZTYfxOfZ65T8PmuiB86HBHXsvWboGpI
         07hKN2x7KJIpyzFTNVx077/5zVca8qQ4T6mheho+3Jmh3lZV972l/Ua5VKYz/585Tuep
         rMP2XjYtcsyjAMiOnmwsWvxQAh/V+PvFVtHRCRVYntcCG+VTsRO+771Jd2UJtfh9Wc6x
         ohf6/h56rMRv/uC1K6jPUh6qJwUDgM+UknRQmMx7tV1NnXHZHyKB4Xxaq0AanX4Fydh2
         fgfQ==
X-Forwarded-Encrypted: i=1; AL+hErHWpPraWFz29kobg9NllhM0GaMC+1JFKnzJmG03jj8Keth03+taDUhXEMX5dfBn7kH6ILOoJv0hjSQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHe79t8nWI0jEQqIG81fdPniW7no2Yels3cz02e0MMCyXsViNzP
	TIQldh5QMRSW/B8E3hvedIeKovzTthcTjFQgrG4rb0siiy/7hOoRKkkZ
X-Gm-Gg: AZFdTZfQs7t4lyc+LGMvaspo9BYOomVPto8cs9MJJ5IOqiKuSYjnR9bTi8S95N+BasF
	Q7DRV95OE1/t5xjkKPbu7b/SglfhVqtPwVwIfoxSzn919iSa9+JgjJP5SdBIgI4ry2aKK3YaKZA
	DFTiCAP2KjjFDXRE2mul0wDVfK5b+0X7lOvaJd7EIggtX42WdJJ+KNG0vmWWfp3FaN0ZY911vi9
	OiNkzWaPIpPqdCW/ljo28ZEkP9Y4ktlm2FlDP6/aQNJHMIZRDZ+8B9Nu7TBVAHCaYu6Ok/orgJn
	gw+AoyDEJC+toyTbT8UTkmSl3BosUzDP+5VY7XaVgTBTIy6NPRpp5OQItgHIVG9xZEX1lqYan/t
	fFQh/IQYtp11iEO753iU70FWd1JcDdxC+KvYDZ9YOPWB5lcXk6g3worKoOMCB3xmwhITE4Bvejq
	6b3qDkBnqIcHiH1nf0tAD9nLL/lqjGyGSK2hZOi85p1Pq+zie++2AlE4YMrWsUTiktG16ieQbJK
	8/eMtOiR2IeF0orktHkBG+pyARzUQXhU8Q+RGzCMsm0z1dcH5CFKsB9Don5xTwGPA3MY3JdPzvN
	kS8xJmgCViCLQKSvCQqNIkI3sCZZu5Y81hzHqCTp45wEkhLHl4XkOw3p4M4=
X-Received: by 2002:a05:7301:168c:b0:378:1191:43ca with SMTP id 5a478bee46e88-389fc9450f5mr153841eec.18.1797059955169;
        Fri, 11 Dec 2026 23:19:15 -0800 (PST)
Received: from homik.search.charter.net ([2603:8002:ad40:56f0:59e7:b804:1a96:efcc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm4586158eec.3.2026.12.11.23.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:19:14 -0800 (PST)
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	morbo@google.com,
	kees@kernel.org,
	justinstitt@google.com,
	pkshih@realtek.com,
	Mariia Nikitash <nikitash.mariiaw@gmail.com>
Subject: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 11 Dec 2026 23:19:10 -0800
Message-ID: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Bill Wendling <morbo@google.com>

brcmf_fw_alloc_request() constructs firmware file paths by chaining
strscpy() and multiple strlcat() calls for the module parameter path,
separator, base name, and extension.

In preparation for removing the deprecated strlcat() API[1], format the
complete firmware path in a single snprintf() call.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Bill Wendling <morbo@google.com>
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v2:
- Consolidate the two snprintf() calls into one, using mp_path_len
  to preserve the empty firmware path behavior (thanks to Kees
  and Arend).
- Drop the inherited CodeMender Cc and Assisted-by trailers.

v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@gmail.com/

I am shepherding this patch from Bill Wendling's original strlcat()
removal series:
https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/

The initial implementation was developed with the assistance of
Google's CodeMender agent.

 .../broadcom/brcm80211/brcmfmac/firmware.c    | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
index a2ee7b43aa21..bf2330abe79d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
@@ -850,22 +850,9 @@ brcmf_fw_alloc_request(u32 chip, u32 chiprev,
 	fwreq->n_items = n_fwnames;
 
 	for (j = 0; j < n_fwnames; j++) {
-		fwreq->items[j].path = fwnames[j].path;
-		fwnames[j].path[0] = '\0';
-		/* check if firmware path is provided by module parameter */
-		if (brcmf_mp_global.firmware_path[0] != '\0') {
-			strscpy(fwnames[j].path, mp_path,
-				BRCMF_FW_NAME_LEN);
-
-			if (end != '/') {
-				strlcat(fwnames[j].path, "/",
-					BRCMF_FW_NAME_LEN);
-			}
-		}
-		strlcat(fwnames[j].path, mapping_table[i].fw_base,
-			BRCMF_FW_NAME_LEN);
-		strlcat(fwnames[j].path, fwnames[j].extension,
-			BRCMF_FW_NAME_LEN);
+		snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
+			 (mp_path_len && end != '/') ? "/" : "",
+			 mapping_table[i].fw_base, fwnames[j].extension);
 		fwreq->items[j].path = fwnames[j].path;
 	}
 

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.43.0

