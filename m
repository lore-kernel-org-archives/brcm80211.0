Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797644886;
	b=KrlMUteB0kygLn1HPnQ8FHQvAAi2zsDW+6PHoyFt0Cl82WSnde7EzPTtU8f2dgI/cGPk
	 oHMXRar1Iob2W1aewAAeAkSY0M2XZDA+eZC+fyM3IH/H0BfGvikdHYzUgoo/cD8e/+yvP
	 oKpJxxVCd/ZheZHDIsWmX5CGhuVjDCz6QushvY11ynX7SeKW1rhYpa+1XPmfpHL+TkbHf
	 zL7LdWRPrbXxQASTXy02mzAbAP5h5nR9Q6dzNAfM9wGYVvcLrfBxYFh37Ca5zNbA61KaU
	 qE0jGe1mzTw4+DAQHVWujdQiYx0cU5cTXhOYofPOZTEt22wzMYJlKC789RRxuu9Q8LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644886;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=37Vg5Wd6Vq6TT9SyrfTe0NARxwq1AHsp/PcYsAlXXKQ=;
	b=egR1EtcaNsF66p1GDP5hQ0miDt0d86iwxpQXvj8mnseripDxUcFNATbDN5bxk1skQDiL
	 DyNue9aenIWSk2q/tR3/IflPqiktcPg9Gbv+uTvSAA/5VXZojOnOnxBimH23FVQoqjp1P
	 qRATlvV+a0PKlOKqj1nhisOGSR6WFDO2ivq2PsQich8gMaUL+/4/IPQM2u86IU8gq7Fe8
	 2n5ko56qGU8pdLpDH4n5/PjlGzXxAaIXg2c9g/d5EBlJ9Wtze9H4DErcTTNwW9HlWfabQ
	 3yYhVBZ2W9v1HcRlbsmNkfLMZFii70GL92p58exEKudvLGK0jXm/3sr6Z8CTSzxWmPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=ommPmWP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.16
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010016.outbound.protection.outlook.com [52.103.66.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BC0606A332
	for <brcm80211@lists.linux.dev>; Sat, 19 Dec 2026 01:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BC0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=ommPmWP2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZBP9OtdUGU+7ahwG095J3x+NepkEMQZUYEKGlSttk7dOpm5Tkxv+hdY2vGNOyH7hIzxDFn4+hrUlO6Y9pfumSzb5ZEg7N4CFSxrwKT+8UFVWxTVlkm79YNxyTC3LdL+0qHz5QmUpkUNiZhimYr2F0j74unv3u75mokc9G5KFvYNrWHBJQ2nx3jZlLpqx6G3JZDT9xvs+5W+aTCVPuJ/Tg1yR5FvpeDU3XTaQe+Z/xp9xktCnO8t/AJDArhbOLdJIL6mxEtP3TbeYfU8y7LdCTOTsV/HaKimtok+ThZZah6AN4f4FtnjWRshkW7x8gt/Cjd0yqYFan1P1qU3sGho5VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=37Vg5Wd6Vq6TT9SyrfTe0NARxwq1AHsp/PcYsAlXXKQ=;
 b=p6/ew6YX5W2RDEAEDPAIR8ZYvuM7bOZYtSY95q9F7p44lUS8wa7Z7R95cZ4aaEbnX6Sbs77Y2Hh/39Im97BSE2ElMeRaLUMNAgZuiiFASbuTmshioDCUTvnaNHD8rrRa/b8RG8ENpQOiN2j1C8c4WhSdJksdgj7sI0M9Ha22mMb9+0XQoQdG1nQWj6itl0/NVgboAR+5sYqRuQgPezS/KALENRyNbZB3F5aWtt3XauIvDwcasxLA/zXyQNJEJwLH/MJUkDlTLMNjmaIHunoy0XC47PlAxJx8i/7XtN3lgv4G+rogb8kvfWkOtBLFvRO/hZW+ZWxs5QcCitUrFAXFMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=37Vg5Wd6Vq6TT9SyrfTe0NARxwq1AHsp/PcYsAlXXKQ=;
 b=ommPmWP2V9fhq2PkLiBpAF6F0XxO4i2i6/9L6N8AC32bHUaZ1rjg8ke6fpfyqnvkj7AdFJUUTwYCWd56/xv8ATxSpykpN7Qc+E7AvvEjVv/Qb0DzlK9syMNdvx+dqLsF1lrGTrEeiMOpW49kMAZdFiBYAm8D6BrpsA6Cf7wI0zvcxD5F9y0dlg+Q0WHOshatuIWBpMgtNYBplB1CJx04nNo76GlD0k7c++o8JnG1jmZXH0hIClNSr0nwFExgbhetoWb7WpqEF51E4AZS7qnE50nwD/aDOm/YQrvlLvtVXPhDoNpMjIFTVFJECIEcAmnzE8ieQ1Av5mwpTs+1w1/wzA==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYRPR01MB13045.jpnprd01.prod.outlook.com
 (2603:1096:405:1d0::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 01:48:01 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 01:48:01 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: Arend van Spriel <arend.vanspriel@broadcom.com>,
	"brcm80211@lists.linux.dev" <brcm80211@lists.linux.dev>,
	"brcm80211-dev-list.pdl@broadcom.com" <brcm80211-dev-list.pdl@broadcom.com>
Subject: [PATCH wireless-next v2] wifi: brcmfmac: fix allmulti fallback when
 mcast_list is rejected
Thread-Topic: [PATCH wireless-next v2] wifi: brcmfmac: fix allmulti fallback
 when mcast_list is rejected
Thread-Index: AQHdj1r6vpLcyvVJsEqNpAGejEFMTQ==
Date: Sat, 19 Dec 2026 01:48:00 +0000
Message-ID: <20261219014758.31320-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYRPR01MB13045:EE_
x-ms-office365-filtering-correlation-id: 10d6dec0-09d0-408b-57a4-08df5d721d52
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|19110799012|8060799015|8062599012|31061999003|38102599003|41001999006|25031999004|5062599005|24021099003|55001999006|15080799012|1602099012|40105399003|10035399007|102099032|4302099013|440099028|26104999009|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?eG0wL0lQTHl3NmEzVE1KRlR1VDBNeHhXaXpLMUV3UXJEd1lYMldOQnIxSW9t?=
 =?utf-8?B?M3hlZ0wxdHc3UnB3dG9kWU1WcDI3Z01iSExSNUZIZWlLR0c1N0tSL29JUGNX?=
 =?utf-8?B?b1pWZEhvSFR2ZzI0MGNPd01zejlGNnFWL2ExQnBWUG03WlhzYnVLYWNjK200?=
 =?utf-8?B?V3pETDdNTWVTcy8vSTB5N3R5VXN4RFlwYzF5OXJrQ0lPOUNETmcreHRPQk5N?=
 =?utf-8?B?UjF4MGtwZFN4eGpiSWtWdEdCelFKcnVKYmRjNThuOGd0YjhwSWNpSkNnWmpn?=
 =?utf-8?B?TUNObVpjODhkY2xlaklubkZkbUhvK3ZWQVFJZll6RGpyMTBXd04vV2Fldnda?=
 =?utf-8?B?d3FPSnBicnhWM2locnNFMWtjUGI4c2lVd25NcWhZWUJlSXJsbUE2R0xlZ2JJ?=
 =?utf-8?B?aFZFbWE4U3RFSm8vazVkZjY3QzNwSGt1M3RlMnFoY2ZHZ2Rmb3k0Z1JoWXJy?=
 =?utf-8?B?cHZjKzl1OHcvZUlGRlFZZXdyZFllMXJSZkRZNEVCVmQvZll2QURpdjJCZHF4?=
 =?utf-8?B?SjRLRVhKU2s1dENnaDRtbjVDeFNzM05oQTFTaDhxWWFQU1A4Qk5VeCs3VXhD?=
 =?utf-8?B?TkhqUlBqYk1aQmpIeTg5dXFhajh1aURmSGpiM2tQekxOYkhVbmUxckhvYi82?=
 =?utf-8?B?OHAwVDlyN21kUjZWTVRnS2ZQOXkrNFhJZVRZeGo2aTJKQjAwdHFicXVOVGJh?=
 =?utf-8?B?ayszM0NtNWM0VXFKNDIrblFJbS9NNFpFampYQWV4SmhneUs1cnp5Z2QxS0th?=
 =?utf-8?B?Y2Q3OEhyVmVwd3JDK25xMU5kSFREMHcra3VpK2dxcG5BNmhtd0d3VGJaSC9Q?=
 =?utf-8?B?ZjBjMVNqOEFnR2R2eFlLd1FDR0R4anBUUXIvQ1g4VGNiRldSczZCcGtMeURY?=
 =?utf-8?B?eGd6eVBlcEhWcWJnSnpjb0YzQVZiakRNYjF5eERuMFhubXlySC9EdU1PcWFx?=
 =?utf-8?B?VWpiYWZHNWtSNXpESTA5RmIxek0ray9kZjMxbmY3V29tWXduRzZFcUx3MWNF?=
 =?utf-8?B?UnpncnNTc1hyZFc5cWpCZEVqdkxobzB3Umw3a2g3b0hEOFFoQUJ4d0hlanBx?=
 =?utf-8?B?aE9YdkVGN3VxdTNKRW1XVCthd0NlSndkSDZIMVFnRVAyMVJjT3ZocWxRa1o0?=
 =?utf-8?B?QUtxQWdGSjB3OUx5T3F1ZWNISGpJcDFkVDNyTVZFb2kvYWRYUW5obG5NYmRu?=
 =?utf-8?B?Q1JXSXV2ZzNiLzlRTVFqNmpqc2ZtVVlzeE5rVjFtVExQN3d6eFBscDYyZ2l2?=
 =?utf-8?B?a2w0TTlkZnBYaGUzOHZkLy9NSFFqdkIzQWQwOUVMdDV6UW1jbEpzNVhyVS9H?=
 =?utf-8?B?YmE0RzU5QUV5QjdBcGtORGcvTWNhL2Zkclo4TkFiZnNlZ1VCbTdZQ1lxRFVz?=
 =?utf-8?B?ZDRONHNiOVVoOEVxRlQwNHhaV2RBbjJHSUlJb3pDcmljYkZhQnVDSm1odVFW?=
 =?utf-8?B?NlZhUWlRU09UT3poMTZWbytxdUlWV1prY3FvOEN3Wno1a1JORnJGRjJPeVA3?=
 =?utf-8?Q?YW1pw/EG4fLZX/tmehCApfd4lJ+?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?azBkdmxmd2U0dlZCa3VUWitkM09abFhsQVNvMk1KbmNsekFBMWIycDliZzVQ?=
 =?utf-8?B?NCtNRGs0dk9nVm41clJHN1hLTDVvUC9pWVFkVzFEczZybFFBTW9MUG5tdGFF?=
 =?utf-8?B?QkVvTWk4TkhTeUFKeDYrQllnbmlIR0QzY2YycmltaFgrLzJEN1puODZvMEhR?=
 =?utf-8?B?VzEyeXZLMThmcFFVUE5jVGNmNEJmRUwwL3p2bHNMSlBOeDZTd2hHUnd5M0xv?=
 =?utf-8?B?d1hYUlQrUHNVWHlUVXBBWjY4WmdpQitJUVVybHNPVlNsS2g5RmMrYmJXdU0w?=
 =?utf-8?B?d1BnMTFCVk9WWEkwRzZYb1o3TDJnM3hJVUlpYmZadWxOOVloQ2JiNVAza3Fi?=
 =?utf-8?B?c2xlVk16VWtzSy9QcUlFTE9ta3o0dlB3MXBBdStxUkpUa0xwUmozT0VXaUJw?=
 =?utf-8?B?emlEQjlUYlo4RkNvc3VrOW9XUkJ1VWFueGp6ZmIrdnNQZzI3b1M2QnYrdUdT?=
 =?utf-8?B?NVdoVkwwZkdBWDlTSk1rMTMyS0pMaVdpNDJSMEN3azZtd0JhOTQ1TGVvMFd0?=
 =?utf-8?B?Y3JNeDhEQkxPUzdhS1ZGQmI3SkVVaVk3NEY0bzJGVU00U0QvQi94YmU5Q2lS?=
 =?utf-8?B?OFFvNTRuZkVzVldnUGp5Z2llN1ZtU0RtZHpnSHcrZENPeHZXcGRGT2UyRzkx?=
 =?utf-8?B?VnVnVmkyMWhEOU9YcGFqbmkyL1JaNW40dlJveEdVSnIwV0QxZHJEbWlrNzBu?=
 =?utf-8?B?dUFsRmtJWG5hNWQwQmdpM0dsZzBuRXVqS0t1UVBzRVcydXU2amV6Q0Q5OHNw?=
 =?utf-8?B?ZHJsNk5WbGtiUHB1cnl5MUZRci9RNHlUeDN5eDF0UTlBek9KeG1IZGR6MEdH?=
 =?utf-8?B?VDBKVCszbmp6Nm9aK05uMmd1RE91VDhLa2NhbXpKbVpadFF6WUhrNWd5My9J?=
 =?utf-8?B?ZlJObHU0d25zcDNIQWZKZWxpSkl3cWZEQTVaL3RLcHREQTFpN1YvaUk0RG9P?=
 =?utf-8?B?aDhnU1VCcTlqRjFSUmZ5UVhORm9obExHdUNBdkpnUEE3ZUNpV2h0MmdMbHFK?=
 =?utf-8?B?TXlRU1JaSjMzaWlWb2Z3U0N4dkN1V3pEVmRhMUEwam0zN09FN0M5Q3BVZmNR?=
 =?utf-8?B?THhpUUx4dkdJajYvUmozM2xpdWlIRUtuQk5Yem1xT2lVQWdqN3FkaitqUGFp?=
 =?utf-8?B?WnBYYm15WUhrL1FBVlVmT2QzYWVReVlaanIvWUwxZURkZnRkbVc3QWNPQk9S?=
 =?utf-8?B?U1VKcnBSTTAvUkxxZFAvdGN1TlE0WUI5TzRLVlh6eFhoZ2t5bTFxb0V6VU1K?=
 =?utf-8?B?MkZLVXVaSlV6U3pWb0h5TE5qd2xHR0FCN0V2eVppejNoelh6cmViVW01bEdr?=
 =?utf-8?B?ZWdaRjVqcmVJYlBaK3lNM3lxSytKbUdrR0VEK211czZVSndlbHA0NERCZzZT?=
 =?utf-8?B?c3RudTVuL0hZMy9sM0JGREttOGhPSldXdDV0ZUVWSks3RzJzUVRjN2U4WGto?=
 =?utf-8?B?YkZ1L2RzUXBoY0VUSk1vVm05akVtb08zTElseFZ6N3hqclBtaktBclp0eHBz?=
 =?utf-8?B?T2tqRXRLN2hmd2ZISEVTNTZXTW1NY3dNQ2hFdzNOeW5LSVpJelphRGxjakRu?=
 =?utf-8?B?OEFHNVp4TnZUR2FBVWl6WVFOTXVBZXNkV1NNTTMxOTRFajdjRCtRTStjUlUy?=
 =?utf-8?B?MXAycG5tUXBGMUZPVW1MTUF2dFEzYlNzVE5EM2lqY3NrL1F3NWc5NmlURWV2?=
 =?utf-8?B?Z0YvWHgvMXNmcTY2NllKTmRwRVRNR3JtdnRUdEZpTFlqei9rV1JqdEtMb1Yr?=
 =?utf-8?B?SE1WZk92V2RSYkQzRitFVWZsM3FNZWU4enBHeHhzUHlpQk5ubkdUN3dtUFJ0?=
 =?utf-8?Q?zOjdP4QE3Yx35zEkW4iEytxGSEfO48IQEngT0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <79F0A942687FAA40A7598BD308AE1164@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: brcm80211@lists.linux.dev
List-Id: <brcm80211.lists.linux.dev>
List-Post: <mailto:brcm80211@lists.linux.dev>
List-Help: <mailto:brcm80211+help@lists.linux.dev>
List-Subscribe: <mailto:brcm80211+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:brcm80211+unsubscribe@lists.linux.dev>
List-Owner: <mailto:brcm80211+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 10d6dec0-09d0-408b-57a4-08df5d721d52
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 01:48:00.9360
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13045

X2JyY21mX3NldF9tdWx0aWNhc3RfbGlzdCgpIHVzZXMgY250IGFzIGJvdGggdGhlIG11bHRpY2Fz
dCBhZGRyZXNzIGNvdW50CmFuZCB0aGUgbnVtYmVyIG9mIGFkZHJlc3NlcyBsZWZ0IHRvIGNvcHkg
aW50byBtY2FzdF9saXN0LiBBZnRlciBhCmNvbXBsZXRlIGNvcHksIGNudCBpcyB6ZXJvLiBJZiB0
aGUgZmlybXdhcmUgdGhlbiByZWplY3RzIHRoZSBub25lbXB0eQpsaXN0LCB0aGUgZXJyb3IgcGF0
aCBjaGVja3MgdGhpcyBleGhhdXN0ZWQgY291bnRlciBhbmQgZmFpbHMgdG8gZW5hYmxlCmFsbG11
bHRpIGFzIGEgZmFsbGJhY2suIE11bHRpY2FzdCB0cmFmZmljIGZvciBzb21lIGpvaW5lZCBncm91
cHMgY2FuCnRoZW4gYmUgbG9zdC4KCktlZXAgdGhlIG9yaWdpbmFsIGNvdW50IGZvciB0aGUgZmFs
bGJhY2sgZGVjaXNpb24uIEEgcmVqZWN0ZWQgZW1wdHkKbGlzdCBzdGlsbCBsZWF2ZXMgYWxsbXVs
dGkgdW5jaGFuZ2VkLgoKT24gYSBSYXNwYmVycnkgUGkgQ000IChCQ000MzQ1LzYgU0RJTywgZmly
bXdhcmUgNy40NS4yNjUpIHJ1bm5pbmcKVWJ1bnR1IDcuMC4wLTEwMjMtcmFzcGksIHRoZSBkcml2
ZXIgcmVwb3J0ZWQgLUVCQURFIGZvciBhIDMzLWFkZHJlc3MKbWNhc3RfbGlzdCB1cGRhdGUuIFRo
ZSBsYXN0IGpvaW5lZCBncm91cCByZWNlaXZlZCAwLzMgcGFja2V0cyB3aXRoIHRoZQpvcmlnaW5h
bCBtb2R1bGUgYW5kIDMvMyB3aXRoIHRoZSBwYXRjaGVkIG1vZHVsZSwgYWx0aG91Z2ggdGhlIGxp
c3QKdXBkYXRlIHN0aWxsIGZhaWxlZC4gVGhlIGZpcnN0IGdyb3VwIHJlY2VpdmVkIDMvMyBpbiBi
b3RoIHJ1bnMsIHdpdGgKSUZGX0FMTE1VTFRJIGNsZWFyLgoKRml4ZXM6IGNmMmI0NDg4NTJhYiAo
InN0YWdpbmc6IGJyY204MDIxMTogYWRkIGZ1bGxtYWMgZHJpdmVyIikKQWNrZWQtYnk6IEFyZW5k
IHZhbiBTcHJpZWwgPGFyZW5kLnZhbnNwcmllbEBicm9hZGNvbS5jb20+ClNpZ25lZC1vZmYtYnk6
IEtlaXN1a2UgVHN1a3VkYSA8dGtka2VpQG91dGxvb2suanA+Ci0tLQp2MjogVGFyZ2V0IHdpcmVs
ZXNzLW5leHQgYW5kIGFkZCBBcmVuZCdzIEFja2VkLWJ5OyBubyBjb2RlIGNoYW5nZXMuCnYxOiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTI3MTUwNDIyLjY0NDgzLTEtdGtka2VpQG91
dGxvb2suanAKCiBkcml2ZXJzL25ldC93aXJlbGVzcy9icm9hZGNvbS9icmNtODAyMTEvYnJjbWZt
YWMvY29yZS5jIHwgNyArKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAz
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2Jyb2FkY29t
L2JyY204MDIxMS9icmNtZm1hYy9jb3JlLmMgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9icm9hZGNv
bS9icmNtODAyMTEvYnJjbWZtYWMvY29yZS5jCmluZGV4IGQxODEwZGMuLjFhZjVkMjYgMTAwNjQ0
Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2Jyb2FkY29tL2JyY204MDIxMS9icmNtZm1hYy9j
b3JlLmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvYnJvYWRjb20vYnJjbTgwMjExL2JyY21m
bWFjL2NvcmUuYwpAQCAtMTY5LDcgKzE2OSw3IEBAIHN0YXRpYyB2b2lkIF9icmNtZl9zZXRfbXVs
dGljYXN0X2xpc3Qoc3RydWN0IHdvcmtfc3RydWN0ICp3b3JrKQogCXN0cnVjdCBicmNtZl9wdWIg
KmRydnIgPSBpZnAtPmRydnI7CiAJc3RydWN0IG5ldF9kZXZpY2UgKm5kZXY7CiAJc3RydWN0IG5l
dGRldl9od19hZGRyICpoYTsKLQl1MzIgY21kX3ZhbHVlLCBjbnQ7CisJdTMyIGNtZF92YWx1ZSwg
Y250LCBtY19jb3VudDsKIAlfX2xlMzIgY250X2xlOwogCWNoYXIgKmJ1ZiwgKmJ1ZnA7CiAJdTMy
IGJ1ZmxlbjsKQEAgLTE4Myw3ICsxODMsOCBAQCBzdGF0aWMgdm9pZCBfYnJjbWZfc2V0X211bHRp
Y2FzdF9saXN0KHN0cnVjdCB3b3JrX3N0cnVjdCAqd29yaykKIAljbWRfdmFsdWUgPSAobmRldi0+
ZmxhZ3MgJiBJRkZfQUxMTVVMVEkpID8gdHJ1ZSA6IGZhbHNlOwogCiAJLyogU2VuZCBkb3duIHRo
ZSBtdWx0aWNhc3QgbGlzdCBmaXJzdC4gKi8KLQljbnQgPSBuZXRkZXZfbWNfY291bnQobmRldik7
CisJbWNfY291bnQgPSBuZXRkZXZfbWNfY291bnQobmRldik7CisJY250ID0gbWNfY291bnQ7CiAJ
YnVmbGVuID0gc2l6ZW9mKGNudCkgKyAoY250ICogRVRIX0FMRU4pOwogCWJ1ZiA9IGttYWxsb2Mo
YnVmbGVuLCBHRlBfS0VSTkVMKTsKIAlpZiAoIWJ1ZikKQEAgLTIwNSw3ICsyMDYsNyBAQCBzdGF0
aWMgdm9pZCBfYnJjbWZfc2V0X211bHRpY2FzdF9saXN0KHN0cnVjdCB3b3JrX3N0cnVjdCAqd29y
aykKIAllcnIgPSBicmNtZl9maWxfaW92YXJfZGF0YV9zZXQoaWZwLCAibWNhc3RfbGlzdCIsIGJ1
ZiwgYnVmbGVuKTsKIAlpZiAoZXJyIDwgMCkgewogCQlicGh5X2VycihkcnZyLCAiU2V0dGluZyBt
Y2FzdF9saXN0IGZhaWxlZCwgJWRcbiIsIGVycik7Ci0JCWNtZF92YWx1ZSA9IGNudCA/IHRydWUg
OiBjbWRfdmFsdWU7CisJCWNtZF92YWx1ZSA9IG1jX2NvdW50ID8gdHJ1ZSA6IGNtZF92YWx1ZTsK
IAl9CiAKIAlrZnJlZShidWYpOwotLSAKMi41MC4xIChBcHBsZSBHaXQtMTU1KQo=
