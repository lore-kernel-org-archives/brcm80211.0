Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216295;
	b=Emm1vvj2vq1x/AUnTMerM6CoJWFUhYY1RDtmH+XwS0HtvXUj9hHg3ehiw18JTWU1NIXa
	 WEO/TeVgtcE4e2fX+pFGrK0uloY9Lev02OUD4ZxB67K3bIbr0Qel/0MjXmOIZVonIdU//
	 zanFhOXyafb3Y5x/kg7jJiZbp24jNQTlSVEzcYoJnNq5E1kqXvjBTz8xLrN0Nf+sfzIdW
	 QmAO+4VGlGmbI17T2VdkGfzETKxwQ3DsqhmNHTy/JrlnlUyNm8pYfDX10aGq5rOV22Tbz
	 b8tsgwdZp9vAoeUHi+lVItniTkOP72XtRJa4FiraT4qu5peoXJzl3X+xNPCQ7EfpJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216295;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R2tjFI4I2UC+f53N99JLAsJfdPSlNd4/Aoy6raBg2Ok=;
	b=U/SmJu9h3XB092yGr8Hx6fCTcVOgvuyXsO0AEcQbQMBtXTu+mWpsYy68sflimYF+J6Xg
	 Q7eMxhuI1XPmdu61aC58Jzsb6M8iAiSTjvJa6eQDiwr6wC9oAFUnHmKeqw4o4aANJcrqu
	 I7KLkJ0wrvHalruxWpZ4CbeJhM1b2CyXtYC/o1Pb6YI3v+JgZDkThOb+838mQIj9vgHlS
	 RBI0n29HQHQobA+BPLxolKdZNnlLYRJXb8mqe9QsNtrXqZFQ6eQfMFSO4b6YkBqy4R1Y7
	 UPsbrNGRm4sMKEKJHIRpG9v1EJN0CA1dq9sDJo9+iyhVgmJNvndjURmVj+XqmFsYhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q9GFAccC;
	arc=none smtp.remote-ip=91.218.175.62
Received: from out-62.mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4273C606A31F
	for <brcm80211@lists.linux.dev>; Fri, 25 Dec 2026 16:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4273C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q9GFAccC
X-Envelope-To: brcm80211@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=1vCBgUWsXSNVwmMEadILUNDzUnozZsMhjz1bFsiA2iM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216292; v=1; x=1798821092;
 b=q9GFAccCX0psEqGGNF0xDpLvvmI4lf8oUIGcL5Q7DKMgIBzNve08qmA3VcDENVX3vl0l9P3O
 HLorFZGCpIzfcC4fGrP6yRJshe1sedL1KBQN/Qat5HSIvepA8W83AJ6Reef0m3NTN1nstOTutM1
 CM2K5SF9PLdiYZkHzeQuVJXk=
X-Envelope-To: brcm80211@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fa54aecde0cc7f73;
	Fri, 25 Dec 2026 16:31:32 +0000
X-Mizu-Trace-ID: fa54aecde0cc7f73
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Steffen Deusch <steffen@deusch.me>
Subject: [PATCH wireless-next 02/15] wifi: brcmfmac: pcie: move the BAR1 window to reach all device memory
Date: Fri, 25 Dec 2026 17:30:50 +0100
Message-ID: <20261225163108.685822-3-luka.gejak@linux.dev>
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

The memory of the BCM4390 is larger than the BAR1 mapping, so the
firmware download writes past the end of the mapping.

Move the window with its register in the PCI configuration space when an
access is outside of it. Accesses come from several contexts, so do this
under a lock, and split longer copies into chunks of at most 4 KiB to
keep the lock hold time short. The window stays fixed on chips where it
covers all of the memory.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Steffen Deusch <steffen@deusch.me>
Signed-off-by: Steffen Deusch <steffen@deusch.me>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 220 ++++++++++++------
 1 file changed, 152 insertions(+), 68 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 1b4918f38932..38016e177572 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -128,6 +128,9 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_PCIE_BAR0_REG_SIZE		0x1000
 #define	BRCMF_PCIE_BAR0_WRAPPERBASE		0x70
 
