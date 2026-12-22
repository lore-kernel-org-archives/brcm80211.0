Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955708;
	b=P1H1k+Gexx7Ro7NlovbPgSqmrkcyBeVEEnVjlfpn7l9SV9qvXkaifERV/s4S98SC8ktP
	 0ch0vBEekPiNFdU1qWLDH+0W5WS6Iger6Ea9D1izfLwoI3Pg4hzNnaeYr/B8GK/vadXz4
	 qrAOidOlHOiT/+IIisoif/ZN5p0x9B7BkXC7/Qu2X1WoanAlQ13/ol+NgYl3rl5gQAejs
	 LpVsmHCrHHVlf/SkHKxaWhUXi4knttD//vKQexH7WQoWmpm+HgQBX697LUJ7O7VUQ6tYx
	 2ZGf9G6d8aHJjQEHVMwCTQGQAoP12LfrGcrG0V2eVvEmA/oPkvii6TGC/3h3/8sxDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
	b=oHdHYPyeAFgBF4T+XwfayobKnWGA6pnQ1vRSVe0oioQXflD9HqNH/3ISatSWXqeQJC5h
	 T9ADZqwOb5E0m1UFY5RmctW4k1xySoUpxyTBGKtC6Jpz2WPwd+ElRVvS+d9gFAbuZ3hWs
	 d8R6QykPCFwOWV0Ur08mlTCiwxAYPVl/5KU9M58ZyNH4Ka61964WvkR4ee+tpqcpNW1+c
	 bnl4+HMwjgTtaBYVJ8Q5E19nWwS1jbS+Chgv3KQf66UYduhtbijX9RYEXoGhV7D06wOmA
	 /5riMIdZo81mSmzrhrqICB+u1wBOjHSjdqEjDmPIfVFmQfDqA0kLaGG6v9C02iSIZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHMJdMj1;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6C2606A6BC
	for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 16:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6C2606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHMJdMj1
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1069400a12.0
        for <brcm80211@lists.linux.dev>; Tue, 22 Dec 2026 08:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955706; x=1798560506; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
        b=bHMJdMj1tuzc2zPEIsbGhYg0Ps5yICsoy5l56qL1qMpgYWFgA0FCkxnhWDkiM1OrUA
         oGlzYCv1cWLngLePJ465YvHNGGB6h/RKhX4rIECncthd+hvzhVVD0RCLXnYkSv+s1yR5
         nzfgpC5P5QRcJ7rz4SuKNfuXfrgC4soO+hywwfnxN2fcDec9Jy8f1f4UzmqjEuzScXfF
         P7kODIO7Zs8stH6PbsoMLic9aE4H7uXv22znPuyT7WkyCnJtXmn8fa1vWdN0rhULpswa
         EUh6yXTFaTzVBE6b7qG6KxqA7FVKItlfgk7c5/oS6a3McVF9qi5fvWJhZ5HqBZabyDLF
         sdfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955706; x=1798560506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
        b=Zn2Wd94NBm8v5onTPCzGsqRBCxTq530QuhSaGJ9lZR5PLmdLXC5Vegibh3VfnZBV5N
         QYKGEhj/0vWduL2Ris/wRxXiVIj7kGTm15ZqExk4NTT84awUW6EiwEmSFdHsyxdEMzhz
         DNdRcmsskXlBBqmaFQ9J2/UtDtnZDdyPFKqA8fHRvhRxdlUYcmK6GWax9E9+B8Zr3+JE
         H2VPRj2haTUkMhCQKm2z3jAbutayfwBxUqSreP4c6GIQaPC/OYOi4slVpRAeiURB1s2c
         dGqTyYyyt+ZW6oC3M4ILwEdDoMv9mWqzNPEr5PQecWKd/x2Ir7hnhPrZxJ9cPQma93EK
         4cwQ==
X-Forwarded-Encrypted: i=1; AL+hErGnGxMsP2UPIPEeisDXXnN6pF+4RmYYApyA4PBoVsfe9L4pILybkhZ9awKZk+4HQCIrQP4LdudYW7s=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8qWIa+lUbElyZOuVqmrCkdKViDLA2EQEE85tgEvLpQ65RSsGX
	aYj9QQDsHtMvuxTd03W2hhwXIb6rOKHEje8O4oszDo98znOMFtjtmZfMavU6SZ9a7+8=
