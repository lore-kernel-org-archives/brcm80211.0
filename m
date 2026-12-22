Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=1cmf16SZLdVXN0wk3Nmg920Sj3RPXgYW1QI+07sNuZdwV1P0k17lxqV5HTpZgUZOeHKN
	 dKVPn9QK2pzYz1VKjV3AE7RfO+sbTrfMJbendDue3ThYhmd0cJgmQ7zpTxfUBbFdUWf6n
	 tHJlWrmfWQrmq9w4KQrkKPoFCZ6hRdcTbcs556x2hqsIptSr2PifR0eIkT3CZsgBL73+x
	 S7WcLlZjcH19gmPucIEZKL0g8hJ4VU9uzyqrJpWd/DycSwFFlStXwwPvg8SBNdS3lz0ZT
	 ixMVZFnUvTwzDssbz83I+T772tujsVYc1upg5Gvgz5CoDFTQSKrQULjrYcBGycXpclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
	b=tYf5YMKgn9T95nNXWIlDfK83FV3JktDQkwu5PBIZqU0EdXdNV+KPKJTY7kr9+CuNiedl
	 v1gAkckwA3vHzbp+WDv0TZ/4R/y4KXQQr7u3NQ6Rie36F/rcnbbp7CkNBH0d8O7goodym
	 tRka6KcrZrzKG5Oxx8xCt7PM9fzWsORsmIirfg852wDWN+XeCpYT+DHeky1GBra1nBMac
	 7wfk4CdL0MF/s1vvydo1WB/eHXpyqE0ssqgw4eE/Ddm0CEEABUrrb55yYXHcdjT+XufoN
	 YIJeWiyqDjZKgY/ozT9mxoxOWR4iwidCv1sl5x6AK3gK3YZwZcTc4aLVphMeVOIlk/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9pZ8rKN;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D546260A3838
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D546260A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9pZ8rKN
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1021084a12.0
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955710; x=1798560510; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=z9pZ8rKNTJBfe2KWirWChi8V9bBC4qG/GyXxPWiaPWtLCmhH1nl1NqnHbTFyzqjIT8
         2GOOeejkSV2gvhsJ6qHytEgcep+ogSP9Yehu3Ptsd+LXnFUZQv+G8T03Fb9OTiELgOrS
         QQhjBzlg16J+crpGTl5nGB36a+1V53hXaQIz8ycdD7iLxypBXJ83HuWOsiJT6h4FFMq4
         bFibkXpc6q9/QvV53fCpcYV3HsOaBh4Fvgq5EP8KmZX9mcttorGD8Yz9DIQotsv0DJaR
         dTjvfgA0Da5E8rG1fFphaZNQJC/p3fYa05Ta/B9g+m0WY5G+k4iYe5YLzQ05Koa/P2JU
         KiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955710; x=1798560510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=q9foP5SX6rRkOhKN9pm0aL94kXx0JU95g3qnSIkRSNfFMtwOo2bjtbxO0gr7pILkrm
         uyaV1wYk3RzgGJU4mGadHXbVLfVbDJmLQdttZF2R5xNx6OzL9wVrdCcZzmUalhj6Ohmk
         BLGiJa2mnsg9JeNayx9WZrPFrPJowc5PXGt/H291xfTKAN2kwdtj+AC0/u3ttzHC+oQC
         0dV3JtgCtucu5l8PupjiPFLgXO3Y4WKknwp7wwXXg9QS/wIg3nf5OwunBBYxr+2DbtR/
         8bpSLWSGM9F8rePp14BgKi/OXk13awoHkdFqVv3BT/GFk4LnODmtDSKmk4XMi79NE1Ha
         dZDg==
X-Forwarded-Encrypted: i=1; AL+hErFwOJGhCYrhyEMDdCJkqXg8UeLUnJTwOi4HYb3U9VmZu7PO35ztDvoC4ZsA7lICKkaUF/5zOd+SJng=@lists.linux.dev
X-Gm-Message-State: AB4q+uGSkHJHY0NPUyNPqau8RqQ+Vga+ZTV9/2bm3Cj5hsenAVtnvh9l
	3k3KvAa2R61rgvAZjoL4ZphUlpNqTg6VFKIAGUpgDHzHI+Lt7FIRpuu6
