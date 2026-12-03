Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315470;
	b=MvJd8KeA8QYPmMm0hhk56wWY1FgYBnvgkuIwNcFt+op93c5Zwbna0E14itp1Axnde9b9
	 CuIqcpwAOC6qon/mRBNaoW4fR8eYL5LDQrwkGXFjUprT6LajxjTdeA2KFzOYxpkm7kuOg
	 7busZY1Z/azt20ClsnPm/gBZXrO+QvJB1pLG8YEqKQQnHzLCXG55YdvOUdC//CzkQ/duR
	 En5Ti12K7SvBcPoKiAqegJcttuVSkI8i3cyJQsE+eIUmbL61FNQ8izPkA29wht6N5dKYt
	 obngEp6fPO8wvRHdrcKvZHgtv605XVxzVimP9Lh4kxzLo+wPwYLdGQYZwE9HRQZeYcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315470;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YYrXO/CJWAZmerezXH3lpdcSx5QtAPFSvaaMv5qwPFc=;
	b=ciAAHIeh1Ie7Kx6/rf8P4fEuLaZAvQqpcQspYXvoatKWT5E1hEfGqW/8dKbcU2/KIxoz
	 O+pGQZ1GcDg1y8WLIU7Cw/fpBvJ9brRN6G0XA7iaK/SkimQ2b149zOr/sTHAVNRGdpqIX
	 /P4crXoern5iBU9hiGHIURzzXS+ecxwTdJTnQErImOYfH4NFaIf8Nx4aZKfPH6wTwHrJB
	 jmqjL/icNDlu9wXxWd1C7b3Fy5UCYf4r/HBFWPy8yzg4ZQFcKn5s4jsO0Hb0+8y/9DWxQ
	 FKuo9uz+6FnbVa4YfzMF2Q+nb/zh9bc3ojjC2uAdTLwudjk3BGZOUGtBD+cnGGMFdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=svPmth3s;
	arc=none smtp.remote-ip=93.77.172.88
Received: from forward503e.mail.yandex.net (forward503e.mail.yandex.net [93.77.172.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D5F606A333
	for <brcm80211@lists.linux.dev>; Thu,  3 Dec 2026 16:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D5F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=svPmth3s
Received: from mail-nwsmtp-smtp-production-main-67 (mail-nwsmtp-smtp-production-main-67.yp-c.yandex.net)
	by forward503e.mail.yandex.net (postfix) with ESMTPS id 9B3A2C0019;
	Thu, 03 Dec 2026 19:31:00 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id lUP572BWEGk0-DjU7HSvC;
	Thu, 03 Dec 2026 19:30:59 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796315460; bh=YYrXO/CJWAZmerezXH3lpdcSx5QtAPFSvaaMv5qwPFc=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=svPmth3syDWx47Bu+TUnDjoNVN2bUeUiXO2V4ZnBFgiANj32f/J5VKLRS/2Bb+CJo
	 8+W9lwm2nR2ZELfb59JPeN9B45tpwqMFFS4lDSsae2LHHHhQDHhdihaVxyK6NCdhci
	 FG4DN3zP8CFQ3TgWjR6xRU2KevKwL9KcOT+TpWUU=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>
Subject: [PATCH wireless-next 2/2] wifi: brcmfmac: pcie: take the device down for hibernation
Date: Thu,  3 Dec 2026 23:30:46 +0700
Message-ID: <20261203163046.107857-3-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203163046.107857-1-dolph-in@yandex.ru>
References: <20261203163046.107857-1-dolph-in@yandex.ru>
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

Do the same in the driver. On freeze, take the device down as
brcmf_pcie_remove() does for an unbind, and probe it again once the
hibernation has finished or failed: on PM_POST_HIBERNATION, or on
PM_POST_RESTORE when a restore fails. The probe does not go in .thaw,
which also runs before the image is written. It runs from a work item on
a freezable workqueue, after the processes are thawed, and the work item
walks the PCI bus rather than the driver's device list, because an
unbind, holding the device lock, waits for any walk of that list to let
go of the device. Until then the device has no driver data, and the
suspend and resume callbacks, which hybrid sleep also calls, leave it
alone. This also brings the device back after a failed hibernation,
which the old .freeze callback left in the D3 state of the firmware
handshake, with no .thaw callback to bring it out. The network interface
goes away for the hibernation and comes back afterwards, as with an
unbind. Suspend is unchanged.

Tested on a MacBookPro14,3 with a 7.3.7 distribution kernel and the FEM
control fix (now in wireless-next) applied. With this change, Wi-Fi came
back after a hibernation. Earlier versions did the same in three more
hibernations, two of them followed by a suspend to idle: one walked the
driver's device list, and the others kept a list of the devices they
took down and probed them from the system workqueue. Without the change,
Wi-Fi did not come back after either of two hibernations, with or
without the FEM fix. Hybrid sleep, a failed hibernation and a failed
restore are not tested. Compile-tested on wireless-next.

Signed-off-by: Sergey Armodin <dolph-in@yandex.ru>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 89 +++++++++++++++++--
 1 file changed, 84 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 4fd8605..6d08481 100644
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
@@ -3134,11 +3135,74 @@ cleanup:
 }
 
 
+static struct pci_driver brcmf_pciedrvr;
+
+static int brcmf_pcie_hib_reprobe_one(struct device *dev, void *data)
+{
+	int err;
+
+	if (READ_ONCE(dev->driver) != &brcmf_pciedrvr.driver)
+		return 0;	/* checked again under the lock */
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
+/* The chip can stay powered while the system is hibernated, as it does on
+ * a MacBookPro14,3, and its firmware does not survive that: the chip then
+ * reads all ones, and neither a hot resume nor a new probe brings it back.
+ * Take the device down before the snapshot instead, as an unbind does,
+ * which resets the chip, and probe it again once the hibernation has
+ * finished or failed. Until then the device has no driver data, and the
+ * suspend and resume callbacks, which hybrid sleep also calls, leave it
+ * alone.
+ */
+static int brcmf_pcie_pm_freeze(struct device *dev)
+{
+	brcmf_dbg(PCIE, "Enter\n");
+
+	if (dev_get_drvdata(dev))
+		brcmf_pcie_remove(to_pci_dev(dev));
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
-	.restore = brcmf_pcie_pm_leave_D3,
+	.freeze = brcmf_pcie_pm_freeze,
 };
 
 
@@ -3213,13 +3277,28 @@ static struct pci_driver brcmf_pciedrvr = {
 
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
2.56.0

