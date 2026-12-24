Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099401;
	b=CiNHuMMjQ5OKnyVPzCEI78zPGGuxZh+jJYPjR2ik6eA+cmcF/jwlg5rR2Rqc9Iu2hFly
	 MfVt9pLbPjl4dhEVVaAVCk8/UuCLSbotc9GsivJmemL2s5MOwBALvmQbXUw5HojqpeNya
	 tDMSGPU7atvibTGTtYAa7nxnLjP6xfXlc/N1R9IJRW4GLOlfIPu5E8vphF7vuFXMGx80+
	 l6tj+QUoO58MLKewaR2BLiJraSOOqVtzPUoNQ5TRikDlrJcBA9bXflMJLnQTKbcLkv3aP
	 jV3H6D+M4TcOVBRgxEdyeOJ0YLn74mmQ+WHSsDAze75WyChBK9VcuD9xIsXxWvG6OhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
	b=n/5N3B3Cmsk+P/EcntshCs3hezBJD52nPiuUJGIcgyYMh+FjiA3WjO18ZrpBF0G5NFO0
	 /4rL2Lw/Sxa9oeKnLfVNTKByeSwtnT9EKYsrRLRhy51niXx5GkCoCPt2NUZdysNIVUtbF
	 KY/VeTDL6ENo8JB7oGl5A2bSXcgm/5Eq43OLSvc3VET25HXRi9VpwaGutyVwStHCgDBcx
	 8JAPSg6N+dxwgHxhmx8iXG/85JGk/3w/0UZfMp3Cchjzjkp1S8WhlcxqxbasXQYQZbHI7
	 D+l5YfU8Qeqr1N1az1ZXpE2QUlrrW9woV9eFpfSj224ahce6bQlQPLf6Sezd6yOmjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S54FnfVM;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA61606A31F
	for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 08:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S54FnfVM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso77074eec.0
        for <brcm80211@lists.linux.dev>; Thu, 24 Dec 2026 00:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099400; x=1798704200; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
        b=S54FnfVMSxaX+6twCD6PJvzQhsH9EA/0qOhw+2b5Lph6fliuw9Jvh3LJx6X7g4C6c4
         hyoFPjA/e7Wsqcp9pVt/kYJLutl5SHgANiyoK005nivPJ4rtI3PV3uVbTu6y7YYR5BCm
         IdgdAM9qVfbrRykr/0OPISB16nDACoDject5rJfYQxba19Mx6p6zlR4qu56h4cDF8du3
         8Hb0iXS4rnAPRfUWKU2rIkZiA8SaO85jSGojgqgv72uG3IUb5Oj8m8ifI9+wxsIqp9r7
         kFOVDQs6PY0CNr5jLZ18yn9XNdNr1kc4b12lY0oybmX/WEWsthkM8Z7u2YVFUwESx8Vr
         kWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099400; x=1798704200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
        b=rusXvTQWIdXEKOaFoDshkjfg73flNiIafmQP8I/V9+5V1At5HsHImi2nnTDSRg5hgF
         YQR97anePmTqcHB0Kcvy4PLzLVwm1/xBxQzx47QOW3hXMLmo3e1+9l+uehxz9UDySTPE
         L5+4m46nxQxrr+Zt25QfCRp6zNafWENLP/hU/Oz4iUcJ7e6OUaNUaNVtYFC7tdGHbg5U
         V2JDFv+nV2izcB6dlctM12ygNf5klDqD5sqjktiUxAqDodwEAfekmWbu9HNEDOwkPkmZ
         LDBRlVUPIETYlEq0m5EFPVggakLXydTcpBznmWN2TbkNkue6ae2Zseqm0aVwmMIQMD3m
         FfBA==
X-Forwarded-Encrypted: i=1; AL+hErHoBWT/YR1HX8iLJVeSRdU4cnrOpTDsibKV0ECYa+Lio4ix2+SUEBU6AeLjgipwQ4KnR4f3r7qgnag=@lists.linux.dev
X-Gm-Message-State: AB4q+uGESOW9S2F85mqhHObrpXSR3z9ngUxGB6s9SYHRxb+Pp+yvs7f0
	uUd18WKGUSnLmWxlyqmJGAy/IS+WRUZV514Lkx0qixx1QfLgI6UrWpbA
