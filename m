Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D4C9606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM5Ukexv
Received: by kanga.kvack.org (Postfix)
	id 82CBD6B05B5; Thu, 17 Dec 2026 01:50:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8037F6B05B6; Thu, 17 Dec 2026 01:50:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71A4D6B05B7; Thu, 17 Dec 2026 01:50:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4AEA86B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:50:40 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B79AA1401FC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:50:39 +0000 (UTC)
X-FDA: 85552551798.17.D4343ED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 075B0C0002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:50:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SM5Ukexv;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797490238;
	b=zPulTlFRieFxk5Y50u3inMHymLJ201SXPMTcvOVjH+oKSGAVZ/83un5sMmTxU893E+80dl
	iO5gCE6/Bw4+Gt3ERb4P+jgwHZxlbwiYPkP6u2mOTXFaXFlr+vkfVE0BBsy9EHbLo32ZCX
	fAHs24y2MuhSbrJmjSOdJrrF2pOQLnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
	b=E7TaODAfc9musTgjPP/a1CJLxm2PgJbNodneXdZCeRmFQprRU2H2ULMd1si6zShMu18OK0
	v+d1bxRG01e1v1b8pw/4vksX+/3rgwLqvP4M+rMwWV3WUEwTchTStckIQHDi9Jc6lYPH7p
	w/e8viLA/nY2ve1i1AaLJIuIQSMiWqU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SM5Ukexv;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7056402F5;
	Thu, 17 Dec 2026 06:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7941F00936;
	Thu, 17 Dec 2026 06:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490236;
	bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SM5UkexvV52ABcKDkpZLyH531b53Zgokw/Zx1eUZcTSaUxUctwIDLvrsSmwj7dXzV
	 GtwGHj8rB1RqhupX3vgDq7lvlS05SpM34cYI2PPEWDwF6NcoWCOJvPRooqFtfo09tN
	 e2kgj5TMfNZQKYSNFFvqc1N6jqiaTROImqL/3x0p6qKXDYpTvbosDCUDGct78DrusR
	 EQavonyrmsHI2MkVHcFnbw+YcitmQqus10jhjkzM4BXCCM3SSk/SgjFAsyhGptcslq
	 GLpUswy7cYLteEu4on9ynr0+lUz5zGOmblzvgN7qLX/vLXVBTxKgW+UT3Vd7L8leA7
	 muy81IfN4N6gQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
Date: Thu, 17 Dec 2026 12:20:20 +0530
Message-ID: <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: iwfxr367ciwiqftxa7jgu8cwpzr4szym
X-Rspam-User:
X-Rspamd-Queue-Id: 075B0C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797490237-582378
X-HE-Meta: U2FsdGVkX19bBuPI6hRMG3pHNjGzSOfWqzrcMczz3z0JVmdNitAIXpBsJbUR54sbeC8aR+HELEHQs7CdcEAmBsbvkB/BFnXxeE12XN+m0GvDXXpdt7w9QboyKBIxKl3siCEsq3W0txs2iqGOnkDny8Sa8bjtKxo7HMK2iCXXy9wvtfPb9WdXiZNZw19qL4goTcz+0g0HV2Bf3/0dof7qbksjuA38FmaBCS260mWFIXXji3ckTYCiaaKd5bY1tzr4aUJpALGIDZYaCesD7ymrlXPSZr7UEfsSKX4RwguR8fuVBkrRbfNizCjddAhd9pq/CQDQuwBXTIC60+xff/AUEheQoqF7jjDjse5EUEsjdOnV68mki2d7t0r6Ojha2fXlzWUvBOOsoXUVysD6TbxxbleA9HSqifKHfIaD311h7tdhJ2cmPCG4ljvH2b1Po2WBwM20dCU7Mzw+r5UtVMqOrEUPjpdIVOwwn4seMCvLLsgMf3/JMtSqTPTXLr/z29sy8hK8+N/QLGvwx1ELmUN0DZ2I7lM/6Km/BXJHB67wgoe+pcdODmLtJ9fgk6v7eNB0dcE9ymJV6HwGy5UPWmHZqIdjDDY5h6Bsd/mSFdXw4QrCGtVEE/zcCuZtxRLHEKqW8QESqqogHK7/NwQg0PRgAQogNJtY+lM2ZyeG1w1CSQmZ9fmn/WrEaOIz8EFPcgGj3IptPRNgK0MQ9LgKsp0RE6Y+Q6l0XS7Wl4W0lJ7bGAG8TESrV7wVo7DxxKhfzP6sN+G9G3TZUdE2gXdYeOyAXDWlTjSqTw/0a41sUupq8gXoDklBD3aWMaJExxGh5x1qKaoLQYG0mSEzrYkcUnW2Kd3PBm7X1K23Ek7Sv+OsBXggUDvFKUNf2v7KhrhGVtdzw0S2cCSLI0HocwhQswM/KMoJxozwjx5tHFurhnhk6HwqC99tubBNGAjAvCzsv6SSKHHCr6rgI96PahLv0AS
 f32XyjzJ
 uXDQ6rrzEDJM7aiYzSuiMr77aIlS1stj73P1DI00oJLzZHCmYNchHK6HGu8OjA46gfi4Lqzr27++sTIoY+E4U952LyMP4/k54RKv9YtVSpBHHFJpOpX3hzA2gxXq0zZxNpI+OvdyVtXoGE/BTeNPYtfAFXcWQ6huuhBtC/Asr4BoEz6mh0mw+TGqDVZK6Fc+D/8gFZfIIvNzKRJwDhgwuVC5qM9lxrxfLvbU9tHpBSRy80wYVDt/63d7bIEe8k4gNM896rDNffQ4tK+qyzwFJnVpd+4GzBYMaT+mbeCVv7blZE97ZjtON+jWyFf9/sRE9pvmsl7KEWcFULnFWCqGeoWp+A/TaBbgYzoyIbS6nZd+sFFScIXNrbOTanXIYaeRLXjEsxOEMaJ2CUlin0KZoiHbZ9uNVyJxJvAr153VRppLNw7YQ3bTE21v1NaGRlnr4yOKe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>> I meant the CoCo firmware stack. As you can see from the existing x86
>> callers that need zeroed memory, they do memset() after a
>> private-to-shared conversion because the conversion can modify the
>> contents.
>
> What CoCo firmware stack and what does that have to do with zeroed memory?
>

By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assists w=
ith the
private-to-shared conversion. The connection to zeroing is that the
contents seen through the shared mapping need not match what the guest
wrote through the private mapping. I guess for both SEV-SNP and TDX, if
the allocator needs to return zero-filled memory, we need an explicit
memset() after conversion to shared, right? Clearing the private page
before conversion doesn't guarantee that the resulting shared mapping
contains zeros.

BTW, I am reworking the series to leave set_memory_decrypted() unchanged
and split the series into two parts:

1. Add the shared-memory allocator and convert its direct users,
   including ITS and dma-buf. Zeroing follows __GFP_ZERO.

2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
   pool allocation sizes, and sharing-granule alignment.

Optimizing away multiple clears can be handled in a future series.

-aneesh

