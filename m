Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94FCD606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LIzo0S29
Received: by kanga.kvack.org (Postfix)
	id A7F796B05B2; Wed,  2 Dec 2026 17:20:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A56CB6B05B3; Wed,  2 Dec 2026 17:20:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96CF76B05B4; Wed,  2 Dec 2026 17:20:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6C1F26B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:20:04 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9B6A21204F3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:20:03 +0000 (UTC)
X-FDA: 85500461886.15.ED2AD8A
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	by imf03.hostedemail.com (Postfix) with ESMTP id BA3FC20011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:20:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=LIzo0S29;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796250001;
	b=Upc/jAhqwafb9ObpIaCgCrrtpsZN5lhfHH+LByBEh7gwxSHhF1DX5hMqryYpwW5I96S8ac
	ewv0hnZW3FVeH+y5afcn8emSwJnklAzLPjRxd7Gz/MujxGGMkWhgoGIKF59PxQYx7q2jGb
	JKBgIAnr5vegglIWE7PWNTWw3y1bIHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HLZfH++35wd1wino7vIjxZwd8d2KZQmYPipFQDtwh28=;
	b=KzkRITyvsxcoJYys3dK9RBg0y5ZbSMAUzZNRd2LiZHqZvG1QF3EWipiPHbAUQdbuBIodoh
	nxEk4k+CwNVj8GTmWnhwDFLUkHz8PNes98Or7pudwQ0PpGQJJeiQKxdQqtDsLvjdruwMe3
	+3uPsJ6O+1TqEMlgpfBOpdP0UIGGTS4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=LIzo0S29;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf03.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.12 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796250001; x=1827786001;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=HLZfH++35wd1wino7vIjxZwd8d2KZQmYPipFQDtwh28=;
  b=LIzo0S291k+cbQ1YKjNrJGxRb0mp7pz1bWvDL0YjXAyMbRFbgVELMb8K
   9Befo4ZKEQ/u8S3Kf3vLXJhiHbb5+c9S6wZPenQhzQFORQJYSNdKRoyar
   +tseVq0NuekOTJ8Zec/OAVH+Vy5vvNlLMmsPLUSP54SDf6ptGw0znPz0l
   6ZMdnYRoqP3j102xZvJyF0HmBw/JTJenIBjri7SejjPPL7gYf6zpZXFvV
   XoVuiy0cX0tItVcSRM1P942bjIoYwVpRDM+pKuTzq7NJO6AGHuasZQPJp
   1onRIfi9WT+eGQ3k54ut6nbZZ4NpNOajEluTFfVJ9pqaw+yCbHzbPYA3d
   Q==;
X-CSE-ConnectionGUID: qFoVar5QRY2tWEA4h5kE1g==
X-CSE-MsgGUID: /33rTcaaQumHuIEMjRG7QA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5106158"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5106158"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:19:59 -0800
X-CSE-ConnectionGUID: ZgXfOlV2RBSLrQ0AYyFfzQ==
X-CSE-MsgGUID: Nl5mgUbdR2ueK90ER09TvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13509392"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:19:58 -0800
Message-ID: <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
Date: Wed, 2 Dec 2026 14:19:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 sashiko-reviews@lists.linux.dev, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org, kvm@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <axCX__5GSm1nGo5t@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: BA3FC20011
X-Stat-Signature: jr4ffh5sx97a13j3akhsqs4dfmcd6fcy
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796250000-98892
X-HE-Meta: U2FsdGVkX1+ORU/w2yfYTwRDejaJjpVD/cGTk/44b4Jk+036y6J0BA9dHn1pC5hDuVURnvSOg90dtDG9++1KeonGUNj+iMKwDTp5vJK17kihRYbT+0sPej4nfV3wApcROUCXRKmVqLavHfvaFSzcGiQO0JKEw97Wi+M/mVYfQi2Ewk9W6bnMtQAWrHrBxjmzINtEb6go6x93CA5UaQyW6vCARBJlTq5XpMqvWaWnKKJZRmGdZjr5Lj4p4pk0UDyVnfeIgNZQ+M+a8Onz+acWNNQdbVK8hDG2wQjiW3MBri5kT44O0jA/CyCFYspH16PbdbsIckwfRK8CA0ZweKAcHjuegMK4w7LAw3rrNCJr2lV0lbgDolQxMhhANLcePbWrGQ/VDf6hIJOIvLrOWU4VxFZTcZf+WDPltTYJ1C3gjCbiKPT8eHoXt4Z6nHvyNYD66ibdV/92Go/n6NYva3H7mf5BoeQzekz6YCBiA7G9nYb/CedYFBvvIr/Ari29mBeCiq46C1NkOSc93/4LWCbUSMpgg0SB+k5o+yHv/Y+t4jwfrLjGWsdQIgofl+N8sohDadFZISs3/VWdeeX2OmfmMvwqZxqY3+6/kSPqWgXBF2L1P0mdZVID54rpd1jxkRS2kPu/ExEiFcs8tB+rUchIJ3RwJNfKSWctsM5nnJKJzNlbzTntEDXiIa5sBnh7i4McqaYLv3f0msGW4W4XEfz2FtvGGtK/emYrynQ5SvQudzzzlljL0YjcZFN9SwEuKU++hvTSECWOA9r1NWf9sGkN3A1RrvlzIbEahQmL9GywFxwyGGSPUoSbRd0J6DiH+5VXFJs8ZrBG9xq39WcZur5KLW3/5WCctEL5tFSvUaIeq2cONhRRe4fL92PItAUvAGHA+EvrTlwqpHXW6dWn+V6dvKRW376x9IC/3fIWgl7jSolI8hC5GgiY1JQmUskZFWCSi+cMH6xaVUMR+aSuY5e
 vlaodb2v
 CX6xeQLsFC/ZT9uERsRZt/VQXBZpL+tGa/oFpDuu6CTORbY/pXdv9QF7uHrtLp2NJY2Jtp4bSxzP05U2Qt6TV6BYTw74Vhzd14Q/GjVx4FHCUfKi5cMOpG4NFogWTC7K2JGhZIuNyZcBCSd/MvoATsMKFufxGk31troqTeCf2vxrDqjYDTWBAwjZ30vJ9t/5MvhzJCuFUCc0MCalfhLurdG+rvRanVr4gYVtfL2JDUtznSnrHOq4LADgv8W5muLXTeVQyS2FKCYqQfal9k67d8JPCgNI/czsKteYGl/oK/y88oq9Tl5BoLhOBB+qxBGWFipXgKCcMnZ9wAvygV2dQF/0VsPyTw+Hi0b8tdsqc5mHhgvlX5ZnSMFDmtCMTZYtYqeZBHBH0grZIZ2EzB88GKxj8lDsfOye1yBz5J/AML1NGPpQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:13, Yeoreum Yun wrote:
> Well, The problem is as we use direct_gbpages_enabled(), the
> nogbpages options can affect this situation where sashiko complains.

Sashiko is a tool. It spews irrelevant noise. Just like checkpatch.pl.

We humans need to be on the lookout for that noise, and filter it out.

Given that, I'll ask my question again: Does anyone *need* a fix for
this? Can't it just be ignored for the purposes of this set?

