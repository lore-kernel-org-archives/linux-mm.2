Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6EC8606A6A6
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rS5xUOqL
Received: by kanga.kvack.org (Postfix)
	id 91E596B05B5; Fri, 18 Dec 2026 11:47:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F5E66B05B6; Fri, 18 Dec 2026 11:47:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80C5E6B05B7; Fri, 18 Dec 2026 11:47:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5379D6B05B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:47:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BE5DE1205E3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:31 +0000 (UTC)
X-FDA: 85557684702.15.A33149E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id 82CD6140011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rS5xUOqL;
	spf=pass (imf23.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797612450;
	b=OjddTipwQ4xkd7C7nE2tJZ/GZtoZ7ov1anY+qLR6QhYUyhnPmRxqrf/3ZtIlEJBfh3vJVf
	fRM5fyGmeU0YnsJHf1ALy7p5OC50mhT8q1R6KC2BLVYFuYSvO8GjHcxMJ117fzGmhl2HrM
	g5O8oKVUMaCYjNz5fFcq7oi4aJqD/hM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8tc4+7SyEao1zpv4SeJhT2+qsndy5bf6BiOrk6hAfJA=;
	b=UmLpE0T1pdOx0p6DIRd9ZCMmbX0nmf8SPUl0pne9Gf02nsdG1Tzcm2fX+zuxUZhNa1ZQ2z
	LUZfuVzWOsYsINpScGPbO9VVmVTD0gaXV1W9+f+u0hh6JvGYGMKh/8HHzFr8R3WYv7krNz
	7zO9Evf23Opk58FvAa6F0vq4/zBUulY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=rS5xUOqL;
	spf=pass (imf23.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A515D1476;
	Fri, 18 Dec 2026 08:47:25 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 22DF33F86F;
	Fri, 18 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612448; bh=F8LmJ2s4MMdO/GIvQYeo6uCAcpfu3y3ABTo4lg8vG1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rS5xUOqLb4JmlpzN1kA2pgkntt5dneGzFhDKE/plbr1OF+SQaRaenA8tWdXLJjdk3
	 2BWl4ndcTm3DNLogrO8uFvVBgLhf8LD224Q7wSIS2+0bVaWdP8Q7/TLEz44fm6dncv
	 q9IMuRyvvAaA7kq7NHiOCr+hXu5cdTsLYdCq2liw=
Date: Fri, 18 Dec 2026 16:47:20 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Jason Gunthorpe <jgg@nvidia.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <ayVjmAWKF-Bcgvnz@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 82CD6140011
X-Stat-Signature: 9b6u9abxebqxot7yxa8jy7tifw7roasc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797612449-90585
X-HE-Meta: U2FsdGVkX1/ONRfJH03UKmYGsgTfYGpR8S/yLB/nUX3BTP9QHRo/NdXKzH+sne386dZqBkBoivsEdN/hNioysEjJZhEmJtoEzquf63A0GzTbDau22gxW7s+7QZysV9xm7nXSAHCkapvwQMmGAMtLUUq2yd/TRP86m0IVdcZ30t543osk2pZ5o4y1XMoUryxRuML5tlFylJqom02D22GywJe5Rm8s+B1c89kPO2loaTpQA6chdHffQqTiaV6froirHycn0Gi76fFtolUGFhP88ufmg/ALffcEAmeVONulS3GOAbDxZg6xejUZxkjfzvil1M2Cp/j3VKrtHu/sBZF3UGmFQvimqMWucDDnBxQI0AVB0KgFi7XPxTZ9WIyFUuI9l1ZSLUwVo888pSR35NtIEkpcPHCmLx4T+sRKXXxayNqNxWeD+0W6Y+bBS/+/pH99nAr/16HUkVMmZM//4fChi+GdhuE4RdVAKlvZK2mS3pCq6a9AhgmBW2J4QS0BEOigZLKpTHYCNWPGurFGUX0jP5EVF6i8WGVb/7sPoNh8E5nEpEncRFtIScG//zlCWOHZVg4gTlk3d+lOY24qNsFYnZcogb24O8pHw8KH/VXmmN+vKE2KMb7sXjwG2AJ6E1gWNj6fqrq0vEHGz+3/8YD5LXT/+x3b+RQ77VdQ2cy0nD9qrd2VM7mieeCBXwtvny/yivmTpGTN09NOsl/wzRPJI/rUVWSDhSh0Vvr5X908lUCIq8rzL+JRAwVyhu0EZtNqDuNfMuWrp7b0QNnIKMg4y6unrR8gNp4Vky/BB86dyAtfhdYYiSTCDO9YpxzuDfvqwBQfNoN47inf2kyZQ7hQNcLBG6mMmE26ipesmgmNgL3JAkOKX3BDKwBTeTMGKxvomHTTwlTuGPwc8O2mrmwUECJU2zSQLq5QM7J8QeaRot+tK4ZmmlmTjvcqVogRK6zIFhFaLg8VZ2bljMYbZs8
 4evoCog5
 5LPTxmQIMr/Wddht3ToVZ+qtLYnd062pWjNTzIxGleac2+pavkAr7KUSO4wZo8hT8n0di1zKx1jcfs3n2Xclbo7El+//iY8/8MYIjNerdkdgWSwr6hLptCgGkfnmLaWt7bVQ3OvOg/MfE7IjMKpYqdxCBxkht8D6tiIWjJICAzgNSw4UEg81TnHuWJtI66PghPO2dp8yhIM3Pzh4qdJTIyyFkcOtaClHVgsmIUW+uYI2hCNqlnJVFKvuZnTYbl2gVsU2YvH1d7E+2qcNweyrGChNRfe1DHMaKSbDwQzBWWNCCiLcd+3myDw1HcubilOklbCNcAQD1Ve7KrkVLtSEo1EN+B/v0SyzBVDKhTXdEX96AyzIkbbOulBIyThpyGDOj3BAX8VrMuKxdr3mIDCOnOXflgKyJlxZB/1FLw6j3Vc8v4D9QRJ0ShDABTV9Wz0L7V+1jvKtGEHhAKPmQUtFGT4XizsBu1Lb1Ie0TpGEvbCrn4NXBnGW/ubhPJhb2bJHDCHQ4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> Borislav Petkov <bp@alien8.de> writes:
> > On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
> >> I meant the CoCo firmware stack. As you can see from the existing x86
> >> callers that need zeroed memory, they do memset() after a
> >> private-to-shared conversion because the conversion can modify the
> >> contents.
> >
> > What CoCo firmware stack and what does that have to do with zeroed memory?
> 
> By “CoCo firmware stack”, I meant the entity that assists with the
> private-to-shared conversion. The connection to zeroing is that the
> contents seen through the shared mapping need not match what the guest
> wrote through the private mapping. I guess for both SEV-SNP and TDX, if
> the allocator needs to return zero-filled memory, we need an explicit
> memset() after conversion to shared, right? Clearing the private page
> before conversion doesn't guarantee that the resulting shared mapping
> contains zeros.

Correct, we can't guarantee it universally. The approach here was to
ensure this happens in the arch backend but I agree with the others that
it overcomplicates the series with a premature optimisation.

> BTW, I am reworking the series to leave set_memory_decrypted() unchanged
> and split the series into two parts:
> 
> 1. Add the shared-memory allocator and convert its direct users,
>    including ITS and dma-buf. Zeroing follows __GFP_ZERO.
> 
> 2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
>    pool allocation sizes, and sharing-granule alignment.
> 
> Optimizing away multiple clears can be handled in a future series.

Indeed. I think the split goes in the right direction.

As you already mentioned, on pKVM and s390, sharing preserves the
contents, so the memory must be cleared before the host can access it.
These should, however, be fixed separately as per your patch 4 for s390
and Fuad's pKVM (which needs cache maintenance as well):

https://lore.kernel.org/r/20261116110549.1863653-1-fuad.tabba@linux.dev/

Current callers can't rely on __GFP_ZERO for this anyway. DMA direct
masks the flag before sharing, so we already expose stale data to the
host on pKVM and s390.

With those fixes in place, the allocator does not need to pass
__GFP_ZERO to alloc_pages() when memory encryption is active. It can
mask the flag and clear the shared mapping after the conversion as per
Boris' email.

If we want to optimise the double clearing later, a backend can tell the
allocator whether sharing preserves the zeros. But that's for another
series.

-- 
Catalin

