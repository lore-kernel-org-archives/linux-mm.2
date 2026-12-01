Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F032606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS2IdoEi
Received: by kanga.kvack.org (Postfix)
	id 6415E6B05E5; Tue,  1 Dec 2026 11:51:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F1D46B0622; Tue,  1 Dec 2026 11:51:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E1546B0623; Tue,  1 Dec 2026 11:51:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 275096B0622
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:51:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2059380F2E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:51:10 +0000 (UTC)
X-FDA: 85496004300.16.0422A95
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7DDD518000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:51:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VS2IdoEi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143868;
	b=1YC/g8dGxrXHlXUAqKn1csf+/qe3wGiod6Q7q45BHYvVVtN/XoaOQY7osojK5MYlpBHXii
	mBXU16fw9nkiIQfRpw4y2uNzvchtl42QQlJ5BIxB5n8oUE9xIbZp5gee2mKzXENP29OFzH
	sea1oT6jk8TMrbiIDSRUyfrSB6Rdorc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r5unxtt2h6rr3rG0oZgON/vsAIw+9JRnvSsCJDMSD6c=;
	b=pzinOiwQUjpKZIKrjtENvKjIbFVF2liMWfYppTK5Gt0+OlIZ4SuSJwoaIa5zIrZJg0Q6Ou
	+gCwjRaEHTGh8MHLdk7pmOgbpEFxw+LaEZxGBy+asi9/DKR7Ly+ig1yRQH3osn+qLPSB7R
	eZw91l89dNvFOwqJSUinsgOal9VgT9Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VS2IdoEi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C095D621E4;
	Tue,  1 Dec 2026 16:51:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1351F000C1;
	Tue,  1 Dec 2026 16:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143867;
	bh=r5unxtt2h6rr3rG0oZgON/vsAIw+9JRnvSsCJDMSD6c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VS2IdoEiEG0KLswXz6tEe2NE2xsC6rZVHzLLC7jAF4JmXxL+KOmpj+bPO7kTw1CLl
	 p0TE1LItFrI0QL0r/oZXFCsTasSEqfebvMVo6UeFH3iipSI/itp12eLohfnEiEjOFo
	 IQt+cnXbYqEsd55KDOJg+nMB8oxm931uOUa/hM+DblF7ecnZcDJdMVPuXy34j91G8L
	 tWMaiFJAm0dmHrDUixqYP9ZjOJTo8z/M00nvot+sf/XXveypubFtphRHGks8uSNXhk
	 CwpLTBDYEv5nMVp//2V13cafjo06QMZHCi4Wjby79uO7KgcAaoXNDkwdwogLxdvikN
	 G6DZAGAeE4/Tg==
Date: Tue, 1 Dec 2026 16:50:51 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>, 
	Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>, 
	Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
	Alistair Popple <apopple@nvidia.com>, Wanpeng Li <liwanp@linux.vnet.ibm.com>, 
	Andi Kleen <ak@linux.intel.com>, Kenneth W Chen <kenneth.w.chen@intel.com>, 
	Hugh Dickins <hugh@veritas.com>, Michal Hocko <mhocko@suse.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michal Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov" <kirill@shutemov.name>, 
	Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin <guillaume@morinfr.org>, 
	Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton <akpm@osdl.org>, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags
 for PMD sharing
