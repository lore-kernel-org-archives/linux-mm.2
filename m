Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6DD8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxhsWIrt
Received: by kanga.kvack.org (Postfix)
	id DC9656B05B2; Thu, 17 Dec 2026 09:34:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA0796B05BF; Thu, 17 Dec 2026 09:34:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDEA36B05C3; Thu, 17 Dec 2026 09:34:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9CA806B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:34:22 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 03AC01201BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:34:21 +0000 (UTC)
X-FDA: 85553720364.15.1B7C995
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 549AE140018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:34:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VxhsWIrt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797518060;
	b=qFO5Zkz5/w9/SwjFUabiPUkUlsPz01zw3tb/OGi5nEmRqZCHMxrUnk36Laansz6Na7qNX0
	0h3idhSINDs6PjFDeqiCidrwdzzeHiVNujwLpGvn8nO3OhDlPwOJY7N/H/waM+a0EXX354
	T0BgaCBwmG/EdMLM8xlxCh1H9I/sKac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797518060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d6AGwfHz0ryvr2OpKTR46rFmXIwy1/VsM3h7WkFpKbs=;
	b=us1s9weezFhsTtrovxMd/8XYB88yitji58fOAaEhNyqm7PqxDxW/XdKMazXOjyFf9lBCkE
	6R/5vlYkqJmxiWLLmCvxqPDk0S5EnMMrH2XojiEFJbeDGWV6T4h7Rg70zvEANEpEGQ3GGA
	8QiwumKXYhSzfVdu9isOEUHtxf8zeFY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VxhsWIrt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CAAC3612A5;
	Thu, 17 Dec 2026 14:34:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41961F00936;
	Thu, 17 Dec 2026 14:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518059;
	bh=d6AGwfHz0ryvr2OpKTR46rFmXIwy1/VsM3h7WkFpKbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VxhsWIrtjg5j7W1wbwv6n9LXmZVJ0Mbsz54bF5F622FViVY07xGpx3jybDmdgPW8z
	 vjRwfvxofcLLpizlKk/rUf8g4viplYh+6ygpEwvvbYa5XkSEslL2PqLKmyn9ZEvqWf
	 02n4WqhKstPrAvxfLYllaga3qNJlprGqwbLy4Urw1Hcn1GNzNLiY6pCNGnNp8KyoP6
	 D5GcH8rh1mqMgVXDV9RlNru2Fy7IMlFw1UFfN3eTJzlklw9mNcqoOJ66gFJlCW0xSp
	 +t8L52evSVCBZ+XfuMtM967+jpeBIxSYfCmF39EQ/kJXtR60fXgcjsFakKGs8iWCtT
	 uBsVBYsNNvOXw==
Date: Thu, 17 Dec 2026 16:34:05 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Dave Airlie <airlied@redhat.com>,
	Ackerley Tng <ackerleytng@google.com>,
	dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org, iommu@lists.linux.dev,
	linux-mm@kvack.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>,
	Luca Boccassi <luca.boccassi@gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Message-ID: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
 <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
