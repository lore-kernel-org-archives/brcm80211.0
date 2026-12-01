Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116344;
	b=tE7shtYaHr5bVZI6VTEs83OcqLhTK7wnZGzNh4kFsQXLcGEHeeoer1zcV5uRzIj2bTIl
	 kkvcPBjk3APpu0gcBh8Rti0Ztz4AUqKLGwHcdVNJDm4NP7Tf6vgd7L2ewuphg/syjuVo2
	 a34+8JIuormCTq4fHPxwyW3OFrcm/ID8pBa/Fblvo/ANNqq+Qg6JaJ24EX3Xal8f3uWgS
	 qJoFqbpki4YhqLzSh1LHv1hNaWOofXH5XeW6OlQeV2TagOwtpuTVCORGUdtEbpAbpTlr8
	 bI70Vv13BPRqBDioBA+7jDOAIQt+GScqmJEU8AW/TBn4fNojY7rqYe/y7rF1mnhokbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
	b=zTzE+rPUR6MDyCZgfGJNBy0Ge2oB8fUW2KA028hhA//qoyAxHVghAF+X3G4Co19D11Fj
	 0XlfBhvb8v6eHppmv07yaofvflmII5C4TlBnU2zCyjxDsfi3uOuW+TDuhK1qjBkKaf6kU
	 jMfC9VPSrX1q8YTcFeYM8gr2rNnV562rT5M07RVKoDUN7JaTwFKO48lKTvjywRUA1xz5V
	 rYJH1jz3mxdflg8DRnjc4efb4gqc3PzW0X0oOLJ8RZnpbiNzLDh1bbQIR0zlFqR9YolT1
	 qep6Jcsyew/LSd00ndND1Q/jYwnzuJ0XiGp+GrZc+fhGHESZCytIWxMmr9cbrEzX1zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlmss5ej;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C733606A31A
	for <brcm80211@lists.linux.dev>; Tue,  1 Dec 2026 09:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlmss5ej
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so17540245c88.0
        for <brcm80211@lists.linux.dev>; Tue, 01 Dec 2026 01:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116343; x=1796721143; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
        b=xlmss5ej8ysaOvBfbRlK/LrMQWD84RT8qyHvsvEP+97fENhXOlcg64XV2GsNyIy9hW
         y+8To5FyhvBl4CyonjAgl8+NWojuCARVzhLuWLcedtnhylF7Ph7HygyTXmSljGvJk99P
         VnJoOfbLF21YB9KuG6sdS7EumWrO5dw0E7kkRyLTyl22LE4APnd3b9MaGlXwEzYXeYAF
         LLSbLdLxLnIAwGJe+IwKeZ1GuR2rqAb7EnrfczAAdEW1Inb+I4+Dj7vKhGQ+Y9eoJCub
         d//B78W2fNnGFSFuanPmk/AevxIrPhN5aX27e5IuzCXY2T8tzzc1N3T0erevOlnMV1gn
         wlvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116343; x=1796721143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PY+CUnIPms1vJrHQ4yBEQUONfwaTel5OQjLZ2zb4sU0=;
        b=2tN5k2mPwjKjYvp45Jpk+ZRdiVyjT4cwggl7RmUSPM/VfvvYqzxf6PzZ3yIPqGFYb9
         +RDBvcVQ7qUkQJL1xf/U9i2ENb0rD7pBFRJ+81v1tN4l8LdvZwk03awLtsR9H5JYEWeB
         oSlxhu1OsGJWln8Z3bnv8SXN/pSNCehZsLp6t4CDwi5y6BMZDrAOnc1Y6CrJDF1mfFaw
         /OO+gGqlYYoErS2x5ke5/kn+FUzH8/cl9YCbKIzDwYr9/GAauI9AqipOI+VXuVqw6BGX
         7Tnt690EjEjMmVdisFRDgUNxnodKJNncTDMtFPbG5Pyk0QKskKWBqIU8TNrvK8pv5MpR
         gmpQ==
