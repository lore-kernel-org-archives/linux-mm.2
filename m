Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B392C606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fN4um51x
Received: by kanga.kvack.org (Postfix)
	id C8E216B05BC; Fri,  4 Dec 2026 01:34:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3EE86B05BD; Fri,  4 Dec 2026 01:34:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B096F6B05BE; Fri,  4 Dec 2026 01:34:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4006A6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:34:23 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C6D84A01E5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:34:22 +0000 (UTC)
X-FDA: 85505336364.21.5966920
Received: from mta0.migadu.com (out-146.mta0.migadu.com [91.218.175.146])
	by imf12.hostedemail.com (Postfix) with ESMTP id C68244000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:34:20 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fN4um51x;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.146 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366061;
	b=Y8hJKMT4AVl9Vo6tYd3MWoiykVuRfznJzZaELWGV26us32yLCcSr+2PusBripAqYFiNOJu
	NOUd75NXJvfjvENqTEWlEp0Y4jQYBCyLHEj4jo34HFRf0+lMoPTWQ15jQAVyPOzS2tJBL0
	klh4VZPljCZyMtHxW86gTWSJ+cQq+PU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y2V8F4yZM9cOObkxHAYYb1/fAEySSRJMdsSGpvOYnf8=;
	b=mccjfO/37pFLb1N7Ck1Z/8pFRY/vGNu+6g+K6Kliu+GH9YvXY04IjuHsl1QBXiJN3L+x02
	OTCzp1j/QvafI5agZdSTog8KC45SL2FzkyLkRMdmJ/l7JOxRmRF7gcl6UQKWvFw1IM96p0
	0hUg+GK3PVZAoNW/mT7wUwI81mANrQ8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fN4um51x;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.146 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=q/5g6ADhJ23vi6PH0CkgMxsdJO9jvFTcRhuaATsp8iY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366059; v=1; x=1796970859;
 b=fN4um51xT1qrTclJBE0dmjfSe+Gj6IcnD4srfFSL4hu9LvIrBD65fUqCzttsxq2c/oiGFx6F
 ERwZvlmJEHQHf8M+nOYJPIQyBZoDEP+2iU73ig12V6EFzX/lAR8oAvO6+SmOBcvq4OnXIq2H8aA
 9I51DzHuWl2I/stxB7QZ1NGM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 581ab79c9f1e78e3;
	Fri, 04 Dec 2026 06:34:19 +0000