X-Gm-Gg: AZFdTZdpAEtErgXewolrk254OUJQooFgCvhvjofAZ4TTTVb6y5bx+wwNMxqT+9JzNLz
	TUaLeKC5cBFlBPhUe0810RRQejSRDnsyzO1ksrXct5xtHp3AoLL04GykaHAdZN8ULwrgOFZC03J
	n3ddzlznIwq98e0S1osRSpBBP0fGfkTma/Ozb/yqsHbQEcAMgfsrX0KzhjsRPAKTEuGgKefHH4O
	5dcFGVbA6KA2nFvLMt9AnDNjaJ/RK25S7P26X/EE/aqVKxK7sqfPYIB4pwVyWwOkOpZhsuBNI/a
	SghFcCYRb4rMABcl0hCKkXzbYhY+JcXmj0EOKIWbWPFSipXCjJHo28liRV1RbgKigekb3dbcSKb
	7gNuAe9j8xQRrLBch4tQ8933OsUDwqli/nJT8aKprAmijzlSj8Y+TRf1oz8yYP5yYomrkr3sXD6
	jyV5wz0U3+JkO6Bmp9I48XBInSY7lr5dFewkgGMpRo6haqh+eej4jxe9yE8gt+IK3+jjc804yOh
	CgdtCg6eGBjZBKwz552BWsxdOaOmDpPONiZWBunyU5W3WYX9MgxsPx8of+WO3/BLCIA0K2zBUJL
	W+uWaEPyI1Y/4ivfspIrMf9gW+ULHVMMNQcmz3dl4KXWfkUP+gvQooXCqysITyYgTF2Bc8Z4lmp
	axGwR
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr10788049eec.30.1798099400114;
        Thu, 24 Dec 2026 00:03:20 -0800 (PST)
Received: from homik.search.charter.net ([2603:8002:ad40:56f0:7bfa:d282:2c45:13c2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm19205679eec.0.2026.12.24.00.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:03:19 -0800 (PST)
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
	alx@kernel.org,
	nikitash.mariiaw@gmail.com
Subject: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Thu, 24 Dec 2026 00:03:14 -0800
Message-ID: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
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

An empty mp_path contributes no prefix to the resulting firmware path,
while mp_path_len and end ensure that a separator is only inserted for a
non-empty path that does not already end with '/'. This preserves the
existing behavior without the need for a separate conditional.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Bill Wendling <morbo@google.com>
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v3:
- Explain the removed conditional in the commit message.
- Expand the generated-content disclosure and add testing performed.
- No code changes.

Changes in v2:
- Consolidate the two snprintf() calls into one, using mp_path_len
  to preserve the empty firmware path behavior (thanks to Kees
  and Arend).
- Drop the inherited CodeMender Cc and Assisted-by trailers.

v2: https://lore.kernel.org/all/20261212071910.311041-1-nikitash.mariiaw@gmail.com/
v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@gmail.com/

I am shepherding this patch from Bill Wendling's original strlcat()
removal series.

Original patch:
https://lore.kernel.org/all/20260915081910.4142719-12-morbo@google.com/

The initial implementation was developed using Google's CodeMender
agent as part of the strlcat() removal effort. The agent used tools for
source code exploration, modification, shell command execution, and
single-file compilation. The implementation was subsequently
reviewed and revised manually based on maintainer feedback.

Testing:
- Full x86_64 kernel builds with GCC 13.3.0 and Clang 18.1.3,
  with CONFIG_BRCMFMAC=y and CONFIG_BRCMFMAC=m, completed
  without warnings.
- A standalone comparison of the old and new filename construction
  logic covered varying path lengths, empty paths, trailing
  separators, basenames, and extensions. All resulting filenames
  matched.

No hardware testing was performed.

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