X-Forwarded-Encrypted: i=1; AL+hErFsIY+H8vyvXCId7sdi8bGjZ1wFQh4IxDvF2afcT0PJtD4mQAfPT72ywjFzORZKWvDyyCHArWqt/lI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/RXcYJAs49wdhyyPqNDjlAmisPEDti9YpccP2EVXZfdbYdsTpj
	P8BNwSY3WKuUEJ1CF/9LKaZHqXqkFCT6JX6seBmabPn2NHzD8tr3nz7gY+liIQ==
X-Gm-Gg: AZFdTZfHXOF+IZEFblpRvi3LZYE4upOT8uPfH/aNWuKUv9/jZYtaD+qxx5PwyGrNqhD
	eey6/G6aU3dJETHarR1dA1iq8xYg6bv/ZJAxNVIijiHQJHrv9mBUMCHmORR1EyipYE+XtVJw2X1
	XO4nUMJdQ1OGcu30uhDAuAIEjMn9Ht69cohkDmu+U3MBBBI/vMUmPnfB4zX7+vqjuzURS5SBkWZ
	+imVLdDVEkCuU3Jt4pR8v9LuVjtQehn+Qo5GWu5zUYbnBub7X7Mig51697dOAdNCwCEeT1gb5nc
	qUBHqK/0YiUuu5aRy6oWzFnamxt9f3hWZgmGFq/7jZJ6yO2g39ED3H21nqUQ5q1QdVg1e4Y8OMw
	cT8vRcSgw7PzLY2XERsK3VQEz+FgNzlkS3VtWkEgJhJJjiNaSf/wY2Xkn4wy+chK7mzeEUa26pY
	obd1Ak/9B7GlxnTHKHeAULEIQGJYiMvPzzv1e4PeZOua3y0/Q5CuVsUnWixx95hBjhxMN5tS9Kb
	ToOHITfk8ZWuUpfqo1Q/INZtZJdZP0OTIX9S15NI36fOCgEPXyb6hL2BTMUWBM4HuLe7bhMrzxu
	E0NlZ04/hWe1HZpobEMP0FmILpdvcUxNFlb9HFU48BtO+5mCFDTtZg==
X-Received: by 2002:a05:7301:7110:b0:383:b90a:3535 with SMTP id 5a478bee46e88-386a0ab67c8mr29779129eec.24.1796116343310;
        Tue, 01 Dec 2026 01:12:23 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:22 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 2/2] wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index
Date: Tue,  1 Dec 2026 17:12:15 +0800
Message-Id: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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

brcmf_commonring_get_read_ptr() takes the write index of a D2H ring from
the device without a check against the ring depth. A larger index makes
brcmf_msgbuf_process_rx() parse items past the end of the ring buffer.
An index equal to the depth makes it walk the ring again and again.

Reject an index at or above the depth and report no new items.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 .../net/wireless/broadcom/brcm80211/brcmfmac/commonring.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
index e44236cb210e..aec2ba2f7c52 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/commonring.c
@@ -10,6 +10,7 @@
 #include <brcmu_wifi.h>
 
 #include "core.h"
+#include "debug.h"
 #include "commonring.h"
 
 void brcmf_commonring_register_cb(struct brcmf_commonring *commonring,
@@ -210,6 +211,13 @@ void *brcmf_commonring_get_read_ptr(struct brcmf_commonring *commonring,
 	if (commonring->cr_update_wptr)
 		commonring->cr_update_wptr(commonring->cr_ctx);
 
+	if (commonring->w_ptr >= commonring->depth) {
+		brcmf_err("invalid w_ptr %u (depth %u)\n", commonring->w_ptr,
+			  commonring->depth);
+		*n_items = 0;
+		return NULL;
+	}
+
 	*n_items = (commonring->w_ptr >= commonring->r_ptr) ?
 				(commonring->w_ptr - commonring->r_ptr) :
 				(commonring->depth - commonring->r_ptr);
-- 
2.34.1

