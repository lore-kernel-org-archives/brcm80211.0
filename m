Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216291;
	b=5oSOalTk+DOqh35ZfKgCNzuXYznLV51PxCn9Wtbj0MKfmBXqbEgPozN4mf+NZDwPpdSB
	 oa4DkP/NUPQy8PpXjMY82Pad/tZiotUzTIu/E81TQY8alOMedh6VYlZWZQlQUArqGlvM/
	 ZeLcnQ0L7n1+EKYEW2vgbz+s2cSwltgnhzyff+8KA6sX8XUZcpRKtRitzbYim8KQCzFSK
	 yu2IfAaA/X4oK4zpMBlvSE/Ow2di2SsV7A7wos+fd5JpmMTFCuisdDPeUdBCEBVJeuilC
	 n1GPr08rF5MXDr9Z7BNtG32QzSHIcb3hraJbobJIkE6uda0HPbBO6bh0DkjpSSlzXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216291;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hSEufEanNzdmQTE5k8vpvibSTmzmYkwr3gMCfB9trk=;
	b=MNV93DfO84eugaPFb6vK26dostDmOQedVYvmSh5D4bMM18YUQ4KYNF29F7ZB65EFVGx5
	 QmqaF01EJgglV8Ujl5alpYhr6Hn8ZFr/WwkRyYXguX9LsT3gw/PM7VVQ8zgwuZ+KDFPO4
	 vmkdvz2X466Mx3lPf/l7c6xY6bnJmqGPg9172ieVH9h+ya9yMX6UCli0ZiyT8wRUvtqzF
	 fu1cVaAnSGlELkDiKOKFDRbtgD76OeJvyXhhU4YoYws91ZIpQ5y9esdroY2rxQFCQRNF/
	 0p83XSTRlRl25TpiZaHOPS7IjF4gRbok4o9GgdyhfDZkH9TyJcB1H35+dUalmLeqWzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GgM4rPue;
	arc=none smtp.remote-ip=95.215.58.251
Received: from out-251.mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D80606A321
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D80606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GgM4rPue
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=W0nEACyyBrvBFTqdZI+1Co35KEIBHwlEeeCoRTxJ7cU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216288; v=1; x=1798821088;
 b=GgM4rPueIMUTZgmdP7l05ZKAf2tDO7dlMFWVByc+OzRdKFqYQyFKJvJpV0BNBzYEUOdCQmMw
 yC0RkVb9J7WsCH6F004nTf2WUSluGZ6AkjzkuxoF1LTM9+8H7R7m1VlOe8hRpcoy0QB5/d60XVI
 WFvFKR8pEX/ALiIJUDvm6vr4=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id dbc96d07cc0444d8;
	Fri, 25 Dec 2026 16:31:28 +0000
X-Mizu-Trace-ID: dbc96d07cc0444d8
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 01/15] wifi: brcmfmac: support chips with the NCI backplane
Date: Fri, 25 Dec 2026 17:30:49 +0100
Message-ID: <20261225163108.685822-2-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

The BCM4390 has an NCI backplane, which the driver rejects. Its EROM
only describes the interfaces and addresses of a core. The id, the
revision and the number of interfaces are in separate words that the
first descriptor points to. The clock and halt bits are in the DMP
control register, and the reset bit is in a different wrapper register
from the one on an AXI backplane.

Walk this EROM to register the cores, and add the functions that reset
and disable them. Also use the DMP control register when halting the ARM
core, because the wrapper does not have the AXI register that is read
there.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/chip.c        | 260 +++++++++++++++++-
 1 file changed, 258 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010f67..730848cf4aa8 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2014 Broadcom Corporation
  */
+#include <linux/bitfield.h>
 #include <linux/kernel.h>
 #include <linux/delay.h>
 #include <linux/list.h>
@@ -20,6 +21,46 @@
 /* SOC Interconnect types (aka chip types) */
 #define SOCI_SB		0
 #define SOCI_AI		1
