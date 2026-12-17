Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2525606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gpXwh6oP
Received: by kanga.kvack.org (Postfix)
	id 78AB06B06A8; Thu, 17 Dec 2026 18:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73ADA6B06A9; Thu, 17 Dec 2026 18:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DB176B06AA; Thu, 17 Dec 2026 18:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C7146B06A8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:00:30 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 877241A04AB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:00:29 +0000 (UTC)
X-FDA: 85554995778.25.CC076FB
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5A1981C001E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:00:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gpXwh6oP;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of matthew.brost@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=matthew.brost@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797548426;
	b=n3dSwD6tJUbR5beigHlABW2TIuqmdPHdVFsUXHz4wykOqH1FWKT3ozuYdMn0cm9IcQ3KQQ
	8sCW7i+qoWippLk2CBecbjBvJLx1Wx+r2PyzuhUWf2AHbRMccA0rFzBVmxrnO/SHSzjQ3b
	zaSxoaMrnBg2VwYSCNsedhlmGda3sDY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797548426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P6B65LChdHgdJk9SKuorJjK4TwUXRqILV+zNTBlJO1A=;
	b=jJzqEMXDZJyI466LeJg2HCh2si5q+J5AfRqx8xvyaVqMtNlls3fp1ecyOVbTIIVXD/zCYQ
	QJTNtItO4474s9UnX+K/S4uTf5iNtGSgM4RrG+6abhW8HIl/bR9NajnD3JqKKKseqw9+uu
	BRDvwJMEtfPsMAFHEntTG4Q9rQIblWw=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gpXwh6oP;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf21.hostedemail.com: domain of matthew.brost@intel.com designates 192.198.163.13 as permitted sender) smtp.mailfrom=matthew.brost@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797548426; x=1829084426;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=P6B65LChdHgdJk9SKuorJjK4TwUXRqILV+zNTBlJO1A=;
  b=gpXwh6oP3GOaMou2GSbq8DgUNl+RH+6lpUMPfif8gxV7v05pm31f55H+
   cDcuZjAEimzkdEekAak1E83XmEoaT69n6YC3YUiqddoX0w5A+r08BCRGz
   6GWZ4s3kcmdRhqjP/aswzosg+VxjKg37+lLTKKa3FVVPNB/ozGGx8sniH
   dNMG9lYpolm+ukcQ+FCvtnIrF3pGO1neUT4rSHsP8A1zCnQX19P/WZttv
   mdpPXL+LK2BCrITiHaooFQkR18uZz9nkzEbuPyiNsVFdHXm4+lyyHS1sW
   BaCN2ttGE/KvhR4Bf5FW2N/x4+DbOpC2k0WE9LwB5v+5k17525O3LsPCl
   Q==;
