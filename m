Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42E5B606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnP0fjzW
Received: by kanga.kvack.org (Postfix)
	id 63AC56B05C6; Wed,  9 Dec 2026 04:25:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EAFE6B05C7; Wed,  9 Dec 2026 04:25:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 501F66B05C8; Wed,  9 Dec 2026 04:25:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 270366B05C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:25:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BA30A160343
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:25:48 +0000 (UTC)
X-FDA: 85523912376.17.3109ABC
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	by imf09.hostedemail.com (Postfix) with ESMTP id A14F014000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:25:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnP0fjzW;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808347;
	b=jzZgfplvkPFzzI9Fu376D+uBNVya8xQUkiIE9SpyEFYQ3cAK8ktPr9/u8pE+LCeG8nBDyj
	wFuZlTwlVOEJ3qxi8xkYa2jVQMcbgdudU55o+4kP2wy5gclcsWq8KMkmMnCONk3ZJQGDmm
	U38A/w91Fj04N9QjIbOV0UrUkUhtox0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
	b=ucfL4JUmbo52MfGo/EuH9aTvegRy2ogsDZsfXWTwnTx+uKt9ehp97u8F1N5gq9ppFziMR7
	iIHtbByx4B5m1b5dtnEjNMKFBCkPfb6TTY4VnVT9z+iHkgWa38LLv2I2KJMOhn2w9HvZBF
	HBbU3tOonNmngdp7z54jGYz71y+z14g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnP0fjzW;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808345; v=1; x=1797413145;
 b=qnP0fjzWw5Fjg9oHVkOPN3bm/PMW+JiEosZ8lz3YPKFy7GwnqZjFRRMBLLJKkBrBWo9NZnWY
 0nG7L7AJt3A6LZ/MrvamLqBlpcx2+5VSUnZ/WF+BODv9ocCzVZSv2FL4FyGZIS5kzMDSI8UD0++
 PCk9/b1ci0bCtL5U8MBmXxi8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9a26bf6d2d43963d;
	Wed, 09 Dec 2026 09:25:21 +0000
X-Mizu-Trace-ID: 9a26bf6d2d43963d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Date: Wed, 9 Dec 2026 17:24:57 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B1413AE6-4B7E-4670-A565-B7366352D9B3@linux.dev>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A14F014000A
X-Rspam-User:
X-Stat-Signature: kcwha9f3y98czgcy5cdhw8ibn4ibpjxq
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808346-237924
X-HE-Meta: U2FsdGVkX1+Ydu5BKFwodlOwTSRvBpNll8pY35A1cLdUo9qDU9ygOBCij/UqzxAy1CkDs/GsxE5LuafzVGbryubEWOwUbghXLwK+xYg8HN57CsYdqGD2iYznCinl+TtSomI/3MzS+Nx51nUsr7YKNdzEzXvX3T/ddCjkwpowz3VtW+1PxB2XJT8RUvEdaL3++cw7PNeQt3niWjXN/eg7xJkH2eCDLv9qsLPH/WEDuv7DS4IrONbGwgRYnaPCmOSsQAufbqlVvIviEWO4PzNS/X6i92bieqCIJ9DeT41Q6g3om7qLoCnycoxMtqYyOU98pmMh3b0IJJ6y+zsOXrPUfi4Hvic43ZQQ3dpiAJkRCncRTpCk/3LHrHF1SPTLwXFOymG/yKr91/DlwL2CE3Wkjyft/WSGEhCr+fvHyC0K0pzKNXfH/xp9P35bwXtCDH4X97/boV8xl8UQT+YcPb/34Gxa+VCkwrDhV2Yap3FGyX2kZEw961xfcw6nQ/7rUsTGb/BjE5Oj4zwyJ2Nbq43BFAMWtnaZbJNwpLel21SJvdFGqpDbTTsAcfcaPkWr2qLr49VC8dSdY3NmtNBOx/tw+iIfgE4cStNeIXr4wKftVdWUTF/EwCMgg9xfA6ngVdury5J/6pxBTTiYW7UHfWZq4t4wYMcDERqWK+dLnUKL0IFaTmbY3a+de8HAcTTBEl9yRLaW5cN3GzbX6tuPsDLnwvRZ0yboTI0FXCJJTT+FbWjrlYEhrQ18AOoq/WBRQFr6VW2gravBkYYtKbUmu9EsQWNuE6SMpiUK5womgrWzYuat/JUl7/XKFjrlxQxMPbl1MQ8cSsrZLcRT2stTt3+RD2z8HC+a4K36gctrqli1ofPTd5A6w69cUgMY1QkyzhD7XK6s5NUnlN5Be7AdLxaQ1gxWMUxItq0KSBY240siGomVo5e9YG2XuzdpLoEeDxpGLHcTlvTXjJfin6650I/
 p61VwHBT
 VUZeCWldxhPRj8EXLeMUXzSwnNpXZJq4hjKx1hwsV3E9am/6n5Dr+UabmJc/1tnk5wt8Tjfe+cOx/AoMlU6ZPoBaKVqjqo167Kl/IkeonabUN2lC7JzTq5zgc/ICKYrtpalNVODkvY9ZGVbVCW5QC0UH3+DFdQwdvk7RAJbczvKWxCdm6R5KhhwzvUCMT9QbLXbCVzYj9jcdGvzsAh2gU29TRDAOpOl7K0wLYmNJyP19fm3b89NSrnVdpmOdxFSPeNTWjUwCqVzdMk5LO3w9loetFDnZ2Ob1/doh4ftCENbCkr0sAr/SJ2Gg5o84012a6eeOdYhqca5MqHz032T6RGx5Bs4baI7vNQWWzesODjfn3EmN4PmitrLyTnDV+ILdmPTKohlnqTcLVWWEV5h2NYrXqPFG0RDj87dvTHaHs72w78yKAkEzGZ4yHXsP59FnC/ywumAw7P7G0HTji3cuWvf7TMv124BeYXLTw402/DfgkFXyJuC1hiX22FG644cI2okvIkDOaCltYuOYE5mk6GDCCLwwJ8dUd3oaSDKgdZCYbn5QFT0CLhYNwpID0sofbJTQK7GlK95G2wHGzI6SWMS0cnMUuRsvJjQPQo2cKxhySuSs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 22:50, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. =
When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully =
covers.
>=20
> However, on ARM and PA-RISC, vma_prepare() takes =
flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, =
user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in =
hugetlb_unshare_all_pmds()
> overflow to 0.
>=20
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
>=20
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
>=20
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD =
table
> sharing is not supported.
>=20
> This has medium urgency, as unprivileged user space can stall the =
system
> for a long time on s390x.
>=20
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA =
split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing =
mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