X-Gm-Gg: AZFdTZfnhC0IFv5Fclri4RGBnuDSoQTDln9aywDmn0uNXN0BCFlHECWRgNRzeSuivhe
	S2oGs83NBKV3rCkBMWpd+D4g2Z+KCovBqhw6xWM9+f7fuEfkDX0UWsES48lI4M3IjHsejiA6jpw
	nxKIgMh2N4bcPieIVhQ8P3Uyj98Ya+5NUc7H6pTSy6gEUqN32htwpp6LwbjJNoexPXASreAY4NN
	KVjWQ6odIPV2bN3gV2pA0uGBGLK64oHqWULMPa2RhYvQkZf/l2pszRiBCC4LXibZJVm+s48wRSO
	+qGvAPifeE73Qm0C1+CCtfJrj3TkZZAibXBwAKf6m+h+V+PBMc4gPohDl/nIU34MTnfkasgrH4l
	wkGrsrxrRrFpoN5Pj9pejwlMRPyEYyiRFMvwWX5SckLckUoEr8vF9PE0tW0oGmMTBavhYJTOnEp
	pRBOtS3koKLHcljDncDQ8N+0i6CytFTQkaTXQYZRYpcbmJnbVsKhPZMuYcsapDTUaBjdrfVB1RC
	wbI11GCKu8v8jVwctBZFzrEjfLQ8FdMNq3j/ZTTeWboSU2Ai4IYqZJtiMFBs6peWof1C0gK3TK6
	zKsukaFKFC3laNV5OvICHJHQX0hOV/rhWhpOSTJQTCODm+yf6q35oPIFWi2zxJMKhVJWcw4cERq
	6
X-Received: by 2002:a05:6402:909:b0:6ba:38c1:57e7 with SMTP id 4fb4d7f45d1cf-6d2ff8cc102mr1469734a12.24.1797955705296;
        Tue, 22 Dec 2026 08:08:25 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 05/13] wifi: brcmfmac: pcie: provide host memory to PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:08 +0100
Message-ID: <20261222160816.946121-6-kudzo51@gmail.com>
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

PCIe-IPC firmware keeps some of its data in the memory of the host. It
publishes a list of regions with their sizes, and does not start when the
host leaves them out. Firmware 17.10.188.75 asks for three regions, 392 KiB
in total.

Allocate the regions, and write the address of a table with their addresses
and the total size to shared memory. These fields are the ones of the D2H
scratch buffer in the older versions. There is no ring update buffer in
PCIe-IPC, its fields describe the list of regions.

The firmware works in this memory until the chip is reset, but the driver
frees it before that. Turn off bus mastering before anything is freed. The
order is the same for the rings of all other chips. I have left them alone
because I cannot test them.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 146 ++++++++++++++++++
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    |  26 ++++
 2 files changed, 172 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index adef74025f75..751dfff12064 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -317,6 +317,12 @@ struct brcmf_pcie_console {
 	u8 log_idx;
 };
 
