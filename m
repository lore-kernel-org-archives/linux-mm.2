Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 849BD606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOpSsusa
Received: by kanga.kvack.org (Postfix)
	id 538366B00EF; Fri,  4 Dec 2026 06:46:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E9266B05B2; Fri,  4 Dec 2026 06:46:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B0D36B05B3; Fri,  4 Dec 2026 06:46:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17CBE6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:46:33 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CC1838036B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:46:31 +0000 (UTC)
X-FDA: 85506122982.06.1A432D0
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf23.hostedemail.com (Postfix) with ESMTP id DC61714000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:46:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nOpSsusa;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384790;
	b=ZOqEFjcoKbCgMAL2OPgBWSBXAm4/JfuTP4LFRQg9X6nwt8T0u8s+LwKJxtuANuoS4N+P25
	+jlnFTMwqsz8z4lJOMBczpRx0by38IaNaDbHpK9bFj57/lx/HQQZlkuFy7QlFtuI1g0xHc
	wujmYEHWUBYJWblZJM5TcR/UCDHTgPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2tQysf2XxPTzJtyUKf3F27foeZ/Ih6noisPsRES+/2A=;
	b=RWCyZAwQLAqDxYjtH31Hzc/nroOWLAtRCpyhmJUc1Qv38TlTXBuxZYxE/YnthZC7btXu4h
	pA8ThJj5VNxXbOMA/5unku6AIeja7hYeRyhNXZ8RUjIAfAtBmzBe3/LiYbFOqsgKN26V0Q
	5DMFmTt7p+GqQVSDVlM0p2LgW/leyk0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nOpSsusa;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6699495e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384788; x=1796989588; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tQysf2XxPTzJtyUKf3F27foeZ/Ih6noisPsRES+/2A=;
        b=nOpSsusamX+KNTpYe8LtjwNZKlH4LRnsK7svI078O59NRDaUPSmAJCcB0VAvJ9JwaL
         nLW8StV7bwvthmABYDGl8himvbYTmLz/EoFBYobyN3ewN4GJ4Id4zbP34cak9PE2pjIE
         FJ76VMNuy850HO84yv60rWasyY4pR80t0I9dk5YznlPpiR0V71bJP3KqS58lQvwmJu9s
         JL8Zn1NsIiQm511wrD1o+JjwzOxv9WQ5XSop5KTazRs5eBiuGW65Wa+Rk6OO3ZGoUrKp
         /AHOCB0pQh7iG5Up9MjjZ/J5/SjK/lr+a36bDaCwXsPbweTPz7/Zp9WHWNfrQaKSVHq3
         L10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384788; x=1796989588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tQysf2XxPTzJtyUKf3F27foeZ/Ih6noisPsRES+/2A=;
        b=ezO28r1lrnVgOs3NikHXTzUAp7E+hr1nLX3e7Hb/Y2JdQ2UKjM7HXuXEdPM/rBG3z+
         AHspfI9ZDdo3Ogqe0KfhzHRIOdAS93LhxTiZ2pWLAsJ6mFPpQzMljLKFpph8pcaA71aO
         by8D6NWGAajNutiWMEVT6tThZiA/WrmcSEtzdMh/Gftu9oeN8yQgeIl7Cy0PaGS4yxO3
         O/BUw7R0bkfcEhKeupV01Fb2EM52lyAPFpWtgPZjCrWnWLFSDWmG/LQsULGm4pMh0rzu
         eywFnWACRsWBnweFV+9YONYx4qaJrSoCr2rf10DLXzIw//24CRgwLpfnh34IhrBOISZ6
         Cvpg==
X-Gm-Message-State: APuU4Z+iB9R/Wi2fhUHFpc3ODZDnV6JN/aR/XDHohTYssk8RduYShBmn
	JSBdgYvkxcuDiWidBokqiRdVR1TLyjNQ5w69OEd3fI7Qxp+cWZa8kmry