X-Gm-Gg: AZFdTZfubS+FbxzxJzT7IBbmyD104RVQEh/rlV+wwCHbMU4vNLx4ykzoGHkahizQYUA
	HYCCZec7nDybJYtAUOY6rNY6ZL6uCQlGKUgsJGA75IeWPa+m3oJ/iglN/3ufbWc0WZFqa/eCGok
	Kq91Ho4EOaXQ2MX7j/BgqH/xyhfnTbMwqq2bmFJ4di345KIR2U9XrX0Wi70yoOIaVzyDC1on7PZ
	EGsUtP/qI5baoa1EfX8pIJRDzgs90vFrtCqYjtBEgYWvn9aol4/egHSuat7IEOvHfbeNpeNjZuT
	jxwhMq3S5eJyFs8VRvVG9QVN+a372M7NXdBBWlhYA8iL1uZC3qCOKYQ5cta9Gxn7yAeyPSt3JEf
	P+CVoy6p+//crtUY1X1sivTuPF+Di2uNzIrfWk19ot6QxQ2amfbRXJLqmUTHt4SWMAd3bAbmzjn
	o/YpJo28Wlbw5Wnzj/qPKnJXXbl8WMeAWJq05UHGnuQj+Lxk10L4GmnVXD4zblPvtVayJow7NRO
	QS1+f05CM4whl0bx0lkyt5UtLICjS82DHnFNkVv05HKcCyzdlnMZE/6gakaC3bEXokTdHwKSqQj
	ApgZHwLQa6ll+zKbQ5D9tpw+1e/o8lz/5Itk0cPz9/hkBWk81qvDDGbbOT4v/BTin23rrIpOPk7
	0
X-Received: by 2002:a05:6402:5114:b0:6d2:95aa:b8d with SMTP id 4fb4d7f45d1cf-6d2ff9c7777mr1522809a12.27.1797955710179;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:29 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 12/13] wifi: brcmfmac: add the version 2 scan parameters of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:15 +0100
Message-ID: <20261222160816.946121-13-kudzo51@gmail.com>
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

The BCM43684 firmware reports version 2 of the scan parameters, like
Cypress firmware does, but the layout is not the same. It has the fields of
version 1 first, followed by the version, the length and three new fields.
With the Cypress layout, every scan fails:

  brcmf_run_escan: error (-52)

Add the layout, which is wl_scan_params_v2 in wlioctl.h of Broadcom's DHD
driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bus.h         |  5 ++
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  | 24 ++++++
 .../broadcom/brcm80211/brcmfmac/scan_param.c  | 76 +++++++++++++++++++
 3 files changed, 105 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
index ad37f766a135..4159db562bee 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
@@ -197,6 +197,11 @@ struct brcmf_bus {
 void brcmf_bus_cancel_reset_work(struct brcmf_bus *bus_if);
 void brcmf_bus_allow_reset_work(struct brcmf_bus *bus_if);
 
+static inline bool brcmf_bus_is_ipc(struct brcmf_bus *bus)
+{
+	return bus->proto_type == BRCMF_PROTO_MSGBUF && bus->msgbuf->ipc;
+}
+
 /*
  * callback wrappers
  */
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 37d9414546d5..3c98bd30b010 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -461,6 +461,30 @@ struct brcmf_scan_params_v2_le {
 	};
 };
 