+#define SOCI_NCI	6
+
+/* NCI EROM */
+#define NCI_NODEPTR_MASK		GENMASK(31, 3)
+#define NCI_OOBR_BASE_MASK		GENMASK(12, 0)
+#define NCI_EROM1_BASE_MASK		GENMASK(11, 0)
+
+#define NCI_ID_COREINFOPTR_MASK		GENMASK(12, 0)
+#define NCI_ID_BPID_MASK		GENMASK(23, 20)
+#define NCI_ID_NADDR_MASK		GENMASK(25, 24)
+#define NCI_ID_MASTER			BIT(26)
+#define NCI_ID_COREINFO_EROM1		BIT(27)
+#define NCI_ID_WORDOFFSET_MASK		GENMASK(31, 28)
+#define NCI_ID_ENDMARKER		0xffffffff
+
+#define NCI_COREINFO_ID_MASK		GENMASK(11, 0)
+#define NCI_COREINFO_REV_MASK		GENMASK(19, 12)
+#define NCI_COREINFO_BACKPLANE		BIT(27)
+#define NCI_COREINFO_VENDOR_BRCM		BIT(11)
+
+#define NCI_IFACECFG_OFFSET		4
+#define NCI_IFACECFG_COUNT_MASK		GENMASK(15, 12)
+
+#define NCI_SP_64BIT_ADDR	BIT(5)
+#define NCI_SP_BOUND_ADDR	BIT(6)
+#define NCI_SP_BASE_ADDR_MASK	GENMASK(31, 8)
+
+/* bytes that follow an address descriptor */
+#define NCI_SP_64BIT_ADDR_SKIP	12
+#define NCI_SP_BOUND_ADDR_SKIP	4
+
+#define NCI_BP_BOOKER			0
+#define NCI_BP_WL_PMNI			2
+#define NCI_BP_SAQM_PMNI		8
+
+#define NCI_DMP_CONTROL_OFFSET		8
+
+#define NCI_IDM_RESET_CONTROL		0x140
+#define NCI_IDM_RESET_ENTRY		BIT(0)
+#define NCI_IDM_RESET_TIMEOUT_US	5000
 
 /* PL-368 DMP definitions */
 #define DMP_DESC_TYPE_MSK	0x0000000F
@@ -228,6 +269,7 @@ struct sbsocramregs {
 struct brcmf_core_priv {
 	struct brcmf_core pub;
 	u32 wrapbase;
+	u32 dmp_ctrl;
 	struct list_head list;
 	struct brcmf_chip_priv *chip;
 };
@@ -988,6 +1030,210 @@ u32 brcmf_chip_enum_base(u16 devid)
 	return SI_ENUM_BASE_DEFAULT;
 }
 
