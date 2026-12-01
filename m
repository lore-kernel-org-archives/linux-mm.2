Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C44E606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VsCbkZwN
Received: by kanga.kvack.org (Postfix)
	id 61F946B0611; Tue,  1 Dec 2026 11:18:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D08C6B0612; Tue,  1 Dec 2026 11:18:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 497F76B0614; Tue,  1 Dec 2026 11:18:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2692D6B0611
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:18:51 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AB927120F25
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:18:50 +0000 (UTC)
X-FDA: 85495922820.18.C7B5A81
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf15.hostedemail.com (Postfix) with ESMTP id B5A72A0006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:18:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=VsCbkZwN;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf15.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796141928;
	b=hEkKJSW1TtaYw9UyQmYGHk/EuvfD51BSGs1X145ojVuLZjmyp4b6lAtnpF2WYmo630A7Td
	J7Vb7wbI1zhZUaLMWWDoRtLyav3IrW6qcq84N/jYReEwHrHyfVCvTv8wTzzg9rvuWvK7M1
	bHT/5PmbdkG4qENFp5bc6He3PGmyUQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PTc1PSm8uSFGf843oaA98uvnA5THBsOyVGT7kf2yb5E=;
	b=7zoO6+k6ira/xK6+VAoBYIdqSLz076dGHuLU9AO6gj3BDlJGYu9H0MHZsAAb7P5w5OPWut
	jWIPi04QAFc/rBKRslxv5cI8Lzw5ME2WzR2REbZMnHWaKm/F9wcUKWICxa5w4Qb7CqM0e9
	x1fYLPs9eifkRhg4TjncR+XjMLV6wl0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=VsCbkZwN;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf15.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796141928; x=1827677928;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=PTc1PSm8uSFGf843oaA98uvnA5THBsOyVGT7kf2yb5E=;
  b=VsCbkZwNAjKiJ0TtDn+3oZJ8smaFvvbUl0xD7LQseTWi3WivTCI0wYKp
   xQ1CLDrsznRmOOIrNMubKY39JUcM9yJr1GyEd8AfYUvkKRbhOFlXSirpE
   xA4fy/2OSOTYKS+DhfRCbEIB3mq228hssEdomEtbvyb4/L2fRF3QqsVUr
   0pQwbqIc4zJ2rBirsv+If9ujKptztT+hA+6IORnrkTOwXYYAXI6W/63M+
   uOemMYLeXTa2LzmEBvyIEmbf3vCBf4DtnqS70pSoUW7b9A2ke7B1QlMn9
   B8b+kCiJnPVrYJz9LNv4GsDFjjk4nUs8lV3HSExm6smHv7u/dFtFauq8/
   w==;
