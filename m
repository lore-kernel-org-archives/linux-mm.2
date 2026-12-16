Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F005B606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nT+Q1mYv
Received: by kanga.kvack.org (Postfix)
	id 1101E6B05B1; Wed, 16 Dec 2026 11:33:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E78F6B05B6; Wed, 16 Dec 2026 11:33:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3EC96B05B7; Wed, 16 Dec 2026 11:33:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8F3D96B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:33:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1037E160A95
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:33:48 +0000 (UTC)
X-FDA: 85550392536.25.74CD929
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf12.hostedemail.com (Postfix) with ESMTP id E24FB40016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:33:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=nT+Q1mYv;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438826;
	b=y6H8PKFcB5kca3XU+yRJAvqMdEWFhlk3UIF+7noEp8yOa/gWdqduROWik1MKpZ65IqpUV9
	MQTMDntSl9vt83ltAxY/J/qFsUmJ135vxBvNhexzfK/445sxwWBYFm8P1tq14jWe+hRBqn
	2A+hg+8EE2Zb66J1FeTWSvVwvEetowQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hfpl9vokE688LV1ck74nmIVKyL5XF51vyaIdSZJ4vgA=;
	b=R8mUkL7PGp2VsHgb0r4sX3Pceq5XdQEA4YV91i5yNDfnnKHDbFM50GhTY48pcke1RmiclU
	r1mxyhAvRDgNfLEoncaKxl2n9qMLuHJDHkqfps4Hq4N3sNBTP/bKa56RHwh1je9chRt0K/
	YHz0rdukLut2EeaWKETLZV9XyHymnNM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=nT+Q1mYv;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf12.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797438825; x=1828974825;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Hfpl9vokE688LV1ck74nmIVKyL5XF51vyaIdSZJ4vgA=;
  b=nT+Q1mYvjD2SyCOQWW29R79QPePuGk8i//oWAogwOi/U/9fVicPCmuT3
   BQvwbhJJj5IMxTVgoN9ohCVUXwvWHfzrTCeix99Y2VDQUgBZ042jrqY7G
   1k2c0I7hTGO65ZPRiDCAyoBrlcPAcc2p5LnFtBP1P2eYiqF6UWzEsC14E
   OT1hYnB7atzjbcSf9Ivau/sQXUVroL1vd7dSVMz8sicIddS66KpIrAftI
   RUFjW94FliA0+u54rx2bjNrlbMPK7xyJfazY2yyIHRE0T/TL1yKcyNdB2
   /cWDQyPrAt19k2TW8Qlwuzakiq1YmSnjJtRO57cYbBcyVJiPC5jRm7CjD
   A==;
