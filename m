Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA5DF606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBqT4J41
Received: by kanga.kvack.org (Postfix)
	id ED1276B05B1; Sun, 13 Dec 2026 13:31:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5B5C6B05B2; Sun, 13 Dec 2026 13:31:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D226A6B05B3; Sun, 13 Dec 2026 13:31:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 654186B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:31:06 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DE3C71C4229
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:31:05 +0000 (UTC)
X-FDA: 85539801690.28.E14AF49
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf07.hostedemail.com (Postfix) with ESMTP id BDCB040015
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:31:03 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=XBqT4J41;
	spf=pass (imf07.hostedemail.com: domain of suzuki.poulose@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=suzuki.poulose@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797186664;
	b=SZ2KTxX9hLm7UkKI2YaCSk8x1sMRVcYnBQbKfw5gzPkzJ4VePx1roShHAItsYKFtoXIoXV
	R2GMMEw5v0TiygHarUnRUG/ZyCgUH/MSGLCrvS8le7oZssbERZCYzy/Bxv4lYHEO8PfvQG
	lwYQVjvMDaW8mmfZ/b1rAWMkc114xJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797186664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8HycYvpLtrLW3Om0pWghaIBpGwhihmBpG2j4aoNIuiI=;
	b=IHJvbpy5pHICagPh6/G0TZDfmSIQpzD6eIgWPKCVldjwkfdjNAHG158DDwYhiOsmL+/Rmr
	qq5APTExiB3OifTEjUkKrnCsxh5HQJhSyvxUVJEv9p0k6M5x0mA7jPkR6vFr/BBtVEt12J
	wImrJD4x3Jxjxc8DoNba/oTV4x7B5g0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=XBqT4J41;
	spf=pass (imf07.hostedemail.com: domain of suzuki.poulose@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=suzuki.poulose@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CAEFB143D;
	Sun, 13 Dec 2026 10:30:59 -0800 (PST)
Received: from [192.168.1.148] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2C9FE3F628;
	Sun, 13 Dec 2026 10:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797186662; bh=FgvK1MARFJHuwAhrAwGIbEh4kUui7t48Su+xQYFfX+4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XBqT4J41o3A9N9s9w+eUk5T1UEWr68MrFHv7e7AvcZQwn3y8hojX1sJm8xyGJA551
	 Y+ANcJnbGgSwQ2iDGckVrBuIeJv2uwaaalDIcNupQeN53B10Drfpyduf1Kq6L7b/cz
	 3Xu2epSJ/xYHm8u22WVr9A5xbwBjD3UIKSHElEm0=
Message-ID: <80a46aba-0883-4115-8feb-d31280416653@arm.com>
Date: Sun, 13 Dec 2026 18:30:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: Borislav Petkov <bp@alien8.de>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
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
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: BDCB040015
X-Rspamd-Server: rspam03
X-Stat-Signature: ffwbsgwogntumksxsm6nndprip5jt89c
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797186663-174628
X-HE-Meta: U2FsdGVkX18TvSUnoZvd+35w5NtP+UsFwqLlfL8faoQGzaiO7QoUyQQpRoJZAiUxIl6258Cj2gPLUxw/5bQJZHT1enJeZgS8DRiFay++jKRcSo27UONSafnOqmzlMAc996E+wqf4SC03TAJFNJ+3PgvRG6bcev09slEUZOWvis2e3HAT/eHKYASI85uoysC//ZDRriQ9rWU4gINIay7M5n7MUtRxflssPJ/mKHOMTo2AxV3yYDuJ87f+u01LY2Db6SOzqryQO3N7WBzk79Mn/QVb0S2EA2LnEz0/lwjU9PVuE4OmY9VLwobURo06sSONL2k5Kz0iMuVEhVV9zsDYVBn2qOA0/vlzNu3TBKHbgmTTE3lc2e3pSCJdc2hQNjYR+dMB4fNlgaXEPgXHOVBbZgDLuhanSw3KcV3NxHVhEajeKyD0IVfj3VV+BRyB/9kQpjR59jyXW2BL0wjvnttzkNd8CTmn0dEUMiR/yi6pmGNV1Eu/TYrE2gXcesyOzrnRR0os5n2LjTvFo2OFjuXozueTJFUa53YwrA/Qu7Ny76hK2i7vYKHl1WCHiAus1CQsJGwOeal8f2W9GUyAoX7xXYFLeFuIxU8o0N4Vq3/nXE52rRCEs/2JfGJIeAplMGoEmlWaSILs2Irx891VInTYs7DwEKnBQaHWjRgsNxnvXhajZz1RZkPOY1gft+f2cfnI08Uls0qzRg4ai14nf8+GL2lfER4V/BwWmEetM7bgFNn2KzSIgCV6qdLk866rLnhJoA9N4ZlomTJ6PqIS3CFEDmmxAaex8SNVKZcmapStRO0ikenqaIK9gWclkZ7ZvL5uHP/A2rPkCgJdg+PLMkxgZYwfFuzDE2bQ3l2zLngDNcctntyjtNRRfanoAsst672X0vtAxztW9U0X3+GfUc/MtKRKMa/NEwfnSTxzfm4thUH4/ZEhWtMItumhEfstMXKKM20dJArWzlgQiN1Dm1G
 ORoPwpcK
 oN5JBbrrwsbr9qyaDjrjDeJjCDlnimDBHinntIHbmD9Om71PW1Rrixq3otJ9JhWg+hHGJhGsLeZ+hqT75a0qlM9ivMsUYIarfSXaN/t9+ML/+L7E6sgMBOs/JRN1CQ19kYtIKHcbrtohxaC3Ia6yGNkAKekzhw90NE8c2NeGEI3fM+QXT9DDCGqp+jNdMBxwyMvqLXiWJ4Fwln7lWLgiUiAavg0nBfg3QeseAkSEjC6I/zad30eE2kYy5iG4qk0svrW2YfA6SZHc6L1UsvJakVk/KU7iTB2PXXdbbYxR5Lv6B4pVjAhKvUWS2le9h2URNGU6qGvKZFQa64WF5Nm5C8P2DvzalUgSexfCNDAiPqn03AN3XW3EMd/fraSGp27dP9HiMvS1PzKMP8iQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Borislav,

On 13/12/2026 06:40, Borislav Petkov wrote:
> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
> 
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
> 
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.

Agreed, unnecessarily penalising valid users is not good.

> 
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...

But doesn't he summarise the discussions in those threads as

"The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].
"

And the threads are for your reference, right ? Do you have a user of
the API that requires it to be preserved ? If so, please could you point 
? For reference, pKVM may have a similar requirement, but was decided 
that it may be added later. So, it is not that it will not be added,
but it will be added as the user comes along.

Suzuki

> So NAK.

> 