X-CSE-ConnectionGUID: CLJWnFgSTOiZKNhPU4qBzQ==
X-CSE-MsgGUID: 8rfayRPtR8uKuXhCG2UGtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6686611"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6686611"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 15:00:24 -0800
X-CSE-ConnectionGUID: xu5B+j3/SfaRhKSNqhJdJw==
X-CSE-MsgGUID: GBDU6n36SxG9x3m2sSxUKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17972896"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 15:00:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:00:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:00:23 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:00:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usAzkOyXKw8Gozlw7+PTGi779NsDHtj8sPcSKKZncCn14frtZtOy88UzRCKPrQY0JV8TtWqNrkNLVMZ4Lq52qKltgwD8CtBEEoimHTdy7edraXeOPLTkVN+2rLnuAYmTCZx8mors7tjY3nZc+U/cZ0FpOnjIS84uiMgIEUMwMbQ4Z4hEDPtPEPUfqvn0p5ajpRb1vPz1g8e9uKVJtbvDt/Kg0PjxggjejgV46tIzKKTp+bEliOZ0uXjbbo0YBKaagDDyg+3THNdKVYnIcXpmHtO0wXEvi09nodZf75Nj85JypHmZONr5vNgHfXdkSBRe1MScFXCgfXPUdQrpJeZ82A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P6B65LChdHgdJk9SKuorJjK4TwUXRqILV+zNTBlJO1A=;
 b=wiY7tCE+gX4TVzMWYPNeeOhVlAtqzbritB6MkQHcd4uA6eN99TBLcNmR4eY0uCo+EsPQ73CJd9ccHUOwiEFYJtI2AzmTQYt/E8Jf4TdjQmz8Qq2+mxeCNmRHUhkEJxyvYESjXuJ5FXrz/hZBK1TWXlN2nvSGq9e7x2NtOMewCqV84xCqnl0sc7udVXi4x3eaecQCio/yxsGLP7q/sSNC2oUYMwEyqRhbMeTPjZ80ZJr4OaMVJw8BRuQSF8VCb9Q6nnt4aLVJFTSfHfWHVyVlejKCZzi2NTAHW2fOCU4neBlgepp5N+9lTcvtaoIjhjd9G2xmn2QrcH72EgEUHYXSXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH7PR11MB7607.namprd11.prod.outlook.com (2603:10b6:510:279::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 23:00:18 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 23:00:18 +0000
Date: Thu, 17 Dec 2026 15:00:14 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>,
	<matthew.d.roper@intel.com>
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Message-ID: <ayRpfsCNK2qv0vr7@gsse-cloud1.jf.intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216215837.89235-7-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR03CA0208.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::33) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH7PR11MB7607:EE_
X-MS-Office365-Filtering-Correlation-Id: 14c9a192-5a6c-453f-443f-08df5c918537
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261022113327099003|261022115727099003|261022075727099003|261026121527099003|260925021311599003|261102123227099003|260925021911599003|260925022911599003|261026135527099003|261021130227099003|261021135927099003|261026130827099003|261022105027099003|261021121427099003|261021133027099003|261028144727099003|261026140227099003|261009223027099003|20046099003|6133799003|18096099006|11063799006|56012099006|5023799004|4143699003|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info: Hj1QiXwftSoRFH8biH47buwsuLsh0Es6oR+YqvrZ7v9+SVp93S6AqkwEEcUBImHD82UNMLXCUg3NGjbHTH6MjD8KAY4pk+zxFbLqSo8Iq7fpDsxuQP5U4H0NYwEmZkk8mBPYG4p4yab21EcccH8Z7hzqGurhtiZxx8VR2MjDfiMs/u9LDsn14dm2alVCgul8jhTJf7Ihg+ZNvzCLk6bMqSn1goM72/tiYtIFy4t7ODfQWI9FwIzgFRvUCfft2LgogJzCoMi1XKBDZ1agFky3oNPsvHZ7JfZ8yyt1QT9gDl+jwPcwXB7BtMbnW2NWlo1bIt7jqO8e1qiGl2s0fVwSCjKxjksE9qrwXGcn7wTEgxUsui8jIs5sNCMPFGs48RDnkqtX0CF/rwqUwJeRcVUa2SFdzC6+k/0nBuBAkUenSzl7pF2xrB8kHfmyArUK57g1denKUnmOkh/WsjN3rczOgu+I1XMPJEMYhvQulFrd8Y3cIZsK/vaeG2nE76lsn0WXh9fySM9B5/ugEq8eczMveyVt3YvfEKVcnBQm4wfPhDvdTWBNemEV/5FhcCUtmzA2lzDMT6xtrHnBEqMv9Ulsv3YiUe5zphnnW62xuJM5sIbd7aOyo4+PHjyW9o9K8dkHcps0yVbs2IvTi+8s36VO13SBQZ9H/MZUSvVs5vWr4KA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261026121527099003)(260925021311599003)(261102123227099003)(260925021911599003)(260925022911599003)(261026135527099003)(261021130227099003)(261021135927099003)(261026130827099003)(261022105027099003)(261021121427099003)(261021133027099003)(261028144727099003)(261026140227099003)(261009223027099003)(20046099003)(6133799003)(18096099006)(11063799006)(56012099006)(5023799004)(4143699003)(261009221227099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ugXCsE+SV9BRhG9dgk6h2/Co60Qe4othxzw9niWCwS3j4OL9oXXaHYsXIBjJ?=
 =?us-ascii?Q?//Bs0r5muHqYt3/kEgHdWHxNsZRZRt7CnwDSlt/bmwb/693OHGdk5hW99NXy?=
 =?us-ascii?Q?ccqWfdO9YETLC/3a3hcrbS/FYYOCN3xvsyDmAk2mcXiG0fPLPrnnuHDqd2f4?=
 =?us-ascii?Q?N+iyFohPs4gld5+rLd7Cf1t6Oy7aav5Mia52WxwpXFlTxcNAiK4ok6b2FTFy?=
 =?us-ascii?Q?sXWYVa1iR6AOgpOnn9trXiW7a0MSCU7UwBtMg3TNPmFhVI3qF+aFwAGXkM9Y?=
 =?us-ascii?Q?PTFUMRvtq6YHiICquZTWPmE6tvdvVEcfIOicSVeqlkLLD4XaObPI8vndTU2L?=
 =?us-ascii?Q?oM3OQzEk1Q1gHTy8kPSji+f8tUovRPq0JN4Ty8r9fOyes4jn6ejiwwB9NIIT?=
 =?us-ascii?Q?y2UWQfKOrz1UuWYltlzayc29t1z94jiDa77EWD+x2iT8+q5WNIAeSVpAa11d?=
 =?us-ascii?Q?FIu5da/fFPtAeVPqUopl3QRuTbiQqVr4Rdl2EvMN44h2LpmXAqtzc9XA7u8/?=
 =?us-ascii?Q?Aj8+QK34Qqr9ZVqIWQKPlxQETnMXvrJ5PWGBHWtiHzSEpl4A5dOAq/VO+HjT?=
 =?us-ascii?Q?DYdZ62fjjDqXVU17E7PWpIrcS81B7oarykyS67oCnURKzkvS3Gjaakg4yH5e?=
 =?us-ascii?Q?S2uQO6I3EQjFJ9HcXvtNfNmjtAxC3Udema4BG1Qmwe2TmHcBFbCJRwFs6kPe?=
 =?us-ascii?Q?v5BB9cHdrtuKYIOsCHKLJmJpLlj422wA6YDRc+XloObPUAXUrCrY7mrsInSg?=
 =?us-ascii?Q?ypOn5i/vbiNXO7y0UPf81sCGDhElAzG5/gI3gmw8I5ogtWOx0vHQB3AG+zg3?=
 =?us-ascii?Q?XR3flrsda8Tcp17PnfYbkx04IthixBQiZZlS7AgqixrFMqCR6vsj7ikHOxOi?=
 =?us-ascii?Q?BLNLvnU5zSeUkgD1xXBJAnPKCy9zdB3Q84L75OukDZo97sml6OQoW2NSq5M9?=
 =?us-ascii?Q?GJnFsdVONVRmhIk6AvnanGgm364/ygkbfmxmUY7DK0AEMRQwFqVnSB8jeX/G?=
 =?us-ascii?Q?07q+bqqRKo2iiHZIj4bEcWMYyVMW07zYO+axXlR/rmF1iXytr7DMe6sGkTak?=
 =?us-ascii?Q?DUTvkKTIQmxHSmobaIqMaipFFnk5uAX6e08pDKXK6jv6hiQ4SGh/wwAxN88F?=
 =?us-ascii?Q?J15C1HV7P1AaRNitw3j4JyMvoh5BQLA8dPkSAYtpiVccq9ItcKVVHWrHoKgP?=
 =?us-ascii?Q?p9W3fcPgbOu0yIwMUbgm5fHQE/EUsQAn689SxP4DQwWVwzPcGvrj8L08MMV6?=
 =?us-ascii?Q?TWxp0ELZZbEQmBE5cEEoFIkddZPXti9NypY2wnWKK712KRgzRTIej77h/oqD?=
 =?us-ascii?Q?IHeAqI3JovkppZok3H2YxMQCdv+ECRYTlTnJwoAQLtcKCphCZjSnu+UeLE4P?=
 =?us-ascii?Q?NQbP9dXV2PCFKNpSStX0lQjs9z9kzGmI4/Yauw2mlWf6wfzWuaaCAkB0agLc?=
 =?us-ascii?Q?eIbZSF6F1xR86vLBwqRWhMN9AZGBDTLBtXoN2IBQXglz+PQDiFR6X/4AofJd?=
 =?us-ascii?Q?tiQfe4ivdNlIP0TCecxgkW/vjCkui2SxMZN4YQW/50KxPfTFkC+bw50FCSLN?=
 =?us-ascii?Q?5/CH/Qxaj/Geqt4jFvkhmic32BBCSoQUXEv6aVb4b3hGUK1Jkh+rUNMx16DS?=
 =?us-ascii?Q?xhzSZL/yOcdNcLSUAetqQqTUBgFMvlWcoISeI6M+drlJSQU96SdWIKhMJK1b?=
 =?us-ascii?Q?d2ogKRLv8tF9bgaB8kuFoSDcZmFzsO6fbCe/yeB96sFXeyynb7ZoiTPTcPP6?=
 =?us-ascii?Q?RBkw/Ka3Zw=3D=3D?=
X-Exchange-RoutingPolicyChecked: NA8dwA7BSDIMDLGVnp6Jt4Gcx/V1JBoSjj3f/JIK0d1bpxTszjlBz4E7W83jVJK4MLvGS8nzdwa1/KqNDsbShfIQlidTyevPE8mcbvdObjhncGcPDzTs+IjqL+ygdeKIwFF9zJWPt9sdPbyuVLavjL5IXOC9KPoYHAAt2I4LFE1W7Jv0lC9w0SyG/2UGgShPGP7ioHmKfyIJIyUDUJD7bgs5cFL+k3XftbxOmPF3to8C0uleLGlIgMaWy1sFkpst03zbKErtxnF0IczXacxl9lB3qsCmop5X4jyEyufj7mupSBCvs6uLeAXOJRyRbjKBPD9ppa0fHO/aN5TV0LOV8Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14c9a192-5a6c-453f-443f-08df5c918537
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:00:18.6808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ff4DrOMIEIEum6HEHE5XFO8Gmoquh/5kmzYTsglOVclrBlXbPkrgkAEvA6YBCJcz144l6fKBNd5cec1lRLsYPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7607
X-OriginatorOrg: intel.com
X-Stat-Signature: cu17rcnn7mrq1t75aa1huzqarqoo7gq6
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5A1981C001E
X-HE-Tag: 1797548425-468020
X-HE-Meta: U2FsdGVkX1/YP/nUJM2nFvZn4cmTzyLkLORvK1QMkOMZ710an2EKm9BzSfqWqMc8DT14Fexaxy69UsIlrKoHmyPyGbUunpCplUsMAY/j6pNA8DzS2b0ps01AO9oRstLzcwDh6DHEqvW2eRKT0Wdsm7WQtAv5X+GLpf+Uii4D/noJ0wtMP3cty4JZcjNX77yTHx8pUSJZ8tNWqfwq8pOqFgg+A0M7RdvswQmIyOk5JBjZ7GR7sfnkWCLatgQfI3VtLGIzi738j9I/2dpdal7c6b82/XTylPJTZfM/OJjrt4hVwvujXo2TmRq5mZiRiILUQcEm1w6qQsstS2Jgc1BC3RfP2nK5XD9BXMZHyRaylZgtRjObbYz9wL53kTY25t8CncGIgsPo6j6gYIx8CvYEK78G2b3nFj00qvJ3VtlkqSEF73FfV9J8Xi5R89gkWo4JAvwEhVMYFQuKEn3QHPLe3/DZQxBmn5wFic8r4c8VQsUSie8wtHdAp9/aLW6RXnDzd9Gjcnsvarj0DPOf+XUfonnHDkKIktveL79G9DbpS/E6Kl7jTR87A1JlHSg/XpfLFwael2bLrfiS48sdgguRMUt/OtjAerXzK9Wg0aEHNAsW0byBEtNqazFQSnbVXE0F3JWsnuvFNQQB6y5lu5btVvxNswi3MZ3Kh0Rw8L9+D0aYuVxPVXBl/lbxsHMp/rrF9N6ef9zyJ/w6+nxzq76rWPWXzIQQljPPIgm/K5SsT79mfek7zoJkfuvf3U0PsEas0uiKDYOdVRjAsYHS6+Ge74NMqc4qwD4g43pdHvGlrbzMs2fxBUfVglOrpMHbeljDluAVvCWJBIAWifr3wkHKQpU8w/0DvAH2IxPPEwym7ZPwyqxwQYjwLJ8nqqLkA0jXOQE1I/OrJalqrSSBCs/ID+AeumjJSJLJmL3fBZk6Kd/8Id7U0xJHZNY2jxml0oU2InTkQqXPUviDTjWuWYN
 SOZiXqRC
 bRMW97mtkjA8r8Ka0P+L/hz/1xDtS+WUaOQRsz3LTS5itE4CNHgMaCQAz6U/r30hZGaYV7RMlVQQPn8LDYgY/EOIWTtd67Z7sZEkM6ITt7x+dV2dVKH+egd/fk9/9tS10HIRpUsuOXNyM4Gp8zKT/eB6iRlS8trtDqGzyciJJcFd3n6IC9bRy6bzZgq4XcW56aMZhTTfPW0TfAjbTbYQvJdHpD9wNy+ZR3rRour+19Vqkya/AJXIGntU24iqSPC/DoyQpbuXW+jJFUiW6JFMKjT7CdlNsKwhtwhUwl2MN4oN6gzFWoqyg9PLGrSxvfyqtTpZBEII6D2JWK6xrAyYwifzoAYhPQB7GT7Qe+cWsv3FFehXRDGNiBSmSLWvdEMK0jcM7/7W6T/7ZSOBDXkC23eFlqHasBYhaI6zX5WhmSXWmhfnu1NAIuoXa7YUQCaiw9ys4KOeUWx81dS1lPDqAl0+uwn/hIpFwUxz42yLTSOGApRV6Pz6q1XwBxRiSpibXRPlpAR959ABtOB9dkxMoFDy2lcbrAYd2cb0V4eml8+2s941UbM1vF+VEVHX9/GD1i0gxwEzmVkwynRyKF/QwC7qC6qwb0CV4zfO4qLLlAKq+IS+AjDRvggwMemc9eW99juvPu3QmODrrIbKhVpULN076qD3ImM18zhZbRXeWB2QQgiVVP5y1OUBzm38uEjVCycyefrk9lze4duqfm4HqHxBxZf4tf3/ZUEpG/gcnVq4bPCbQeHg5LndRY01oR40eIu+AVpzndtL1R0CjJJPq6aKD2olRD9tGnVNZ6xQVXDB4meyMaqqIPdI7PQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:58:39PM +0000, Stuart Summers wrote:
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
> 
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
> 
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
> 
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
> 
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
> 
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
> 
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
> 
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.
> 
> Wa_22023247043
> 
> Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

The Sashiko comment about xe_tt->sg is valid, but it's a preexisting
bug, a two-line fix, and should be addressed in a separate patch.

I reviewed this from a memory management PoV, and everything looks sound
to me. I'm in the opposite position of Matt R, in that I don't really
understand all the platform stuff, but between the two of us, I think
this is:

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_bo.c                    |  36 +++
>  drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
>  drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
>  drivers/gpu/drm/xe/xe_device.c                |  26 ++
>  drivers/gpu/drm/xe/xe_device.h                |   1 +
>  drivers/gpu/drm/xe/xe_device_types.h          |   2 +
>  drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
>  drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
>  drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
>  drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
>  drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
>  drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
>  13 files changed, 514 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..3d3070d3bfed 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -20,6 +20,7 @@
>  #include <drm/ttm/ttm_tt.h>
>  #include <uapi/drm/xe_drm.h>
>  
> +#include <generated/xe_device_wa_oob.h>
>  #include <kunit/static_stub.h>
>  
>  #include <trace/events/gpu_mem.h>
> @@ -43,6 +44,7 @@
>  #include "xe_ttm_stolen_mgr.h"
>  #include "xe_vm.h"
>  #include "xe_vram_types.h"
> +#include "xe_wa.h"
>  #include "xe_wedge.h"
>  
>  const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
> @@ -846,6 +848,29 @@ static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
>  	return ret;
>  }
>  
> +static int xe_bo_dmabuf_check_sg(struct xe_device *xe, struct sg_table *sg)
> +{
> +	u64 limit = DMA_BIT_MASK(xe->info.dma_mask_size);
> +	struct scatterlist *s;
> +	unsigned int i;
> +
> +	if (!XE_DEVICE_WA(xe, 22023247043) || !xe_device_media_allowed(xe))
> +		return 0;
> +
> +	for_each_sgtable_dma_sg(sg, s, i) {
> +		dma_addr_t addr = sg_dma_address(s);
> +
> +		if (addr + sg_dma_len(s) - 1 > limit) {
> +			drm_dbg(&xe->drm,
> +				"dma-buf address %pad exceeds the %u-bit device DMA mask\n",
> +				&addr, xe->info.dma_mask_size);
> +			return -EREMOTEIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  /*
>   * The dma-buf map_attachment() / unmap_attachment() is hooked up here.
>   * Note that unmapping the attachment is deferred to the next
> @@ -864,6 +889,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
>  	bool device_unplugged = drm_dev_is_unplugged(&xe->drm);
>  	struct sg_table *sg;
> +	int ret;
>  
>  	xe_assert(xe, attach);
>  	xe_assert(xe, ttm_bo->ttm);
> @@ -888,6 +914,16 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
>  
> +	/*
> +	 * Wa_22023247043: Make sure the incoming DMA addresses are within
> +	 * the target device supported width.
> +	 */
> +	ret = xe_bo_dmabuf_check_sg(xe, sg);
> +	if (ret) {
> +		dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
> +		return ret;
> +	}
> +
>  	ttm_bo->sg = sg;
>  	xe_tt->sg = sg;
>  
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..1f51c3d86cee 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -222,10 +222,14 @@
>   *
>   * This attribute can only be set before binding to the device.
>   *
> + * The media GT is excluded by default on Crescent Island due to
> + * Wa_22023247043, so it must be listed here explicitly to be used.  All GT
> + * types are allowed by default on other platforms.
> + *
>   * Examples:
>   *
>   * Allow both primary and media GTs to be initialized and used.  This matches
> - * the driver's default behavior::
> + * the driver's default behavior on most platforms::
>   *
>   *	# echo 'primary,media' > /sys/kernel/config/xe/0000:03:00.0/gt_types_allowed
>   *
> @@ -323,9 +327,26 @@ static const struct xe_config_device device_defaults = {
>  	},
>  };
>  
> -static void set_device_defaults(struct xe_config_device *config)
> +/*
> + * Media cannot reach the full device address range on Crescent Island, so it
> + * is left out unless explicitly requested.
> + */
> +static u64 gt_types_default(const struct xe_device_desc *desc)
> +{
> +	u64 gt_types_allowed = device_defaults.gt_types_allowed;
> +
> +	/* Wa_22023247043 */
> +	if (desc->platform == XE_CRESCENTISLAND)
> +		return gt_types_allowed & ~BIT_ULL(XE_GT_TYPE_MEDIA);
> +
> +	return gt_types_allowed;
> +}
> +
> +static void set_device_defaults(struct xe_config_device *config,
> +				const struct xe_device_desc *desc)
>  {
>  	*config = device_defaults;
> +	config->gt_types_allowed = gt_types_default(desc);
>  #ifdef CONFIG_PCI_IOV
>  	config->sriov.max_vfs = xe_modparam.max_vfs;
>  #endif
> @@ -849,13 +870,13 @@ static ssize_t engines_allowed_store(struct config_item *item, const char *page,
>  	return len;
>  }
>  
> -static u64 get_gt_types_allowed(struct pci_dev *pdev)
> +static u64 get_gt_types_allowed(struct pci_dev *pdev, u64 default_mask)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
>  	u64 mask;
>  
>  	if (!dev)
> -		return device_defaults.gt_types_allowed;
> +		return default_mask;
>  
>  	scoped_guard(mutex, &dev->lock)
>  		mask = dev->config.gt_types_allowed;
> @@ -873,19 +894,26 @@ static u64 get_gt_types_allowed(struct pci_dev *pdev)
>   */
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MAIN);
> +	return get_gt_types_allowed(pdev, device_defaults.gt_types_allowed) &
> +		BIT_ULL(XE_GT_TYPE_MAIN);
>  }
>  
>  /**
>   * xe_configfs_media_gt_allowed - determine whether media GTs are supported
>   * @pdev: pci device
> + * @desc: device descriptor the driver probed @pdev with
> + *
> + * Without a configfs group for @pdev the platform default from @desc is used,
> + * which excludes media on Crescent Island.
>   *
>   * Return: True if the media GTs are enabled, false if they have been disabled
> - *     via configfs.
> + *     via configfs or by the platform default.
>   */
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev)
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MEDIA);
> +	return get_gt_types_allowed(pdev, gt_types_default(desc)) &
> +		BIT_ULL(XE_GT_TYPE_MEDIA);
>  }
>  
>  static ssize_t gt_types_allowed_show(struct config_item *item, char *page)
> @@ -1525,7 +1553,7 @@ static struct config_group *xe_config_make_device_group(struct config_group *gro
>  	dev->desc = match;
>  	dev->mode = match->has_sriov ? mode : XE_SRIOV_MODE_NONE;
>  
> -	set_device_defaults(&dev->config);
> +	set_device_defaults(&dev->config, dev->desc);
>  
>  	config_group_init_type_name(&dev->group, name, &xe_config_device_type);
>  	if (dev->mode != XE_SRIOV_MODE_NONE) {
> @@ -1575,10 +1603,11 @@ static struct xe_config_group_device *find_xe_config_group_device(struct pci_dev
>  }
>  
>  static void dump_custom_dev_config(struct pci_dev *pdev,
> -				   struct xe_config_group_device *dev)
> +				   struct xe_config_group_device *dev,
> +				   const struct xe_config_device *defaults)
>  {
>  #define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
> -		if (dev->config.attr_ != device_defaults.attr_) \
> +		if (dev->config.attr_ != defaults->attr_) \
>  			pci_info(pdev, "configfs: " __stringify(attr_) " = " fmt_ "\n", \
>  				 dev->config.attr_); \
>  	} while (0)
> @@ -1607,14 +1636,18 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
>  void xe_configfs_check_device(struct pci_dev *pdev)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
> +	struct xe_config_device defaults;
>  
>  	if (!dev)
>  		return;
>  
> +	memcpy(&defaults, &device_defaults, sizeof(defaults));
> +	defaults.gt_types_allowed = gt_types_default(dev->desc);
> +
>  	/* memcmp here is safe as both are zero-initialized */
> -	if (memcmp(&dev->config, &device_defaults, sizeof(dev->config))) {
> +	if (memcmp(&dev->config, &defaults, sizeof(dev->config))) {
>  		pci_info(pdev, "Found custom settings in configfs\n");
> -		dump_custom_dev_config(pdev, dev);
> +		dump_custom_dev_config(pdev, dev, &defaults);
>  	}
>  
>  	config_group_put(&dev->group);
> diff --git a/drivers/gpu/drm/xe/xe_configfs.h b/drivers/gpu/drm/xe/xe_configfs.h
> index a55eeb3def17..e812bc6c685e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.h
> +++ b/drivers/gpu/drm/xe/xe_configfs.h
> @@ -15,6 +15,7 @@
>  #include "xe_module.h"
>  
>  struct pci_dev;
> +struct xe_device_desc;
>  
>  /**
>   * DOC: survivability_mode configfs bits
> @@ -38,7 +39,8 @@ ssize_t xe_configfs_get_ctx_restore_post_bb(struct pci_dev *pdev,
>  					    u32 *cs, size_t max_len);
>  u64 xe_configfs_get_engines_allowed(struct pci_dev *pdev);
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev);
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev);
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc);
>  u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
>  u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev);
>  bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500..bc08b62b474a 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +/**
> + * xe_device_media_allowed() - Check whether the media IP may be used.
> + * @xe: the &xe_device to check
> + *
> + * Returns the decision latched during early probe, see
> + * &xe_device.info.media_allowed.
> + *
> + * Return: true if the media GT may be used, false otherwise.
> + */
> +bool xe_device_media_allowed(const struct xe_device *xe)
> +{
> +	return xe->info.media_allowed;
> +}
> +
>  /* Number of allocated struct xe_device */
>  static atomic_t xe_device_count;
>  
> @@ -1003,6 +1017,12 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		return err;
>  
> +	/*
> +	 * Let the System Controller know how media is configured as early as
> +	 * the mailbox allows, before the media GT is fully initialized.
> +	 */
> +	xe_sysctrl_media_probe(xe);
> +
>  	err = xe_ras_init(xe);
>  	if (err)
>  		return err;
> @@ -1175,6 +1195,8 @@ void xe_device_shutdown(struct xe_device *xe)
>  
>  	xe_display_shutdown_late(xe);
>  
> +	xe_sysctrl_media_shutdown(xe);
> +
>  	if (!xe_driver_flr_disabled(xe)) {
>  		/* BOOM! */
>  		__xe_driver_flr(xe);
> @@ -1547,6 +1569,10 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  
>  	xe_sysctrl_pm_resume(xe);
>  
> +	err = xe_sysctrl_media_resume(xe);
> +	if (err)
> +		return err;
> +
>  	xe_irq_resume(xe);
>  
>  	for_each_gt(gt, xe, id) {
> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..19b8914cd047 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +bool xe_device_media_allowed(const struct xe_device *xe);
>  void xe_device_exit(void);
>  
>  /*
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..594bec394597 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -233,6 +233,8 @@ struct xe_device {
>  		u8 has_pt_mirror:1;
>  		/** @info.is_dgfx: is discrete device */
>  		u8 is_dgfx:1;
> +		/** @info.media_allowed: Media IP may be used */
> +		u8 media_allowed:1;
>  		/** @info.needs_scratch: needs scratch page for oob prefetch to work */
>  		u8 needs_scratch:1;
>  		/**
> diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> index 300207596893..58b0df8c02e7 100644
> --- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> +++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> @@ -8,3 +8,4 @@
>  14026779378	PLATFORM(CRESCENTISLAND)
>  14028586678	PLATFORM(CRESCENTISLAND)
>  14028434957	PLATFORM(CRESCENTISLAND)
> +22023247043	PLATFORM(CRESCENTISLAND)
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..6de804be518f 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -6,7 +6,10 @@
>  #include "xe_pci.h"
>  
>  #include <kunit/static_stub.h>
> +#include <linux/cc_platform.h>
>  #include <linux/device/driver.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu-dma.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> @@ -639,6 +642,13 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  	struct xe_reg gmdid_reg = GMD_ID;
>  	u32 val;
>  
> +	/* Don't try to read media ver if media GT is not allowed */
> +	if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> +		drm_info(&xe->drm, "Media GT disabled\n");
> +		*ver = *revid = 0;
> +		return 0;
> +	}
> +
>  	if (IS_SRIOV_VF(xe)) {
>  		/*
>  		 * To get the value of the GMDID register, VFs must obtain it
> @@ -653,12 +663,6 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		struct xe_gt *gt __free(kfree) = NULL;
>  		int err;
>  
> -		/* Don't try to read media ver if media GT is not allowed */
> -		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -			*ver = *revid = 0;
> -			return 0;
> -		}
> -
>  		gt = kzalloc_obj(*gt);
>  		if (!gt)
>  			return -ENOMEM;
> @@ -676,8 +680,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
>  
>  		err = xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type == GMDID_MEDIA &&
> +			    (err == -ETIMEDOUT || err == -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed = false;
> +				*ver = *revid = 0;
> +				return 0;
> +			}
>  			return err;
> +		}
>  
>  		val = xe_gt_sriov_vf_gmdid(gt);
>  	} else {
> @@ -791,6 +811,53 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
>  
> +/*
> + * Number of address bits media is able to reach on CRI, where it has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +/*
> + * Decide whether media can be used on CRI.  Media there cannot translate
> + * addresses, so it is only usable if device DMA is guaranteed to stay within
> + * XE_CRI_MEDIA_ADDR_BITS.  dma-iommu guarantees that by allocating IOVAs
> + * below the device dma mask.  Without it, DMA addresses are host physical
> + * addresses, so media is only usable when the host cannot produce an address
> + * wider than media can reach.
> + */
> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr = iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;
> +
> +	/*
> +	 * With SME, DMA addresses carry the encryption bit, which sits above
> +	 * the CPU physical address width.
> +	 */
> +	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> +		drm_info(&xe->drm,
> +			 "IOMMU is not translating device DMA and host memory encryption is active, media is limited to %u bits\n",
> +			 XE_CRI_MEDIA_ADDR_BITS);
> +		return false;
> +	}
> +
> +	if (host_max_addr <= DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> +		return true;
> +
> +	drm_info(&xe->drm,
> +		 "IOMMU is not translating device DMA and the host can produce %u bit physical addresses, media is limited to %u bits\n",
> +		 fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> +
> +	return false;
> +}
> +
>  /*
>   * Initialize device info content that only depends on static driver_data
>   * passed to the driver at probe time from PCI ID table.
> @@ -817,6 +884,10 @@ static int xe_info_init_early(struct xe_device *xe,
>  
>  	xe_wa_process_device_oob(xe);
>  
> +	xe->info.media_allowed =
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev), desc) &&
> +		(!XE_DEVICE_WA(xe, 22023247043) || cri_media_addressable(xe));
> +
>  	xe->info.dma_mask_size = desc->dma_mask_size;
>  	xe->info.va_bits = desc->va_bits;
>  	xe->info.vm_max_level = desc->vm_max_level;
> @@ -966,11 +1037,6 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
>  
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> -		return NULL;
> -	}
> -
>  	if (MEDIA_VER(xe) < 13 || !media_desc)
>  		return NULL;
>  
> @@ -1086,6 +1152,16 @@ static int xe_info_init(struct xe_device *xe,
>  		media_desc = NULL;
>  	}
>  
> +	/*
> +	 * CRI media cannot address beyond XE_CRI_MEDIA_ADDR_BITS, so clamp the
> +	 * whole device when media is present and in use.  This must happen
> +	 * before the mask is applied in xe_device_probe().
> +	 */
> +	if (XE_DEVICE_WA(xe, 22023247043) && media_ip &&
> +	    xe_device_media_allowed(xe))
> +		xe->info.dma_mask_size = min_t(u8, xe->info.dma_mask_size,
> +					       XE_CRI_MEDIA_ADDR_BITS);
> +
>  	xe->info.has_access_counter = graphics_desc->has_access_counter;
>  	xe->info.has_asid = graphics_desc->has_asid;
>  	xe->info.has_atomic_enable_pte_bit = graphics_desc->has_atomic_enable_pte_bit;
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 19a46f3907fa..57f1c6e5fd30 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -663,9 +663,24 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>  
>  	xe_i2c_pm_resume(xe, xe->d3cold.allowed);
>  
> -	if (xe->d3cold.allowed)
> +	if (xe->d3cold.allowed) {
>  		xe_sysctrl_pm_resume(xe);
>  
> +		/*
> +		 * During probe, we allow this to fail and just
> +		 * prevent media enumeration after to allow for
> +		 * different firmware versions that might or might
> +		 * not support the defeature interface. But for resume,
> +		 * if we get to this point and fail, the expectation
> +		 * is something critical has failed in hardware or
> +		 * firmware and we should not continue with the device
> +		 * re-enabling.
> +		 */
> +		err = xe_sysctrl_media_resume(xe);
> +		if (err)
> +			goto out;
> +	}
> +
>  	xe_display_pm_runtime_resume_early(xe);
>  
>  	xe_irq_resume(xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..33d836f9ce3a 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -5,9 +5,12 @@
>  
>  #include <linux/device.h>
>  #include <linux/mutex.h>
> +#include <linux/pci.h>
>  
>  #include <drm/drm_managed.h>
>  
> +#include <generated/xe_device_wa_oob.h>
> +
>  #include "regs/xe_irq_regs.h"
>  #include "regs/xe_sysctrl_regs.h"
>  #include "xe_device.h"
> @@ -19,6 +22,7 @@
>  #include "xe_sysctrl_mailbox.h"
>  #include "xe_sysctrl_mailbox_types.h"
>  #include "xe_sysctrl_types.h"
> +#include "xe_wa.h"
>  
>  /**
>   * DOC: System Controller (sysctrl)
> @@ -37,6 +41,9 @@
>  #define XE_SYSCTRL_APP_RESP_BOOTED		BIT(1)
>  #define XE_SYSCTRL_APP_RESP_INITIALIZED	BIT(2)
>  
> +/* Status flags reported in xe_sysctrl_media_defeature_resp.flags */
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER	0x2
> +
>  /*
>   * Known System Controller application identifiers, keyed by firmware
>   * application ID.
> @@ -103,6 +110,7 @@ int xe_sysctrl_init(struct xe_device *xe)
>  
>  	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
>  	INIT_WORK(&sc->work, xe_sysctrl_work);
> +	sc->has_media_feature_disable = true;
>  
>  	return devm_add_action_or_reset(xe->drm.dev, sysctrl_fini, xe);
>  }
> @@ -249,3 +257,246 @@ int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version)
>  
>  	return 0;
>  }
> +
> +static int sysctrl_media_defeature(struct xe_device *xe, u8 feature)
> +{
> +	struct xe_sysctrl_media_defeature_req req = { .feature = feature };
> +	struct xe_sysctrl_media_defeature_resp resp = {};
> +	struct xe_sysctrl_mailbox_command cmd = {};
> +	size_t out_len = 0;
> +	int ret;
> +
> +	xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_RUNTIME,
> +				  XE_SYSCTRL_CMD_MEDIA_DEFEATURE,
> +				  &req, sizeof(req), &resp, sizeof(resp));
> +
> +	ret = xe_sysctrl_send_command(&xe->sc, &cmd, &out_len);
> +	if (ret)
> +		return ret;
> +
> +	if (out_len != sizeof(resp)) {
> +		xe_err(xe, "sysctrl: unexpected media defeature response length %zu (expected %zu)\n",
> +		       out_len, sizeof(resp));
> +		return -EPROTO;
> +	}
> +
> +	if (resp.flags & XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER) {
> +		xe_err(xe, "sysctrl: media defeature 0x%02x rejected as invalid\n",
> +		       feature);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Check whether the device can use ATS.  The PF's ATS Enable bit is not used,
> + * since a VF can enable ATS later (it only inherits the PF's STU) and VFs
> + * cannot reach the System Controller to defeature it themselves.
> + */
> +static bool sysctrl_ats_capable(struct xe_device *xe)
> +{
> +	return pci_find_ext_capability(to_pci_dev(xe->drm.dev), PCI_EXT_CAP_ID_ATS);
> +}
> +
> +/* Send the media defeature command, logging any failure */
> +static int sysctrl_media_defeature_send(struct xe_device *xe, u8 feature)
> +{
> +	int ret;
> +
> +	ret = sysctrl_media_defeature(xe, feature);
> +	if (ret)
> +		xe_err(xe, "sysctrl: failed to defeature media (0x%02x): %pe\n",
> +		       feature, ERR_PTR(ret));
> +	else
> +		xe_dbg(xe, "sysctrl: media defeature 0x%02x done\n", feature);
> +
> +	return ret;
> +}
> +
> +/* Whether this platform needs the media defeature workaround at all */
> +static bool sysctrl_media_defeature_needed(struct xe_device *xe)
> +{
> +	return XE_DEVICE_WA(xe, 22023247043) &&
> +	       xe->info.has_soc_remapper_sysctrl &&
> +	       xe->info.has_sysctrl &&
> +	       xe->sc.has_media_feature_disable;
> +}
> +
> +/**
> + * xe_sysctrl_media_resume() - Restore the media defeature after power loss or reset
> + * @xe: xe device instance
> + *
> + * The media address translation defeature does not survive a power loss, so
> + * it must be requested again on resume from D3cold or system suspend whenever
> + * media is in use and the device is ATS capable.
> + *
> + * When media is not in use, the media defeature sent at probe is requested
> + * again on every resume and PCI reset.
> + *
> + * Return: 0 on success, error code on failure
> + */
> +int xe_sysctrl_media_resume(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return 0;
> +
> +	if (!xe_device_media_allowed(xe)) {
> +		/*
> +		 * Media disable is only lost on a secondary bus reset, so this
> +		 * is not strictly needed on every resume.  It is cheap though,
> +		 * and avoids depending on which reset or power transition the
> +		 * device went through.  Failure only costs power, so don't
> +		 * fail the resume over it.
> +		 */
> +		sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!xe->info.media_verx100 || !sysctrl_ats_capable(xe))
> +		return 0;
> +
> +	return sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +/*
> + * Drop media from the device, leaving it as if media had not been allowed.
> + * Only safe during probe, before the media GT is fully brought up.  The
> + * dma_mask_size cap applied for media is left in place, which is harmless
> + * since it is only more restrictive than needed.
> + */
> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed = false;
> +	xe->info.media_verx100 = 0;
> +	xe->info.media_name = "none";
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt = NULL;
> +		xe->info.gt_count--;
> +	}
> +}
> +
> +/*
> + * Media disable survives a driver unbind, so bring media back up on teardown.
> + * Otherwise a later probe that allows media, for example after changing
> + * gt_types_allowed, would find it still disabled.
> + *
> + * There is no plain re-enable request, but requesting the address translation
> + * defeature brings media back up, with address translation disabled.  That is
> + * what a probe with media allowed requests anyway, so it is safe to leave in
> + * place.  This is best effort since the device may be wedged; a failure is
> + * logged and teardown continues.
> + */
> +static void sysctrl_media_restore(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	if (xe_device_media_allowed(xe))
> +		return;
> +
> +	/*
> +	 * The remapper window might get torn down during PCI error recovery,
> +	 * so point it back at the mailbox first.
> +	 */
> +	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
> +
> +	sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +static void sysctrl_media_fini(void *arg)
> +{
> +	sysctrl_media_restore(arg);
> +}
> +
> +/**
> + * xe_sysctrl_media_shutdown() - Undo the media defeature on device shutdown
> + * @xe: xe device instance
> + *
> + * Shutdown does not run devm actions, so undo the media defeature here too,
> + * for a kexec kernel that may want to use media.
> + */
> +void xe_sysctrl_media_shutdown(struct xe_device *xe)
> +{
> +	sysctrl_media_restore(xe);
> +}
> +
> +/**
> + * xe_sysctrl_media_probe() - Configure media with the System Controller at probe
> + * @xe: xe device instance
> + *
> + * The driver and the System Controller must agree on the media configuration
> + * before media is used.  When media is in use and the device is ATS capable,
> + * address translation for media is not supported and must be defeatured.  This
> + * is done even if the PF has not enabled ATS, since its VFs may enable it
> + * later.  When media has been disabled, either by default or via the
> + * gt_types_allowed configfs attribute, media itself is defeatured so it does
> + * not consume power, and is re-enabled on driver teardown.
> + *
> + * Media cannot be used while the System Controller does not know how it is
> + * configured, so if address translation cannot be defeatured, media is
> + * defeatured and dropped instead and probe continues without it.  If that
> + * fails too, the System Controller is assumed not to support these requests
> + * and none are sent again.
> + *
> + * This is restricted to platforms that need this workaround and must be called
> + * before the media GT is fully initialized, so that media can still be dropped.
> + */
> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed = xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	/*
> +	 * The media GMD_ID is not read when media is not allowed, so
> +	 * media_verx100 only tells whether media is fused off when it is.
> +	 */
> +	if (media_allowed && !xe->info.media_verx100)
> +		return;
> +
> +	if (media_allowed) {
> +		/*
> +		 * If ATS is supported, even if it isn't enabled, always send the ATS disable
> +		 * request to the system controller since the VF might try enabling while the
> +		 * PF leaves ATS disabled.
> +		 */
> +		if (!sysctrl_ats_capable(xe))
> +			return;
> +
> +		if (!sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE)) {
> +			xe_dbg(xe, "sysctrl: media address translation defeatured\n");
> +			return;
> +		}
> +	}
> +
> +	/*
> +	 * Media disable survives a driver unbind, so only request it once the
> +	 * restore is in place.  On any failure, continue without sending media
> +	 * requests again.
> +	 */
> +	ret = devm_add_action(xe->drm.dev, sysctrl_media_fini, xe);
> +	if (ret) {
> +		xe_err(xe, "sysctrl: failed to register media restore: %pe\n",
> +		       ERR_PTR(ret));
> +		xe->sc.has_media_feature_disable = false;
> +	} else if (sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE)) {
> +		xe->sc.has_media_feature_disable = false;
> +	} else {
> +		xe_dbg(xe, "sysctrl: media defeatured\n");
> +	}
> +
> +	if (media_allowed) {
> +		sysctrl_media_drop(xe);
> +		xe_err(xe, "sysctrl: media configuration failed, continuing without media\n");
> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..65ed28dc77cb 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -18,6 +18,9 @@ static inline struct xe_device *sc_to_xe(struct xe_sysctrl *sc)
>  
>  void xe_sysctrl_event(struct xe_sysctrl *sc);
>  int xe_sysctrl_init(struct xe_device *xe);
> +void xe_sysctrl_media_probe(struct xe_device *xe);
> +int xe_sysctrl_media_resume(struct xe_device *xe);
> +void xe_sysctrl_media_shutdown(struct xe_device *xe);
>  void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
>  void xe_sysctrl_pm_resume(struct xe_device *xe);
>  bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> index 50b1d9abaf1f..78a2499bcda6 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> @@ -15,11 +15,13 @@
>   *
>   * @XE_SYSCTRL_GROUP_GFSP: GFSP group
>   * @XE_SYSCTRL_GROUP_DIAG: Diag group
> + * @XE_SYSCTRL_GROUP_RUNTIME: Runtime group
>   * @XE_SYSCTRL_GROUP_CORE: Core group
>   */
>  enum xe_sysctrl_group {
>  	XE_SYSCTRL_GROUP_GFSP			= 0x01,
>  	XE_SYSCTRL_GROUP_DIAG			= 0x02,
> +	XE_SYSCTRL_GROUP_RUNTIME		= 0x31,
>  	XE_SYSCTRL_GROUP_CORE			= 0xFF,
>  };
>  
> @@ -96,6 +98,39 @@ struct xe_sysctrl_diag_ras_err_inj_req {
>  	u32 params;
>  } __packed;
>  
> +/**
> + * enum xe_sysctrl_runtime_cmd - Commands supported by Runtime group
> + *
> + * @XE_SYSCTRL_CMD_MEDIA_DEFEATURE: Disable feature in media
> + */
> +enum xe_sysctrl_runtime_cmd {
> +	XE_SYSCTRL_CMD_MEDIA_DEFEATURE		= 0x11,
> +};
> +
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE	0x01
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE	0x02
> +
> +/**
> + * struct xe_sysctrl_media_defeature_req - Media defeature request
> + *
> + * @feature: Media feature to defeature, one of
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE or
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE
> + */
> +struct xe_sysctrl_media_defeature_req {
> +	u8 feature;
> +} __packed;
> +
> +/**
> + * struct xe_sysctrl_media_defeature_resp - Media defeature response
> + *
> + * @flags: Firmware status flags, 0x2 (INVALID_PARAMETER) if @feature in the
> + *	request was not recognized
> + */
> +struct xe_sysctrl_media_defeature_resp {
> +	u32 flags;
> +} __packed;
> +
>  /**
>   * struct xe_sysctrl_app_status_req - Get application status request
>   *
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_types.h b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> index 605bdc62e0bf..1b44308b18b7 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> @@ -75,6 +75,12 @@ struct xe_sysctrl {
>  	/** @event_lock: Mutex protecting pending events */
>  	struct mutex event_lock;
>  
> +	/**
> +	 * @has_media_feature_disable: The System Controller accepts media
> +	 * defeature requests. Cleared only if they all fail at probe.
> +	 */
> +	bool has_media_feature_disable;
> +
>  	/** @debugfs: Debugfs entries */
>  	struct {
>  		/** @debugfs.root: Root debugfs directory */
> -- 
> 2.43.0
> 

