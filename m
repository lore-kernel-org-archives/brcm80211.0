Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854324;
	b=wHobbTSG197FzD1rJlUJ+OO/W4s16WdCbf6i2VRBBU9XjavWwWDraZmckYjgk4kUBJm3
	 L32YXPQtDUAQkBK5eGLfUEc3JRJtXkQ/ctgEjO4IYTPJ3vRIThIgvLmpbASxwO4RAKRJN
	 0wc7d88YZaWXnISD0+/4NX/ZsjmsxEn24HA3n4Wd/U07Gtur3xPwlWq5FLioJZ59ZG7/w
	 2lnfUmAeM6/wfmCWyCLR4BPI2smr+xv5eM3sRyFsrQ1vnlsxGKfR9RWq6zmBq1p2SD0hf
	 3kZdfpFWmlWDkBReLB9B4fgGqkuEGZcdm3F8DUhA0OTa574dvoNntb6OwbJCGF4osVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854324;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0IG9+1bQS9TQkFbOz65+cebT41iy+Tgim/tSfpVybI=;
	b=eFCDnvaN13Dk9l+7cpTDaWO6GpPu6hhQF3nGQXuU6FD/tiODPeZIz30kUtoLroPOgDLi
	 W4Tek8EY46JW8+q8vmjyk/N03iAqdVrdovjG5yo2gqDZu2fWCJQ750hhDZFcPHFSzm1J5
	 2cHsqe5Ru5IegOuJWmwrU/9tJ1xyzRb91IWok/xZeSL/edKOF8yZcK0poS49O5vWFFtz3
	 GK/9+jabRkmi4VSAgex0IlECyFUc0gQTxhm39q+V9XRynLPYJ8paQVQXwWPlUhukQduy0
	 Z/oZKj5vDa2WH0j7u9gx2Wn1WIsojOS85/MZb103gYl56LoxxSc6hPobcKA1/DPgjmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=ERwPvMlY;
	arc=none smtp.remote-ip=37.230.174.42
