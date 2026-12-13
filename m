Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194335;
	b=rfvBZF7OzD/4SJVG3jQFgrat2Xjgajk4ZEgmmgeXoqeOdlEn2VBGQwttJ9fF3utEqTRe
	 alSwJMiYFT+6rDo/vVFnxz+ggOcjTpOun/F8XDXnjOY0NjhKYWdS7i7vlp3Nw/DvacnWs
	 U7MZgQZYhjPLlZvIG1QwpVtLb8x4U00V/2evgMlDMEMZ2BBjN0QXuKpCryfJBFoiPcQZN
	 Ann1QgArK+wFEH36wmMpv6WTxr5Af47w2zazqiod45fBACC2EaarWYb1fG8oXO1JS2ljz
	 s4lMp/w0HS30VhoS9bLVVK7M4+3TGI0RtJXmdg7hekXNy8lBxSp0i/rwhEQKsQ1ZxEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
	b=DFHErPhkoTB1VmTORZLcgk3W8qFzHTaZ1AgN9fljxFswfFOezR514bqGPaYz1GqU2Osw
	 a4HX08LB7VXRhiE5tNBocouAFc48PD/j62tpLgaxefnP+HXuDIXC/n3P2cYiaAYhcik/k
	 5MxUEOhsLrJz7n+YRDqF84F9S5D+WnEcEmzurOlzLRwHDBugr1ya1pwuAewdsXjaN5icO
	 TBvDJb4UwFBWEVm+oU4x2Km5J4z8X8lV7X3T7rXHsJNEqPn3nIKew/NVmc0y596rpppFM
	 QCbGGcwT4fpdK8/ax2iv5idp3qtLC+gJok1koFACzeJF/IwP0HsaxR/DmK11T09Q7UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sm+ZYjgH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B24606A327
	for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 20:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B24606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sm+ZYjgH
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-46556b9e02cso1915821fac.1
        for <brcm80211@lists.linux.dev>; Sun, 13 Dec 2026 12:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797194333; cv=none;
        d=google.com; s=arc-20260327;
        b=eb0pa/MLQ0cd2AHiAOdkJNrDfI/IhQ/fxrpqhCppE2Nvb3sBJtYuJ3x73PEyUmOmfU
         cjf2hxaJl3+RpUy/09Mio9mJA07TK8mHKMOREV1Ej/sdZkhAxwCLkwkT7DJHqaDvLw68
         5oPMqJpdGSsUrBZWuIyRDXbnDmZ3jhBwmFsV2E3GaDD8jzMjXXeT6fIbB5wKAMIDOmrj
         dFLAVIWgHDlFmjOmauqORL8J3d7/ImotyPLu9U2WJZOxFco+FHQHEkIeiSbnuAOGsRXO
         drnUZXQZf8OyxVTP6woOlZxYOClGOnqdQgBU+g2/IMnfVVHUrJFQ+d2RdGq9tUDA+DQk
         liKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        fh=JmJcnnDBO5xiqGnFVz8tL4guLZ/jsOmr9g0734+9ATc=;
        b=THDUtRY4AUH8zbTYpOpJ2+SV6gnrV5QrUf8dopGxp6Lq0p0sTnQwmQkMZHSuvGd+HT
         Od5nakW24ahq5oePK0W9MnXKIO44IGBH4WQ8thQ6I9Qjb15BdbCPCkjwvWiE/ogmPJ0x
         V9R16v3EpqnQaIIXoSCWxUUszdRWY54giH9bZyIAFvDnYrZWzVIBrm3WHTf+BbSrLtRH
         Ar8C/DkFdqhj85TZMN8BpBKRzJjfOckeeL5wFl+oF8B6rjFI//q8RlIxvB3j8ihHgIjb
         R8LtH9UhpL/CzGLU0nKfcm4VX5H2wIUtq5jMvATJ+B8zOFTRSzurAZd5aXnyKNFt67rl
         mudg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797194333; x=1797799133; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=sm+ZYjgHcYJyVJ8tsTr/pJpuKPJ3zGBMOc5dQ8koM55wgLPFHMvJCr2TOnC0Pub9jV
         k4qC48oc1zJd1GXsr/oqlZOhgvZh5/bnkQFIMDQgJZA+K3/UDtP5Mpr6CBzt0bHX+Dqw
         6DyjjSL5MJbGULBfeRlZnK+dUb4Eh+k44OKg4wrLH7FMFVOBsJ9OPoP8C/ecjTWZQG4B
         HEH5uEChjWkrtZRHVChFLSsnnJz/w6u7ao+QIMqh9b9QgoQDjkXIpB7+PFj/boPr7WRA
         4QCLtg/BROvxfQpMhzNF6Eiy/BstNgfpZrPOO6BenNvYoM/5+iwijfTHWlUeeoiGPej/
         SWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194333; x=1797799133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=nBkrQ8/bQ3Z8QQM/6HEsN1ncv0DpuSlqQIBp5aLOHP46WySFLj+XuNQ2R8zNer7F17
         ee2Mf2sHeUo4ow+aoACn6HyyyCYgPoGwcfhEMnZUBTOylG6cI8AS6mBNMyUKoR839oWS
         EtLsqp8zS7VYFY8OSo6njwcrtzuk0byA3VjLK/pUeZvwKvbZ/TsG7zCJW9Qj4pZvHygm
         15IGQzuN7TiQEWTT27ud35VXWCxtKvcIi6ZS1ezU4q2gebEwC4H1f1jw5y9uMk+87J8L
         stxuZX92j/+icCHEebT05/8L+t+UNJ8xKvtlRSxkPPTIjN/iNo6rxMzzLmWyYi5ZdE6J
         ualg==
