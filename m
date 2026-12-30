Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD678606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WXQV6qGd
Received: by kanga.kvack.org (Postfix)
	id F14A96B05B1; Wed, 30 Dec 2026 10:35:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC5786B05B3; Wed, 30 Dec 2026 10:35:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8DDB6B05B8; Wed, 30 Dec 2026 10:35:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8DE56B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:35:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DAF92140130
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:35:03 +0000 (UTC)
X-FDA: 85601047686.16.AF9877A
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	by imf27.hostedemail.com (Postfix) with ESMTP id EB4B94000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:34:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=WXQV6qGd;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798644900;
	b=pamMDxliZDGtJE4y9KNZHEV9p+NegW3PzPZwE7Z1MCJRoPneL2mw3sRT0CmNyPXfMuK8os
	OwyZ7PvV3gt37U8e8T6UHybvceTcnx/EVioJ83+KU8GeLcWYt21wnMEkBfstyvgWeqFwj9
	bnKAazayXpMHOGAPIHSUXb5uJwciFdw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798644900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=zm/JDtUyhQNEb3jFK5uXIm7gLhNpbViBdvm6othFNXM=;
	b=GsYNp8EsGAkDh7VwUMIuy5sGONM2JlvSMCVTfMLQV5Q/IMTKOY8AH9deVpxVbChcFFMZZu
	V4NSIiucZSuTOBNSCyDsu+1hyfh96rejLbKD/hPZ8n1u9H9BKOZ1YxakVvpe/ThIYLf7pG
	IklGdt5lRTeLBALfPvi7qCIltbvNwgk=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=WXQV6qGd;
	spf=pass (imf27.hostedemail.com: domain of lkp@intel.com designates 192.198.163.6 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798644900; x=1830180900;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=VXD4FqAVMv/5wlMzJI4g1enEmcQBY+uqhgQBygCv8Ps=;
  b=WXQV6qGdpuCqMud9fho05IAtBNub6KzdpOM1H5dsBb7IVUDFpFrwuxBN
   2E3c4n6IYTeSWXS8o1pdTIpOU+yaKeLknXHTRCIcHImQW3nguPcYjtBiq
   GWoetPQnQO+WV05FzNNoU7ZkykWjZt/M8m2FJiOY1VOXVyt1USKTzHA6W
   taW1HjRqcdzOfHcPAS2KT9fPUzc30TjAvUJW/K3PeKDobCqIORL9+0rHe
   WnByi4eb1OQu0Sws+1wkGbd5LbmoGg8K+QymwzpyyGidKycUeXZb1o87y
   2vfVdQQZ9CKwemMlQiheZ/gVXCdNZ7Df3mV1OziMk/g8j/4Jj14i2WoZ1
   A==;
X-CSE-ConnectionGUID: leTS+x37Q9urAGYEVAp9mA==
X-CSE-MsgGUID: LeoqIlzNQje8dc/3sxgwRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="406343"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="406343"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 07:34:58 -0800
X-CSE-ConnectionGUID: 6hmh9+4kSJ6jf0ZPakhwlg==
X-CSE-MsgGUID: 7m80iGzDSZSbFKphVwDXXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21226876"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 07:34:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 07:34:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 07:34:57 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 07:34:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Puz2Ho9RZ7fozr8XNxNALfv2MHCPyoaLs2ziydLllzR5R+bBpakOup6WFsrI6xfQR9YTl1Z4N6POkGRMB1fmlCiodVy3wsnCGBDtc2rOAjHrbYmBkwr+XwTcCFNdMLkXTLAPSk226lmXXBFhPYPs/zyUcGb2juH0c8FWG+ZD4e+agVVJk3Xlgc719OzlKVamN/+Bbqk2NqOV76J0Y1VHdJBssGAnZwMv6FeUbNRKkMyZXLcj8x2SkQQUCOHvz3Sxjr5fO845fiUcpWo7r4dpkRwn2ht47rTRxTc1DdWq4QyZ/g65J4p3YVE/jsCGcd7cDmfiSq49/m21DrtegfJ/cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zm/JDtUyhQNEb3jFK5uXIm7gLhNpbViBdvm6othFNXM=;
 b=X+oz94EUOOmbO0++wRCqz6/1PgJ1UG3cylsVEHZVsSA1IAt03YUzffvpkuCSAomy6IwQrRroSnvAO+HLlYtIHaTXv/Qhn9rUR08AsCNVDqFUNRo0nHZuzxqVD7+80lT2QnWLzxRVxzKwMt2mZOVbV/+GVUcNW+ehdaC1ppz4XBwQTuhjeI33olg4lyk/XQ3ZVrXm3CaqQq28ztDyKL+350AqWQ98NbTHSJgSvR1HyP7m1By5mbsG8VALQ+giHOkUqFdpzfSJMFkVr8HqdQqDtAGRLaqYEXs+GuNsSGmDlv2KpCHSQABMvV34uPgOsOnf5AUt0SyA/hBrydjxVK7J/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by IA1PR11MB7296.namprd11.prod.outlook.com (2603:10b6:208:427::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 15:34:53 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 15:34:53 +0000
Date: Wed, 30 Dec 2026 23:34:43 +0800
From: kernel test robot <lkp@intel.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
CC: <oe-kbuild-all@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, Linux Memory Management List
	<linux-mm@kvack.org>, Peter Oberparleiter <oberpar@linux.ibm.com>
Subject: {standard input}:216591: Error: operand 2 of 'l32r' has out of range
 value '4294704704'
Message-ID: <azUkkyqmXBHN+wYW@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SG2PR02CA0128.apcprd02.prod.outlook.com
 (2603:1096:4:188::20) To DS6PR11MB362586.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|IA1PR11MB7296:EE_
X-MS-Office365-Filtering-Correlation-Id: 162abe35-34b4-47a6-6aee-08df668a72f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|10067099003|260925022911599003|261022075727099003|260925021911599003|261026121527099003|260925021311599003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 1jNJuIBX9qOW3GwknOGdb2bWi8FaXWGday+HQ91l8RMXA6+AyDoYWCmBfy8IDEzEuxGWM9K1mHvHnJkxMSxye7xXlFxkzJAMhj6k/A+ACkLyEDpoYRFQtYUPLH/LOjbRMenzb9ter3NrX6Zariwr50qZoxOGYa1qCL5W7pIQoVpFBHKpXI1Qms7hiVP65myXRgmUP3vcoEu7GE/6qSTOil7f8HQT/0LPuTQyXR8pnhSAhlEPea87PkN7OJx7IPBLOlqDin14ew1GWcSmEzpn+8zhpdKMufhbjQWIa3QMAzIDMUYWI6gMUlLYWv+EMJN+iA1chghx/dNOSvTBbPEun3LVhN+sdUpNIY6KJVCuIJeOYq81ShgQYdDLPuAMt1O5CdHBcz0S/E2yHKdCXeStNNYwju2lKLtASXVs/DEYuJzG3+oiLHuC6DpTWbzZtRNcEp8Pb9hBShN/ewDs7z08MJlxylgysqMoVe7wsxih9WCPnWExTd+OjZPIS/f+Iv7NCPfiFChVjJr3gkobNz7ncAA5zkAjQd+2ySyHqsVC1NaZtVX7rhqlD50H9Bkk31hDcGSFqhpuF5P4sHrV1vYftPsy+iibp7v6qcHlRYb+gC7PeXFkX8yEQYJHkNfAALIS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(10067099003)(260925022911599003)(261022075727099003)(260925021911599003)(261026121527099003)(260925021311599003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tF6MTa/gSMW+cdiuFLi4lPUXOL/+346iCSLdnpcEsWGWW2uIzPyHYmhrNvZZ?=
 =?us-ascii?Q?OCoWqszSx+1PrV9B3ekdkncVXjA+9sVCu1c2SWk9Rgf/FPtTObR1TMgur8Ti?=
 =?us-ascii?Q?2m+rkvtTvEQyDcH4XB2ad6oOEfxrFfBaE9XFbf4kvbfl1KRvwh+Vjbe5Ktb8?=
 =?us-ascii?Q?N+gdXD94M1ZtbdCBZRkYRTt3whgAUme2OYxBICPCPzblP1fPq8o1Wm4z7GeK?=
 =?us-ascii?Q?Jr14hmQc2qd5RseXOpwg2L2WvCcr5Dbil3unMjP1fN9T+YWZnl9T87piwt6k?=
 =?us-ascii?Q?Ic3Zbwem9hAheMLfjJ+S6Xp9js2NjYhduIr7ztmi/vDkwrJNnMpqkTjY5UDv?=
 =?us-ascii?Q?ZRR1Iqka/eXVSg8gH7oqQNhFC/xfD07E0wVr+/jglffAHOfiVoit947g2awt?=
 =?us-ascii?Q?/hq1wrmH23E87s8M7m7AGaSe7s9CcuO0NJ33j5lz82prdrwnPeKMY7PCGxRb?=
 =?us-ascii?Q?guv6dfpniAhkJmnLoY7r6poinYzxoxpUXPy/a5wP1JNmFowWG+EsEjQaFO+v?=
 =?us-ascii?Q?YSR1UrvxfvnAWmwjWKIIa24PmkhWORh990YCk7+NMixiDxfDVSmWHcpFOyLz?=
 =?us-ascii?Q?GIeyNBXxl1W6s7LviGm3+D3QH9duPQ6lZKxRdDZYu4teEpUHh1LGiOs7MeTF?=
 =?us-ascii?Q?taVqKK1VU82X/7Vxd6fCcX+S/JE7IWh4eyYK3iReXVSpw1llD6ZPChtdpQ4J?=
 =?us-ascii?Q?2RkXDmTx5MruKRYdl72h0phbn/w9GEIFHh4UHAKwPvJ5+hcRwg7FOQZrGAdN?=
 =?us-ascii?Q?mSRhhjni31tWbqBh2FCeEr0UHq/hDEK7OOSPRuYlFPtv4/mS9XBOJ53APcOe?=
 =?us-ascii?Q?rWlLiA1ZTr/DyZWwnpnEFhrYNDCl2Mn+x6UQYHgkXTnYjXDgaEqK8WeGGc2W?=
 =?us-ascii?Q?E6nS0fE5fvY5OuoQAxeNrnye+BuY/77WlTdq3WeTHAPuwSbN7Iihyur6ozU1?=
 =?us-ascii?Q?JNxCdifYWJraBndWCXXmCxnuW/S6LUhFXT2xuPfpA9axDldcWY1ROXJ68Xbx?=
 =?us-ascii?Q?7X2nItAbkJOb+3f01bxGjpKZUzL3uFae3G3OhDTVOKBgpBB3PzCpVP0FVEoG?=
 =?us-ascii?Q?UwjPVzK3jQiKML5AFi4Nps8yLSHUm4XCzFxCvyZmrrQCn3Se8Z2Moiw5U6bo?=
 =?us-ascii?Q?+tthXVRMww1Lzyc5vzl2AEHrJSGRECty/ta4vOmkZxEvzJhptPDS+ofBQ5YS?=
 =?us-ascii?Q?QYa7cGjywO8s/7C+WD2cfCSH1EFkHlaXlsxFjDVfZAJMbRtiHOM8frPLxZL8?=
 =?us-ascii?Q?QclsFDTx9gbpLF3lHNAcSJbqMeDNLzjMK/LSXK0DhEb+J85y23Pdcqb4QZFg?=
 =?us-ascii?Q?/xGSxLj3F7Gib3qAAl4t7YWBKL4xNUGGNm3uhfblh/bOuwigP+mRxE20e4Az?=
 =?us-ascii?Q?6BBIzJl8bs5S9R0s0o5yXYWaRE346P3ZpRwgBCW/MotXSIdqsneIrHa//Bsc?=
 =?us-ascii?Q?LkYSq0UhJqR9gr4pydpP2qXAfDKan2qcoISZmfQk+ESE12a01CW4Ivoc/qSc?=
 =?us-ascii?Q?G9QZCAzp+w0Ds7d9dfHWxDT2+Y+5i0+6KeMbGTX/i1isXkvgpeDOTOjWWWRM?=
 =?us-ascii?Q?LSe3G5+LcylaFal/dJT//GIMOVJUxuaIer4isFFyjTi9QjZ/yZFK5hOyBsE2?=
 =?us-ascii?Q?e70thnV1ukcGtvlT2ZmDhVQ8uEz8exsJWKTNK9Kzvl/3v0eLCEpnBmXNenyg?=
 =?us-ascii?Q?QR0h75Qe6OfLxkjpdK3xLQo6Q9f/p+6fU/E3xF5ukXhH7WD7PLFJMeZvE7KB?=
 =?us-ascii?Q?plnuvvlFrw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ADxDVnJbft4czpld0KoLBMSGymM0t8e8dUO9N6R0LoRgl8ODHdusKXZ69UX+C42Zc5yzCyx+zc8K/s1UQK/Q5HjIXxKE95w0d/e3BrtJggTKNzqFv9UGGcGzNN3w2MQNrkVx5sZluhnt40+CvwwbspeAcnwGtaDujHJwC/BDQfevKoUzpep+EaZCkMBcx4MICkM/vxJEmpiNZpothYCTstSemiTtW1JtPhwv3+d+0NARKWUXqf7LebN745cp+Ulo75XW2KlcsURvrWWZN0MUGMUn6KH6lJ32PMp4EY2N56EtzsnQdjdOJ/iM+0nut+uwKojiQekXI/ACxV5Eh8v7Ww==
X-MS-Exchange-CrossTenant-Network-Message-Id: 162abe35-34b4-47a6-6aee-08df668a72f7
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 15:34:53.3621
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dm7Ks3jQsKp3AfHfvcBaHDYmULqn+SiLjfhEcBjJ1jh6tuvNZZunfpqTT17uH/aTTCZ9W3gq/7A/vBbyY2ID+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7296
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EB4B94000C
X-Rspam-User:
X-Stat-Signature: qysem6dctswbpgacs1dsewoiy8w6p53u
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798644899-402735
X-HE-Meta: U2FsdGVkX19wkh2g9KjZVo4kWo97IR/2CRNWPVzCdPpVOAsycbOWZo9DhqQTggIg2N1XQhaCpyxh10WfF6waT+qWPzTxO2Dpmh7dML35fB1wq9FitUONi3gCUvaAzpi24wwemOVjnVsNkx3UiVWvvh0p7j2WFZnhLZequGk1ReQM9hjquPn8orgbRMCv6AVfjNwf3pT73x94J4fHMQbSbN1F+mcQZfPB+o//KwyIBzVUa77wkIYaZfhMGVmG5cMVpB9O52ih7+mT0wglv+1XNOrpxLWNrjz6QyW+ZhX7vZofAzTkgwhv0nvV5PxXeE3dxOL6HzXkj1AzTyZoqeMRfhdA7F/mPsti04jRUnrGb1DRZzcXn8eTX6MGaLLYqmmJwxjS/K2AqAiapH0u9fiiltthfRjzGLqXZaN2dcRwb8GI+HEJetAVXPkSOViK1peYm7kPldjhcjFZTnhqwz48iKW+T/TrPFiswwdtUgR2EkQhOs2L4m8P9OfjSySFYfzPk8ACTWjjDPZVYcStHcj1hiqYq4V5U6CddkUGIszHvxJh06QLvxNHVfhTJxJ3NwoPEaLl+li6b94Azg7Xku/nCTXHksXLbZajIqSvKYiH/0KsxsN+OCddkwqGO6Nu+6CNRQsoKKdPRphyLXOP4C+gIgWtjXb3AmzAJvx6RFgAQCL8+d1K8SsqKqevQ5mPLRPE5WJaXLdAVkicDN4iNS17lyJZSRCSHhLwAe2e/F60wvl3/MTA2xKdlWVycHAoJebibV3K/Xg7V0rcaieF9QJRQho5bpENBSmbG7qOunGCO9uPXI5nLIhKTQWZ4th8gRjMMv3CRvdzE7DVtY7jtfObV1MRbBTr/CyfjyynVuUD9LcBMHRvQddPCflzBS8vDoA4WLrnfSApAT7myjRX7qwL+6FfZi/7UHi3AsAZttaflQ368eBvRhrGt8wvg79dxh/X3Sw7MWqWKDitNXZjrjl
 uygV0r9S
 eVuNNRRw40l4MxQ9IHJCfDmavnw3X9g0phWrsLNlgNYSGiHSZBQ3ozKyBcnCN7Q2DMxqEy8W8/89QPSHTBP1YnVER2nnLRk0h+iKTy00ffPuWw0fDPt69RpUt781eCYBihGelMJJgD9OUyY4QpaNAzaaVyDXk5JcmtlZ+Ln2voLrUR0ygOWbsiT/j7+RMtx0P1pc6+YzutXFmADh/H1ongntU+oEeMjl9dzcNHqi7E59bVxsdWDuoDX/Os1LnXRhv1WapEkUfJvFNn1S0P4GIrVvJgK40baUb5MVrqTx1J0Som+trLm2sw+QhIUK6e40YhYEnXuz0w68WTxzMAC3rgY+DVrmq8btMq/xraht1dtKzfpbSV40Y86MTn9n5iZK7oWkEwCRyW4se/dNnw8DjbTCICvX2FhbEyW9i61xxVrb9lR1JClb3TI0uQI5X2JcnJocx9QRCogsvQ5Ya4Q/PLXhb0+CS5OJnxHnsmKp6LR6Getm+2n7su8ywj5zCw5+okUzCdkt9FPDB1CZWmqk5Vt6Rx0Cf8CWRS4kr8xSj68NV/jtmX/+hs/IBk5kNewqdWBQao8oxc/HmGnvRhEYhOG3qeUIbkrgBcKW+cNbUjcN6qJR92SMO23TfDARCrh0lQnWagpCuXg4eqSPFgmhPNMxy/7HBiV9kBiiFv7DUNoZnJlGoZLLEqnRs5ZvXgTZnEzG4AlFI9QgXgNoNLhG1ohS6y74/KYQh+STBAMcKiM7X4fHYVb1k5X9SvbnDY9/9uBsTOdqKiAdziR/7QDrbFRW1/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 56cb9b7d96b28a1173a510ab25354b6599ad3a33 gcov: use atomic counter updates to fix concurrent access crashes
date:   7 months ago
config: xtensa-allyesconfig (https://download.01.org/0day-ci/archive/20261227/20261227213828.0pxtz4Ip-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227213828.0pxtz4Ip-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 56cb9b7d96b2 ("gcov: use atomic counter updates to fix concurrent access crashes")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261227213828.0pxtz4Ip-lkp@intel.com/

All errors (new ones prefixed by >>):

   Assembler messages:
>> {standard input}:216591: Error: operand 2 of 'l32r' has out of range value '4294704704'
   {standard input}:216606: Error: operand 2 of 'l32r' has out of range value '4294704668'
   {standard input}:216643: Error: operand 2 of 'l32r' has out of range value '4294704580'
   {standard input}:216656: Error: operand 2 of 'l32r' has out of range value '4294704548'
   {standard input}:216672: Error: operand 2 of 'l32r' has out of range value '4294704516'
   {standard input}:216707: Error: operand 2 of 'l32r' has out of range value '4294704428'
   {standard input}:216923: Error: operand 2 of 'l32r' has out of range value '4294703852'
   {standard input}:216938: Error: operand 2 of 'l32r' has out of range value '4294703816'
   {standard input}:216975: Error: operand 2 of 'l32r' has out of range value '4294703728'
   {standard input}:216988: Error: operand 2 of 'l32r' has out of range value '4294703696'
   {standard input}:217004: Error: operand 2 of 'l32r' has out of range value '4294703664'
   {standard input}:217039: Error: operand 2 of 'l32r' has out of range value '4294703576'
   {standard input}:217370: Error: operand 2 of 'l32r' has out of range value '4294702744'
   {standard input}:217385: Error: operand 2 of 'l32r' has out of range value '4294702708'
   {standard input}:217422: Error: operand 2 of 'l32r' has out of range value '4294702620'
   {standard input}:217435: Error: operand 2 of 'l32r' has out of range value '4294702588'
   {standard input}:217451: Error: operand 2 of 'l32r' has out of range value '4294702556'
   {standard input}:217486: Error: operand 2 of 'l32r' has out of range value '4294702472'
   {standard input}:217702: Error: operand 2 of 'l32r' has out of range value '4294701928'
   {standard input}:217717: Error: operand 2 of 'l32r' has out of range value '4294701896'
   {standard input}:217754: Error: operand 2 of 'l32r' has out of range value '4294701808'
   {standard input}:217767: Error: operand 2 of 'l32r' has out of range value '4294701776'
   {standard input}:217783: Error: operand 2 of 'l32r' has out of range value '4294701744'
   {standard input}:217818: Error: operand 2 of 'l32r' has out of range value '4294701656'
   {standard input}:218216: Error: operand 2 of 'l32r' has out of range value '4294700644'
   {standard input}:218231: Error: operand 2 of 'l32r' has out of range value '4294700608'
   {standard input}:218268: Error: operand 2 of 'l32r' has out of range value '4294700520'
   {standard input}:218281: Error: operand 2 of 'l32r' has out of range value '4294700488'
   {standard input}:218297: Error: operand 2 of 'l32r' has out of range value '4294700456'
   {standard input}:218332: Error: operand 2 of 'l32r' has out of range value '4294700372'
   {standard input}:218548: Error: operand 2 of 'l32r' has out of range value '4294699828'
   {standard input}:218563: Error: operand 2 of 'l32r' has out of range value '4294699792'
   {standard input}:218600: Error: operand 2 of 'l32r' has out of range value '4294699704'
   {standard input}:218613: Error: operand 2 of 'l32r' has out of range value '4294699672'
   {standard input}:218629: Error: operand 2 of 'l32r' has out of range value '4294699640'
   {standard input}:218664: Error: operand 2 of 'l32r' has out of range value '4294699552'
   {standard input}:218930: Error: operand 2 of 'l32r' has out of range value '4294705132'
   {standard input}:218946: Error: operand 2 of 'l32r' has out of range value '4294705096'
   {standard input}:218983: Error: operand 2 of 'l32r' has out of range value '4294705004'
   {standard input}:219012: Error: operand 2 of 'l32r' has out of range value '4294698668'
   {standard input}:219027: Error: operand 2 of 'l32r' has out of range value '4294698632'
   {standard input}:219064: Error: operand 2 of 'l32r' has out of range value '4294698544'
   {standard input}:219077: Error: operand 2 of 'l32r' has out of range value '4294698512'
   {standard input}:219093: Error: operand 2 of 'l32r' has out of range value '4294698480'
   {standard input}:219128: Error: operand 2 of 'l32r' has out of range value '4294698396'
   {standard input}:219138: Error: operand 2 of 'l32r' has out of range value '4294704632'
   {standard input}:219152: Error: operand 2 of 'l32r' has out of range value '4294704600'
   {standard input}:219187: Error: operand 2 of 'l32r' has out of range value '4294704516'
   {standard input}:219202: Error: operand 2 of 'l32r' has out of range value '4294704480'
   {standard input}:219218: Error: operand 2 of 'l32r' has out of range value '4294704448'
   {standard input}:219253: Error: operand 2 of 'l32r' has out of range value '4294704360'
   {standard input}:219268: Error: operand 2 of 'l32r' has out of range value '4294704328'
   {standard input}:219284: Error: operand 2 of 'l32r' has out of range value '4294704288'
   {standard input}:219318: Error: operand 2 of 'l32r' has out of range value '4294704208'
   {standard input}:219344: Error: operand 2 of 'l32r' has out of range value '4294697852'
   {standard input}:219359: Error: operand 2 of 'l32r' has out of range value '4294697816'
   {standard input}:219396: Error: operand 2 of 'l32r' has out of range value '4294697728'
   {standard input}:219409: Error: operand 2 of 'l32r' has out of range value '4294697696'
   {standard input}:219425: Error: operand 2 of 'l32r' has out of range value '4294697664'
   {standard input}:219460: Error: operand 2 of 'l32r' has out of range value '4294697576'
   {standard input}:219470: Error: operand 2 of 'l32r' has out of range value '4294703840'
   {standard input}:219484: Error: operand 2 of 'l32r' has out of range value '4294703804'
   {standard input}:219518: Error: operand 2 of 'l32r' has out of range value '4294703724'
   {standard input}:219543: Error: operand 2 of 'l32r' has out of range value '4294703664'
   {standard input}:219559: Error: operand 2 of 'l32r' has out of range value '4294703628'
   {standard input}:219596: Error: operand 2 of 'l32r' has out of range value '4294703540'
   {standard input}:219654: Error: operand 2 of 'l32r' has out of range value '4294703384'
   {standard input}:219670: Error: operand 2 of 'l32r' has out of range value '4294703348'
   {standard input}:219707: Error: operand 2 of 'l32r' has out of range value '4294703256'
   {standard input}:219736: Error: operand 2 of 'l32r' has out of range value '4294696872'
   {standard input}:219751: Error: operand 2 of 'l32r' has out of range value '4294696836'
   {standard input}:219788: Error: operand 2 of 'l32r' has out of range value '4294696748'
   {standard input}:219801: Error: operand 2 of 'l32r' has out of range value '4294696716'
   {standard input}:219817: Error: operand 2 of 'l32r' has out of range value '4294696684'
   {standard input}:219852: Error: operand 2 of 'l32r' has out of range value '4294696600'
   {standard input}:219862: Error: operand 2 of 'l32r' has out of range value '4294702884'
   {standard input}:219876: Error: operand 2 of 'l32r' has out of range value '4294702852'
   {standard input}:219911: Error: operand 2 of 'l32r' has out of range value '4294702768'
   {standard input}:219926: Error: operand 2 of 'l32r' has out of range value '4294702732'
   {standard input}:219942: Error: operand 2 of 'l32r' has out of range value '4294702700'
   {standard input}:219977: Error: operand 2 of 'l32r' has out of range value '4294702612'
   {standard input}:219992: Error: operand 2 of 'l32r' has out of range value '4294702580'
   {standard input}:220008: Error: operand 2 of 'l32r' has out of range value '4294702540'
   {standard input}:220042: Error: operand 2 of 'l32r' has out of range value '4294702460'
   {standard input}:220068: Error: operand 2 of 'l32r' has out of range value '4294696056'
   {standard input}:220083: Error: operand 2 of 'l32r' has out of range value '4294696020'
   {standard input}:220120: Error: operand 2 of 'l32r' has out of range value '4294695932'
   {standard input}:220133: Error: operand 2 of 'l32r' has out of range value '4294695900'
   {standard input}:220149: Error: operand 2 of 'l32r' has out of range value '4294695868'
   {standard input}:220184: Error: operand 2 of 'l32r' has out of range value '4294695780'
   {standard input}:220194: Error: operand 2 of 'l32r' has out of range value '4294702092'
   {standard input}:220208: Error: operand 2 of 'l32r' has out of range value '4294702056'
   {standard input}:220242: Error: operand 2 of 'l32r' has out of range value '4294701976'
   {standard input}:220254: Error: operand 2 of 'l32r' has out of range value '4294705052'
   {standard input}:220267: Error: operand 2 of 'l32r' has out of range value '4294701916'
   {standard input}:220283: Error: operand 2 of 'l32r' has out of range value '4294701880'
   {standard input}:220284: Error: operand 2 of 'l32r' has out of range value '4294704972'
   {standard input}:220320: Error: operand 2 of 'l32r' has out of range value '4294701788'
   {standard input}:220335: Error: operand 2 of 'l32r' has out of range value '4294704844'
   {standard input}:220344: Error: operand 2 of 'l32r' has out of range value '4294704820'
   {standard input}:220360: Error: operand 2 of 'l32r' has out of range value '4294701684'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