+#define	BRCMF_PCIE_BAR1_WINDOW			0x84
+#define BRCMF_PCIE_TCM_CHUNK_SIZE		SZ_4K
+
 #define BRCMF_PCIE_BAR0_WRAPBASE_DMP_OFFSET	0x1000
 #define BRCMF_PCIE_BARO_PCIE_ENUM_OFFSET	0x2000
 
@@ -354,6 +357,10 @@ struct brcmf_pciedev_info {
 	const struct brcmf_pcie_reginfo *reginfo;
 	void __iomem *regs;
 	void __iomem *tcm;
+	resource_size_t tcm_size;
+	u32 tcm_bar_win;
+	bool tcm_bar_switch;
+	spinlock_t tcm_lock;	/* protects the BAR1 window */
 	u32 ram_base;
 	u32 ram_size;
 	struct brcmf_chip *ci;
@@ -547,22 +554,48 @@ brcmf_pcie_write_pcie32(struct brcmf_pciedev_info *devinfo, u32 reg_offset,
 			       value);
 }
 
+static void __iomem *
+brcmf_pcie_tcm_addr(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
+{
+	u32 win;
+	int err;
+
+	lockdep_assert_held(&devinfo->tcm_lock);
+
+	if (devinfo->tcm_bar_switch) {
+		win = mem_offset & ~lower_32_bits(devinfo->tcm_size - 1);
+		if (win != devinfo->tcm_bar_win) {
+			err = pci_write_config_dword(devinfo->pdev,
+						     BRCMF_PCIE_BAR1_WINDOW,
+						     win);
+			if (err)
+				pci_err(devinfo->pdev,
+					"failed to set BAR1 window err=%d\n",
+					err);
+			else
+				devinfo->tcm_bar_win = win;
+		}
+		mem_offset -= win;
+	}
+
+	return devinfo->tcm + mem_offset;
+}
 
 static u8
 brcmf_pcie_read_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
 
-	return (ioread8(address));
+	return ioread8(brcmf_pcie_tcm_addr(devinfo, mem_offset));
 }
 
 
 static u16
 brcmf_pcie_read_tcm16(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
 
-	return (ioread16(address));
+	return ioread16(brcmf_pcie_tcm_addr(devinfo, mem_offset));
 }
 
 
@@ -570,9 +603,9 @@ static void
 brcmf_pcie_write_tcm16(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
 		       u16 value)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
 
-	iowrite16(value, address);
+	iowrite16(value, brcmf_pcie_tcm_addr(devinfo, mem_offset));
 }
 
 
@@ -598,9 +631,9 @@ brcmf_pcie_write_idx(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
 static u32
 brcmf_pcie_read_tcm32(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
 
-	return (ioread32(address));
+	return ioread32(brcmf_pcie_tcm_addr(devinfo, mem_offset));
 }
 
 
@@ -608,18 +641,17 @@ static void
 brcmf_pcie_write_tcm32(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
 		       u32 value)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
 
-	iowrite32(value, address);
+	iowrite32(value, brcmf_pcie_tcm_addr(devinfo, mem_offset));
 }
 
 
 static u32
 brcmf_pcie_read_ram32(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
-	void __iomem *addr = devinfo->tcm + devinfo->ci->rambase + mem_offset;
-
-	return (ioread32(addr));
+	return brcmf_pcie_read_tcm32(devinfo,
+				     devinfo->ci->rambase + mem_offset);
 }
 
 
@@ -627,52 +659,65 @@ static void
 brcmf_pcie_write_ram32(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
 		       u32 value)
 {
-	void __iomem *addr = devinfo->tcm + devinfo->ci->rambase + mem_offset;
-
-	iowrite32(value, addr);
+	brcmf_pcie_write_tcm32(devinfo, devinfo->ci->rambase + mem_offset,
+			       value);
 }
 