X-Forwarded-Encrypted: i=1; AL+hErHkvmUn+F3lzq6y6cNWbUcqWJqt/EwINTThBmtZ59w9o7b39P3qMrWDDWtczBZaRfXeOHJuPyGQFhk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/kqUmk3GvJ/U50fYq44nTrld4MH04wGnFq1wACx5QX78Crw1mz
	QYuowVnJIgS0SWPwuPg3II8YiMi7053/etr0L5neV/rSEbU/1k9Li8hYc9NXgVWBSjUq1NdsmQV
	XVABrK3YCat35u3+vZhPulUD3hhWXAFQ=
X-Gm-Gg: AZFdTZc51YQPumkkPTJniwg4Kyue21LWoRwsGlKcut/jzeUOk1ULRa0p2RyOFJRpGOL
	hhlZX3jfFDMEeKWgxZKSM3fgxpAXfjb4C+6Md5f3fQCJuZw3DQ4FbbkOYwF25mEAGksBRL8fjGG
	awyt/+6alHx/g+zOFNXL5UrJataqnBMzWFxemGS42q+K1qb/1TiPseA5Aciv9WJTanS+lVKdFnG
	OxlYMVjxuXq3GEF1S8OFFsl4lzuI8cKukGA3XcvUG79BbsBbamPhqzOkqQo3zZr9FFUitDLIaqY
	DJ6lED7DNlN4uMVx1ulHR6pGDMNVX2QZcvmziAnCp41s647fmsukNcCFLF55W6/o5g0pQgBDuvl
	gXpUSqkZqJtlmgIa9A373GLjvruJTzPVzJ6sncR6DhGcwcdN0jiioCYZHCazLuO65c0nyIpvhU9
	/0JcaeF/81ka6uRqBG4jql1KcfZhte8cuk2nomdySHYf088M8=
X-Received: by 2002:a05:6871:331c:b0:4a7:20e8:8d1c with SMTP id
 586e51a60fabf-4fda8dd6b9amr4684744fac.27.1797194333509; Sun, 13 Dec 2026
 12:38:53 -0800 (PST)
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com>
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 12:38:17 -0800
X-Gm-Features: Aa3M54pMmz8f2KgOIol09ARlmo0exh1LOuV-NH6vZ_In9QUdDlArCqQCjoT95_I
Message-ID: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 13 Dec 2026 at 12:33, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
> cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
> in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
> 5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
> embedded bcma bus. There is no firmware CPU, the host runs the MAC
> like brcmsmac does. The vendor uses the closed wl.ko.
> I wrote the driver from reverse engineering of the vendor wl.ko
> (disassembly) and from register dumps of the running vendor driver on
I have something similar, but completely clean room, not sure if
disassembly is going to be a problem.
> the same board. No vendor source code was used.
Very big patch, recommend splitting it into:

