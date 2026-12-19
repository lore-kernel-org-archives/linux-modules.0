Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797649493;
	b=PPll77n8HNJGdf1xImIqNqHG67WSjs5QKwtCA0dZLfwuMTLAJL3eqW9nJLBTipZBTCe8
	 lLLlFQVhIykgvVW2IuEDatHU04nlyonmgyrt2+BRfG8iYUjdyb4qmal18N5Ih3nl4Wy62
	 4vlr37A6NGCptP4mYNAQ9e77JIH1nH3NmyBOL2OL2QtwRLVhXeLLvzMPft4tGSzaFjolJ
	 RQRdWQnhHfjrWxDl51xiPUXdi4t6F5VJG7nqs+gnKoKlJSP9E0s09/hctC3wwqyrKOvBl
	 W41Qa75utqlukjEN5I8/vA0hCzTZjwisfPKj9bYh5cf2u5owNWgiwNaEI0KhXmwZ7sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649493;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=n8wtUQdZtRphBc4sgmelXa6nlNjuFq/qAhrblHMPMtM=;
	b=sYD3QQiBz2K9YfPOWvPrEQwj6DZmr8htaN2Tb7j2K6k7hbqQk3nI4bo0Dn0Se8zGG1Zc
	 arf3sFyaXR2uasINoXBX+TWRKVBScvZt/K9KD0S5yyvkojWJqolteW9zwBN//XB1Jvq0P
	 c+OfccU1gcia0RixZb2DrdNohjESAuKJEQNKIaLde3DBJLqdiiLlvFeodiHnd7oEGadXp
	 SgErH5Y0q7Y02UsgbiwDlp029w8gOaMlW7x/wGo6a0ybzZIoLmCO4f6jUrKBv0tCO8B/n
	 KWlqfHYjd7eReaKaTIZBtEDzcpdHbTOgz13pI9J6hYBCwNXSAF4oDcg7wsdcHN560Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mi+JPvPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.91
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010091.outbound.protection.outlook.com [52.103.10.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DAD606A32D;
	Sat, 19 Dec 2026 03:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mi+JPvPw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ntT0Z917HXQl6tcsXINDPqnH4Pq0ltRBevKyVcHDmG0tY2DUNFtw5H/eUyqP+9EFws1ARXeQmvY9P84Jy/vUv4CsE2BrhAPxeikh3Habi8mVNHSOemNHLAs2yAoUFIu+8NNHabZyWuzb9nK7ugp+21YHWYUudvvfFhYipSyh3bfYPlatjA9adwGn3ZJwy7VBeABECwMDtwXH0MWjkZSO5MqnbuqMmEfQgGHsXxgr+v6wbCu4BOICWCynNgXagr3y+gULLtoLWoYvsY8T+LstQxVINz5GtrskHZcu7QB1t9O8SEUJ4QEobQI2NZRG/Z2/AU3ZcvmSiZxZjWLhoYMOkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n8wtUQdZtRphBc4sgmelXa6nlNjuFq/qAhrblHMPMtM=;
 b=TDA0NM+/KXBa4xQ938WAO7tiYSU8IFZiIDc8p+CNHQpw2qK3w56fAss5rmxdW4GcBNqXdXZLr+7MwoJ9V5cTPBlLXQ9f5uG7pPXeZg2VxX8q8XZ/0Tl20FMKqyLeh06QvUoG8TrOM856boklxmv3w74TaiTe10/sDD13EnDb80xXZ2Gruce6uMfyOcGJgoB8VcB894QbbzmHbzQgqTD5QvH0RdSG4HEVWz+18/2saUvR6bl4FZVqNRSebhk2Ybba32uycP3rExod97i8a0TD3qh//8c7SoiNNBiCahvtpAae8RA3te+5vH4UZl4Yu61vLZbnyOKAWqvS9BU0ZYU86g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n8wtUQdZtRphBc4sgmelXa6nlNjuFq/qAhrblHMPMtM=;
 b=mi+JPvPw6Oy5xKPAMlDP95Zl13iO/JKjmu1fOKTT0JpV7QZ/Rb3dkBjEl0gfajfeqMKl0srtALjWBua9mDVY7TYFR74mDrmrhpw3WCIlcOGdJQokSydkovND+NfGEK1VODiY8xtDgrCo+tDL7ddzUpF1HyDn/7G8LJ+ZMm4KFquI9tLRjVNkvm5OcbclC6aLYBhdmpgri7Dl4TO7cINmzYvqgqJgKzBtIbqk1Zgm9qNSbLAu1whqkyF+epCRBDH+jDSKfzuSG7qgwiT5KC+fA6RdFw3HGlIzxEPftvdmO8VjiFPas4TPJkqkgK6igPuF5VpRuMjTgdov4Ml0PNfmgQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by DS7PR12MB6191.namprd12.prod.outlook.com (2603:10b6:8:98::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 03:04:51 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Sat, 19 Dec 2026
 03:04:50 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: chernyakin.victor.j@outlook.com
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-modules@vger.kernel.org,
	petr.pavlu@suse.com,
	robh@kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] module: make MODULE_DEVICE_TABLE({of,acpi}, ...) a no-op when CONFIG_{OF,ACPI}=n
Date: Fri, 18 Dec 2026 21:04:42 -0600
Message-ID:
 <SN1PR12MB2528C77B8D1A8549F9FCAF5CA55B2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528C0D5FA264C2DA783AF60A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528C0D5FA264C2DA783AF60A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0012.namprd08.prod.outlook.com
 (2603:10b6:610:33::17) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261219030442.64460-1-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-modules@vger.kernel.org
List-Id: <linux-modules.vger.kernel.org>
List-Post: <mailto:linux-modules@vger.kernel.org>
List-Help: <mailto:linux-modules+help@vger.kernel.org>
List-Subscribe: <mailto:linux-modules+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-modules+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-modules+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|DS7PR12MB6191:EE_
X-MS-Office365-Filtering-Correlation-Id: ddc0507d-bbce-4d4b-e0e4-08df5d7cd882
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|4140399003|24021099003|19110799012|8060799015|260925184616899003|24121999003|5072599009|22091999003|23021999003|15080799012|52005399003|40105399003|26121999007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?HqkKotA5vMUEIE99N7j5W4Zn215YGicBfQ2Ad2EMCVse5FgZpn4w32zcTT/u?=
 =?us-ascii?Q?RKVuaoo3L4gAq9HTq2LELqVCs+c0clQTYiyEPhjw4za6rruXjVYOXWXH9c17?=
 =?us-ascii?Q?uJzYzTk38zWE1cVyIY9Y22Nt60eajUkH/2nPEFJwh8VX2IlUX28EpmHxyp1h?=
 =?us-ascii?Q?364aX6t//Spd2GgQ+w/6q3AYptUEAYlvi/O1ROBDLMlu3Tq9p5rQg7p+ct3i?=
 =?us-ascii?Q?Eo0PxXfu8OeVoaESMbLt/5MZA5wh4f4vYcfXSOEzHBDq4F4c4DKbhtmQdBgt?=
 =?us-ascii?Q?Fi79NGc5p55ZQbAF0jem1Cnso9UWThwWRXBHPY7uVhMEmNQT7aQBErQs6n6l?=
 =?us-ascii?Q?QMqlQ7p78iiGdDaWBFyDVf6L8xrmzsu4a+FATMtdpq8kBzjCKHdE+cr2vkT+?=
 =?us-ascii?Q?obqvCkBUS1E4UmO6V72cY47yF0nvLztourDSGe26VVjn2qcDaKxpAEeEt+gc?=
 =?us-ascii?Q?B/TQ0l4appNJqw0ko8mNX6OTlYmFLcoo2MSJa+mH4siyn70p8Q9/RyQTSrgZ?=
 =?us-ascii?Q?DaPQg4gkEE4r/UmC/7gTbkibcXqoDsq1Io/iJByz1GZrY+3cheB3ogAvuB5O?=
 =?us-ascii?Q?hCwKdKAWF3z+BRmNLYEjnRguh9sN1/SLZKSMf/XqITLZAqzoimJerv3whsFU?=
 =?us-ascii?Q?bM4tmBni1weLrEkt5fAw+JKyNN1LlWGLo3hjiKw3uBezoFTxruRi9K55aIki?=
 =?us-ascii?Q?GA0UoRK8xoXF5Zf2k373Yb8VNpiO9rbdymbY6fwhY+gEoOgpgYmw8OeDfa22?=
 =?us-ascii?Q?zgh/RW3d/IKurr7Fg3M6XwUf2uohvSq7O+e0AcrSDaowh4KjGOeUNQhHThXh?=
 =?us-ascii?Q?h8Y1x/cFvdxRF1IgYd1V5FqMcjTdNM506/CJyk8snVUdhP7YjClP7xcBREnT?=
 =?us-ascii?Q?WP6jASKFw6X8r8qtzftIoXJJdbAtm8zY3aov/xzcM4RlPEklQ/Vnt7YfBG7Q?=
 =?us-ascii?Q?0E5ApKpK0xhHVl8AMqQrzEbRIR2lwz78I8rWlA3fRpfgmz+wTJ3g+c1mejrB?=
 =?us-ascii?Q?1hgrDZZm6e8khfetYcMgrM479VDU4IGBm+L1JeEnfQmmeTU7Y8Nx8a4jqAjn?=
 =?us-ascii?Q?/FnpOABS?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CZulGNgZCz8Ex0Zq0FbxcZArbDjozBp9J+mxzkZR9ua36WinKAYvYHFQGurC?=
 =?us-ascii?Q?WDkxt+a63M2pgQ1vu8IniWhT7oOiJc7twnJ699FVujiIubGHeEn8dHp2nROf?=
 =?us-ascii?Q?x8GeMMX649I34J3pAGiQ/3imokQnOwQLKOQ1KLybDqTcc9F/jtk4jvv6QGOK?=
 =?us-ascii?Q?H9UnFaUy/+C/tbt/LSAIybGjpXcYrZQunZdBiSKGrUhejcjV3/5L5UxDKD9y?=
 =?us-ascii?Q?p9jDfBnGkn5Qqj12hzVC34CQ7rSE0WbYkJ+ZC1+lSIPTKh2Yq8pmvCvqDo4Y?=
 =?us-ascii?Q?W7FASnyu1+A4t4sAMd8SYQsw+Nk+f1yUK3jvR/jc9DfFyg02MgrG1WnTPexP?=
 =?us-ascii?Q?GgXpuvqcTxE7n+be9i8mAIZt/hOc0e3Lwmv4Zez/Nu1+p24mHeyvm9Y78y7b?=
 =?us-ascii?Q?3ArLX77x6ywtzIcHJDT6PpSIdszamENN/mIUV8/O3imLMcoeKEGXvc/irTbW?=
 =?us-ascii?Q?BYx7hDXDCrd7PmobrE0M7H1TtPEs7bYjHFB1LUyWphe6ce3gIX+/hE+hSUwq?=
 =?us-ascii?Q?bF0AnwvIPfSKrMbGqW/5sgSYHpMsfcz0stET3a9csees6CNn/T3GzmeQXQ6/?=
 =?us-ascii?Q?B2ACqEiRmiBQ3cfNZ4Lc5r9RG2RLgeYCuXgedQzhSMZpz43AtzWhixK796jz?=
 =?us-ascii?Q?MamDTgIyJdhO38a7OlpMQ9XGJkGVc7M1X8LbyO8ko3PzQknpQy8TR/E12SGV?=
 =?us-ascii?Q?q9eGEVOknM1iJpVWIRIs7eKMXQrXB4X1zIlFIgtN8ivYIJrZHcVYfRtQgDHZ?=
 =?us-ascii?Q?GU6CVk8Lwxvj43/eRs5nEkLDXRBr91TcMMvZABoyVYKh0RtGQKLzWt7uHgsP?=
 =?us-ascii?Q?9cvWAZtpTjKgNxPowUOHz+70MTYFtV6w/JzFGos+Je+0RuyuaYmdLK7jntiO?=
 =?us-ascii?Q?rEq7qapxBnX2MX96YfbG/NgKw7EDzz1biZuLa6G0TwdY4GmBS6c2duVolKH1?=
 =?us-ascii?Q?hr9ulpMxBslPt/D/73dv0MXa0LaGUHmn5jofh/ZGZD0S3sNAT3c9McMdfVIE?=
 =?us-ascii?Q?2gkd5vSwCqe6HVRuGZE9EcpJU5eB1V18MeV6JAeW6/OMM8dlaT3v0yHk756n?=
 =?us-ascii?Q?/cf0atctAQwdzr/fSzUuq/a5E8W/gvJRUXqrwJHazMp+HkLCRDahTDUc2Zga?=
 =?us-ascii?Q?jm3TG/iiMYQ6sBTw+gTJMWhpGREpxpXSWF0zAq/qKq/bW3Kjy8TdCpzh7FO2?=
 =?us-ascii?Q?xW961S7+qFLfziNjyCkUoQgZQZBHmjy4aITg7knqhB/SyAWJ0hVC6O+H7a7q?=
 =?us-ascii?Q?fDl7DmATTv8xO9Vn/RmyNqFucLVZOmzHcU4SOKcnsiZwkrk08J54yRsjTTc8?=
 =?us-ascii?Q?UR05fQlpJ1kYdcEoMXsjbkI25mQlROXrZfuz1TkT5eYQtzpSxJI1qmTp7lVx?=
 =?us-ascii?Q?Xc+wKSXQdtCyZAhG6hcsAMPmIBGrsIaMB8clpPcs1Vj6juK9pA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddc0507d-bbce-4d4b-e0e4-08df5d7cd882
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:04:50.6917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6191

> > > diff --git a/include/linux/module.h b/include/linux/module.h
> > > index ea191558ba337..81cabd2f9f1ab 100644
> > > --- a/include/linux/module.h
> > > +++ b/include/linux/module.h
> > > @@ -251,10 +251,20 @@ struct module_kobject *lookup_or_create_module_kobject(const char *name);
> > >  	__PASTE(type,			\
> > >  	__PASTE(__, name))))))
> > >
> > > +/* Evaluates to __maybe_unused if cond evaluates to 0, __always_used otherwise.
> > > + * Modelled after the implementation of macros like __and() in kconfig.h.
> > > + */
> > > +#define __used_if_placeholder_0 0,
> > > +#define __used_if(cond) ___used_if(__PASTE(__used_if_placeholder_, cond))
> > > +#define ___used_if(cond) __take_second_arg(cond __maybe_unused, __always_used)
> > > +
> > > +#define __is_device_table_enabled_acpi	IS_ENABLED(CONFIG_ACPI)
> > > +#define __is_device_table_enabled_of	IS_ENABLED(CONFIG_OF)
> > > +
> > >  /* Creates an alias so file2alias.c can find device table. */
> > >  #define MODULE_DEVICE_TABLE(type, name)					\
> > >  static typeof(name) __mod_device_table(type, name)			\
> > > -  __attribute__ ((used, alias(__stringify(name))))
> > > +	__used_if(__PASTE(__is_device_table_enabled_, type)) __alias(name)
> > 
> > [Severity: High]
> > Does gating __is_device_table_enabled_of solely on CONFIG_OF break module
> > autoloading for ACPI PRP0001 devices when CONFIG_ACPI=y and CONFIG_OF=n?
> > 
> > With CONFIG_OF disabled, the compiler drops the static __mod_device_table
> > alias, so file2alias.c no longer emits of: modaliases.  ACPI still uses
> > PRP0001 matching without CONFIG_OF: __acpi_device_uevent_modalias() emits
> > of: modaliases and acpi_driver_match_device() matches drv->of_match_table.
> > 
> > Drivers like drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c rely on
> > MODULE_DEVICE_TABLE(of, ...) on ACPI-only systems, so this regression
> > prevents udev from autoloading them.
> 
> Someone correct me if I'm wrong, because I'm out of my depth
> here, but AIUI, the fact that acpi_driver_match_device can match
> a driver by looking at its .of_match_table means that the only thing
> a driver needs to do to support autoloading with the PRP0001 mechanism
> is to set .of_match_table, no? It doesn't need an of: modalias.

Okay yeah I was wrong, maybe acpi_driver_match_device works when the
driver is built-in, but the of: modaliases are the only way to support
autoloading the driver when it's built as a module.

My initial thought was: perhaps we could just make those few drivers
that need to support PRP0001 declare their MODULE_DEVICE_TABLE like
so?
	MODULE_DEVICE_TABLE(of, ...) __used;

But that defeats the purpose of PRP0001, doesn't it? It exists to
allow a DT-only driver to be used from ACPI *without* requiring any
source code changes.

So I guess changing __is_device_table_enabled_of to
__or(IS_ENABLED(CONFIG_OF), IS_ENABLED(CONFIG_ACPI)) really is
the only way. That's a bit disappointing, it defeats a lot of
the value of this patch, all for such a rarely-used feature.

This does imply that all the drivers that put their OF tables
behind #ifdef CONFIG_OF really shouldn't be doing that, because
they're breaking compatibility with PRP0001.