X-CSE-ConnectionGUID: gonRJHWuSBeyyUYPUYBN0A==
X-CSE-MsgGUID: cCytVUWmRFiI3m4rxzkHFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4993030"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4993030"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:18:46 -0800
X-CSE-ConnectionGUID: B9uKl429SQiSsbgh781l/g==
X-CSE-MsgGUID: fFLKpv8AToiTdtoC6e9n0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15011171"
Received: from jjgreens-desk24.amr.corp.intel.com (HELO [10.125.111.28]) ([10.125.111.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:18:44 -0800
Message-ID: <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
Date: Tue, 1 Dec 2026 08:18:42 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory
 transitions
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Thomas Gleixner
 <tglx@kernel.org>, Will Deacon <will@kernel.org>,
 Russell King <linux@armlinux.org.uk>,
 Benjamin Gaignard <benjamin.gaignard@collabora.com>,
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>,
 Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, "K . Y . Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261116091137.94252-3-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B5A72A0006
X-Stat-Signature: coipuc9wc4z184s7tg63wifkjgk1ycmw
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796141927-339156
X-HE-Meta: U2FsdGVkX19zmQqqSbek2laC0AW5Ah8MzMRQ3OWqifJnWNwTaoqjz4qClznklkGX4LOerO6dPxKaxYLo5OxUlH1ufNkHU0qYxiHPVZ8W3q5RzKGU9905Tb/xGA8TOEdM9VlDjbkmO8Bvqn1emz4Rm5XnMniPoJdkG5QsdTV2S1g2RxtZoDq+mDV7pEwQ2mxRSljGlBRAkcv4SG0clwD0KxeY5ZpdJTnJAzuULVJmm4DV+6J7KIOja4RrTZAeAUPB4fBR/cjDRIu/AGkU2mdtGd6/QNP15Fk+uHLOFlFTWtDP1fnCIhuQ58/GPA4ah0aDlUEfxYGwB/g/Vi7sb44M1+Cr/NNp7RCRv6ZUAS2t3wJGjBEmLQTn9lVSNGHfOpKtAzI1YUDFUBBUVPJjFdmseaQQu0tXzF+W9Jymjg9HZuVH3wBnx+AHEy5NB30KlQ9lqZWB+CvA0Tx9rcPsY2W2rNDLeajpkCPh+rHoPOp8ursRzAO/dcdqxRVIjRtNLUeX7GW8sA88ysz7HNuWWKNbFMuYBbMb4qnW6CEIQnQgxHqb7m+y7YNAllm99AjnRjOX5fK99wxunPWSs+Mw9rFi+c9AksqpKFdxzHlWmcsGMV8BgugQrJHdukc0un9OzelfRTTYsKbijUnnM02///Byk+0+FJMPZQEvUbjg93oqO/q58KCKPNYkM4cJtgf686oH46hDEejlbQ3MAe1ydiWtJS0retQn64StvGxVLdvN059R2QNu/meKBFnOC0Xxed88UW9yfdGw3k3VXiE/7wuRQn3lK3a9cm5RE2ZXvaFpPE4X+yFMU/i9eba3xwNa9N753yyzsNKMpHv3Ggejh06Mo+mvg5rUpWCCe/0Ue8ODUIAU+LttTka5CNFGRWe9eg3fHZj4JV9MQ3GTCZDUrObSGyNJx8ey/Y+qxhFaN710RZb1F8p0R+L8lykajJo8RJ41yKuyeNoE3DjJtW/7o5W
 SdUoiUsr
 PhXtco7FpcP1tg62ghry4PCFQSOny/9ZWsJMvoWyMO+N+9HVqLPgAB4rek455T3H90aR+lrLK6lBRwe2wocnt/q5CimgcKliHhBZq08YEhpURFJK/iZvi1SXcVUjNdsonVuU3irghB6NiIJJRZNBivp1VJiOykvxRwT6kimcfiXTxpJrbyeJZaXZyMc8ySgUfo/pr+i1WTUBvyrF4c7R7XOSXXOibt99b07sVlGYAx00bnsuwOwYQqewdy1n5lnxbNeGeitiBQh2MpU8tNI0FhXfHpOgjHcWDxRQoXsLUMgOITM1OAWuPiMRdqaXDdaRhRjtrZMh307i3TEY+V2P7IvG0y48LJh7GD1sGerRJBCZNmUelz7sHejoMAc/LKo9wNR/wGA0aNBLu8IG5T+0yAG7Bf1i0qEBekJ1peA1PamLcNQ2ymHAoP8wI2tfli4LnaRrVH2Mea65pSYehNXC2ihud1+zyaPMDbZBlbnLkV7DiLejcT9A6uMYlNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/16/26 01:11, Aneesh Kumar K.V (Arm) wrote:
>  	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
> -		r = set_memory_decrypted((unsigned long) hvclock_mem,
> +		r = set_memory_decrypted((unsigned long)hvclock_mem,
>  					 1UL << order);

NAK on this specific patch.

Good idea, but this needs to be broken out to do fewer things at once.
The vga changes, for instance, are not explained anywhere.