X-Gm-Gg: AZFdTZd0xhVoPGbQSUr2x3Kp5g2ceVSbfN92Pf7PDvlwFehhA8CRLWkhjEa1gUSocSA
	OX0oyrXPlbF6WkU5pq+UV5Bv/sNnK4iXC7bO1sAzNEV4XFvocwtKF8K+1FKc5tsUAPnNyl+9H2q
	STjnU/0gV6PoM73BZbBLc1f3u+RQDofiaH5UZABSJjvO0sSretnW5dpJxdoaBqGWFISm59jnmhj
	9lNWnbUO4DwkF3OYGuVBL0jpbfQNDK+drEhk3Sv36YH+7dmjj2c9CBbFYjEMc4zJcO5mDMZ/K23
	8qhIocM50wskSgrQ878vyPBDzZuzhvco9uE1pCmEpylgQSWypB0yrGNW7ZAIDwrklXMsIh6saxC
	xx1m58JmuB+9sATLX7baJ6W2oOtcZ1faVxRxwjmpdW9oPe8e78PhIDmtsHcvFroPjw2QxOQVS71
	cDe+KRtnVvblS3enhy1S9ys1HaaQqKp3QNONJdVeX36xfEObEpU7AbPhNq8c2KGAzb/yIL1I650
	WCE0A1iIGjfqR8fwl2fMIQhp6x/W/7ArjzocC9Q9qaEXwIebjJx8P7nF+gQaUaWkw6KIC+JlbDr
	VHspOm9pAqt8zdwGZTv12ERvt5hGS5nlEcP7xnS9wnOrjPKxwW4Z9P8=
X-Received: by 2002:a05:600c:4689:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bbeb8dd83emr32754765e9.21.1796384788259;
        Fri, 04 Dec 2026 03:46:28 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5122713f8f.29.2026.12.04.03.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:46:27 -0800 (PST)
Message-ID: <92969ab2-a74b-4a3e-b02c-69d822f7205f@gmail.com>
Date: Fri, 4 Dec 2026 12:46:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 30/35] mm/hugetlb: unshare PMDs of a split VMA if
 allocating its lock fails
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: DC61714000D
X-Rspamd-Server: rspam03
X-Stat-Signature: xa8hg387yphnaapgz5k9a3qnbeht9jay
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796384789-871898
X-HE-Meta: U2FsdGVkX19tfmjZ5bgCv4AzmEnz3vI7uyQHPpJ6oEzO8DBuAQRoZ10M4yTN3lIB7EfPB7L6Y1bNjCBhCtq9ofyChOKIM+twhvT0TMiYJyo05y2mlhfJTHbW3CcTqCBrzQlKDuAoem4kipAPWq5PQZKXIRnowcdhNodP4f6FcxNgaDwqMptK1AfJExOrnW3Q7hsFyvzlUVn7PtrfJfVStnM9zsklT5e5FHcDQqVwsBZBcPmtaYmWn6uGCdWXuClR6m+9oMMMW78UpdQOD7LonSz880LRFV0XcrYAFe2FXF9/XI4vr8w6k1zjjqEpB+f9dLv8pRbEU7ZCzUYSAeTtxquzqgK4AcbN1LWh6PNQ6BQKpTBv7zmpvWU1WUTPP1eoibT2yGENq4Z1NJCrpRYFwVVV+HvdQ6sEkeeDOkzO9usgmXAyz/81Y2UoTjhVgseZ2GE4Bs4oG0GnCAlTG15epvbuuRedn8E10LW6XofsKuJNBIgvQwJFNGVQEUQoHHP4pgEGjR4HN2ds2uLvA5GgDhF0Vnr1uVxbl41W21Gl6dub6kHsOmfLT2++AbrY1FKn45twGuw1QdR24/T3Zv2Gbi2+dnOiIVCX5NUWMiC+RXQxU07UrXblFsX5uNdVxEfqszVlDi5ax3bVD+DjNt8HYqLySL8Q6uoD3nex+7T7XHiulyYHWUhrKjgw22BCbuWw8wGjzpiGJZrJC6YGuFJjwc+HG/rn+IEMEppCyYFU5LENmQRhNxa1moP64cjYd9vyifIAGUUdBBxV7eVp5L/SPgGam+OmBdpxKuXixXfjluVmY2pRfi10JLwzIBQu6STPUij2IJWfmYsjRmqzWhjXxccAk/HQG4qDlRkhSUQu6/GDjaBJKBet78OE04X/RIb3+sjyCGA9F2p0p2FkJ6z1oKXFLb4JtE9ksN7SQoU8lmVaP+of+nSapQa+85LVHTlJbh0yaAzFmCKFEb59IUk
 YBIu8sHj
 +7+ELFIk1hvppgTp8inQOAV3C9twZIvQJ57FIMhXkFo4CmNUJ1rWTklFDB1e+kvEnjUyjjaX+GQVbB6ZwjbrObz075/4r69jf7xfK7MsXv/C9BsLZ9pkavr6w/0+AmPLQk++TvG4KRbmxZnc1Wx6QHXynumnjGi5OOrcWzSCEjBrGo9EzODMchuikQ0vE5txi+Pp7TQlQG5VTubPgy66CFcZudF2qSD2Rr4oqbnq4taYolgz5PZLDDeTttnO6s9cpdRztVSaBTL/4ofyj9agUDstvqGjmDg2c6LwaDz3R6trybSVLuambGSl3KJXaQIZYO/oCsulFOAhyj7UrjaJ2QBIAuu9sfrukA3X+RlIufk1c/mm9mTLi+H1nuCGqqP4WncaFi45g9mh3oKQHh81vmeIU36RsZNYDduoSJ8HXnEAnWG9p4LF7U5xfcJYg5ngzNr6PO3p9TIgcdqzAXycxWrqc32xVCENmf3PSGqTxDlA/MUic635MjLln5Cxm0uuAMC+Ss+OwYbdaaxiSirTNE7gyRSkMIAHlYddmFbXyiOyl9j8x0wqZiKEjmJwBnZVXdYwF0ouypb/BOtQ+qi/JI2I1l/9vDAuJG35r7W/DejY8bwmNY29AJrhKCfEBeFgowowEO5c/CCzFzvO+m9D/2JZN6fHu2xKgtGuFxsVCj9d6hfekrxiytC30U3spPH9yTfVxIVhUnjAlLYx8l6nhZ6On+UZs9Btrmzd6zOR36+qOA/7dwm21ThpyQvgN1WsgV76Fc/aSHiaLkwShAK/YnY4upw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> If we split a VMA that has shared PMD page tables mapped, and allocating
