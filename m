Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6BE8606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G4h1PCVV
Received: by kanga.kvack.org (Postfix)
	id E83136B05B3; Fri,  4 Dec 2026 01:31:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E34236B05B4; Fri,  4 Dec 2026 01:31:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D24006B05B5; Fri,  4 Dec 2026 01:31:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D09796B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:31:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C29D801B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:31:23 +0000 (UTC)
X-FDA: 85505328846.22.6D82767
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1A1E140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:31:20 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G4h1PCVV;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.244 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365881;
	b=FTNTszDyFglwAASsAUVXuiKUFBki/T6hX7MmT+EC0pLYKSfLSA5sM3cfHv/jYuv5eX6dTg
	mNsOfMkedEtBTLRx06kfVy0DbufW5tgviLzWxrhF/OvM3/9LcBYs/t86tFqVyQB7idBuR4
	H0bgKzsqgDSDz1KOEwKRMiXy4Nfcu+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365881;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QtkIaUH1PEVHMCHE8+MVOXk85k6Fky9YmPA1QH8CokA=;
	b=voocrUwWFMz6IKRCNWcsJVZk+TwlerIdg1IqUUI6kIVMpTtJb1HBSbl8S2hi8aBRB3FGZK
	MTmYWA2yocko0aXLlqmyCOHtNrHqkLMXcrgk/vS06tLYGZe6+51o1V3AbA9Y5jFH38IPvy
	BWDMimVimTtVt3PLmvQWYItNGOG8jJ4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=G4h1PCVV;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.244 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=vyK6OsINFQZkVXC8MII905Z9fjG+qs/TNcbT2hDweH8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365879; v=1; x=1796970679;
 b=G4h1PCVVHIjVmlu3i7j3Pz4sqg9fL+a5/zSQ5DWlV4f8z9WP2XgM0ZDjrne4iEWkegOF3gon
 vRGYbDvLFgWgrF+9sfL3C5AZ4cNGTubE3fXXxVAq55rFjX0DxnFDx7jL13RP2WKBroG5jg6dxZX
 PvSLAHhtbhEmlF8r8O5dh5nA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ef0d66ff424df810;
	Fri, 04 Dec 2026 06:31:19 +0000
X-Mizu-Trace-ID: ef0d66ff424df810
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 26/35] mm/rmap: don't fail unmapping hugetlb folios
 from private VMAs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:30:55 +0800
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
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <C0F99ECF-2DFE-4090-9A59-70A3521E26BB@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1A1E140009
X-Rspam-User:
X-Stat-Signature: ud7cigbdh1fehnzgqrx1oacnbf4gf7w1
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796365880-527981
X-HE-Meta: U2FsdGVkX1+FrWnFkClt8n8Eg39XxUXcJ3FtGxhuRt88zkV/RRWiAxsn8PoEOtfUTO3OFb/6CNeozLP3mHwMmIp4O0G2Mqfb7eco4qwWl3IKrqsRItVAqVJhuonK7gWa6jooP/Jwdl662LbqxM9pE3tlbBk6DiucnsjxppW1OVO04ZUzE8w9rWg6NTH9geducUWjHNq+K8l/9e+6r+9+nA9RAyk/Zrmxa5WXG1QjjhIzTtJKCpioxM6S0spP21VBJOpnVJe5VonoBUWMGcu/NBYCqJVahJo9875LOi0rZO5JR1tmK7u890CLt5Bvh9C2LMPdJgtzH1oSG2oCVMOGgLjfmHoH81ALfstZd2ElwmN5GlPz8Mo2VKhCm+CrOdTFCalgLxI/MDLbeDmfx8fa9rdcB2RqQYHgh7YXXFE++gwN/6W2I90yRb8GomdPHrWN/ZOw/QK53NE2aFRmwah7Xh4rt7sugtFoWP801NZQvnwMvXREQOCfXOPqX+fs/qQkQSIc0Ev/85xDctrNEsyduqRRy0lJ+tsqicuuUeD3+PaWmUKDzcUF+ZxqxDp8H3j2zKWaZXl/jJMtcDdGOnALZWKtKvdo2JLMHcz925ChOWpXc4etNgBVqefGFrOpZtrmh0rtifCTJvTtcnVe47uW3GB1tfCX0LVw8/RDlwZjasCYvoUiokzAHrGgZyC3D98KaZnvFhQnQ2uiZm+rgl7NJVFa0Jmmv1tPwNj/MjOplDHUgwVeM7D145RKs8nlxwD09jdlK7dwnaC6ckQnISKKCqFSxp0cvznr4OWOP/r5VAG71HQVA6XODtmixcOsz5/d7GPOQXQP6xw6lyrHHpMInI+FwR2rV7FMAcvNPWD8pxI8fEzh6TR3QrotMZH3Mn9CEMw8Skty/KoMfeiZOIhqnYvz7DPDydrnzdJ7ZuvJM4AEccLcgXylBRRaHfozxkzA46L3Qt/7H48ZDpTP5or
 NVp+W4Mt
 gn0ZNxn4AaaArHl6M9j2ETqVBL252u/8uU90foxR9Y9kEoozbnrlITdph3zKqOhMm1mqbRabDMYXnufdSm2KuUm6HEyU/rJrc6QBeApXUn9PV8RrDLTzwhPs925oVViz4QLZVOzP7Hv0FWwHcg/RS8dCn5YdqsdcTw9hsiiaK/Glu90zn9c4atknXShBVJG6RKV5ZCvX2l+zHIkw8Dkjx6RYGBVBliM0cPrmsI0wCi3qR4AEXOH2zBLODZa4FcVUY5GBjDs/KT66ALm0GPQ1gB9BMdV/TqPLRsUYq3Noe3fKjSqknQUk/e5GJW6Qr/S8gxlx/R5XSuok/wza35h/yZMIh6KRVaqZRIdfys2DSmA/6XnnEhHAcKCPowHWm47ftc0ub3pOH+sDDjsQq9He017mMlIfhdxWwMYH2//16vplVEAosxt6fBeZWCxvBx59vodtP99bp6wLcZSXhzenmyoqv5+Z+ATJYtVLfj917gFLEJMa6uPO/H7T+Y+VRDyfSxI5uGRD3xnleQ/a/wPAmdo68R1TsE7NXMY6OSTi5Up3UklXFSCw8y6+P9x/PnyCGNd5a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> Before unmapping a hugetlb page cache folio, try_to_migrate_one() and
> try_to_unmap_poisoned_hugetlb_one() try to unshare the PMD table, which
> requires the hugetlb VMA lock in write mode.
> 
> As we already hold the i_mmap_rwsem, we can only trylock it, and give up
> if that fails.
> 
> Since private hugetlb VMAs have a VMA lock as well, the trylock can also
> fail on private VMAs, for example while another thread is faulting in
> that VMA. PMD table sharing does not apply in private VMAs, so there is
> nothing to unshare and we fail for no reason: migration fails more
> often, and memory failure might leave a poisoned folio mapped.
> 
> Let's fix it by only taking the VMA lock and trying to unshare if PMD
> tables can be shared.
> 
> Fortunately, we can drop the anon folio checks now.
> 
> This has low urgency, as it requires racing with, for example, a page
> fault in the private VMA, and migration is usually retried.
> 
> Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