X-CSE-ConnectionGUID: K+p20b8IQRCTOwQNP0QmLA==
X-CSE-MsgGUID: 1ZAXM7xHSzaBKkztMgVeQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6557217"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6557217"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:33:43 -0800
X-CSE-ConnectionGUID: UAcnJqAHQ7enwFPtNg/zBQ==
X-CSE-MsgGUID: DR6K9GaKRPyurguNecBnGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17906068"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.110.75]) ([10.125.110.75])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:33:39 -0800
Message-ID: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Date: Wed, 16 Dec 2026 08:33:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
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
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <yq5aecbhk4hk.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E24FB40016
X-Stat-Signature: 1b46c1k8ujcyxom1fdhdzm1hfkxe9x3c
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797438824-854549
X-HE-Meta: U2FsdGVkX18bk2JUxMPHIn6Hgk/FWB1aAXie8hTll0eX8rCZZWCjQSJAuSu/X5aRoaOJI7sb2lZY4FqJORofGRlRbqIm+SYUgPVMuH4+iliFCI8A9ljPP4b8O0v8fZ6v2Oobb8FK3VC4HEZk10dKH9wrUOX8fSnR22ZNX9eGHIwFMm/12yDJL37Gjo7RT7qBQxlrdEA3AyB/RjBY8LmD3jMC6IVe+NcGAlz780Y9xLLLrNw9JiKP9OKaZyYGizkkmz38T7UNgWFZg63evpKSeX9g7ASyRUGU0EZAlfxolTpmXF6GkL/Qi5jD73Kv5nZl9U0B9To37LW6CxeAV4WI1ThLB67jUNa2dcHk6+EKkSAT6B4VO+BKxChWo19iSABwk+uAS8vbODOg4NZesju1i/U7VQMl9oFv8KTHAejvVUpHpq3sQnrCcJZySPZGTUE/gHP5tE9cAL/uMVlIh3izdSwzW4XEUr/YeGtLAo5vgzOEGsQ9sr0EmIEi53D1fmdnIFCNgGu2OSYMSPpSChEspKAlnJK2kYC7qGI6vR00fgzsqJ+AYZCYU8Y77yRYD/DYopWNRPnwD6vC4Y/OoGlFOdH4VM3tMY9eqCSS1P9RSghVJBfz9BqcseL03Q74ReEWwkkTo9tY9ub8zPRFEBth99r5QcEoKHLyQLeIA/+VSV9yrADxptfbzdOQjQRu3g5+YKF2nS1Q55iJyS4gNEd4QqQrQILiYRc5IZHHMzwrYCnYDTD2rQOsFeXcOp2O+3Osos/ESrQJ+7r1TU1M2Rsc+dTj9DQyzX2eVaa+SdU/wjPjoDPsSlF5uC2G3ZCWpHM5zKy0gOnvXmv5m7byIEpHZFa8h/53w0+hYbfBPiCr1yu+3BkyYfufwcgshAYoKaMKAy0xfYvvZxPMeded8Fd8wD7fV+nAPLpvCyzf4J+xz5aXOMtkOT0f+V6G/rTpY3GCPOkxTjVF8Yk+J0J0pIZ
 j79uPbbu
 j3lIaZ6k/qZckMKmZsdIrqr9gQ+4LAKXi4GJAD/td47As5tLTJ2G2LMfDC7tLnAcHOr/n0xV3R1r8VIcKVcluyo0X1NxhXpcW4CuK9e8NIQBuKKlyfFZcAat5m/jTQ597ZgiOu7CBomJ0hjWh8kM8MPDXAmHysjzzvhGJGZdqnX1L2XE1e3xv9p3P/sarMzH3mgsFYFLygvubytHKSLHTy1hGW/SFV6dWf3dSSwjl8AaBzwNO3lLK3tNhyTc6LBh0AGusPkxhlf6baMdx2fMEYvK0eLbRflhY5Wyzx1ly81MjJgkOwsnQ569jjJDZ9TljSH7DA7RD0sXSR3GTfiuc3o4z2gnfG+sX3sq66EQcBlmr7/7TX/ishO92t1lWW6yTtoOUZMCKbPT5wBlzgGaoFG1oinAJrUw8VoE8Shv8Dc12MLw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 00:35, Aneesh Kumar K.V wrote:
> Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
> zeroing guarantee and using that for CoCo private-to-shared conversion?

Aneesh, something is wrong here. I think it's because this series is too
big and trying to do too many things at once. It's at v12 and on its way
to v120.

This zeroing stuff should be its own series.

When you do that, it would be nice to have a single, coherent list of
all the implementations you're trying to cover plus their required and
desired zeroing rules.

I do agree with Boris that the current implementation seems to conflate
the memory allocation *user* need for memory zeroing with the platform need.

Also, I suspect this is trying to prematurely optimize things that don't
particularly need optimization. In the TDX world, for instance,
converting a page is a really heavy-duty operation. It's
slooooooooooooow. If the page was cleared twice, nobody would notice or
care.

A _simple_ implementation might be to do the pKVM-required behavior
(clear before convert) universally. It wouldn't be optimized for things
like TDX, but TDX also wouldn't even notice.

