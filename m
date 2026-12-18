Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601072;
	b=mjhMESFhApc0/du0x1Cv4FXU73lQmlYvouhKKOX+NBKSN/HZdPMW1VEJ+CWO8agnNKq2
	 DBtjtxeMq6ggNMsu+5uO7O/f7XOI9Mn459MV4kpuh+VTfKcjCNpiiHsa2hqlP7LXZbgPU
	 Sc2nZtPIesqte77aHRr4Nk91OlmS+vsMXwmN3a49WSW8r0Q8IdtOtvbAFZk4P1Zzm19bB
	 rsNCPKTlseYB4+c2I2QuuqikRyPY179j1cFNiZPsCRy8g0THi/JEk0aduheD9CNl+u37V
	 pIsLQY83cAw380BpZlZJWDJniAlYy35hegnKiedQYZKFpsgVjQLcnQ0ZAl+tci7KxMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601072;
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
	bh=jF3KZKJWIhIegJyT1ZcwzfR2enUEj9iAd/l+iZu1azY=;
	b=fG/N7L6FIQpbGRiISiVQ7IwZQlFyr3xAGYe3vpDTWsy7OcEO4C98ACi63vv9SRnj+LXT
	 yatR2zBpNOdObpwXxlPEA1dqW2Sa1iUEEtrHsQTEaih5fauAfMFiNc6NkIcI+r3OrZ0CF
	 3A2wbGrEcNt7/hRPGZVhJUufHH9Z8sF4lOw8nV40eChl/DD/kil/s/NXkadifgoe6tb5T
	 zETrP0wsgCDpEdIP3Wnlo98/VZDpcISKGfXL6L4yWtn0stSjow0MkR0GWHQU4vMEgbwmX
	 VvoIQ6PB72lS0occlELC3avo+WfgZUTiUdhkw8k9Vd+8IiWwnA+bhTcoDCWdk1hD+zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HYbieHxY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011009.outbound.protection.outlook.com [52.103.1.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E88606A32D;
	Fri, 18 Dec 2026 13:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HYbieHxY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o6vHrgvUt0WJJ9qF7ZQMxkNn9xO5rpd5B06P9eRgQTVHvDZHFvncva1yiFMmgOf1itKUP1nzJDpYlRlaml0GHsWFllkXulDOWu8uPI4AGJA4eMsffPnwUipZbotORy7HuNbAnmm55uiJ3ua6sKM15FtPzV0UaJSr8jMzqZbnbsMcVZ8V+coAhUiTeqJrG1LV+SViLseRMb0w7MK5Pl7EpC8LMYuwzPolLOKdxt9gg2YHmFYQVGbe1jJES9XDT10P+cgHXYii10fI5Owjq9VzISGD1TwLbvPYbsZ4ifZAOfotBlWukgzGqpZqvtlKVKCgxLqzqvbKWX0nMS062RB3iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jF3KZKJWIhIegJyT1ZcwzfR2enUEj9iAd/l+iZu1azY=;
 b=zT+XJ/hOvTKaSy1x6TXnMNdm9k4DSle1P8a+V7JjRgG/zhYeUaNGDiDNHQOU3I8SeGdnYg/Lpnwwg4zzfDoRzgfAi487v8R4arL5Kmjl1y9BP77Colyj+xKxF8fUzVlbZHku0j55OOqtNQBUSfJzWRsOiY3pCln0/3dEDfogF86c9Hc4n44ZNr0Ko69k3hVDqPPq/WGhpwhzuWpkSoCFcedQA9mwRqt/jZzH1o0MBSLtYgzVDQVpBJZQKtCCkUOiKKGh8GzCb22uD+NoS97RWrB3dOTo3wIThfAzRKnZkWRET09azenTKIkk5R++g+hr+acruMh77PI/pTYnHebA7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jF3KZKJWIhIegJyT1ZcwzfR2enUEj9iAd/l+iZu1azY=;
 b=HYbieHxYVS5BU69oTj0Vi7hIAJQNG4gnsZTF4yZbwgIqnEB7SIbMC15dWg2xFo6RYrsjA1r5ksWHUMXJwJAMDgcxKlZRl/rsVb3EIfsN3iEOZoKWYDNMA0m4xUL0oPAmsmPSt3q6/CxEGuzuRPey7LQwLTWsuDPW5eBIzJgd6KGCwt9fs5bEfJaka7bcNjsASUS4qMIBt7Soh/sTO2lyMYFehcCSlvCrYoXXNaTKQNnCMHtRb0tkTwiWU/LOziiTCxggq0Pw7uZua8EC3L2Kg1YBnQ2zcZtJAH5nth744frzNAlPg6ATZwv+YPVpUpwkx8KnsrPM4xppW79E3Urepg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by LV1PR12MB943030.namprd12.prod.outlook.com (2603:10b6:408:516::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 13:37:50 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 13:37:49 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-modules@vger.kernel.org,
	petr.pavlu@suse.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] module: make MODULE_DEVICE_TABLE({of,acpi}, ...) a no-op when CONFIG_{OF,ACPI}=n
Date: Fri, 18 Dec 2026 07:37:40 -0600
Message-ID:
 <SN1PR12MB2528C0D5FA264C2DA783AF60A55C2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-277586@kernel.org>
References: <sashiko-outbox-277586@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0238.namprd03.prod.outlook.com
 (2603:10b6:610:e7::33) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261218133740.53260-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|LV1PR12MB943030:EE_
X-MS-Office365-Filtering-Correlation-Id: 57560bd9-3e67-48ce-3324-08df5d0c1af1
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|25010399006|4140399003|260925184616899003|8060799015|19110799012|23021999003|24121999003|22091999003|5072599009|15080799012|40105399003|26121999007|52005399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Mia0EhpqdQB+wqFCHz77WpwwxCfEBsnwU56YQNsaifaNhXglc2GWBZVor1h0?=
 =?us-ascii?Q?CyEMwfPywQz/S5wcZEsGu6FBSCZ+DfHFX3804V8zO4F6DXRC9mhfB0F4q4xQ?=
 =?us-ascii?Q?eWhmsS8Bn9fjd2oCqbzDzRFrAWdVJJ+99P8NgflwL89XzXfehSAMrvCDdQrV?=
 =?us-ascii?Q?Kae+xitbgSz/HMKwMIHrP6zlmHgxrc23gorJsvChqGM+MsRHdrabO+KT2e4T?=
 =?us-ascii?Q?+7UpXccMSDg0CAl8DvAudGCgGgMv7LeH6d/ZJW6gJ2sGT3bI7Z2uML5ar1D+?=
 =?us-ascii?Q?3+IngmpB1XdHm7LQ8wogXhYC5ej6+6JDqAlWDy/xtiLwTBwK23/Ojyaz8+AU?=
 =?us-ascii?Q?Reh+9T5zbwI780I6oTgaBsvHHmV8G6ln6yOqn+gZ7wFyZb14xxZlO+vi2Lp1?=
 =?us-ascii?Q?aSRMl2lA+0fHjmkw1EllWlEQADgPy07kraUWDTUQYs27eStasJMlatkdqP0F?=
 =?us-ascii?Q?JCze5QcZ0L9WFFc/g8fYkRadnQxmVA66mR3JkLZuHP0ouK6MAEtmSYJyEjA0?=
 =?us-ascii?Q?vwv7WbER6Nm4hKLICouIcdkH2oG7g7Vw02/XiR68X3hmnjnUG/oEKQk3WUPO?=
 =?us-ascii?Q?khfJcTmq7mS63Lyd0cJus2L2JUEHtt9X/gRCU2AFQNBuMPQvkWN04fn5cCig?=
 =?us-ascii?Q?wpVZOYqS96Ndx9IteC25OcRHvWNTsFBT9i0TV14A6zZbZ+zjqgUWNN28VmAN?=
 =?us-ascii?Q?T0JIoWg/HVM4kovuGjyruTeLZTbepbZPOWTHGubY0+IRtvSNjG5VbJbxk5aY?=
 =?us-ascii?Q?PPNyG06hu3ixWDRYkT2gXyLqhjKMNqf7K3yc+XsPdUYyJIksEp5Dey5Jz7r6?=
 =?us-ascii?Q?jr0VIg6ZOl48L5YLAO/yi1okDpi3kofBsvdyvasQQbPYQHbLyNtPIPpFavYF?=
 =?us-ascii?Q?7ldKtf8GIbIVZvnlMV2ZjpwXqyEBR4fGWXCp8YzYkX3bs1L7tChDTrAGyD5+?=
 =?us-ascii?Q?JZ/0EaCoa/9MW11V62Zvg8KnOw+naRLTf7PC+vp8ClLxdmisxVbzpo1oh+N+?=
 =?us-ascii?Q?khf4kvplyHvsYuPgIeT/WHhrAx5UjHfg4MGSEvuMvvFaBwyCc4nD33GAqsRn?=
 =?us-ascii?Q?xzAip4Ng?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?966gCCK77+iXSANV56pXfqgoLwsHRIlmXPnBIv1Glp770zUy3PZnsJ4SXmSt?=
 =?us-ascii?Q?V16OqBtLw39GjvSodzkSOsLN2nxJMs9R3FRLUwL7h/LshLkNwvC8bYRWzxAM?=
 =?us-ascii?Q?Nualy/sE2koaeiz1QYjmKyV5w05AtYyRjTYrm8tf30XMCcKUjCYd70QVvC4d?=
 =?us-ascii?Q?MBZOTC6SYcWdfGXIfEe23VMY2ZI+dcYqjLu8MuugYQHL4eT8y4G7Vp08NEnM?=
 =?us-ascii?Q?KjiX2R2oIYOZBKzIz8r4tg02iQ+t15+tR1U6sXjudCIoH7c7cihgq960qYjl?=
 =?us-ascii?Q?IKqAu4e1MFcRVuXIuZSFxwrNQukyyRO3JstsPZCn/Wlg/PhQ7jDYVpVOcP6P?=
 =?us-ascii?Q?FO1O/dPlv+fPOr3pzaOpQfK01xFum2kN8rUMOhXW2h2L1aXBoiNGksZzvvEW?=
 =?us-ascii?Q?v3qfn68Y/o+nRAXCYj+6A3fXFTEmsO2sY6js8a81kTdP6Oxs8TCfSoosOK2+?=
 =?us-ascii?Q?iOyxUj5l8/DrmdGqe9ymxuuF4/kAje3NovEEHWnvV20hWluN3MXL1LEOfhnA?=
 =?us-ascii?Q?Aq3MIuFSKUfr61eHxivwjToKgqUyoKpfnXC9RPYmlOlnmuum+s81m+lElGCK?=
 =?us-ascii?Q?a7dJu6dlgz59i5LYIqEyZ0L/lfYkZ3egtPI0mwVDVWvk10wrche71DDnI8RY?=
 =?us-ascii?Q?Bz0808LxEOvCxbp4h4q9nkbSzu2YYI1Jf+lHpKbXOJwJLwRZQf1aIsF7kuUZ?=
 =?us-ascii?Q?zp2r5pzFLMJ5tWPZddO5pKLmHwQDtS4ICaeVFVk4Gyww4pBdiwwDLeWKrbm+?=
 =?us-ascii?Q?0M7SqEHzvAT3XzqoruZhnr7b9IiqLh4b/4IR6PWTmixpJ50wrSkWYzrP9UPB?=
 =?us-ascii?Q?KeTaEHj7Q1wCBwutD67foRrU81inrui+FIN3vIZRcManKqFtSARmR3j86utx?=
 =?us-ascii?Q?OXYsqG0Jc9A5drjO3Q7eU0wSek3io/yt/Ktbhi2Wm5swstXSGCC8UwRMHO+c?=
 =?us-ascii?Q?tIJk5xUu83015izGMJB86cETqVcEKGWS76BWyFBAGywLZmgs+FQOx7DG1y7A?=
 =?us-ascii?Q?tHoB2AjEyAzcP7gZQIZILYbILhYmK8gh+/9ckn3qSsze7hZQxIK9LBgMG08a?=
 =?us-ascii?Q?0J/BlbXFfio1wUCfqSdsC/TmbvjWOv9UPxAG2tPOd6JiOl7vqIfh/FLcDNFd?=
 =?us-ascii?Q?V8cINeInzYowr6M4r+aWJQMbzl+rFivntTVI2gxDDMpkmEBEwfROx3yY3N7S?=
 =?us-ascii?Q?Dho21gOpVZGMUgCy+Mpka9LrKq9L6rQZ6VZAuYwY1HdrS9WrPULO3YGqVqcj?=
 =?us-ascii?Q?QIXcUDe7FJ0K9FIoZ6RPUGH6eUwPhZ1ORkCObDHfTonmm/SPeJAdQh6J/5V1?=
 =?us-ascii?Q?yxA+8ysYM7CqzBp0N2zdbts7e/KHusU0buypMpP6izf7vd/Bs9b6bVSeseRL?=
 =?us-ascii?Q?d/6jGu9cf2EFgm8eauACxN7d/lzd/Q6nwKDIfwO6vgtz47SQnQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57560bd9-3e67-48ce-3324-08df5d0c1af1
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:37:49.2259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB943030

> > diff --git a/include/linux/module.h b/include/linux/module.h
> > index ea191558ba337..81cabd2f9f1ab 100644
> > --- a/include/linux/module.h
> > +++ b/include/linux/module.h
> > @@ -251,10 +251,20 @@ struct module_kobject *lookup_or_create_module_kobject(const char *name);
> >  	__PASTE(type,			\
> >  	__PASTE(__, name))))))
> >
> > +/* Evaluates to __maybe_unused if cond evaluates to 0, __always_used otherwise.
> > + * Modelled after the implementation of macros like __and() in kconfig.h.
> > + */
> > +#define __used_if_placeholder_0 0,
> > +#define __used_if(cond) ___used_if(__PASTE(__used_if_placeholder_, cond))
> > +#define ___used_if(cond) __take_second_arg(cond __maybe_unused, __always_used)
> > +
> > +#define __is_device_table_enabled_acpi	IS_ENABLED(CONFIG_ACPI)
> > +#define __is_device_table_enabled_of	IS_ENABLED(CONFIG_OF)
> > +
> >  /* Creates an alias so file2alias.c can find device table. */
> >  #define MODULE_DEVICE_TABLE(type, name)					\
> >  static typeof(name) __mod_device_table(type, name)			\
> > -  __attribute__ ((used, alias(__stringify(name))))
> > +	__used_if(__PASTE(__is_device_table_enabled_, type)) __alias(name)
> 
> [Severity: High]
> Does gating __is_device_table_enabled_of solely on CONFIG_OF break module
> autoloading for ACPI PRP0001 devices when CONFIG_ACPI=y and CONFIG_OF=n?
> 
> With CONFIG_OF disabled, the compiler drops the static __mod_device_table
> alias, so file2alias.c no longer emits of: modaliases.  ACPI still uses
> PRP0001 matching without CONFIG_OF: __acpi_device_uevent_modalias() emits
> of: modaliases and acpi_driver_match_device() matches drv->of_match_table.
> 
> Drivers like drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c rely on
> MODULE_DEVICE_TABLE(of, ...) on ACPI-only systems, so this regression
> prevents udev from autoloading them.

Someone correct me if I'm wrong, because I'm out of my depth
here, but AIUI, the fact that acpi_driver_match_device can match
a driver by looking at its .of_match_table means that the only thing
a driver needs to do to support autoloading with the PRP0001 mechanism
is to set .of_match_table, no? It doesn't need an of: modalias.

