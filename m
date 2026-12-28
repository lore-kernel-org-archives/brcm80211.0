Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483871;
	b=pUt7reGOV8JUa3ZoZFhiO9T2FMws8ZRByfX+/TMd6qDWuSVDq8eALDue6J+RNY+WmVux
	 PbYer38djIKeHz7vVJLc8N8XgsLMvyacpF/qmNQVl/XLldS0juDfoukWxwdgz3SoauRi9
	 RHNwikm2AVXgsLs2PaKyGDbj2MtDO+7IlY7l9lYcVXGWVQYfNDBgauR/h3gXpQVUVDa97
	 SBfmZICo4+esO/VmtOHsZ6Mv9nCdTl7Tr9050iXCWsgNUoNuNSYDPCIOxVHgiM/YuL/py
	 yum4FuLXiMxWFQC7TN/lZeSnApMdXxqvSlyvLptrEq3/9R8TjuxS9GuyeevmyItnNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483871;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VIVyUOhrgGWHH1ZFWUurCZ4YdfrIWGulCQr5qDbxwmI=;
	b=OQ73kgNbqF3kleffE8XWYneg/JG09sIOYdc8pFJHPItP33KaqgPf99FQMwtuQ7nzkoLC
	 Y+z8PmlEyoLAU1OdsRSF+3BjgeY97nWS98xz3NHpVozkwVf5eiqGQELYywO6maUxu60F5
	 u0rN2IPmiV/WC1SqrdWqnf8B/8MEKjlv7JoDe6uQMKL5vaYTQPjv9fXg6GiGSalWzePQ3
	 bJEr9pcqABmlKWqo5QTZ902gwe/TiJzcQNhsIat3Fr5l13LikyhZTu/pmOZoKrjSFrexA
	 0jlLwrbky3Uu0Kx2EajuL179AhXnHa9Ec5UtdgUhtpGM5sIiJk1PZv2H8tteY+PEdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPuM3rDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5D7606A31F;
	Mon, 28 Dec 2026 18:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPuM3rDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113721F000D9;
	Mon, 28 Dec 2026 18:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483871;
	bh=VIVyUOhrgGWHH1ZFWUurCZ4YdfrIWGulCQr5qDbxwmI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BPuM3rDMzdJnnlacumE68Ha5qVNA6LhY5n/aUMtqcLb/VB0Z23bzLfzgBBhXf4lOW
	 pqMGOy2gNU9kqLGVivYwOMHUC1xA3WAI5GsRmp7Z6a3b+fqsTjEX4h/mVknK9ksl5U
	 MNttK0jL0G+Iq8bphTQT+vNAMUb/1m5ibXxZGuN8wLyAYd1L0G4PaBRpoWQPFj4sM5
	 QdtsuUbGgMTLLj9pO4vSmzJmzTOtKcmm3d0cRVyjOpTZqahcpj8VT43V9j9DWIhmk6
	 ERVPpM8LUT8gkbQqXeKSZydSBBWgOg0zjmHHJTcFhxvPdXB2EjjV4j21CvzxpHv9XE
	 StBrhRQtrsvXg==
Message-ID: <74d4600c-c0be-45fa-96ab-8b0a1ce4359c@kernel.org>
Date: Mon, 28 Dec 2026 19:51:08 +0100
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
Subject: Re: [PATCH wireless-next 2/2] wifi: brcmfmac: Add DMI nvram filename
 quirk for Mobile Demand Flex10
To: Mateus Seiboth <mateusseiboth@gmail.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com
References: <20261228125333.2845252-1-mateusseiboth@gmail.com>
 <20261228125333.2845252-2-mateusseiboth@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261228125333.2845252-2-mateusseiboth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 28-Dec-26 13:53, Mateus Seiboth wrote:
> The first Mobile Demand Flex10 is a rugged Bay Trail tablet with a
> BCM43241B4 SDIO Wi-Fi chip. It has no nvram in an EFI variable and its
> DMI strings are all "To be filled by O.E.M." / "Aptio CRB", so
> brcmfmac finds no nvram file and the firmware load fails with
> "HT Avail timeout".
> 
> The Advantech MICA-071 rugged tablet has the same chip with the same
> 37.4 MHz crystal, and its nvram is already in linux-firmware. With
> that nvram, Wi-Fi on the Flex10 is detected and connects. Add a DMI
> quirk that points the Flex10 at it. The sys_vendor and board_name
> strings are generic, so also match on the BIOS version and date; the
> entry is only used for a BCM43241 rev 5, as brcmfmac also checks the
> chip id and revision.
> 
> Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/407
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> 
> Notes:
>     Tested by the reporter on the Flex10 (Wi-Fi is detected and works) with
>     a downstream 7.2.15 based kernel that carries this change. On linux-next
>     itself the change was only compile checked.
> 
>  .../broadcom/brcm80211/brcmfmac/dmi.c         | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> index 0169dd6fc..a35c08a00 100644
> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
> @@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
>  	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
>  };
>  
> +/* The first Mobile Demand Flex10 has a BCM43241B4 with a 37.4 MHz crystal,
> + * like the Advantech MICA-071 rugged tablet, whose nvram is already in
> + * linux-firmware, so use that.
> + */
> +static const struct brcmf_dmi_data mobiledemand_flex10_data = {
> +	BRCM_CC_43241_CHIP_ID, 5, "Advantech-MICA-071"
> +};
> +
>  /* The Mobile Demand Flex10A uses the exact same nvram file as the
>   * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
>   * already in linux-firmware we just point to that here.
> @@ -170,6 +178,17 @@ static const struct dmi_system_id dmi_platform_data[] = {
>  		},
>  		.driver_data = (void *)&meegopad_t08_data,
>  	},
> +	{
> +		/* Mobile Demand Flex10 rugged tablet, first (Bay Trail) model */
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "To be filled by O.E.M."),
> +			DMI_MATCH(DMI_BOARD_NAME, "Aptio CRB"),
> +			/* Above strings are too generic, also match on BIOS version and date */
> +			DMI_MATCH(DMI_BIOS_VERSION, "5.6.5"),
> +			DMI_MATCH(DMI_BIOS_DATE, "03/28/2014"),
> +		},
> +		.driver_data = (void *)&mobiledemand_flex10_data,
> +	},
>  	{
>  		/* Mobile Demand Flex10A rugged tablet */
>  		.matches = {