> the hugetlb VMA lock for the new VMA fails, a fault in the new VMA can
> race with a hole punch and access page tables that were already freed.
> 
> __split_vma() calls hugetlb_vm_op_open() for the new VMA, which
> allocates its hugetlb VMA lock in hugetlb_vma_lock_alloc(). If that
> allocation fails, the new VMA is left without a lock.
> 
> A VMA that has shared PMD page tables needs the hugetlb VMA lock, since
> the lock synchronizes huge_pmd_unshare() with concurrent page table
> walks, including faults.
> 
> want_pmd_share() and page_table_shareable() prevent new sharing without
> the lock, but a split leaves previously shared page tables in place for
> the new VMA, and hugetlb_vm_op_open() can't currently return an error if
> the allocation fails.
> 
> This can, for example, happen for an OOM victim. Then, nothing prevents
> a hole punch from unsharing the page table of the new VMA while a fault
> in the new VMA is still using it, and the last other sharer from freeing
> it:
> 
>     fault in the new VMA             hole punch, then munmap()
>     ====================             =========================
>     hugetlb_vma_lock_read()
>       no lock, does nothing
>     huge_pte_alloc()
>       pointer into shared table
>     folio_zero_user()
>                                      hugetlb_vma_trylock_write()
>                                        no lock, returns 1
>                                      huge_pmd_unshare(new VMA)
>                                        pud_clear()
>                                      last sharer frees the table
>     huge_pte_lock()
>     set_huge_pte_at()
> 
> Let's fix it by unsharing the PMD page tables of a new VMA that has no
> lock. Also, exit hugetlb_split() early if the original VMA has no lock,
> as it cannot have shared PMD page tables then.
> 
> This has low urgency, as it requires allocating the hugetlb VMA lock to
> fail during a split, which is practically only possible for OOM victims,
> and a race with a hole punch.
> 
> Fixes: 131a79b474e9 ("hugetlb: fix vma lock handling during split vma and range unmapping")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: return early if the original VMA has no lock, adjust comment
>   and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

with sashiko's arm/parisc atomic context point addressed feel free to add:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