X-Mizu-Trace-ID: 581ab79c9f1e78e3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:33:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <37685587-2A0E-426C-9A26-713AA1C64FC5@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: C68244000E
X-Rspamd-Server: rspam03
X-Stat-Signature: gwoq6t7riz76iy5iqcfos44tfx6cniui
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366060-449062
X-HE-Meta: U2FsdGVkX18GGgueXovV/XUduEjhEXnBZYRoLeUWzfApHXFCkKvcBUeZtPzV5BxmD8Edfvw+n+NT3lg7BBLF8VzQStnnNkPep9eBO4213v6cCRCSm8LnotQsPeNERATX+9oKe4/7GzhqYeXH5hiP9xLT4blfoBJoHersrlf2SGtkIt5Ci1zja0NEJusB/KsqNfedAWSxGtyRxw81Uf0IsJ4DdzSvlYQuPCs7NxO28hPWNOIglSqdOLv86DOIY7GqRA9UGf58TqX2OycSRzG+WrOX4KqnRtXxe6wzaRqPVcu7vNdgJDCc56x0DsjfMQoUlYFoQI8gUoxKVRZRFox+XgeOneyGGAK6W56BXVXLHWaNqRAs8x4BFNDpZFU1D4tasSHM/m7H0q1Um1eFzlxt+yQ9WU8ybJLz/l4htTTIEHggdgBHDRYymSCoI+NcnGF/Vo6JSS9Pk8gXdews+MhkGtFuzbfibpBG/pQl+4OlxYINCdOxSbhyrMNqElIxrioKnOpUotiqAUpAh1CZm6IFhuVes6bs7M5n6oNqDb+GUDrg5I+/UxuBCyAB5S4Y0LqmRFgDuuqs2ThRhBla8Pe8TULkIjKhtU7b+2eHNEGo6W1IGIth0TKwJciSlgqpez4ILy8cbyaufvZ25V7WhUnDIXYGD4Tk86et0BYa7i0gHpf1n3jxIh3AnLoeOoiR1hk3yOn4BGsrRjfiDgyojEGpsP/lBE2D51YA/K7Wly4UvoHjlBVrLP02WsbFqtvX5LCZCv010WYmcvM55R2ZE/zxtTMuwsjJ6pGFHzKupKaK7FjyHuof2DffhMwdhS3OZqurpuTFf9XwnpAz0PogQHutYOIqjjmPslP3ceBI6A6cjRd/Axl8T6wLslP0sol3pOAimnsEOHQN5w9gEGluqZ0bd0UF99vmzGfUlkI2sM9asxt4lmCQc9+e61laeLCSoA824rSmNfgsb0yDa2aP01A
 6lRnNiyB
 BP4NmveE9WSuARSMml3wnVUIh99xzJvlYFJp1I3Qv/4UTt294adrxnOImt5f6clqM0TmCsP2tFJwSww/ZiRItmoGojBE3qiy5IUCMmOBNPZvB8CZBm1uBbLUX7AOlZnMy+gBV+Y1QhxwJfgHvwOb/9LbhAiL73sbqjMEw0FAkX7koqTeGExQ7Zn99bqEq5V9UIUxp/jtdUKGqgdLmMeI5o+BE9dgNZ7vpe0DHVpj9XjD3ZZLxRMDPpjCRQemMHWguTPsxJ+R6EocKmSjsOjVWtIvJKOlcjLazPdgBTHK2nRXSj2wiljiN6QHA8vdHr7VYaftcyk3JbnInqX6aW6EuMfXnE7ptMxLIYJjRzBHfKjLOFyGtOML/7bAy9ZKcn/5hBvh6lZqidh6+nvLigSXvLveu8evHwJ7JfLW9vJy1eUpGAzWKWnsoh1LRy621zWGYNXsb99JhPJkMGXDlYznpxMU6U6dhxxDKLtuVbIe62mwoiIv+6MvDnXVuawG7wYKb7Jx2rbl1Ob0/3BxB/d9fb1m/8oi9eV+EbKry1TdikXpdMBfmJ9R+xLx4D92JAg6cjoipaUDTDbN2b5VWqNsZ5bo67z3aOTL7tMwh4RBmGQFlr4TeI32cFVkFRyVDcQ7RXw9yLwYZtJsq0gIffDMvEzsDcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
>=20
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
>=20
>    vCPU thread                     kworker
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D                     =3D=3D=3D=3D=3D=
=3D=3D
>    __kvm_mmu_faultin_pfn()
>      hva_to_pfn(), FOLL_NOWAIT
>        hugetlb_alloc_folio()
>          charge fails
>        KVM_PFN_ERR_NEEDS_IO
>      kvm_setup_async_pf()
>                                    async_pf_execute()
>                                      get_user_pages_remote()
>                                        hugetlb_alloc_folio()
>                                          charges the root
>=20
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate =
for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, =
which
> falls back to the root cgroup, we fail the charge if the mm has no =
owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
>=20
> This changes the charged hugetlb cgroup in these scenarios:
>=20
> (1) Kernel threads that fault on a user mm, such as KVM async page
>     faults, kvm_xen_set_evtchn() in the irqfd work item and
>     iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>     of the root cgroup.
> (2) vhost kthread workers, which join the cgroups of the task that
>     created them, now charge the cgroup of mm->owner.
> (3) With cgroup v1, threads of a process that are in different hugetlb
>     cgroups now all charge the cgroup of mm->owner.
> (4) Processes that fault on the mm of another process, such as a
>     userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>     /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>     target's mm->owner instead of their own cgroup.
>=20
> ... which should just be the right thing to do.
>=20
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
>=20
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for =
hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