+/* Version 2 of the BCM43684 firmware, wl_scan_params_v2 in wlioctl.h of
+ * Broadcom's DHD driver: the fields of version 1, followed by the new ones.
+ */
+struct brcmf_scan_params_ipc_v2_le {
+	struct brcmf_ssid_le ssid_le;
+	u8 bssid[ETH_ALEN];
+	s8 bss_type;
+	u8 scan_type;
+	__le32 nprobes;
+	__le32 active_time;
+	__le32 passive_time;
+	__le32 home_time;
+	__le32 channel_num;
+	__le16 version;
+	__le16 length;		/* of the structure with one channel */
+	__le32 scan_type_2;
+	__le32 ssid_type;
+	__le32 n_short_ssid;
+	union {
+		__le16 padding;
+		DECLARE_FLEX_ARRAY(__le16, channel_list);
+	};
+};
+
 struct brcmf_scan_params_v3_le {
 	__le16 version;
 	__le16 length;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
index 43e0fd16f1ad..2b5372ba9a43 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
@@ -8,6 +8,7 @@
 #include <linux/string.h>
 #include <net/cfg80211.h>
 
+#include "bus.h"
 #include "cfg80211.h"
 #include "core.h"
 #include "debug.h"
@@ -235,6 +236,79 @@ brcmf_scan_param_get_prepped_struct_v2(struct brcmf_cfg80211_info *cfg,
 	return params_le;
 }
 
+static void *
+brcmf_scan_param_get_prepped_struct_ipc(struct brcmf_cfg80211_info *cfg,
+					u32 *struct_size,
+					struct cfg80211_scan_request *request)
+{
+	struct brcmf_scan_params_ipc_v2_le *params_le;
+	u32 params_size;
+	u32 n_channels;
+	u32 n_ssids;
+	u32 length;
+	u8 scan_type = BRCMF_SCANTYPE_ACTIVE;
+
+	length = offsetof(struct brcmf_scan_params_ipc_v2_le, channel_list);
+	params_size = brcmf_scan_param_tail_size(request, length);
+	params_le = kzalloc(params_size, GFP_KERNEL);
+	if (!params_le)
+		return NULL;
+
+	params_le->version = cpu_to_le16(BRCMF_SCAN_PARAMS_VERSION_V2);
+	params_le->length = cpu_to_le16(sizeof(*params_le));
+	brcmf_scan_param_set_defaults(params_le->bssid,
+				      &params_le->bss_type,
+				      &params_le->channel_num,
+				      &params_le->nprobes,
+				      &params_le->active_time,
+				      &params_le->passive_time,
+				      &params_le->home_time);
+
+	if (!request) {
+		length += sizeof(u16);
+		params_le->channel_num = cpu_to_le32(1);
+		params_le->channel_list[0] = cpu_to_le16(-1);
+		goto done;
+	}
+
+	n_ssids = request->n_ssids;
+	n_channels = request->n_channels;
+
+	if (n_channels > 0) {
+		length += roundup(sizeof(u16) * n_channels, sizeof(u32));
+		brcmf_scan_param_copy_chanspecs(cfg, params_le->channel_list,
+						request->channels, n_channels);
+	} else {
+		brcmf_dbg(SCAN, "Scanning all channels\n");
+	}
+
+	if (n_ssids > 0) {
+		char *ptr;
+		u32 offset;
+
+		offset = offsetof(struct brcmf_scan_params_ipc_v2_le,
+				  channel_list) + n_channels * sizeof(u16);
+		offset = roundup(offset, sizeof(u32));
+		length += sizeof(struct brcmf_ssid_le) * n_ssids;
+		ptr = (char *)params_le + offset;
+		brcmf_scan_param_copy_ssids(ptr, request->ssids, n_ssids);
+	} else {
+		brcmf_dbg(SCAN, "Performing passive scan\n");
+		scan_type = BRCMF_SCANTYPE_PASSIVE;
+	}
+
+	if (request->flags & NL80211_SCAN_FLAG_LOW_PRIORITY)
+		scan_type |= BRCMF_SCANFLAGS_LOW_PRIO;
+	params_le->scan_type = scan_type;
+	params_le->channel_num =
+		cpu_to_le32((n_ssids << BRCMF_SCAN_PARAMS_NSSID_SHIFT) |
+			    (n_channels & BRCMF_SCAN_PARAMS_COUNT_MASK));
+
+done:
+	*struct_size = length;
+	return params_le;
+}
+
 static void *
 brcmf_scan_param_get_prepped_struct_v3(struct brcmf_cfg80211_info *cfg,
 				       u32 *struct_size,
@@ -394,6 +468,8 @@ int brcmf_scan_param_setup_for_version(struct brcmf_pub *drvr, u32 version)
 		break;
 	case 2:
 		drvr->scan_param_handler.get_struct_for_request =
+			brcmf_bus_is_ipc(drvr->bus_if) ?
+			brcmf_scan_param_get_prepped_struct_ipc :
 			brcmf_scan_param_get_prepped_struct_v2;
 		break;
 	case 3:
-- 
2.56.1