1. pmb support
2. bcma support
- I have set of patches in
https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
3. small wifi driver.

Naming wise, it doesn't use brcmutil and the structure looks very
b43-like, recommend putting it out of brcm80211, and beside b43, maybe
change the name to b67 like b43?

> What works on both slices:
> - AP mode with hardware beacons and station mode (one interface per
>   slice)
> - HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
> - A-MPDU TX, RX block ack, one TX fifo per access category
> - hardware CCMP keys, multicast after the DTIM beacon
> - channel change inside the band
> - hardware TX power control with the mac80211 power limit
> - monitor mode with the signal per frame
>
> Not done: HE and power save as a station, MU-MIMO, OFDMA,
> beamforming, radar detection, scan of the other band (each slice has
> one fixed band).
>
> I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
> WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
> 275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
> rebind and kmemleak loops are clean.
>
> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?
>
> Questions for this RFC:
> - Is a new driver below brcm80211/ fine, and the name brcmax?
> - Is it ok to keep the PHY init data in the firmware file?
>
> Structure:
> - 1-3: bcm-pmb power domains for the two WLAN slices
> - 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
> - 6-13: bcma support for the embedded WLAN bus and d11 rev 130
> - 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
>   BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
>   The other patches also apply to net-next.
> - 16-25: the driver, split by file to make the review easier. It
>   builds with the last patch.
>
> Wadim Mueller (25):
>   pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
>   dt-bindings: power: brcm,bcm-pmb: Add BCM47622
>   pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
>   dt-bindings: bus: Convert brcm,bus-axi to DT schema
>   dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
>   bcma: host_soc: Add support for an embedded WLAN bus
>   bcma: Translate core addresses through the bus ranges
>   bcma: scan: Fix core revisions of 128 and above
>   bcma: scan: Skip cores with slave port at address 0
>   bcma: Add BCM63178 chip ID
>   bcma: Reset the second master wrapper
>   bcma: core: Pulse FGC after reset on d11 rev 128 to 132
>   bcma: host_soc: Add BCM47622 WLAN bus
>   ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
>   ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
>   wifi: brcmax: add headers for the BCM47622 802.11ax driver
>   wifi: brcmax: add core, firmware and microcode loading
>   wifi: brcmax: add PHY and 20704 radio init
>   wifi: brcmax: add RX calibrations and noise measurement
>   wifi: brcmax: add TX power control
>   wifi: brcmax: add DMA, buffer memory and RX status ring
>   wifi: brcmax: add MAC control, beacons and keys
>   wifi: brcmax: add TX path and rate entries
>   wifi: brcmax: add mac80211 support and debugfs
>   wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
>
>  .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
>  .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
>  .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
>  MAINTAINERS                                   |   7 +
>  arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
>  .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
>  drivers/bcma/Kconfig                          |   4 +-
>  drivers/bcma/core.c                           |  91 +-
>  drivers/bcma/driver_chipcommon.c              |   7 +-
>  drivers/bcma/driver_chipcommon_pmu.c          |   3 +
>  drivers/bcma/host_soc.c                       |  50 +
>  drivers/bcma/main.c                           |  30 +-
>  drivers/bcma/scan.c                           |  79 +-
>  drivers/net/wireless/broadcom/Makefile        |   1 +
>  .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
>  .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
>  .../broadcom/brcm80211/brcmax/Makefile        |   6 +
>  .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
>  .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
>  .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
>  .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
>  .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
>  .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
>  .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
>  .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
>  .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
>  .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
>  .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
>  .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
>  .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
>  .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
>  .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
>  .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
>  drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
>  include/dt-bindings/soc/bcm-pmb.h             |   2 +
>  include/linux/bcma/bcma.h                     |  15 +
>  44 files changed, 9097 insertions(+), 118 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
>  create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
>
>
> base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
> prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
> prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
> prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
> --
> 2.56.1
>
>