+static u32 brcmf_pcie_tcm_chunk(u32 mem_offset, u32 len)
+{
+	return min(len, BRCMF_PCIE_TCM_CHUNK_SIZE -
+			mem_offset % BRCMF_PCIE_TCM_CHUNK_SIZE);
+}
 
 static void
-brcmf_pcie_copy_dev_tomem(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
-			  void *dstaddr, u32 len)
+brcmf_pcie_copy_to_tcm(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
+		       const void *buf, u32 len)
 {
-	void __iomem *address = devinfo->tcm + mem_offset;
-	__le32 *dst32;
-	__le16 *dst16;
-	u8 *dst8;
+	u32 chunk;
 
-	if (((ulong)address & 4) || ((ulong)dstaddr & 4) || (len & 4)) {
-		if (((ulong)address & 2) || ((ulong)dstaddr & 2) || (len & 2)) {
-			dst8 = (u8 *)dstaddr;
-			while (len) {
-				*dst8 = ioread8(address);
-				address++;
-				dst8++;
-				len--;
-			}
-		} else {
-			len = len / 2;
-			dst16 = (__le16 *)dstaddr;
-			while (len) {
-				*dst16 = cpu_to_le16(ioread16(address));
-				address += 2;
-				dst16++;
-				len--;
-			}
-		}
-	} else {
-		len = len / 4;
-		dst32 = (__le32 *)dstaddr;
-		while (len) {
-			*dst32 = cpu_to_le32(ioread32(address));
-			address += 4;
-			dst32++;
-			len--;
-		}
+	while (len) {
+		chunk = brcmf_pcie_tcm_chunk(mem_offset, len);
+		scoped_guard(spinlock_irqsave, &devinfo->tcm_lock)
+			memcpy_toio(brcmf_pcie_tcm_addr(devinfo, mem_offset),
+				    buf, chunk);
+		mem_offset += chunk;
+		buf += chunk;
+		len -= chunk;
 	}
 }
 
+static void
+brcmf_pcie_zero_tcm(struct brcmf_pciedev_info *devinfo, u32 mem_offset, u32 len)
+{
+	u32 chunk;
+
+	while (len) {
+		chunk = brcmf_pcie_tcm_chunk(mem_offset, len);
+		scoped_guard(spinlock_irqsave, &devinfo->tcm_lock)
+			memset_io(brcmf_pcie_tcm_addr(devinfo, mem_offset), 0,
+				  chunk);
+		mem_offset += chunk;
+		len -= chunk;
+	}
+}
+
+static void
+brcmf_pcie_copy_from_tcm(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
+			 void *buf, u32 len)
+{
+	u32 chunk;
+
+	while (len) {
+		chunk = brcmf_pcie_tcm_chunk(mem_offset, len);
+		scoped_guard(spinlock_irqsave, &devinfo->tcm_lock)
+			memcpy_fromio(buf,
+				      brcmf_pcie_tcm_addr(devinfo, mem_offset),
+				      chunk);
+		mem_offset += chunk;
+		buf += chunk;
+		len -= chunk;
+	}
+}
 
 #define READCC32(devinfo, reg) brcmf_pcie_read_reg32(devinfo, \
 		CHIPCREGOFFS(reg))
@@ -1418,8 +1463,8 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 	u16 max_submissionrings;
 	u16 max_completionrings;
 
-	memcpy_fromio(&ringinfo, devinfo->tcm + devinfo->shared.ring_info_addr,
-		      sizeof(ringinfo));
+	brcmf_pcie_copy_from_tcm(devinfo, devinfo->shared.ring_info_addr,
+				 &ringinfo, sizeof(ringinfo));
 	if (devinfo->shared.version >= 6) {
 		max_submissionrings = le16_to_cpu(ringinfo.max_submissionrings);
 		max_flowrings = le16_to_cpu(ringinfo.max_flowrings);
@@ -1492,8 +1537,8 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		ringinfo.d2h_r_idx_hostaddr.high_addr =
 			cpu_to_le32(address >> 32);
 
-		memcpy_toio(devinfo->tcm + devinfo->shared.ring_info_addr,
-			    &ringinfo, sizeof(ringinfo));
+		brcmf_pcie_copy_to_tcm(devinfo, devinfo->shared.ring_info_addr,
+				       &ringinfo, sizeof(ringinfo));
 		brcmf_dbg(PCIE, "Using host memory indices\n");
 	}
 
