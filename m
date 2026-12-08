Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2C7A606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgEyYagR
Received: by kanga.kvack.org (Postfix)
	id 0C3C46B00EF; Tue,  8 Dec 2026 12:51:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0750E6B05B0; Tue,  8 Dec 2026 12:51:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA5DC6B05B1; Tue,  8 Dec 2026 12:51:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C0E8C6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:51:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5A29C1C21FF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:51:17 +0000 (UTC)
X-FDA: 85521557394.03.B8A5860
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A874DA000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:51:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kgEyYagR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796752275;
	b=0CZBFBQOaNFBn+lye2sesgv2edqoG25no0VFWFGM1LsVkmUDGwwJTzMVDEmrI/7YCQXetT
	HVZ3gYBuIFNDZ0Kr9HlIiPaMmQDGybsVWXg1RcMinxXmKBKE9OASvvZNm4lBHFDU0RyZBF
	bAOQIhJO2alwtPlkRGzkUQjrXIaJgC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796752275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0iqz2/t9/4gOcuRCVsYxe1Bjg+m0IVgsSXYsk0FrrpI=;
	b=eitC6MT1+cS6ILGrLQLB8l7pH6GiiN/FheheoQvh1QPYYIFDiX9naaNaPNqrFfJ1hCHom9
	EbjhxcP42t/8nKZRAsSdC0BD9qGd8644BejoCwqTMtqSDOgeRCRzAjaasWE1T8aGZThBuy
	8fk4/9vZURKAcQ+Fw1uSYZ9odrPh9dU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kgEyYagR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13C134538C;
	Tue,  8 Dec 2026 17:51:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D351F00A10;
	Tue,  8 Dec 2026 17:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752274;
	bh=0iqz2/t9/4gOcuRCVsYxe1Bjg+m0IVgsSXYsk0FrrpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kgEyYagRnX08EvHWg8Zb1K8+Mmz7lHKdXh4Ko+IvzA8sl9HZd+luC5htUpCWGUhSw
	 uyDSOG+z8SWQjRb5MfiwCslMcfy+djs47ERNlEsFwQnqdhCLH0BBTvPuZnK1bqzgRO
	 BVw1TStnCXvpjUbVxdZb1m0+OpyYrtVu96+8US3WGqlo69/YznZvuud6zTKzlpJ3TT
	 axT2WZptJRSxhVKlB+GtESsPU4jp0kxNojIsGESg/koTuuf+YWO0YsE2yE1XqTyMv0
	 Jju6NVLJnYvUXeZlwPJNw2gkLm+WWJqNzRgOPPZUbVySP70PU5ZnQzyp+8a+L7QHK8
	 jOb53Nwua4u6g==
Date: Tue, 8 Dec 2026 17:51:12 +0000
From: Harry Yoo <harry@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Andy Whitcroft <apw@canonical.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Barry Song <baohua@kernel.org>, Andrea Arcangeli <aarcange@redhat.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	"Steven Rostedt (Google)" <rostedt@goodmis.org>, Hongbo Li <lihongbo22@huawei.com>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
	Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 32/33] mm/hugetlb_cgroup: charge faults to mm->owner