+struct brcmf_pcie_host_mem {
+	void *va;
+	dma_addr_t dma;
+	u32 len;
+};
+
 struct brcmf_pcie_shared_info {
 	u32 tcm_base_address;
 	u32 flags;
@@ -335,6 +341,8 @@ struct brcmf_pcie_shared_info {
 	dma_addr_t scratch_dmahandle;
 	void *ringupd;
 	dma_addr_t ringupd_dmahandle;
+	struct brcmf_pcie_host_mem hme_table;
+	struct brcmf_pcie_host_mem hme[BRCMF_PCIE_IPC_HME_USERS_MAX];
 	u8 version;
 	bool mb_via_ctl;
 };
@@ -1624,9 +1632,129 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 }
 
 
+static int brcmf_pcie_alloc_host_mem(struct brcmf_pciedev_info *devinfo,
+				     struct brcmf_pcie_host_mem *mem, u32 len)
+{
+	mem->va = dma_alloc_coherent(&devinfo->pdev->dev, len, &mem->dma,
+				     GFP_KERNEL);
+	if (!mem->va)
+		return -ENOMEM;
+
+	mem->len = len;
+	return 0;
+}
+
+static void brcmf_pcie_free_host_mem(struct brcmf_pciedev_info *devinfo,
+				     struct brcmf_pcie_host_mem *mem)
+{
+	if (mem->va)
+		dma_free_coherent(&devinfo->pdev->dev, mem->len, mem->va,
+				  mem->dma);
+	mem->va = NULL;
+}
+
+/* The firmware may want a region aligned and within a power of two window. */
+static bool brcmf_pcie_ipc_hme_fits(struct brcmf_pcie_ipc_hme_user *user,
+				    struct brcmf_pcie_host_mem *mem)
+{
+	u64 start = mem->dma;
+	u64 end = start + mem->len - 1;
+
+	if (user->align_bits > 31 || user->bound_bits > 31)
+		return false;
+
+	return !(start & (BIT(user->align_bits) - 1)) &&
+	       (!user->bound_bits ||
+		start >> user->bound_bits == end >> user->bound_bits);
+}
+
+/*
+ * PCIe-IPC firmware keeps part of its data in host memory. It lists the size
+ * of each region, and wants a table with their addresses and the total size.
+ */
+static int brcmf_pcie_ipc_init_host_mem(struct brcmf_pciedev_info *devinfo)
+{
+	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
+	struct brcmf_pcie_shared_info *shared = &devinfo->shared;
+	u32 ipc_addr = shared->tcm_base_address;
+	struct brcmf_pcie_ipc_hme_user user;
+	struct brcmf_pcie_host_mem *mem;
+	struct msgbuf_buf_addr *table;
+	u32 n_users, size, addr, i;
+	u32 total = 0;
+	int err;
+
+	n_users = brcmf_pcie_read_tcm16(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_users));
+	size = brcmf_pcie_read_tcm16(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_size));
+	addr = brcmf_pcie_read_tcm32(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_daddr));
+	if (!n_users || n_users > BRCMF_PCIE_IPC_HME_USERS_MAX ||
+	    size != struct_size_t(struct brcmf_pcie_ipc_hme, user, n_users) ||
+	    !brcmf_pcie_ram_has(devinfo, addr, size)) {
+		brcmf_err(bus, "invalid host memory request (%u users, %u bytes at 0x%x)\n",
+			  n_users, size, addr);
+		return -EINVAL;
+	}
+
+	err = brcmf_pcie_alloc_host_mem(devinfo, &shared->hme_table,
+					BRCMF_PCIE_IPC_HME_USERS_MAX *
+					sizeof(*table));
+	if (err)
+		return err;
+
+	table = shared->hme_table.va;
+	addr += offsetof(struct brcmf_pcie_ipc_hme, user);
+	for (i = 0; i < n_users; i++, addr += sizeof(user)) {
+		memcpy_fromio(&user, devinfo->tcm + addr, sizeof(user));
+		if (!user.pages)
+			continue;
+
+		if (le16_to_cpu(user.flags) &
+		    BRCMF_PCIE_IPC_HME_FLAG_HYBRIDFW) {
+			brcmf_err(bus, "firmware that runs from host memory is not supported\n");
+			return -EOPNOTSUPP;
+		}
+
+		mem = &shared->hme[i];
+		err = brcmf_pcie_alloc_host_mem(devinfo, mem,
+						le16_to_cpu(user.pages) *
+						BRCMF_PCIE_IPC_HME_PAGE_SIZE);
+		if (err)
+			return err;
+		if (!brcmf_pcie_ipc_hme_fits(&user, mem)) {
+			brcmf_err(bus, "no suitable host memory for %.8s\n",
+				  user.name);
+			return -ENOMEM;
+		}
+
+		brcmf_dbg(PCIE, "host memory for %.8s: %u bytes at %pad\n",
+			  user.name, mem->len, &mem->dma);
+		table[i].low_addr = cpu_to_le32(lower_32_bits(mem->dma));
+		table[i].high_addr = cpu_to_le32(upper_32_bits(mem->dma));
+		total += mem->len;
+	}
+
+	addr = ipc_addr + offsetof(struct brcmf_pcie_ipc, host_mem_haddr);
+	brcmf_pcie_write_tcm32(devinfo, addr,
+			       lower_32_bits(shared->hme_table.dma));
+	brcmf_pcie_write_tcm32(devinfo, addr + 4,
+			       upper_32_bits(shared->hme_table.dma));
+	addr = ipc_addr + offsetof(struct brcmf_pcie_ipc, host_mem_len);
+	brcmf_pcie_write_tcm32(devinfo, addr, total);
+
+	return 0;
+}
+
 static void
 brcmf_pcie_release_scratchbuffers(struct brcmf_pciedev_info *devinfo)
 {
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(devinfo->shared.hme); i++)
+		brcmf_pcie_free_host_mem(devinfo, &devinfo->shared.hme[i]);
+	brcmf_pcie_free_host_mem(devinfo, &devinfo->shared.hme_table);
 	if (devinfo->shared.scratch) {
 		dma_free_coherent(&devinfo->pdev->dev,
 				  BRCMF_DMA_D2H_SCRATCH_BUF_LEN,
@@ -1648,6 +1776,14 @@ static int brcmf_pcie_init_scratchbuffers(struct brcmf_pciedev_info *devinfo)
 	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
 	u64 address;
 	u32 addr;
+	int err;
+
+	if (devinfo->ipc) {
+		err = brcmf_pcie_ipc_init_host_mem(devinfo);
+		if (err)
+			brcmf_pcie_release_scratchbuffers(devinfo);
+		return err;
+	}
 
 	devinfo->shared.scratch =
 		dma_alloc_coherent(&devinfo->pdev->dev,
@@ -1698,6 +1834,13 @@ static void brcmf_pcie_down(struct device *dev)
 	struct brcmf_pciedev_info *devinfo = pcie_bus_dev->devinfo;
 
 	brcmf_pcie_fwcon_timer(devinfo, false);
+
+	/*
+	 * The firmware runs until the chip is reset, and the memory it works
+	 * in is freed before that.
+	 */
+	if (devinfo->ipc)
+		pci_clear_master(devinfo->pdev);
 }
 
 static int brcmf_pcie_preinit(struct device *dev)
@@ -1942,6 +2085,9 @@ static int brcmf_pcie_ipc_init(struct brcmf_pciedev_info *devinfo,
 					rxpost_data_buf_len),
 			       BRCMF_MSGBUF_MAX_PKT_SIZE);
 
+	/* brcmf_pcie_down() has turned it off if this is after a bus reset */
+	pci_set_master(devinfo->pdev);
+
 	brcmf_dbg(PCIE, "PCIe-IPC: capabilities 0x%x, rings h2d %u d2h %u, flowrings %u\n",
 		  dcap1, n_h2d, n_d2h, n_flow);
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
index 607dc9e4fc7d..ec4e98a7f5df 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
@@ -135,4 +135,30 @@ struct brcmf_pcie_ipc_rings {
 /* format of the items in a data ring, as the firmware reports it */
 #define BRCMF_PCIE_IPC_FORMAT_COMPACT		1
 
+/* Host memory extension: memory of the host the firmware uses as its own */
+#define BRCMF_PCIE_IPC_HME_PAGE_SIZE		4096
+#define BRCMF_PCIE_IPC_HME_USERS_MAX		16
+
+/* the part of a split firmware image that runs from host memory */
+#define BRCMF_PCIE_IPC_HME_FLAG_HYBRIDFW	BIT(0)
+
+struct brcmf_pcie_ipc_hme_user {
+	u8			user_id;
+	u8			align_bits;
+	u8			bound_bits;
+	u8			rsvd;
+	__le16			flags;
+	__le16			pages;
+	char			name[8];
+};
+
+struct brcmf_pcie_ipc_hme {
+	u8			version;
+	u8			users;
+	__le16			size;
+	__le32			bytes;
+	struct msgbuf_buf_addr	haddr;
+	struct brcmf_pcie_ipc_hme_user user[];
+};
+
 #endif /* BRCMFMAC_PCIE_IPC_H */
-- 
2.56.1