@@ -1701,7 +1746,7 @@ static int brcmf_pcie_get_memdump(struct device *dev, void *data, size_t len)
 	struct brcmf_pciedev_info *devinfo = buspub->devinfo;
 
 	brcmf_dbg(PCIE, "dump at 0x%08X: len=%zu\n", devinfo->ci->rambase, len);
-	brcmf_pcie_copy_dev_tomem(devinfo, devinfo->ci->rambase, data, len);
+	brcmf_pcie_copy_from_tcm(devinfo, devinfo->ci->rambase, data, len);
 	return 0;
 }
 
@@ -1942,8 +1987,8 @@ static int brcmf_pcie_alloc_rtlv(struct brcmf_pciedev_info *devinfo,
 		length_field = length | ((length ^ 0xffff) << 16);
 
 	footer.length = cpu_to_le32(length_field);
-	memcpy_toio(devinfo->tcm + *address - sizeof(footer), &footer,
-		    sizeof(footer));
+	brcmf_pcie_copy_to_tcm(devinfo, *address - sizeof(footer), &footer,
+			       sizeof(footer));
 	*address = start_addr;
 
 	return 0;
@@ -1963,7 +2008,8 @@ brcmf_pcie_add_random_seed(struct brcmf_pciedev_info *devinfo, u32 *address)
 
 	brcmf_dbg(PCIE, "Download random seed\n");
 	get_random_bytes(randbuf, BRCMF_RANDOM_SEED_LENGTH);
-	memcpy_toio(devinfo->tcm + *address, randbuf, BRCMF_RANDOM_SEED_LENGTH);
+	brcmf_pcie_copy_to_tcm(devinfo, *address, randbuf,
+			       BRCMF_RANDOM_SEED_LENGTH);
 
 	return 0;
 }
