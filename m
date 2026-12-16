Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56D25606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AzD4g2BQ
Received: by kanga.kvack.org (Postfix)
	id 114BF6B05D8; Wed, 16 Dec 2026 14:11:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0ED326B05D9; Wed, 16 Dec 2026 14:11:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF6EC6B05DA; Wed, 16 Dec 2026 14:11:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D1B536B05D8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:11:25 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AA336C0814
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:11:24 +0000 (UTC)
X-FDA: 85550789688.05.D83FF4B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3724A1C0004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:11:21 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=AzD4g2BQ;
	spf=pass (imf20.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797448282;
	b=m6dsuOzI763mI/0Bltw9Ed7ThNMON1mUSc2msHvLz9am7cwJLzTpUoCKY2OOgEEKZgkCc8
	TB9XiEZ0gJrKBHf0C8ihN8r3bPJnMgFhbeiw9iTDMV5LE8jYCdflGCsaEQ0IMoho3oytnD
	nliu25bc/+Nd60umyhOiHrXYjxh+yTw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797448282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xb/W7OoiEj8Xtwcm3mFJz/kzepCs5uE6eEEOETqgLiE=;
	b=BjxXur3LHbEWM54TyyEjrthfL5Dzpy/xtUpuf+2k4Pp//LtulWG1/h28TxvpX3EpUsYbnk
	3+y2VUGkrx9ESxBVDEvFU0h9dFdHRqDI2ulbW7LSQF7tsJ0Ha1mi/dHyM5hq74bP2RRQ0X
	7/9p14l0uLKTB3wR48Wi3TtKJr+xE4g=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=AzD4g2BQ;
	spf=pass (imf20.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797448282; x=1828984282;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Xb/W7OoiEj8Xtwcm3mFJz/kzepCs5uE6eEEOETqgLiE=;
  b=AzD4g2BQ2Pu6kCQDbxJgi0bNt1RacVtv69LQXmx6/JOaodg2y69ldqd/
   s7ZUw9gBztpnYBZGpVnY7ZLePmCTUBWZJzETJ1cygBQnphGyqUglSS3cW
   +dUcANIT+qsXZ+/S1weK9S6SeNR3Uq5jK/mojY7Rd11fo3mTAOkTEl5N0
   C7/8sRKHQ5U3NJjcnDkgtITbbxBB/11DHBXwbiXm/8P0QQ8hmz/Dy1Gsg
   pm7xdVwK9Uljc5uR0Q7It1PBbY5GKzHl3Xna/CY9GpO0nYEHJJhm/10ZL
   WpvCajezhX9rXRWrjF280+ainK6798NWjSM417aLp+SirPqs0sVwKmtZ8
   w==;
X-CSE-ConnectionGUID: 0GYEfIgPTJyNoRi1mz43PA==
X-CSE-MsgGUID: eBDLZT3gT4CqOB3Y6UKPhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6438157"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6438157"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 11:11:20 -0800
X-CSE-ConnectionGUID: zaG2MQkAQzmprKpCQAZP5w==
X-CSE-MsgGUID: WgmFVn8VTAeMhN2tFNLMvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17360757"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.110.75]) ([10.125.110.75])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 11:11:18 -0800
Message-ID: <84a73278-1e56-40cd-8351-fb9db245778e@intel.com>
Date: Wed, 16 Dec 2026 11:11:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>,
 linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
 <20261216185959.GB4979@nvidia.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261216185959.GB4979@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3724A1C0004
X-Stat-Signature: fqqgiap5znaz74kcp5omq3f1kr5oneqm
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797448281-870832
X-HE-Meta: U2FsdGVkX1/tMS05v99wAdMAKhvUKujcK6w9+u5kSnzviftyD+Fypo+c4SpXtABDre35U8TjOqrpTaYoU6ykfIviL9a5ECKEna/NOKWaIhTwBJ6LF3Xr1NgTD3zmDhd1REuxZdziz6ypxdRqAAHLKHJqzf0u7A82EZ6+l/rzB5Bki9wUkAdlfRGp2yufR9tJXkR/lEq7wnPq522+yBoKRTGYKsUVKDh/bxQtxZp6/xcbRv3Lsyd046HSDqssLjKAW4lwZMNJmkNbcWE7KtgIC65Lc4XejYKuAvpbgS7gyy0qmYDUwWZtUAPYWG7lnxL0uQKP70vKiW3m4aPwaKGh64mZYzmn2ohU9XLN8K1RwOKyrY/hg9CbIotASTeZq+I3Y2PL+1K+FLk2rRQZgNCVdSe0QpX7xDzeBsecQz0Atf1lAlZWClD2FzW4UMgWhuoQVsrSQ8WtL5zWDsCyqp3jOXbdXH1ov6bG4eSi6Yv3AaNWz7nsh8faXqYFwPVHweD8uHO72eN2hp7uSEqYWDgfRCGQFnSdYLVmS+AKtuPAtAIwwbhSjy6dxRHF2IC+8L1UFXVx+d7JBgugYJx9UI+8CIx2lDjUvXNeygOKDNPZ4IAvwSR/dpSyNcTBeDXskkijSF9AATk9A+axhioRMEmfeozfY9jl2fqhhukG71191ja2QjHCwowUoPKsUWu/k3BXh+3IhExxPCZ42qPw/dCZZHWIXu5+e/qKgqtrvYt6E/u7teaLNmTWCv9az+vAe/JuBZJZdDsxm4MF+upnJ3jJv3TSpkUMPdHyEErDPfjyTmJ3hKFY6I0dllgofWaVKlB4MomiKdHxrA7M3fB2Hro/FOD/WPc4I4iOzOJlGMgqTPjmqw5Fw3H94mj5zDIgxxalFlJd38/rFUE6FQFMfCM1J10GXUt4ZLM59uIn5xRkJRqDEqxtTDo4NuWfSe4+hMdLjuNwe1bHOC5gp+VDn4Y
 34INUuPJ
 ZnI885kC8brm7SMLFPOtmbpHpCenJDXXZH0ZZgvrnSeIelKFFv14E/MBg9LgpUVBGVcrP3m9TB/W9LXLTLpX27vIj1JJfLvAVrVk8hN1z/6qM/kulIYwuV12oLbHxZ7dgbTVYVY+CyjgAmosJRbQ/yCg07LamCGwetlz8K0QiHehQLHGDOV4czIImZ0gvTCNLmx5C+5FzkLnN7/vVTl4bO5pKZciE7TMKOmoxkNIv/eH8Ng3sYzlHiBZtq3eZPPNakDFoyHeBVQw3E7DSITUdDRC6SkNLZD1IqtBFlHFZ5D3Phvu9B8EvrAaunwYYQGRIw8YAYWe/HyjLQnmaqNiw6VEtpmSlUblyBrb6XIgPSQAD8/1d71mI3EddnERY+fhXRcabVNhsYil1zbxOoRV9ycitQkWZB7ddbOfTyYkauAw0Bdg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 10:59, Jason Gunthorpe wrote:
>> Aneesh, something is wrong here. I think it's because this series is too
>> big and trying to do too many things at once. It's at v12 and on its way
>> to v120.
> I think you should try to implement an allocator API and come with
> *simple* conversions in one series to consume it. It can be
> ineffecient with extra memzeroing.

I just want to double down on this point. I'm a million percent in
agreement with Jason on this.