X-Stat-Signature: q4f13yh8bb14onctkps7s5gn66fykckp
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 549AE140018
X-HE-Tag: 1797518060-932604
X-HE-Meta: U2FsdGVkX1/iLqf499bi0AmWs+kgEi821TUGJQh+MhEXF7XHeb3rIb7yEzFvdWhcKKkfXtF1dvcVCc0WEWw8DIumOGRHMJq918DL/uq8QHvTmoTGafaWb4a6XwjwtWHJw/+jBM4jjg51V+dm9oHiIHDQZvNDsm9uN9Dr/IDju15g29DfrdSXiyFBrxm5hPZ8X+eJTOTrcyt0pyGRtF6G1frQZugtm01d3BQSoSsBLefosDkXxjqhhIz01AF5nuwbc750e/zJssdMIx4H1OsOQ6u5d24O0/k7zzOLlTfSffNF7Wh6NJA8vXAWoAJ7VRNt/7VcViqC6KIhHEi4INXml4oaX9bgIraRWrF/GHk6qk8S/j1SnxF789+BNaOtRqtcYU40H20cvqHlGJBPycmyQZ5POciPzW9ArasislzcpRqm1F5PGMB8TzXx+kGlGfjKBC1h0tImuHZEkroYBOX9mQVKPwGp+01YbHthT3Is0S20MAl3ZBCrfTkmOwhxwr+hZCeWVBiK9VLsHnGrWlFj0DWLo2fLL4+bpD9vjnjdnDP3AH0H3tUnb+BP9Hn1CtWjRrW1ZOBaTE3lRFNT4LbYH6OH8D0gfVsSuCb8x0ATCZ68J7wTZ/Ef/vf4elr4Ai+gp6lgmT40NjXH8YKDeq2cYRdvcJiWRvD8CwYGtl8xq9iMwPQbvaV+HTCt7UVGmI52WnJ8VPpWUms2umWwgfsYckf9aJ+UEiXNEEZN6MDqBN5uhKDMF9jeoVCEUmwVcgPW3KfLeI4wCVh1j4rKfYE7FfUPdULprFjQhbPmVO08T9qsjV6aXV2s2ra5WY2mJeSRB2sZU5Koif8XgUJle8ibBmvmvtRtDjlah9j7EvvraVFkGz1B+5bkEwhQ2fsS493tGA4F1STDp6dyz/J+PDHpxCHNEQvixPzaPV84rPcitRK+hh8zBvsLbM2A4YRO2T9eosENIY16oMGKVq7qLMH
 d2UBCkmF
 aybgQl0WEWAvxyOlB4U51eYbj5/XeF1Vp0Hmrs0JtSrEHPVny95YvRo5yzMe6IBatqyK0i5lP2IT1/qnfy2pLaQMmLtFwgMQITSbi1G3Lyt91RSkjCdmgit2/UA+Rz4xpcfM6VRg6YrsL4xP3QZQdzkgSvkEsBg95D1rBPJh7WcjQvNTSQI4NDHcKYd8pFNSPXSJVB8lt7lPx6ZRhymvje0Ue6wFrhXMFZCiMAO9s6zXZPtfqFS+vqDE3ETkIVQcg2h9PzVKxoYov9ManOq9oDKW0TIFFIIHOocaK6dK9rXLIeL0MRwpscXsHF9bepCKfRV16S7yh00XgEDtyBa0HrOCgd8BpgHQDcEaW+PM/ZihxJnn+ZZ5ycGDDcGkUZkprPB4u7RqlZOwMF77acXb4feXqNVoZJg6Vtrkz+PoraGe1fL3dP625x6MBqTX7AokuwZf4DEFUaW7csk9KRJGRVETqxhS/jo55RGkvvb2lbtr6mOwiuhWO/mvFysrsum0eOreoLAHa21Btw1tLhrZdXl0c4wrW7sZUXPKIUlcUekMOckHsqsriOLLoWGTYUcLootTbHOG0JWliA0U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
> On 12/17/26 09:36, Hongfu Li wrote:
> > 
> > 在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
> >> On 12/15/26 11:29, Hongfu Li wrote:
> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
> >>> devices, such as an mdev, has no such domain, so the first access can come
> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
> >>> worker.
> >>>
> >>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
> >>> reservation and folio charges resolve their target cgroups from
> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
> >>> process confined to a hugetlb or memory cgroup can then bypass
> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
> >>>
> >>> The series makes the folio charges use the mm that owns the mapping:
> >> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?
> > 
> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
> > case, and patch 2 handles the shmem memfd case.
> 
> Ah, I missed that piece, thanks.
> 
> > 
> >> Charging to the owner is just like what we do during ordinary GUP, right?
> > 
> > Yes, charging to the owner is what ordinary GUP/faults do: when a
> > fault or GUP faults in a page for an mm, the charge is resolved from that
> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
> > 
> > The memfd folios are populated without going through a VMA fault, so the
> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
> > memcg to the memcg of its owner for the shmem charge.
> 
> Ok, so the general idea of not charging the caller makes sense to me.
> 
> ... but passing in an MM to memfd_pin_folios for charging purposes? That looks a
> bit odd to me. Why not pass in a memcg?
> 
> But I also wonder: shouldn't we have a different mechanism to set/remember who
> the memcg of a memfd is?

It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
charge remains behind which is an issue for systemd's fdstore AFAIU.
Adding Luca as well.
 
> I have the faint recollection that this was raised before by Ackerley regarding
> guest_memfd. Let me CC him if he remembers what I have in mind.
> 
> -- 
> Cheers,
> 
> David

-- 
Sincerely yours,
Mike.