@@ -2011,9 +2057,9 @@ static int brcmf_pcie_add_signature(struct brcmf_pciedev_info *devinfo,
 	memmap.heap.start = cpu_to_le32(heap_start);
 	memmap.heap.end = cpu_to_le32(heap_end);
 
-	memcpy_toio(devinfo->tcm + sig_start, fwsig->data, fwsig->size);
-	memset_io(devinfo->tcm + vstatus_start, 0, BRCMF_VSTATUS_SIZE);
-	memcpy_toio(devinfo->tcm + *address, &memmap, sizeof(memmap));
+	brcmf_pcie_copy_to_tcm(devinfo, sig_start, fwsig->data, fwsig->size);
+	brcmf_pcie_zero_tcm(devinfo, vstatus_start, BRCMF_VSTATUS_SIZE);
+	brcmf_pcie_copy_to_tcm(devinfo, *address, &memmap, sizeof(memmap));
 
 	err = brcmf_pcie_alloc_rtlv(devinfo, address, BRCMF_END_MAGIC, 0);
 	if (err)
@@ -2041,6 +2087,32 @@ static int brcmf_pcie_populate_footers(struct brcmf_pciedev_info *devinfo,
 	return 0;
 }
 
+static void brcmf_pcie_init_tcm_window(struct brcmf_pciedev_info *devinfo)
+{
+	u32 ramend = devinfo->ci->rambase + devinfo->ci->ramsize - 1;
+	u32 mask = lower_32_bits(devinfo->tcm_size - 1);
+	u32 ramstart = devinfo->ci->rambase;
+	int err;
+
+	guard(spinlock_irqsave)(&devinfo->tcm_lock);
+
+	if ((ramstart & ~mask) == 0 &&
+	    (ramstart & ~mask) == (ramend & ~mask))
+		return;
+
+	err = pci_write_config_dword(devinfo->pdev, BRCMF_PCIE_BAR1_WINDOW, 0);
+	if (err) {
+		pci_err(devinfo->pdev, "failed to set BAR1 window err=%d\n",
+			err);
+		return;
+	}
+
+	devinfo->tcm_bar_switch = true;
+	devinfo->tcm_bar_win = 0;
+	brcmf_dbg(PCIE, "BAR1 window moves for RAM 0x%x-0x%x\n", ramstart,
+		  ramend);
+}
+
 static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 					const struct firmware *fw,
 					const struct firmware *fwsig,
@@ -2069,8 +2141,8 @@ static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 		goto fail;
 
 	brcmf_dbg(PCIE, "Download FW %s\n", devinfo->fw_name);
-	memcpy_toio(devinfo->tcm + devinfo->ci->rambase,
-		    (void *)fw->data, fw->size);
+	brcmf_pcie_copy_to_tcm(devinfo, devinfo->ci->rambase, fw->data,
+			       fw->size);
 
 	resetintr = get_unaligned_le32(fw->data);
 	devinfo->fw_size = fw->size;
@@ -2082,11 +2154,12 @@ static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 	 */
 	brcmf_pcie_write_ram32(devinfo, devinfo->ci->ramsize - 4, 0);
 
+	address = devinfo->ci->rambase + devinfo->ci->ramsize;
+
 	if (nvram) {
 		brcmf_dbg(PCIE, "Download NVRAM %s\n", devinfo->nvram_name);
-		address = devinfo->ci->rambase + devinfo->ci->ramsize -
-			  nvram_len;
-		memcpy_toio(devinfo->tcm + address, nvram, nvram_len);
+		address -= nvram_len;
+		brcmf_pcie_copy_to_tcm(devinfo, address, nvram, nvram_len);
 		brcmf_fw_nvram_free(nvram);
 		nvram = NULL;
 
@@ -2096,8 +2169,8 @@ static int brcmf_pcie_download_fw_nvram(struct brcmf_pciedev_info *devinfo,
 
 		free_start = devinfo->ci->rambase + devinfo->fw_size;
 		if ((devinfo->fwseed || fwsig) && address > free_start)
-			memset_io(devinfo->tcm + free_start, 0,
-				  address - free_start);
+			brcmf_pcie_zero_tcm(devinfo, free_start,
+					    address - free_start);
 	} else {
 		brcmf_dbg(PCIE, "No matching NVRAM file found %s\n",
 			  devinfo->nvram_name);
@@ -2177,6 +2250,10 @@ static int brcmf_pcie_get_resource(struct brcmf_pciedev_info *devinfo)
 
 	devinfo->regs = ioremap(bar0_addr, BRCMF_PCIE_REG_MAP_SIZE);
 	devinfo->tcm = ioremap(bar1_addr, bar1_size);
+	spin_lock_init(&devinfo->tcm_lock);
+	devinfo->tcm_size = bar1_size;
+	devinfo->tcm_bar_win = 0;
+	devinfo->tcm_bar_switch = false;
 
 	if (!devinfo->regs || !devinfo->tcm) {
 		brcmf_err(bus, "ioremap() failed (%p,%p)\n", devinfo->regs,
@@ -2569,6 +2646,8 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 		}
 	}
 
+	brcmf_pcie_init_tcm_window(devinfo);
+
 	ret = brcmf_pcie_download_fw_nvram(devinfo, fw, fwsig, nvram,
 					   nvram_len);
 	if (ret)
@@ -2894,6 +2973,8 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto fail;
 	}
 
+	brcmf_pcie_init_tcm_window(devinfo);
+
 	core = brcmf_chip_get_core(devinfo->ci, BCMA_CORE_PCIE2);
 	if (core->rev >= 64)
 		devinfo->reginfo = &brcmf_reginfo_64;
@@ -3110,6 +3191,9 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	intmask = brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask);
 	if (intmask && !PCI_POSSIBLE_ERROR(intmask)) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
+
+		/* the BAR1 window does not survive the link going down */
+		brcmf_pcie_init_tcm_window(devinfo);
 		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
 			goto cleanup;
-- 
2.56.1

