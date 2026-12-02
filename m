Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90149606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n/W6zLWX
Received: by kanga.kvack.org (Postfix)
	id 577546B0615; Wed,  2 Dec 2026 10:06:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54ED76B0628; Wed,  2 Dec 2026 10:06:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43E036B063D; Wed,  2 Dec 2026 10:06:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2043A6B0615
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:06:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A9004C03A7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:06:55 +0000 (UTC)
X-FDA: 85499370390.15.01DA7F0
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf15.hostedemail.com (Postfix) with ESMTP id B41FAA0019
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:06:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="n/W6zLWX";
	spf=pass (imf15.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224013;
	b=57qzr3KplcSzw+F3aniuGpa0OhFFfPk69Uw4NyJwRLsBtHw4bcpgSyJ1B5LanUGaibOOBc
	yskTA/H4QqfpVEMxz5Kz6P0dyqU9bESuRoRo7ks8keVOs8UiHcS8jJSrAydhq3EkilU+/I
	kXqLUJQ6A5iOqptafrg6brWB4ElPf94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r3hd9mzSOW30nQaSEc1veQx9FnWAmg6LJviwhdSzUEM=;
	b=K1TYs2v3OvIATHgiSA9Y53kYsMxOaY6fYw+kdvyjYT3k7uYaFfnS/poTeL5vre+JgEbMeK
	hiLjDNrhl5KTWHVxBtPzqy79pMD6CYlccccP87RK5yUuBUgwYWcxx/snrfJHX1HMxo514u
	6tsFzNKrx3VRLQOi3hBYD+H8hv0swOY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="n/W6zLWX";
	spf=pass (imf15.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796224013; x=1827760013;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=r3hd9mzSOW30nQaSEc1veQx9FnWAmg6LJviwhdSzUEM=;
  b=n/W6zLWXpiehiZ4B+07TGm8MiwBPaSn6HE0G149C9GHGfZ2vf0EtSMSa
   W6YskJmE8syzwFHVCwD02HeSlGQNMIKwhWgYj0UIjyJALEs+yYsknopSL
   O6HUhap2oI0bv+K+PPZ9cACopJUXn6jyH2xYc2IE8zzaB7TOo7KHp5ZL0
   nxRYA3yMSSdKHs9Swi9SqP5jV6k5r8UyjznqBo/wn5Fv+Mn4nkA1L9lsu
   IFF82Q6cWTGhpVsegqQI7xBn9RhyUzEmmGt8fUhhLhqhAycLVN2Ie0Rp/
   41AyelvO+SLPZFpnoEnTiDFgJc9iOK6t91YBS1n4vimtitvO/9LTOox0g
   g==;
X-CSE-ConnectionGUID: Iu8gEptcRbqfR3cfgF6tgQ==
X-CSE-MsgGUID: sZ2aETQWSwS8fZTX+BDOYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5257162"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5257162"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:06:51 -0800
X-CSE-ConnectionGUID: kEdWp1CAQTiOhwaqvrQCCQ==
X-CSE-MsgGUID: VL7W0YKGQ5Olsdwi0eH2eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15302745"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.108.33]) ([10.125.108.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:06:46 -0800
Message-ID: <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
Date: Wed, 2 Dec 2026 07:06:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/23] coco: guest: Add a shared-granule allocator for
 host-shared memory
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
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
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B41FAA0019
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: xaatui1nowjofnw7y5waim4ntqath1jo
X-HE-Tag: 1796224012-840858
X-HE-Meta: U2FsdGVkX19kfHFgzJLJ2wLyJpe1Up2j0Rzpm45JJ+bvjrmjjlugB7S8wlddythTYDY7whaweiABxdrUasDXQT3wfNVlLQFz+Vyck7HxNYNDKHQAyXq/uVTmW0Z3/Zsg0iCBa3c34kAZPkEslqY14MjnRMrAfxHCJtApLM5AXFxbqRR7yVEnCnwKdCjFbzKrwfiduwLOB00rMBOYtj8nsU9PM2jZlSixmPAu9uVwZC3vBLvKyE40ljP3OGS1x/FRYl211z2d3WzO7weTqqcmWVuU8cmUF/uR3/lLWe7yxllCrX6PfmiKUIzFR7FpzMr2CMsvKQlRPqmbzDMuRv/8hBHlRzT1ujl1QKF7dNw68nKvtpYhGfnLF3chlAob/ifve8CUt1aSm2GahA/wK+XPq9dS2Xj372DECk8S3OW+t3DKL6NNcSXUbvxG8NkzbJKVGG2gPDk9+0Rgv9oIaKtI3kF4zz1pbiuRuGP0h87rx0dzu8vFdtqszg5YEJwDK2sgh/BKapmh1dczAyXq5l0urKc06mzWRgMQ/BZAsxnRny00efk9JWlP3vW2V+Smd20ac0nej6g5B4bBkKviE7KbrpMtb/VI/9/UEGCzyJPyz03YF+QDBmJL4u9rWd8Va+Xh7lI6X5OQ63kLCQNLHIqBZbydjCIDk+RoBYCnDDUJ+iN3gwC5QuG+gjvXtviVE1HIv7k8Nrro8nymYth2hLBTrmsKQEa5n5PM8dTw4VVJdfEayHRH1sNj18bRBZxP01JsvrTuGMfQY4MA9RpUL+CItiXxcClOJqBG8s2ih/aTyECW6EDqpglXt+LG00+f5PDH7vvZdixk0KMnNKmPPnYpKbrqsEJScOjqEClE4Sx3OtJ4lDS9GbZjXejYsdWoKOA6FZi4k5krOdYkNKyMyrmbj86lDLFf+P1qaJbIzZLV5NMn3uAiL0ouMH34vnRXg+8yn1jTOrgdYWs5oQPvg2c
 GM9H8Qrd
 vqjv/flZ0b0kMKT8tEVLo4gIo6Wnyen+sZ9opBzn250D5YJBwrbQFQ7s5fnQcCkHssdKm8Na8VsREOBWlLnNiNClfgNgcO2dTqXPyPGbEU+OUEbF9bd0u0QO/trgvvwSPrdBbSffJgoqy2pozgakobOGuWa5zfiDSYxudIS0vOJpSJTJNsweKUkIkCoNo3OR9EuX5X7svLoDrhKHbGO0Mm8680FBS3UM8NCd4MYIQNFHBA87MX4qARYgHSqGaaxwS/2X1YxzmtId/9EKbLzK8n+nxCW4uUVqJrO16fORTP0/n7H3rOtJJ5S8c9UjVWRrHEi4op29XspWmMCHKEPYm5Uz2mIvrMvF8vokYro/O+v7f6X7K3zUcDgRQg4qUmATtokOwu0s/gnGPmVthYwiYrsmqcRIzTp5eyWmvaS/lEQSRFh4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 01:54, Aneesh Kumar K.V (Arm) wrote:
> This series tightens the alignment requirements for buffers that are shared
> between confidential-computing guests and the host, and adds a common
> allocator for host-shared memory.

Thanks for splitting things out. So, serious question here: Have you,
Aneesh, the human, gone and looked through this series?

Because, I suspect that you want me, Dave, the human to go through
these.

There's already quite an asymmetry between submitter bandwidth and
reviewer bandwidth. If you're not looking at these, in detail, before
they go out the door but you expect me to do so, I'm not sure wor that
could possible work.