Message-ID: <aw7zsnRt4sNq3Hqn@gremlin>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 7DDD518000E
X-Stat-Signature: duc7i7smsh83cscou9pu3ebepajwwf7d
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796143868-94122
X-HE-Meta: U2FsdGVkX19v8MAGxGJie0JJnMH/QJfRzUf28XL0jUKhZz5jef6nWY9QuKQFIFFOJjs3JhGTuFJsfo+54AU/FGuJmGvYaDm5cbOpeU/gmazQNV1WnUrlSTaOS/8v/nsfi+K4/p8TXZJIgNi8BXe9N9f5DKdiPqBUbBgLLgKtgaDn58XY++iRDB8Em5ldKI1tcdiH5jFav7PQNytSuw/QSHfr+PSYJMpJ7KZHkRq5AQaRMVGcforPJJZ+5mqAapfZPA7oWRDpHhG76Uy7wLuM2chqdHZFzxn+5yqkOzvOMgYXK982dR3q4YBqEvTn/CSaOuG7Tu2lJacvOvfcngrKxhxhLFgGSYmDuAjXpnfsMLknT/0ZHbOMxvt9MKMZb2OeXMj7UhJbjDDFWj1Zmn8K6thatSxPDzXN4V30zLbdqbKjZo2vIQEEILLAgBhnDrNrd0/SE0JN/KZr5s52EIBXntZvV62feOLXLjjDmj+/EhtkZ7J9f2r0LG6lvAjkYHIpyc7TRhSymS4gVngozUQjQDdZHcPA/tqfimKDXGN1uUdNOpH802MwE6jM3YA4fZJbL/A0RixyCO1LBwXcIk1xYlxccVtdq+HifU13DOcPaI99eiOpwyknPcji4ugXNvkmSUamYgcbtLS1GaHyxdMWvR3/MCRARNyS78c2J8Z12Hujo28dwJH8PBl7nCZt139gxrBIq5ul3nSERFHVWa9xDP/OtTWEcnYzEXugTj1xm4WKnEfXmiL4nv4lST6hc3YQg0eY7qNsZArB+jGJfWNB4NdmawdvkRIeRNawS2aChC4cMhA5sRvrXMELTmKobGJ4ynaDUpsvDBLQhpR8eC48PRT6kfMjzgXQFmxPV9PKrOEcTddsZ3Qn5X7AAoxYs5ubZi95qeL17MKcquQyehKYIOG//MSp6qfoCUqXBgSvs37Afk9KYvQMb4a5PH5dD8KqVQ4WUUxBPXh1IWoTdJf
 1wzluOjn
 oDSZDZ727FGDAuust/GcaZ3ugdyaAzGyR6uXCnljl6Laa9tQMZKaMRMzplWqmGfE5LXV6ob73YYrTQhhWOdgDPLoNyPpE5pZzHLYs/J1NkDhVIeNaQ4oUiwwGkYjj90rmXRVl+4z3rTzBzzKqZqFsROXfeTekszOu9LZ3oshZtm20S0w8qWapX75p1cMcBxca/xrmhurX1wMotOcU52kKHFLa2J1bz2t6+kBVZShow42ONaiUhqP7PHhcIRvKZwwZ10sr3pEDw2QSF0rUiBA32zxFT9szkAO04WWAz5wxoP1b6OzyvPzlxP3FOvVcU9VF3gVCFGdu3YS3kqePd3QHlpaSci6j4xVJvqclnwKf5FELR1QF3LaKjWUyISVft62mEdhwlfk2qlza2R2qEma53xu5v4LMZGbZ+HaOr4M1kWKwaxPglZ7rqY8bp5VNkb+oVLMyehZusL3hgEuDkrjPiTKxfgZjhwzwZMCvOc4xpCdIz8lYbczNgwS/JWBT8oCfj+9BJsPEZeAL07Ed+GgRJdBP3JiILq6u0idycRjBJmkouPw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
> huge_pmd_share() currently only shares the page tables of another VMA if
> it can read-lock the mmap lock of the corresponding mm. That refuses
> sharing whenever that mm is write-locked or if the mmap lock is
> contended.

Is this much of a problem really? I'm not sure this change is really worth
it?

>
> mprotect() holds the VMA write lock while changing the flags and the
> page table entries, so let's read-lock only that VMA instead. As we hold
> i_mmap_rwsem, that VMA remains part of its mm and cannot go away.

Ugh lord :)

>
> Add vma_trylock_read(), a variant of vma_start_read(), that does not
> require being called with the RCU read lock held, and will also not drop
> it itself.

(As discussed off-list)

Hmm you're not adding a variant on vma_start_read(), you're creating a
completely distinct API for obtaining a VMA read lock, without a fallback.

And one that relies upon the caller getting things right re: dependent
locks.

And given what we've seen in BPF recently, it turns out people already find
ways to open-code things to be broken so I fear what they might do with
this.

Also note that all VMA read locks are trylocks (yes I know a lot of the API
stuff here is a mess :)

Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without an
mmap lock already held. For now I'd like to maintain it as that.

So overall can we drop this patch? It doesn't seem critical and hugetlb
screwing itself over by being built as a series of hacks-on-hacks seems
like a hugetlb problem :)

This seems like a perf optimisation rather than a bug fix so I think it's
safe too.

(Also not really all that worried about making PMD page table sharing less
likely, that is a cursed broken thing in itself :P)

--
Cheers, Lorenzo

