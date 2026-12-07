Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E47F8606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dVNUbE7/
Received: by kanga.kvack.org (Postfix)
	id 095D46B05C1; Mon,  7 Dec 2026 06:43:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 045366B05C2; Mon,  7 Dec 2026 06:43:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4F316B05C3; Mon,  7 Dec 2026 06:43:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC76D6B05C1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:43:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5DF958026A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:43:51 +0000 (UTC)
X-FDA: 85517002662.19.786E8FC
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013069.outbound.protection.outlook.com [40.107.201.69])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7F2714000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:43:48 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="dVNUbE7/";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of idosch@nvidia.com designates 40.107.201.69 as permitted sender) smtp.mailfrom=idosch@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796643828;
	b=zLSkh4cHcRYz2g/tpYtNEjn0tAJwLtW2gT4gHkUgAa5erkqNZNqGveFKy+9CKoP9nCfwxT
	qVEmGlk26/rP1wkmzs1lNZkmzxTnb//gHel6/yWgFCDUpBUYuTwVIW0SaBtSIEaAbEFRTE
	XckliDrX3gpt2l5CVRIrJSOaTF1S4rI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aoQS4PKexqKjAdUW75qjFtkUyKp41uORbI/KULf/wTU=;
	b=i10zUibYmq3zFb9e8Ro2xGsUGdNcxxd/SIxOmkwUsJ+oVaCKFchxEWqLS7ZGwxPMPXjJ1W
	jlvJSECf+OEsk3BZyEhEtFo41blcIgPU+GA6LEeI8Xecf4u4TdbsmBtRMneyPxIb094VU7
	VooSoR5wyhuA7KbX4oCu0PMfWTx57rg=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="dVNUbE7/";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of idosch@nvidia.com designates 40.107.201.69 as permitted sender) smtp.mailfrom=idosch@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LmCEVC+pobkS4TWVUdyDWAAHIpCWtBp7lWhnagwyPadUWWTaGntSuxocuA3GmUI92WWffxAhFQqq/vxZE8VbCSxKxFyowlgVBA+iul21IOh1sX3NaC3GJDvDW5CJap66Eg225VofR1dCq5S4ds1ZjnSXiZVDuqSu/oVSK0jhtubvOwzuMOlm8JUTieMFdcXPK5nzxvx2p4FA+YHqPLbOXqp69isBiX3EVrSlZSZAtd2kZpDLqxn7tDWVltCeTl0Dcoefx+2SkZeiZcqVw2iy6BmpZh6BarEBg8tPWryjNsjVuU1738JvMkRqGHjcNMyA7YLmgu2AJbQcfGTIQvLB6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aoQS4PKexqKjAdUW75qjFtkUyKp41uORbI/KULf/wTU=;
 b=LzibEhu0wTbpLf1PaFQRoKqfBngut/BhqH931zdj1rV9T1UbftY1grcud4UEcSMY+SxEkPI8F61oiLhU4NrE8haMmM2NeMYJjK+U2qhD2/HhmaR8UEAH0zAcTn0GBA8OhXDI/HGRXlmQOhkF2ASiL1m5wfRLfYce2I18s9BlGJjd0gv9m16wH8pVL0ScSS/x8ewnVqbyIZ38bILHrveUSrxTTN2fYF/ZElJn8ep6m2tFxebmfv34YS9cF3BLDJPtGJFn8myXeafmqp2vWo+1s3FLcXKVX8VfkoAAWFNpmBISC1Aviq1Q0UrUR3bR6H1nNwJ2RLpiSglzp3dpjEcTZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aoQS4PKexqKjAdUW75qjFtkUyKp41uORbI/KULf/wTU=;
 b=dVNUbE7/oDc1sYyznP6ZExIraxLxLJRuM/VjG6tDAvoKkAjx3MelryJRa/fIxsLNBtJkA2CPW6UcWT7ywt10nUM8gwQy9+lvWuFuQ786aBKlQ5rGr1F9yVK+zp0T14ZJWMG1BYABSDce6q53CLDPkUItrbenplKvjl6CLAs54QPlm2NNfHMxu6c0ubNz53hwIiIjUF9ZD2ZgXjGcjrrMNYAWfpg+CH+h04GGe0Pydh4wnmU0ZFS2WHa56phFpY0SQQx4FtyeeL5XM2IEeAd6FL+B4mxC/H9a0OQhxQBoeEtlHCSzrv/AEJEkLTLNatGcp04jA4xfLcMmPiyc8ZSQug==
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW4PR12MB7168.namprd12.prod.outlook.com (2603:10b6:303:22d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:43:40 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:43:40 +0000
Date: Mon, 7 Dec 2026 13:43:32 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yingjie Wang <x-professor@outlook.com>, 18983559317@163.com
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Binbin Deng <18983559317@163.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
Message-ID: <20261207114332.GA447397@shredder>
References: <20261205081856.2229881-1-x-professor@outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW4PR12MB7168:EE_
X-MS-Office365-Filtering-Correlation-Id: 85406499-f760-4d2b-b33b-08df54575699
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|260925021911599003|260925021311599003|260925022911599003|261022115727099003|261102123227099003|261026140227099003|261026121527099003|261022113327099003|261021123027099003|261022105027099003|261021130227099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	+U+cHoq426fOQ5AIacIpEKH7qOyB4QG8I6JsvPRXkkZaxzvlhMYBpQIv2S1kp7FAP/RgJLZ93l2c+0dAvJl83iBZejEPx48V7uckGDTcXkMNBpj4WiNxAUsmsFw4aeQ9RBODNoGTFQ8FwBQMeCuLaIK0/dxP4fYy7i/Q/KGZ0xXPLk8KKobvuxXTcLSulkY7Q1uhuz6ttrKx/Zeyj2KYVUPCXLtOWfzxnruUScFOgLfpfemIgoUorBEFm5rT9qZfF9LAAwyiGupChZL1fYOOp/lmuNVAXScVj6K5ePro9VfRatYAa4dQfYN0w/ciMhHDw2nRkcabeAR+ulwYncE8JKrJzeUvvPaiBKwrszcNaZMGu75wBTifoqNDY7kLnrTlyACRSIK86BALIxW2BlvWv3JjzOc93HvLAKuDnKctvCSshmIT0P/gMSFthNpI5YPLy9xuiDUqyzSImcxIb/2eM+JCoHKLuUyA5QNyC2WoJljyvUvvmoRE+3EdINA+fP1SokqKgyEUSuZFGDS5X6ALd5XDsmkuiWCKUJLakNkaNMFPn84Fc9VNA4AiCUCo9ivDcYdXRPqL6tfjcZypw5qNMJmT2DfP6+srlBR25Pl7KYP7oMgPdM3WV0vNHwWjVsa2gYioy43jSNmS+8Ro0Le2wjFCAVMaAI3zo/nxOCBChVg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022115727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022113327099003)(261021123027099003)(261022105027099003)(261021130227099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L5QY9AOjZN88hZ1lovPra+Oj7dykJpWJPPnvu6keUhj5AApO5obl9rfPZnzI?=
 =?us-ascii?Q?M2fDW07kGSAp2iN6nuyx4MpBipS8Uym6ICO5eDeS8inlxJGIphGEg0WeUfDK?=
 =?us-ascii?Q?i1gCgOyZRQeL6U16E3OHXLGh9VxvnL4WZ7oV40pcczhUAV+tfX+lI0gPtJ4k?=
 =?us-ascii?Q?4en74qhWp0mApjzQeMfbTvJfuedE+BA/KBk9j0t9qByZ0MnagoPGhQJ6tMTp?=
 =?us-ascii?Q?7j2unVa6YSTcA2tOCbeT4wx6HHLPgoh1WC9mCJ5A0CleZzwA6u6MIY1WZp4d?=
 =?us-ascii?Q?k0FYRnLM7DGoRQ2Ou63s5NsshjMfEjcAjZVHFrz0yPPpFDSGg9BrzzySUJCa?=
 =?us-ascii?Q?Xm4ZuG9LlWPCePHfaC+/hhQ0Lc6I6RwxYYu+axU/BTT7S9txXz4ZYWhSwvv3?=
 =?us-ascii?Q?RhEBk4GnPHsMd3gZHiHjSLIEcsJNCPMSYHYxZ/dn2wHwTc6zWXrBsILP5v/e?=
 =?us-ascii?Q?SFJIrVBiU90eq2OFvn2Jz/Ikhnj34aW4RP1wUNxZErBgFW4VOPQiMMtPHnWX?=
 =?us-ascii?Q?VWvS9iths7b/qG6URBCJ0PL6s2PRgFXd4A+wgkTqEKxVRaUJIbQh3Nh3L24V?=
 =?us-ascii?Q?tYkfWgSYIJhW9KxjgRa7x81p6/tDR6O+PfPj2/EDEwFnHZHXrlbVWL91EaKc?=
 =?us-ascii?Q?MxzC+IlBwI2Q3GY2BojbQ2inTY9BNOaiS28EiHnyKSCtM3nyeHgyo4lT6Uqg?=
 =?us-ascii?Q?9ciEzvPYamccYuvXiT5L4TEgxDMo7YC+WT3FUvLqPzTOmk93FG9lS6NX5GIY?=
 =?us-ascii?Q?cx8vELbAiODAIbFocF1+0blApMPCPrDg8y3XJcf6dpn8kOIFi03v6HqmblSN?=
 =?us-ascii?Q?zir9SM5RUXj0xyWiYuFeQTMwQeIfTHBbEi4rdNCpQjnFCdfO0mR86sMgKudv?=
 =?us-ascii?Q?6KkRHzE6IxjXtiX+ijCgRgNhJIDwrs3q3t1X+AbDYK2zZb7qrLnBcBCXhjU7?=
 =?us-ascii?Q?fFOm6Ja168o2gy2iN7Al/DQpT15kk8LqdU+sjJubd37eHWmccP9EzkGQT9Ej?=
 =?us-ascii?Q?58JpgieNbzt3IVN95dx93RTVptZhjMN67AsJEw0hdOKEGPK9vkFjt6JvYbMY?=
 =?us-ascii?Q?jMG2134q69rNqQmNgjXPBGf4T0rrHKxJgwB7vp9+IDaMOZg/GBSZjqF0aIeC?=
 =?us-ascii?Q?30Ii+s2439qrCLxZbrEnU1jCrxIBe3kuttLs1HnsvhsIOfteaf+wwz218hTJ?=
 =?us-ascii?Q?dbnIuQAdsZEK29x5/OS+0/0WEYZOTvIjoCz6MJhRto3g1X0hXp/VDPQYHxQd?=
 =?us-ascii?Q?kmuDkiAhxJbn6Ecj6dAl+u3Ern5wyVGEkF4DO0q+yW9NlERcnXYgEP0BWqVZ?=
 =?us-ascii?Q?rDOyvaEVgQ0nUQRZHU/Sfgz4I+V+5wRBtEYhq+uEPNg29RYc2t8SUpSAMYZc?=
 =?us-ascii?Q?k3cFdQcCzI8M71DNGiXCWPQxX7GWWcHPxRTZ3joNLRLcRkISupxbx+KC8TDw?=
 =?us-ascii?Q?i6u7mk+tzTI0u+gUQGn8XTznc1+G5aiD3le227MTUvBCJ86iJLu5Smf7aggF?=
 =?us-ascii?Q?AnGsjGah/hAfON47Neu+Q3fyRoSt894OQ4v0NkO4kUvTiVKyIonemSqQhopW?=
 =?us-ascii?Q?N6ITzkKCedEJSHzt6Jov53hzbhV9iNjGx+tSP9ipYcWyawvhQfrESIxX2gdW?=
 =?us-ascii?Q?0kfOSqLPwNPXYHzp2yQl4FkKBJVXVmPyErvvWBqqL4nCw939zjW/w5QWthRe?=
 =?us-ascii?Q?OYhYrA8swNHBPOdegPPHDFFdETNnlQvKD2JDO/eStrVBIo0k+zYbUDMnMX4X?=
 =?us-ascii?Q?lEDJ7gCltQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85406499-f760-4d2b-b33b-08df54575699
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:43:40.4032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1s0zR7SesY3fQpCBTg5/07YGPIhTtstpqxeny+OrhjzjBAk0ZTizlZdnFcfcpNbZoRzD7Agn0voWKr9nFR8KXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7168
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 9hud8fry3s8j1it3rzj938my9bmpjytx
X-Rspamd-Queue-Id: 7F2714000C
X-HE-Tag: 1796643828-411074
X-HE-Meta: U2FsdGVkX18x6UUV5sZxcr4Z4DeMulF9PgDc8jo4QTsM6wC69ke2xZrx2TVdwHMTSg89Mnb3iGm0s7vQH+zczHzK+cL/dDGcfVRh788Biu8M4YYLpKAMfSRFBBs9WelnuVj9gY+1yUH7M7GX9VpoLy5ZE8R8sNOMAKMzb9CYIDOS5iPgc//1hOM4J+6Ta7OaMKt+FJkkNHEG786ncN2wotKOZVOX0x4VEkGOczxv8/sul7kCMzv9V935YC3F8Ugg05fpeWwx5Nd4/PQqtHbXcMjvcUGCopJWGz8FnsXmlh8GlVq39xim1UfiV7hxVJSLfntKaNfnf3Soc2PSbkgpnZNDaOYxmRd8h6AYYItoX4r3wDUe2dg2/rDa58sU/6aukiVddFSjZsgoqdKg7nelBt89FFnFbSz0UD/hEtqhydWjLsCClzBkzy3FYRJakvPFVJ4810h09mUp3NfUDQKVDF9+z8BOR8mHJsv5mXgUuzD4J5a6jjHEYNrCO8qZo3PAlpKBpRuK0qJiI/6O6GqyJ+xCUNsDorJzdF5UrUqvwHjffldwi/XrMZ23iWKetCkusqXGeHGHjzZVS4EK7hzDVdupSvd2wIzjBQbv6xSPtiLO0AoyCGckvlaUNV9/V8csrzLHysKlUQkdjWz8EyiJ5pv4x9lVNPshmpR0gWrCBki0TRLwqZUnwyhPk/Fi9BObnoxO0Tf8mFVmzVverPUoaTM6+CWujKrrcPVpKemcNI29Lk4DrQp9UlkYgd0ORGyMjcDyYwEXxtaku0C/0rL7rhj8e6I3HRlgmZqHKGyL4Z/aspXXBU1De9FiNJAr3Vnf8gPIZYXLUyBQIjwJsSXDeFq/O804JFzAFOCWOckBt42XTMTkNdKsE0UEYc9Or1BuyvHbsvPF6dxrcw976DZueLRwcglebymDYPkpqDafOYBc0zVcoImfiApU3BD+BxWx+gmgyQ2SRCFj0MtZmZr
 lwKI573x
 nWW30ai5y9VlN8Ua523dAO+VS7ZD/XgZdHuCbcfJOjPtzYLoQYiFnjPArY3PD9d4cA+40is/u+6aGRvR9g5l247O6I0jwjr78YncxzlBc+Y2kFj5RnvipWByXFzpWIWHljDMsSdeKZmatTaEudUlxWjYMweah8fyzyVUY+J3sGhT8vw+8MYe23x80mxi4qe7CvH40IVl8Gjrt5wqL3/LsYypl46Bc1T46Q3uC5BJLQ8ORaMoy5er5yuCQWPO7x8lEsxcNpPdkvOYKOa1p9lA/WTGgSo4ewGzFtRqpnfzJ38cai/rhe07bvtEqhToiZn76D+ldymIOL0emGQ6TuNsqT67oCyTXkzWeDIhloujJIEYDtYziujNG3YSx5HP71ghf8/uGTL3SvTSwdEEmc1KGzv3rmXkUsPVtDKfnBAltbB8ZAzYjw1nLGPskdtnqEApVQ8h2+7TR+7Z1gSORHkds0/+gdCScRhCW4Xm/ZFoRMV3eAgLRkHtwPTyuMZ+Ml1CPB0Q+bv790rP/Iwj8YwZUZ7XiZJkNxvHR43YZyPPu/gaH3si+yCXOLw5evLGguerKN9CbfZk66dpOIfWigW+f8Ll8OljJl8uAjibUkYT4wOa4QmCTVtGcD24g18PIJy7PGMBIvM77mZzv+okKlOTS5JoXKJaF9p7mwYWnc8eylQY18/VdectWcZV2lIh5L7EvSJGXBdJrPQ3qepG1caUvYlNrVFbsCFsViZBDolw3DGruUiF8RqeoCCDKZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 08:18:59AM +0000, Yingjie Wang wrote:
> Patch 1 overlaps with the pending "igmp: use copy-on-write RCU updates
> in ip_mc_source()" [1]; I can rebase on it if it goes in first.

[...]

> [1] https://lore.kernel.org/r/20261119125112.540125-1-18983559317@163.com

Binbin Deng, I reviewed v2 and asked you to target v3 at net-next.
Please send it instead of submitting new patches [2]. The concept of
"cached tokens" also applies to humans: the longer you delay the next
version, the more effort I need to put into reviewing it.

Yingjie Wang, wait for "igmp: use copy-on-write RCU updates in
ip_mc_source()" to be accepted and rebase on top.

[2] https://lore.kernel.org/netdev/20261130085814.152931-1-18983559317@163.com/

