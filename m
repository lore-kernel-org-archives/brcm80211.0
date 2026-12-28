Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483856;
	b=w0RegK0xVTiZe1gVR+t+x8s7pGx4VabJ2sVKBuDNKuy/J/Zz5pgbYHmRjltMrbL6MaKY
	 J1QH2up1+E+P/I2ATv8o0mDOW4OJ42ygYNoFiqfCr8MTMX53a15j14Z43leQGJ01ETWea
	 /KYxbdFJ+U8LuQ02VgSoHTOY2sCjD3gXtOtPPS9IYO1oJvgZ4SC5T1IEMhtUulWAtckmq
	 x5DPqFGukBw2koTXWhCIDqopDA0+5ddzFhwcziVYx0z1dtN93wnjSjPX37oxfLIoSRXWJ
	 jg704VnIZrABNkxbOStrESxDJZ4E10q5UlpmEc1sOxBmPHAyWkEsTcZiIeP0X1jNHHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483856;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=skckDH5DJq5dRhx1II64+cBa4qnAtxa9NQrNUXn4NV4=;
	b=Ezfzz3qcezCjpr4UmFUwMyNnM56XaHnlGd6zXp/3Sb1zZzDnnvC3H+pnmMKTeZEQ6jch
	 8FYcvjWg5INwyeLGbUbuxH/U3xZGT2FLysFhwe0C4A9Q/cDrxuwdUqEgH167dcuTv7lAU
	 aYdo3EdHsjR1LuhZwFUc58SWXtDb7yytX31zy0gQXXhjzIIpaIvAUtFnY07aTUH3micph
	 ZjGVvQPP62ALned76GrIWVj540Zlm9LMRPrK1sCT5alWu+b6lYvDTUySnNztUwZxSEF9H
	 76N4ELxxnVz5JENFBOXNiuIetvFKroznyO05Yfqtrw0uU/ViHe8JtE4jJmyKbDDO96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/BmTFqa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95320606A31F;
	Mon, 28 Dec 2026 18:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/BmTFqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42821F000D9;
	Mon, 28 Dec 2026 18:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483856;
	bh=skckDH5DJq5dRhx1II64+cBa4qnAtxa9NQrNUXn4NV4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I/BmTFqaHNKEzyLijDMW0SlK9kvyHBFYbl7Owzq6aYdmHJPqwFNAYhcL/a3Ob0G8/
	 WEPqPuDPzwaPBFHc+Jv+A4+XpGkjDjOYGw52oef3rVci+59bEQlWSuyKx/cHwPE/5d
	 mJ/NEoYY8SUwgmVAdvb3xJZBoZ7KIKi9Wj3s0zZ9GkWLTN2rlyzbkdtqyajWC9m19E
	 9ff22BmivhuaVSac6EtMNvplQuquVg1GMnf7P2Ju8VdcrbfVV50CpFVFIz+H3lDAGp
	 vUXR7OLTs7wSi1wNxXI8BsNpBqyQWm8e8ah7TrSfjODz7oiOXmlBW2L0h/Xxx/kUI0
	 Wus6pWVaS5kkA==
Message-ID: <e9573677-4d70-4bef-925d-b91bd6a4f010@kernel.org>
Date: Mon, 28 Dec 2026 19:50:51 +0100
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next 1/2] wifi: brcmfmac: Add DMI nvram filename
 quirk for Mobile Demand Flex10A
To: Mateus Seiboth <mateusseiboth@gmail.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com
References: <20261228125333.2845252-1-mateusseiboth@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261228125333.2845252-1-mateusseiboth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 28-Dec-26 13:53, Mateus Seiboth wrote:
> The Mobile Demand Flex10A is a rugged Cherry Trail (Atom x5-Z8350)
> tablet with an Ampak AP6255 (BCM43455) SDIO Wi-Fi module. It has no
> nvram in an EFI variable, and its DMI strings do not make a usable
> board name, so brcmfmac finds no nvram file and the firmware load
> fails with "HT Avail timeout".
> 
> The nvram file of the MINIX NEO Z83-4 mini PC, which uses the same
> module and is already in linux-firmware, makes Wi-Fi work. The nvram
> file used on the Flex10A is byte for byte identical to
> brcmfmac43455-sdio.MINIX-NEO Z83-4.txt, so add a DMI quirk that points
> the Flex10A at it.
> 
> The vendor was only seen in the DMI modalias, which drops spaces
> ("MobileDemand"), so match it on "Mobile", together with the exact
> product and board names.
> 
> Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/294
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> 
> Notes:
>     Tested by the reporter on the Flex10A (Wi-Fi works) with a downstream
>     7.2.15 based kernel that gives this board the same nvram content under
>     a file name of its own. On linux-next itself the change was only compile
>     checked.
> 
>  .../wireless/broadcom/brcm80211/brcmfmac/dmi.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> index 1eb69bd33..0169dd6fc 100644
> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> @@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
>  	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
>  };
>  
> +/* The Mobile Demand Flex10A uses the exact same nvram file as the
> + * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
> + * already in linux-firmware we just point to that here.
> + */
> +static const struct brcmf_dmi_data mobiledemand_flex10a_data = {
> +	BRCM_CC_4345_CHIP_ID, 6, "MINIX-NEO Z83-4"
> +};
> +
>  static const struct brcmf_dmi_data pov_tab_p1006w_data = {
>  	BRCM_CC_43340_CHIP_ID, 2, "pov-tab-p1006w-data"
>  };
> @@ -162,6 +170,16 @@ static const struct dmi_system_id dmi_platform_data[] = {
>  		},
>  		.driver_data = (void *)&meegopad_t08_data,
>  	},
> +	{
> +		/* Mobile Demand Flex10A rugged tablet */
> +		.matches = {
> +			/* Seen as "MobileDemand" in the modalias, which drops spaces */
> +			DMI_MATCH(DMI_SYS_VENDOR, "Mobile"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Flex10A"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "02.PMA.EMH88111V03"),
> +		},
> +		.driver_data = (void *)&mobiledemand_flex10a_data,
> +	},
>  	{
>  		/* Point of View TAB-P1006W-232 */
>  		.matches = {