+static bool brcmf_chip_nci_iscoreup(struct brcmf_core_priv *core)
+{
+	struct brcmf_chip_priv *ci = core->chip;
+	u32 val;
+
+	val = ci->ops->read32(ci->ctx, core->wrapbase + NCI_IDM_RESET_CONTROL);
+
+	return !(val & NCI_IDM_RESET_ENTRY);
+}
+
+static void brcmf_chip_nci_cflags(struct brcmf_core_priv *core, u32 mask,
+				  u32 set)
+{
+	struct brcmf_chip_priv *ci = core->chip;
+	u32 val;
+
+	val = ci->ops->read32(ci->ctx, core->dmp_ctrl);
+	val = (val & ~mask) | (set & mask);
+	ci->ops->write32(ci->ctx, core->dmp_ctrl, val);
+	ci->ops->read32(ci->ctx, core->dmp_ctrl);
+}
+
+static void brcmf_chip_nci_idm_reset(struct brcmf_core_priv *core, bool assert)
+{
+	u32 reg = core->wrapbase + NCI_IDM_RESET_CONTROL;
+	struct brcmf_chip_priv *ci = core->chip;
+	u32 val;
+
+	val = ci->ops->read32(ci->ctx, reg) & ~NCI_IDM_RESET_ENTRY;
+	if (assert)
+		val |= NCI_IDM_RESET_ENTRY;
+	ci->ops->write32(ci->ctx, reg, val);
+
+	SPINWAIT(brcmf_chip_nci_iscoreup(core) == assert,
+		 NCI_IDM_RESET_TIMEOUT_US);
+	if (brcmf_chip_nci_iscoreup(core) == assert)
+		brcmf_err("core 0x%x: reset %s timed out\n", core->pub.id,
+			  assert ? "entry" : "exit");
+}
+
+static void brcmf_chip_nci_coredisable(struct brcmf_core_priv *core,
+				       u32 prereset, u32 reset)
+{
+	u32 clk = SICF_FGC | SICF_CLOCK_EN;
+
+	brcmf_chip_nci_cflags(core, clk, 0);
+	udelay(1);
+	brcmf_chip_nci_cflags(core, ~clk, prereset | reset);
+	brcmf_chip_nci_idm_reset(core, true);
+
+	brcmf_chip_nci_cflags(core, SICF_CLOCK_EN, SICF_CLOCK_EN);
+	brcmf_chip_nci_cflags(core, SICF_FGC, SICF_FGC);
+	udelay(1);
+	brcmf_chip_nci_cflags(core, clk, 0);
+}
+
+static void brcmf_chip_nci_resetcore(struct brcmf_core_priv *core, u32 prereset,
+				     u32 reset, u32 postreset)
+{
+	u32 clk = SICF_FGC | SICF_CLOCK_EN;
+
+	brcmf_chip_nci_coredisable(core, prereset, reset);
+
+	brcmf_chip_nci_idm_reset(core, false);
+	brcmf_chip_nci_cflags(core, ~clk, postreset);
+
+	brcmf_chip_nci_cflags(core, SICF_CLOCK_EN, SICF_CLOCK_EN);
+	brcmf_chip_nci_cflags(core, SICF_FGC, SICF_FGC);
+	udelay(1);
+	brcmf_chip_nci_cflags(core, SICF_FGC, 0);
+}
+
+static u32 brcmf_chip_nci_get_desc(struct brcmf_chip_priv *ci, u32 *eromaddr)
+{
+	u32 val;
+
+	val = ci->ops->read32(ci->ctx, *eromaddr);
+	*eromaddr += 4;
+
+	return val;
+}
+
+static u32 brcmf_chip_nci_get_iface(struct brcmf_chip_priv *ci, u32 *eromaddr,
+				    bool backplane, u32 *regbase, u32 *wrapbase)
+{
+	u32 wordoffset;
+	bool has_regs;
+	bool master;
+	u32 naddr;
+	u32 desc;
+	u32 node;
+	u32 bpid;
+	u32 i;
+
+	node = brcmf_chip_nci_get_desc(ci, eromaddr) & NCI_NODEPTR_MASK;
+	desc = brcmf_chip_nci_get_desc(ci, eromaddr);
+	wordoffset = FIELD_GET(NCI_ID_WORDOFFSET_MASK, desc);
+	naddr = FIELD_GET(NCI_ID_NADDR_MASK, desc);
+	bpid = FIELD_GET(NCI_ID_BPID_MASK, desc);
+	master = desc & NCI_ID_MASTER;
+
+	if (bpid == NCI_BP_BOOKER && !*wrapbase)
+		*wrapbase = node;
+
+	/* naddr is one less if addresses follow, wordoffset is 0 at the end */
+	if (!master &&
+	    (wordoffset > 1 ||
+	     (!wordoffset &&
+	      ci->ops->read32(ci->ctx, *eromaddr) != NCI_ID_ENDMARKER)))
+		naddr++;
+
+	has_regs = !master && (backplane || (bpid >= NCI_BP_WL_PMNI &&
+					     bpid <= NCI_BP_SAQM_PMNI));
+
+	for (i = 0; i < naddr; i++) {
+		desc = brcmf_chip_nci_get_desc(ci, eromaddr);
+		if (!i && has_regs && !*regbase)
+			*regbase = desc & NCI_SP_BASE_ADDR_MASK;
+
+		if (desc & NCI_SP_64BIT_ADDR)
+			*eromaddr += NCI_SP_64BIT_ADDR_SKIP;
+		else if (desc & NCI_SP_BOUND_ADDR)
+			*eromaddr += NCI_SP_BOUND_ADDR_SKIP;
+	}
+
+	return wordoffset;
+}
+
+static int brcmf_chip_nci_scan(struct brcmf_chip_priv *ci)
+{
+	struct brcmf_core_priv *priv;
+	struct brcmf_core *core;
+	bool backplane;
+	u32 wordoffset;
+	u32 erom1base;
+	u32 ifacecnt;
+	u32 coreinfo;
+	u32 eromaddr;
+	u32 oobrbase;
+	u32 wrapbase;
+	u32 coreptr;
+	u32 regbase;
+	u16 coreid;
+	u32 desc;
+	u32 i;
+
+	eromaddr = ci->ops->read32(ci->ctx,
+				   CORE_CC_REG(ci->pub.enum_base, eromptr));
+	eromaddr &= NCI_NODEPTR_MASK;
+	oobrbase = eromaddr & ~NCI_OOBR_BASE_MASK;
+	erom1base = eromaddr & ~NCI_EROM1_BASE_MASK;
+
+	while (ci->ops->read32(ci->ctx, eromaddr) != NCI_ID_ENDMARKER) {
+		desc = ci->ops->read32(ci->ctx, eromaddr + 4);
+		coreptr = (desc & NCI_ID_COREINFO_EROM1) ? erom1base : oobrbase;
+		coreptr += desc & NCI_ID_COREINFOPTR_MASK;
+
+		coreinfo = ci->ops->read32(ci->ctx, coreptr);
+		backplane = coreinfo & NCI_COREINFO_BACKPLANE;
+		coreid = coreinfo & NCI_COREINFO_ID_MASK;
+		if (coreid < 0xff)
+			coreid |= NCI_COREINFO_VENDOR_BRCM;
+
+		desc = ci->ops->read32(ci->ctx, coreptr + NCI_IFACECFG_OFFSET);
+		ifacecnt = FIELD_GET(NCI_IFACECFG_COUNT_MASK, desc);
+
+		wordoffset = 0;
+		wrapbase = 0;
+		regbase = 0;
+		for (i = 0; i < ifacecnt; i++)
+			wordoffset = brcmf_chip_nci_get_iface(ci, &eromaddr,
+							      backplane,
+							      &regbase,
+							      &wrapbase);
+
+		core = brcmf_chip_add_core(ci, coreid, regbase, wrapbase);
+		if (IS_ERR(core))
+			return PTR_ERR(core);
+
+		core->rev = FIELD_GET(NCI_COREINFO_REV_MASK, coreinfo);
+		priv = container_of(core, struct brcmf_core_priv, pub);
+		priv->dmp_ctrl = coreptr + NCI_DMP_CONTROL_OFFSET;
+
+		if (!wordoffset)
+			break;
+	}
+
+	return 0;
+}
+
+static const char *brcmf_chip_socitype_name(u32 socitype)
+{
+	switch (socitype) {
+	case SOCI_SB:
+		return "SB";
+	case SOCI_AI:
+		return "AXI";
+	case SOCI_NCI:
+		return "NCI";
+	default:
+		return "unknown";
+	}
+}
+
 static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
 {
 	struct brcmf_core *core;
@@ -1015,7 +1261,7 @@ static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
 	brcmf_chip_name(ci->pub.chip, ci->pub.chiprev,
 			ci->pub.name, sizeof(ci->pub.name));
 	brcmf_dbg(INFO, "found %s chip: %s\n",
-		  socitype == SOCI_SB ? "SB" : "AXI", ci->pub.name);
+		  brcmf_chip_socitype_name(socitype), ci->pub.name);
 
 	if (socitype == SOCI_SB) {
 		if (ci->pub.chip != BRCM_CC_4329_CHIP_ID) {
@@ -1062,6 +1308,14 @@ static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
 		ci->resetcore = brcmf_chip_ai_resetcore;
 
 		brcmf_chip_dmp_erom_scan(ci);
+	} else if (socitype == SOCI_NCI) {
+		ci->iscoreup = brcmf_chip_nci_iscoreup;
+		ci->coredisable = brcmf_chip_nci_coredisable;
+		ci->resetcore = brcmf_chip_nci_resetcore;
+
+		ret = brcmf_chip_nci_scan(ci);
+		if (ret)
+			return ret;
 	} else {
 		brcmf_err("chip backplane type %u is not supported\n",
 			  socitype);
@@ -1090,6 +1344,7 @@ static void brcmf_chip_disable_arm(struct brcmf_chip_priv *chip, u16 id)
 {
 	struct brcmf_core *core;
 	struct brcmf_core_priv *cpu;
+	u32 reg;
 	u32 val;
 
 
@@ -1104,9 +1359,10 @@ static void brcmf_chip_disable_arm(struct brcmf_chip_priv *chip, u16 id)
 	case BCMA_CORE_ARM_CR4:
 	case BCMA_CORE_ARM_CA7:
 		cpu = container_of(core, struct brcmf_core_priv, pub);
+		reg = cpu->dmp_ctrl ?: cpu->wrapbase + BCMA_IOCTL;
 
 		/* clear all IOCTL bits except HALT bit */
-		val = chip->ops->read32(chip->ctx, cpu->wrapbase + BCMA_IOCTL);
+		val = chip->ops->read32(chip->ctx, reg);
 		val &= ARMCR4_BCMA_IOCTL_CPUHALT;
 		brcmf_chip_resetcore(core, val, ARMCR4_BCMA_IOCTL_CPUHALT,
 				     ARMCR4_BCMA_IOCTL_CPUHALT);
-- 
2.56.1