Received: from forward502a.mail.yandex.net (forward502a.mail.yandex.net [37.230.174.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE63B606A335
	for <brcm80211@lists.linux.dev>; Mon, 21 Dec 2026 11:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE63B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=ERwPvMlY
Received: from mail-nwsmtp-smtp-production-main-26 (mail-nwsmtp-smtp-production-main-26.yp-c.yandex.net)
	by forward502a.mail.yandex.net (postfix) with ESMTPS id 7C57380CF8;
	Mon, 21 Dec 2026 14:58:35 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id IwcgQXle9Sw0-ADnV0QVr;
	Mon, 21 Dec 2026 14:58:34 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797854315; bh=/0IG9+1bQS9TQkFbOz65+cebT41iy+Tgim/tSfpVybI=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=ERwPvMlYxy+De6XRnlZYP0Gp0DkLJCkUk/XKWHxK41FwJbOo6OzWCE8jV1lKwD7b1
	 zFs2zzlUwvPUawDcWp5CcvOb4KlJdtVUFAFvGKE0ws20PncJ3iN2sPtTVS0hnL8BOz
	 8x1pdhYbZkkgHheu1Dk6vfOHdmGObYoawQb/UwxM=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	John Linville <linville@tuxdriver.com>,
	Hector Martin <marcan@marcan.st>
Subject: [PATCH wireless-next v2 2/2] wifi: brcmfmac: pcie: take the device down for hibernation
Date: Mon, 21 Dec 2026 18:58:18 +0700
Message-ID: <20261221115818.238678-3-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221115818.238678-1-dolph-in@yandex.ru>
References: <20261221115818.238678-1-dolph-in@yandex.ru>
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

Hibernation uses the suspend callbacks for .freeze and .restore: the
device is put to sleep with the D3 handshake before the snapshot, and on
restore brcmf_pcie_pm_leave_D3() reads the interrupt mask to decide
whether the firmware is still running.

On a MacBookPro14,3 with a BCM43602 (14e4:43ba, firmware 7.35.177.61),
Wi-Fi does not survive a hibernation this way. The chip stays powered
while the system is off: the firmware console ends with a trap stamped
minutes after the hibernation started (three and a half and six minutes
in two runs), before the restore. After the restore, its core registers
read all ones, while its RAM, which holds the firmware console and the
mailbox data, can still be read:

- The interrupt handler finds BRCMF_D2H_DEV_FWHALT in the mailbox data
  and schedules a bus reset. The reset reads the RAM size from the chip
  while it returns all ones and gets 0x3c0000, and brcmf_pcie_setup()
  faults writing the last word of RAM (rambase 0x180000 + 0x3c0000 - 4)
  at TCM offset 0x53fffc, past the 4 MB BAR.
- In a test build that does not schedule the bus reset while the device
  is down, the interrupt mask reads non-zero (presumably all ones), so
  the hot resume path is taken and the firmware is not loaded again.
  Every command then fails with "Timeout on response for query command".
- Removing and probing the device from .restore fails as well:
  brcmf_chip_recognition() reads all ones, and still did when the probe
  was retried from a work item for ten seconds after the restore.

Unloading the driver before hibernation and loading it again afterwards
works, though: the unbind resets the chip, and after the restore it
answers as it does after a boot.

Do the same in the driver, but only on the boards where this is known
to happen, listed in a new table that for now holds the MacBookPro14,3
(14e4:43ba, subsystem 106b:0173). Other devices keep the D3 handshake in
.freeze and .restore, as before. Other boards can be added once they are
shown to need it.

On a listed board, take the device down on freeze as brcmf_pcie_remove()
does for an unbind, and probe it again once the hibernation has finished
or failed: on PM_POST_HIBERNATION, or on PM_POST_RESTORE when a restore
fails. The probe does not go in .thaw, which also runs before the image
is written. It runs from a work item on a freezable workqueue, after the
processes are thawed, and the work item walks the PCI bus rather than
the driver's device list, because an unbind, holding the device lock,
waits for any walk of that list to let go of the device. Until then the
device has no driver data, and the suspend and resume callbacks, which
hybrid sleep also calls and .restore also uses, leave it alone. On these
boards this also brings the device back after a failed hibernation,
which the old .freeze callback left in the D3 state of the firmware
handshake, with no .thaw callback to bring it out. The network interface
goes away for the hibernation and comes back afterwards, as with an
unbind. Suspend is unchanged.

Tested on a MacBookPro14,3 with a 7.3.10 distribution kernel and the FEM
control fix (now in wireless-next) applied, with the userspace
workaround that unloads the driver turned off. With this change, after a
hibernation the driver requested the firmware 0.13 s after the
hibernation exit, the interface was back 0.45 s after it, and it
reconnected on 5 GHz. An earlier version of this change, which took down
every brcmfmac PCIe device, and its drafts brought Wi-Fi back after four
hibernations on 7.3.7, two of them followed by a suspend to idle.
Without the change, Wi-Fi did not come back after either of two
hibernations, with or without the FEM fix. Hybrid sleep, a failed
hibernation, a failed restore and other boards are not tested.
Compile-tested on wireless-next.

Signed-off-by: Sergey Armodin <dolph-in@yandex.ru>
---
v2: only for the boards in brcmf_pcie_hib_reset_devices (for now the
MacBookPro14,3); other devices keep the D3 handshake. .restore is set
again; on a listed board it finds no driver data. Retested on 7.3.10.

 .../broadcom/brcm80211/brcmfmac/pcie.c        | 111 +++++++++++++++++-
 1 file changed, 107 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 4fd8605..9139a70 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/firmware.h>
 #include <linux/pci.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
@@ -3060,7 +3061,7 @@ static int brcmf_pcie_pm_enter_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
-	/* Not running: probing it again failed. */
+	/* Not running: taken down for hibernation, or a probe failed. */
 	if (!bus)
 		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
@@ -3099,7 +3100,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
-	/* Not running: probing it again failed. */
+	/* Not running: taken down for hibernation, or a probe failed. */
 	if (!bus)
 		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
@@ -3134,10 +3135,97 @@ cleanup:
 }
 
 
+static struct pci_driver brcmf_pciedrvr;
+
+/* Boards whose chip stays powered while the system is hibernated and does
+ * not come back from it, see brcmf_pcie_pm_freeze().
+ */
+static const struct pci_device_id brcmf_pcie_hib_reset_devices[] = {
+	/* MacBookPro14,3 */
+	{ PCI_DEVICE_SUB(BRCM_PCIE_VENDOR_ID_BROADCOM,
+			 BRCM_PCIE_43602_DEVICE_ID, PCI_VENDOR_ID_APPLE,
+			 0x0173) },
+	{ /* end: all zeroes */ }
+};
+
+static bool brcmf_pcie_hib_reset(struct pci_dev *pdev)
+{
+	return pci_match_id(brcmf_pcie_hib_reset_devices, pdev);
+}
+
+static int brcmf_pcie_hib_reprobe_one(struct device *dev, void *data)
+{
+	int err;
+
+	if (READ_ONCE(dev->driver) != &brcmf_pciedrvr.driver ||
+	    !brcmf_pcie_hib_reset(to_pci_dev(dev)))
+		return 0;	/* the driver is checked again under the lock */
+
+	device_lock(dev);
+	if (dev->driver == &brcmf_pciedrvr.driver && !dev_get_drvdata(dev)) {
+		err = brcmf_pcie_probe(to_pci_dev(dev), NULL);
+		if (err)
+			dev_err(dev, "probe after hibernation failed, err=%d\n",
+				err);
+	}
+	device_unlock(dev);
+
+	return 0;
+}
+
+static void brcmf_pcie_hib_reprobe(struct work_struct *work)
+{
+	/* Walk the bus, not the driver's device list: an unbind takes the
+	 * device out of that list under the device lock and waits for any
+	 * walk to let go of it.
+	 */
+	bus_for_each_dev(&pci_bus_type, NULL, NULL, brcmf_pcie_hib_reprobe_one);
+}
+
+static DECLARE_WORK(brcmf_pcie_hib_work, brcmf_pcie_hib_reprobe);
+
+/* On the boards listed in brcmf_pcie_hib_reset_devices, the chip stays
+ * powered while the system is hibernated, and its firmware does not survive
+ * that: the chip then reads all ones, and neither a hot resume nor a new
+ * probe brings it back. Take the device down before the snapshot instead,
+ * as an unbind does, which resets the chip, and probe it again once the
+ * hibernation has finished or failed. Until then the device has no driver
+ * data, and the suspend and resume callbacks, which hybrid sleep also
+ * calls and .restore also uses, leave it alone. Other devices keep the D3
+ * handshake.
+ */
+static int brcmf_pcie_pm_freeze(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+
+	if (!brcmf_pcie_hib_reset(pdev))
+		return brcmf_pcie_pm_enter_D3(dev);
+
+	brcmf_dbg(PCIE, "Enter\n");
+
+	if (dev_get_drvdata(dev))
+		brcmf_pcie_remove(pdev);
+
+	return 0;
+}
+
+static int brcmf_pcie_pm_notify(struct notifier_block *nb,
+				unsigned long action, void *data)
+{
+	if (action == PM_POST_HIBERNATION || action == PM_POST_RESTORE)
+		queue_work(system_freezable_wq, &brcmf_pcie_hib_work);
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block brcmf_pcie_pm_nb = {
+	.notifier_call = brcmf_pcie_pm_notify,
+};
+
 static const struct dev_pm_ops brcmf_pciedrvr_pm = {
 	.suspend = brcmf_pcie_pm_enter_D3,
 	.resume = brcmf_pcie_pm_leave_D3,
-	.freeze = brcmf_pcie_pm_enter_D3,
+	.freeze = brcmf_pcie_pm_freeze,
 	.restore = brcmf_pcie_pm_leave_D3,
 };
 
@@ -3213,13 +3301,28 @@ static struct pci_driver brcmf_pciedrvr = {
 
 int brcmf_pcie_register(void)
 {
+	int err;
+
 	brcmf_dbg(PCIE, "Enter\n");
-	return pci_register_driver(&brcmf_pciedrvr);
+
+	err = pci_register_driver(&brcmf_pciedrvr);
+#ifdef CONFIG_PM
+	if (!err) {
+		err = register_pm_notifier(&brcmf_pcie_pm_nb);
+		if (err)
+			pci_unregister_driver(&brcmf_pciedrvr);
+	}
+#endif
+	return err;
 }
 
 
 void brcmf_pcie_exit(void)
 {
 	brcmf_dbg(PCIE, "Enter\n");
+#ifdef CONFIG_PM
+	unregister_pm_notifier(&brcmf_pcie_pm_nb);
+	cancel_work_sync(&brcmf_pcie_hib_work);
+#endif
 	pci_unregister_driver(&brcmf_pciedrvr);
 }
-- 
2.56.1

