Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E46DA606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOpuxc0L
Received: by kanga.kvack.org (Postfix)
	id BE7796B05B5; Tue,  1 Dec 2026 06:03:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B987C6B05B6; Tue,  1 Dec 2026 06:03:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FCB6B05B8; Tue,  1 Dec 2026 06:03:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6DFCC6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:03:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C7F2A120E18
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:03:32 +0000 (UTC)
X-FDA: 85495128264.03.CE43BA3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0C5FA40010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:03:30 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cOpuxc0L;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796123011;
	b=aRvltjSQnCIC0/dRycHnvctjhH08RVyGjpN97nSdcbOJSvcwViMM5eYwKdQVyTMlZRnffC
	bQLqbyLtlKP7Kd9t7g1AlkPequ2/Bn3jC9Pnx3nFMleffdNKlnSZRUX3iSS13O/N4ESezY
	MZJJOJUKKkL/1QDxVtwyFIVmm6tblV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796123011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BoQGjkskiBnnfpzvqPfu8CQQxmDT+kOGakS2OHAKMeg=;
	b=61dEOfFZ7vYrxU7NEK5NPVc/zpR2GXUeMbXYVsJin3z6f87t6RZsohhLZhq6tnBFqmb2hL
	OfU1smPBboBRcI/7F5U5qVJrPKk9EiBljOCn7+A9Sg7NGoVO9eXeMSSbTW9wqrLeqna5d5
	gjYHfj7sC/k5FuVTwWDYvf/CzRJQMjk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cOpuxc0L;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88B7B61D8B;
	Tue,  1 Dec 2026 11:03:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643651F00897;
	Tue,  1 Dec 2026 11:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123010;
	bh=BoQGjkskiBnnfpzvqPfu8CQQxmDT+kOGakS2OHAKMeg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cOpuxc0LSsIP3MDgJ+yZk8rqDtBlAehv2J2U7HaeGd/tpR+6eOrnHue/r5QxNFV3k
	 6FY0UDpTSDph+8wlgkt09V0xeG7H+M2F2Btuoyz5BaAvUAFe4o7Zi3n0F4wpqJcS33
	 RDhRxbm4nrrZVyTXgQAcfD28CvFVXdqUIMn+tFcJKI0AIFLh6esYTN3xhoobgMaJJi
	 yh58px1aiID82O1KDd3bMryQjZ8JreR7pJ/nTLAYqo9GsGa7FsKuhoH11UEql2l3j4
	 9HT0bKdb2XNxg2dgfvL7GUBVhHwkEHd9TCl1MV+172LuYLwmVQfVpPc280OC31k3Nl
	 8PL7lG2Ew38QA==
Message-ID: <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
Date: Tue, 1 Dec 2026 12:03:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
To: Shivank Garg <shivankg@amd.com>, Andrew Morton
 <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joanne Koong <joannelkoong@gmail.com>
Cc: Karim Manaouil <kmanaouil.dev@gmail.com>,
 Frank van der Linden <fvdl@google.com>, Kinsey Ho <kinseyho@google.com>,
 Wei Xu <weixugc@google.com>, Bharata B Rao <bharata@amd.com>,
 David Rientjes <rientjes@google.com>, Dev Jain <dev.jain@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Miaohe Lin <linmiaohe@huawei.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0C5FA40010
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: aoki3m85y9gpxz1eigxeuwfgf8u19z31
X-HE-Tag: 1796123010-477939
X-HE-Meta: U2FsdGVkX19GB6A5ee0WOuN3wgtjqQ/63dQcBgNazL/IqeR8uYJ9tfN4mBjpGpib5Kyi1B2HH+AQetUgh0+Y235uBg0gD+B4eJbhcc9ZbrV1WrNOQZQ04rPUhoJEAOWCICd0sJ4eWD8fbupCtCRUlIGwWADbcGp0AlXvXKn5WYpHoq1DsrcOj+87nq4X3VVx+41bqpjGIEZ5ZVZQBX+k96KFi3QR8FPHqlmswLzce9DF4mZoP6xgDsd2XLwYLajNE54E+0r1rqdVXhRYST2JGqagyMMiSqLXU6m9meji5/Pvqd32VzaqlzsRJ/7Oer3gi6ZNgvYg2KYCaN8jMIA2XQArMT30C+O3El17V/bkP4UrU9QLPzNDpCiUTsHqpLYsWS73H8aSjyiiWgZjE+bdlKnJpnJKqFZlA+AGJv2rw8dGq0PcKQUPwZckJHmqC0MtHkXpiCsU4nkzC2aZ9GuVIkm/xgOHyzMRrLGZwV8JjXw6vOKbIMg+by5i/7QuIzU7krTHLriIgu8qn+MI/TJxwrnwkEaOLu2yXZiyzyEvC+A2a85sFOauX4XBYaIsuMWpUNAKxvdmi2x4fAs4LZttWS2xm+G18gHqNnnSIEdAHanQ5ANYpn42bG0/8B/b0VC6sPDB8mQEeai7XfkhReQqlEIBKPLnj82KlRiWeJdN0TyJO7gFhlIw2JTEkdGyLKXEfonXhDvJbzDjntO7hHcTm3QtywQf/oJajWOKwqm1lwe6xSpUQkxwHhzQefFwb1c4oSU8yXebbMzD5LnX9fLFKRGxJ77ZYx527pOWrEA/snR7XcrytA81/IdodGbQBNrUFFaMfNDlfTuZg2OXO1yAt+gpPkGXvi53OvROXUZmc5hFjjo60twYaTmuPLobGnwMlisMDl0H1NTKUPTHV3+bY3VsPCVvFoNN8VOpLHz2OodDrmqf4Ze6n/a/jZFKBUy54zjes6iUfAEsHSUVq+v
 BxpMCqOz
 5Yo7X0tdGcXrJFgZdN7b8idjB7Nq9zpYZ2RcR9NbtLtTnE+vlirE4rt+lPirc/qfE/LNgu+3KM7rjnZvkDIAv6p4rPJoBGeKwq3AN3ExTvHvmOYZNnxZsyAcjw04XKtxqYQZoyCtV32+u4rSfyImszXAWVUHoQ7vs5xLHu7HgoiplsKn6gSCwWTtll2nayarHSwSPRKn3YxJsmQzN/gM0G6GSuqeAQ2qNoBMdJwGLrmb06ItTMz9hd04sTb4RkFUP+79buQs6tS1N39AVLfo5LLoxoPQtubYyrPlrXTtzXLgR8szdvn5vuQpO70UqttWKPRYnnzlKHjaRC3/2NfvfNL4NiEzJ4sl9K+eOja56WfK9FGuPuBQY7n3OiV8ObBOjFA21I7zUgMiXoyvlA93xwb6fS4TpQfyOIu8u1sK1ktwAVXZC6Z7SIYS5XN35pqeDEAAxAcnzg7LbE01OaMEJ5+o1wSZN7G95WkdiS6ZY7svSMnelRuyJjZvnT1tpgGkc6Reuqsel0exHOGZvjVeINX+3yVtzAd6Vx39jcN7fv+Q7CS97hox8uQeSH+dVtuqsIbhUhbjxGpyiSfbc4tr87hgRytrtl3bSKI+QjwuAG83xSkh0MxJTHeLskqfQMyGV8Btz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 10:53, Shivank Garg wrote:
> try_to_migrate_one() interleaves hugetlb special handling through the
> regular PTE/PMD migration path with folio_test_hugetlb() checks
> scattered across the walk. Simplify this by moving hugetlb handling
> into its own rmap_one callback, try_to_migrate_hugetlb_one().
> 
> Few minor changes:
> - Since hugetlb uses separate counters, update_hiwater_rss() is not
> needed for hugetlb path. Also, use huge_pte_dirty instead of pte_dirty
> - No PVMW_SYNC flag is needed for hugetlb
> - hugetlb folio has single mapping per VMA, so no loop is needed.
> - Convert VM_BUG_ON to VM_WARN_ON_ONCE and not use irrelevant WARN check.
> 
> Signed-off-by: Shivank Garg <shivankg@amd.com>
> ---
>  mm/rmap.c | 251 +++++++++++++++++++++++++++++++++++---------------------------
>  1 file changed, 144 insertions(+), 107 deletions(-)
> 
> diff --git a/mm/rmap.c b/mm/rmap.c
> index 304581856d67..fe87df06fa06 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2553,6 +2553,138 @@ static pte_t make_migration_pte(struct page *page, pte_t pteval,
>  	return swp_pte;
>  }
>  
> +/*
> + * Replace the hugetlb page table mapping for folio with migration entries.
> + *
> + * @arg: enum ttu_flags will be passed to this argument.
> + */
> +static bool try_to_migrate_hugetlb_one(struct folio *folio,
> +		struct vm_area_struct *vma, unsigned long address, void *arg)
> +{
> +	const unsigned long hsz = huge_page_size(hstate_vma(vma));
> +	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, address, 0);
> +	enum ttu_flags flags = (enum ttu_flags)(long)arg;
> +	bool anon_exclusive, writable, ret = true;
> +	bool anon = folio_test_anon(folio);
> +	struct mm_struct *mm = vma->vm_mm;
> +	struct mmu_notifier_range range;
> +	unsigned long pfn;
> +	struct page *page;
> +	pte_t pteval;
> +
> +	range.end = vma_address_end(&pvmw);
> +	mmu_notifier_range_init(&range, MMU_NOTIFY_CLEAR, 0, vma->vm_mm,
> +				address, range.end);
> +	/* If sharing is possible, start and end will be adjusted accordingly. */
> +	adjust_range_if_pmd_sharing_possible(vma, &range.start, &range.end);
> +	mmu_notifier_invalidate_range_start(&range);
> +
> +	/* There is only a single mapping in a VMA. */
> +	if (!page_vma_mapped_walk(&pvmw))
> +		goto range_end;
> +
> +	address = pvmw.address;
> +	pteval = huge_ptep_get(mm, address, pvmw.pte);
> +	if (likely(pte_present(pteval)))
> +		pfn = pte_pfn(pteval);
> +	else
> +		pfn = softleaf_to_pfn(softleaf_from_pte(pteval));

Do we have such a case for hugetlb?


> +
> +	page = folio_page(folio, pfn - folio_pfn(folio));

How can we ever not be at the head page.


Likely, most of this sould be very similar to what we have in
try_to_unmap_poisoned_hugetlb_one().


Which raises the question if we can unify some stuff there instead? It's *a lot*
of code duplication.

Just need to teach try_to_unmap_poisoned_hugetlb_one() to insert migration
entries when asked.

Sounds reasonable?


-- 
Cheers,

David