Message-ID: <axhDBkyFMnas_mW5@thinkstation>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-32-c58829b0625c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-hugetlb_fixes_2-v3-32-c58829b0625c@kernel.org>
X-Rspamd-Queue-Id: A874DA000A
X-Stat-Signature: gq5yemg9gp6xtb959eqdeumf9joqcmui
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796752275-905557
X-HE-Meta: U2FsdGVkX19GpNMAowgk5dTUoqpowxF1+8vLBY6R0Qkx8vHHC4qjBfN7YgRdOUOM6MCB7X2hrOhX91Xrn80iEtkgEmqciuha9h/c5H6cTIEQgu44Xg42HhPIfjorOYV4Nw3m0CSjuRk9JPisYT9wBWAayluZLzFvs2EixdRCGrY2jVwDEeh3UMKnRYQBF/ab48RhVHlH1PS3NzV6SgiKzQFoOjLR0kKUKP9xIovJ9LCDHVurJWY8Tw77x96DJwOFQrHKh2G9yYO3n9vAU2aIBJUxs2D7r3hHufbezmRr49SGUGsfTnr6q9UcvjnUO9llreWe4XOIpmkvMj2nJbbTu9Z1m7xBGvI4OZeE1tAcFFHpXkUkpgq+VrqXg72EYmyD4w+LdtGTd2EJQXAVJ8/iYrxFmr4hFPPRAIwES6ANoFDtc+23c6a1xtcwEuMuo7JhWz7yJbx3V3zI2gUnnIH9O/R+mlbemoXSVAOvTNca0bmslXBJxyyM+jdqP31tMOSqxL1T9ukVlYR4aDHIYWznxSmHfNL5Cbhx+Ysl+zEcKNpWZ1SGbZG2ISVmoQCCzdDx70F+T7XR0Vs7MVCBICulXfbzKdMxsxzYP3JX67hYbYk4ukVNMle63XCGN2EnJFZuvVxWvQMiitZoI74Vxta/KMpK6YjHftjLsmU8wmRiui6j3RoJhXDagvvxQEMe80tfzKOOMi2IGZkk7JEzJsTrrsMQWdeUAp8wLUMnPlTeeHwEj41lhfWADzsxOV/gKZfLZPtDs4jIkbKj3KfVUoze9DzLAtl1k0MN+4PDDCOG30GoI8LP3IvW4klFXZ3jfD4lhS3KRp9E4pF+zJHyJcMjaj0KUMjmTdNh121FbDoBYRoKWDqsQruOmeR6eS5jfU3NbUp6Nsi+RjJjELBiM2B29fUVM5CcsyPQgcCXP1UxL5lDvWgOyGb5jj4eJCcjs5CKikWm2l5hRJUgQyMmNT7
 ncEQKS20
 B3W/kME8wIBT/Z26sywqeFTPwzslEU68Rlfjul+0gZaqPtHOGi1MKVjG12DyNa1tS0S72FoBVHJYBaX61qDVt3gFjc1h+arecIgKgsW0mGlF6g+yTGB5hPRgMGf+dP+Tf05JWFvr2lY6EKCxNnVe4pC/rdCenwZXuH258FZw0vG7SCYoFLRvA1Qi00dRPqYEYlVi9AuKrmYelST1K40fq466E6XL+B/ZBpf6lph/tI1arxQFfRshmxEWW4mq+Ws6wlxO+I4ZwUZr5fn+ynPT3OFOajojGiGqn/e1j1JnPnkAiwhHSz1zKIX8ZHWHfBHTKc4ezUvevQAkN5CcEQHHMfSgzkIgcBvJ1gUPVIWm2jJf+ASRTzDhD3CktC6X3VKZSfehDbhcsmIJ/G6qNUdr8gJ1K/6pj5y5OsElv1btPJi6s+dvakM/7aowaXNOVlFGCFl1M4Dxll/pGHNJeSDM+5H01kSt22TgVf1BxOLHQv934meflbkTggjFRvue6rLf6DzuIpjEMlN78k/mTLotkb766/qG3THhoZN1R2PlHqLyWxSiqlB3UwZxbQApJLSmdo1qQH4aHpihDKW6aKZ8EKlmBDQ65IBMX/HggOmCVh4+EV0N1sRkGveNuPpGYZ7PB+PvzffunozfCBec=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:50:24PM +0100, David Hildenbrand (Arm) wrote:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
> 
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
> 
>     vCPU thread                     kworker
>     ===========                     =======
>     __kvm_mmu_faultin_pfn()
>       hva_to_pfn(), FOLL_NOWAIT
>         hugetlb_alloc_folio()
>           charge fails
>         KVM_PFN_ERR_NEEDS_IO
>       kvm_setup_async_pf()
>                                     async_pf_execute()
>                                       get_user_pages_remote()
>                                         hugetlb_alloc_folio()
>                                           charges the root
> 
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
> 
> This changes the charged hugetlb cgroup in these scenarios:
> 
>  (1) Kernel threads that fault on a user mm, such as KVM async page
>      faults, kvm_xen_set_evtchn() in the irqfd work item and
>      iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>      of the root cgroup.
>  (2) vhost kthread workers, which join the cgroups of the task that
>      created them, now charge the cgroup of mm->owner.
>  (3) With cgroup v1, threads of a process that are in different hugetlb
>      cgroups now all charge the cgroup of mm->owner.
>  (4) Processes that fault on the mm of another process, such as a
>      userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>      /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>      target's mm->owner instead of their own cgroup.
> 
> ... which should just be the right thing to do.
> 
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
> 
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

