Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56337606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNE0AfP5
Received: by kanga.kvack.org (Postfix)
	id 1890B6B0653; Fri, 11 Dec 2026 02:06:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EC5B6B0655; Fri, 11 Dec 2026 02:06:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA85D6B0656; Fri, 11 Dec 2026 02:06:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9530E6B0653
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:44 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3DA5D1A0344
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:44 +0000 (UTC)
X-FDA: 85530819528.15.93DE700
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 10F7620005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:41 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XNE0AfP5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972802;
	b=FRRncFgWrrC9VbhWPDFp9W/mIuHJUsBz3uwmVhLlsivtKxCrLWRP5rTkHdtJ7Odq88wyrs
	l6T8gGbtIcYE7OqZsnyk+B8hih45HoP5gKF69YpHtDHtuapr0IU1fi+vqsjvmcu80+43ol
	XHJMIxj4/TMfVrj+ci73sfTo/h6MXBg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972802;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cTcdONLPzHqHWtbRE28iDDiOAJv5yTusyFRtX4xlQc4=;
	b=TxPsBOg+34Qg+ZTtZipkK3ycRaC/1TRXgR6mJRQ2PESjK7yNHxMkeloH6SHaulM0ZCswV4
	bWE09ghmo50gkmJZji80OtpXLIraMAGUwdvRrEQ6uwgVsie5qu7soWdCxcBtA1CVeI4zT/
	631LOglUNQHn2I/0oDgnNJaoDgc/lCs=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XNE0AfP5;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF1A045E76;
	Fri, 11 Dec 2026 07:06:34 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972794;
	b=i82CdCuQS/tg9KjTgNmgSKWCRpdxkfrwC9JBeOOJGt0Q293olOZe+VqapCmUX2rMbWTx
	 S6wva97e6MK2dL/6B80UJ7lRrCW+5fIEguqulq4ytVflzXZaehZYltrQah9yVSESDgATt
	 VpJ3lDOwikYSuoKlro0OCYvyykMKMv1rOIpSK+5Yab9d+rjQsdW5QUTOyW9POUAgKHouk
	 Z19ahakGgiufBGxvmQf4aZBnxFi+Ah2PcxYn8cae4g/H0tUna4426Sw94K8pWBbs8X6Tm
	 f6w+Gf4d4FMFHMkCfj4I9BpMM0b916pU3q9mmPvgQK927uq8OebLulOGwCKC/yXx2IA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cTcdONLPzHqHWtbRE28iDDiOAJv5yTusyFRtX4xlQc4=;
	b=xyKLjXG6W50/6/THn7tEZXuDHKafsT2LAEvY3z17irf9HBqnY1hb+Y5W3B4tmg3Js3NI
	 u4XhaZyuQlyrXs99JIJaXIVfffnl2rgLxcyfjjQP8ClIKQglRn9+V+EbII/7/FpR8qRMP
	 76w3MPE1gk0KtdTmEHSAVbbuNxZn5ypIAfcp4gIFdDvIB4cRMtoZvcwBjQfrJMVH1Yigt
	 854TMqUhT1dgDAuK8rAhuaTKZxjLg+XyQW+XeSMvIh3bR6+sHRIs4lk6W4RP2nVydiaP/
	 h9Zmikw/fdVqP5sLXPIMLvFjixKkqO3N0GgucftpRoBzDNR3ecLPt78NDIGsAaRkbvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47BF61F00A1E;
	Fri, 11 Dec 2026 07:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972794;
	bh=cTcdONLPzHqHWtbRE28iDDiOAJv5yTusyFRtX4xlQc4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XNE0AfP5yG9s7jkS0mh4MmTi4/wJv7SsiCYxqDvEr+Nkd6eKq6GLhi9edF28Z4xFg
	 xJZ1Th44paBB5w6gNjpHJLdFUOCPRyHdm6bJhB/+rDfi5/L1CBiIQ6+xJvvE1802fp
	 wKckPqwY03bAnz1PmyRUTc51r6xzGWsuTbjuMyB0hcKH4VtF4drnFA2EHn1gHRVtdH
	 9e+riYkGIDQHVoeJTiV4rCFpz1I7Vr77i1Zx3Nb/sQVjHyIAZDh683FE99ZKrMCGfe
	 ZBK1SKtGF/LDpOq9HTFD5YJXymNLSvlX85L4i+jFQ+2WRtQL1f3s1D8ZuRigURpcqq
	 4vG+0+yqxYQLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5059526D3;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:51 -0500
Subject: [PATCH v7 65/65] Documentation/mm: describe private memory nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-65-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972718; l=19731;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=YdunVgh9cIPdwE8WA7velb+q42K2LY438y7dnuPFINg=;
 b=OVlkwocSnsVVaLEcF5XBXtr9xto5/KHhTnF+pNco8id6D8Ju55uRHP2zIm+EZX23eiSVD9ABj
 +wsjQ9l16L2DIQannTq7YliLq9jB5C2UNeSYokqCAGT5INQRu7CR/xB
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: aef9hh9aj5hpy7mo1hstc3ty4kxyh5m4
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 10F7620005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972801-855351
X-HE-Meta: U2FsdGVkX18tRKFpZ+hR4XHj+nSDNPFp/9rts80WubkL8xMrKaelbCgRczEIxrcmNi7+ht588RXDpahaAvjLhNwow3MOT0qsB7yLVbEPqd/aEg1GAk8rFEIq5fAKVRTahr+XysEcZnZivmMbWx8AMIMUJJ8toA2rixQviYWE4QNJPc3iPAOvJopoL0cbea5OmAR831KzMjSX2+nJUaDEjumsug+9SPDF1rkhGbett+ppaqcxUmi0USZ1dMyTZdDb5Q4r87qd0xyFV1+b5SyHCVYaBL/hTmMah3ijVRD3cVin3bD5/zns7sus9Q5HvxJTE33hOS0NerMGQMTdkzTM4xhSkWkaaPnVjmvF+3+b2EUcsVAd+YCVD5Tl/CCNIcQJ1sHTZ+8uk7YqA4oS9u7BZKsbgLp89FjJwfSi737jQCVOAXRRnrfno9dhyL6DLgkjNRpoToG1hyWlrq13eauooIWboim7yJBwYn3m64plO2CraySU/R8R24HM21QYAM6kYd4XMzBDSr8JKALKLVYzQqET9gNLkrIHLt6xmW8HmydJHJRNIQx/HXfJ9Xuh7TGoYZCgCug9YVwBJzVQPAk7qTJePO7FQQflWBar64Y8w/+jXaDrp+Dadm1Nn+hnHJXsHINf/xE+gSdUoCc9N6hNegjIEhEOYMpp7qL5jb3q4+jyXDI5zO6d4jDLEYIfYCnk6zAZI3NOJASjOn3gEua+eoQLGmgtKhvKbR/lNjwkrYsZ/jaYDaCou9eyNjc+bUdDobfQtqsGMIVK4C9GQGpIYJXWU1x9vUIUnYTh90yj32OkO12IKKc/xqrwFoCpp/fGAz3F2f6OAAX2FiCr86sIozpcs9TYUrEPDg35nBNAxTmhp3Ld8zO7ZFTMkOaqlshUywVVtb/iNTmkAD88bc2OZn8GJQ+LhAT7rch7HmU36hFT0LCjCP3BY1pGeOBLU+PSHw2r8xqwlJLIpK/eUAd
 H1oCY0te
 KZpDwj5BcxmWGMyqPwwAI8ajHZgzsMrEhzORffTFPNoAv+t9+jvTwHceoqdEQTRGrn+fHywuosKRDImprDlV7333gJUEiI9qwkTuo11+yub3jtYgXAVFl7zd2OLiR8Rf4OxHkteE3tIITOQ16gnSw4y8TAWE7yIT4KstimiHspe083Z5qpp5sX8t+4cOcsXqLqR6RxEHkAkdWHGSrsSEHe6tgocLqTLgsRtGFP6MIj7mJ5RChvf/FdEOZJVaSKHRaOuUb4OItLeVsEIr0gq/bMMAjW4oysD1/cxKf08pZZ9AC2/LSm4hPA2eL2Tetaub/TvkTrxrgOeW0rEJ6rqiAvJkDq0AnzlK1zweWR+bmbtyAJABBlmbQRwX9rPox0YNr6FIfJ7jarsdgD6yRFKELe1nixT9S/cXWixtX32DUghkq8mWTDe99B9VrbfBOP8/1J+68iL129fK7BJ+Bjy6c6LS4Jf0ga5Ylf8TggFZ7orJWX3Oxn3nQNpexc+101B48gCOOfvcSmBNodT6FG03B4pf/g20+GToLg/v494L1TWhKYegbE81rJQypsGxS+3TA/CkCl01Pj4n5uQXmnwSwfF5uTteCuuWzIjKuTrD72JvsOfTfkpxibnT2V3tq9m96nO2Ml9Tjboxp5V5NcDwxfZo9gqIhizNf9E+204WM3zae3Wn/54t21Xggz6JLEnxfXGRWPIfqDU9mhB6h/6RjmFxTbviQGItb4uievCxKsA9czpmbJ6ByxrEAF2UStvCAKPy1zz44cnQbpLmte5QQwjaaQqaWexrnLFnb/A0Pai4++ahicJ/FyhZd73Tm4tnJFYZLJqzU8EF6xSM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add Documentation/mm/numa_private_nodes.rst for administrators,
covering:
  - creating a private node with dax kmem private mode, and the zone
    the online policies place it in.
  - binding memory to it with MPOL_F_PRIVATE_NODES, MAP_NORESERVE for
    bindings larger than common memory and swap, and explicit
    migration.
  - controlling access with cpusets.
  - what happens when the node becomes unavailable or full.
  - shared memory placement.
  - which memory management services apply, the node's watermarks and
    reserves, and how memory counters account private memory.

In both cgroup guides, document that cpuset memory migration never
moves pages to or from a private node. Document how a private-only
cpuset.mems gains the parent's common memory nodes in v2, and is
rejected in v1.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/admin-guide/cgroup-v1/cpusets.rst |   8 +
 Documentation/admin-guide/cgroup-v2.rst         |  14 +-
 Documentation/mm/index.rst                      |   1 +
 Documentation/mm/numa_private_nodes.rst         | 281 ++++++++++++++++++++++++
 4 files changed, 303 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/cgroup-v1/cpusets.rst b/Documentation/admin-guide/cgroup-v1/cpusets.rst
index fb3fb6fa88cb..451cf4aaa09f 100644
--- a/Documentation/admin-guide/cgroup-v1/cpusets.rst
+++ b/Documentation/admin-guide/cgroup-v1/cpusets.rst
@@ -653,6 +653,14 @@ the cpuset is preserved during these migration operations if possible.
 For example if the page was on the second valid node of the prior cpuset
 then the page will be placed on the second valid node of the new cpuset.
 
+Cpuset memory migration never moves pages to or from a private memory
+node (see Documentation/mm/numa_private_nodes.rst). Pages on a private
+node the cpuset no longer allows stay there until they are moved
+explicitly or the node is offlined. Listing a private node in
+'cpuset.mems' permits explicit private bindings to it, but tasks do not
+otherwise allocate from it. Writing a 'cpuset.mems' that names only
+private nodes fails with -ENOSPC.
+
 Also if 'cpuset.memory_migrate' is set true, then if that cpuset's
 'cpuset.mems' file is modified, pages allocated to tasks in that
 cpuset, that were on nodes in the previous setting of 'cpuset.mems',
diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index eeeaf635754c..bcb13a74dbbd 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2642,6 +2642,13 @@ Cpuset Interface Files
 	tasks within the cgroup to be migrated to the designated nodes if
 	they are currently using memory outside of the designated nodes.
 
+	This migration never moves pages to or from a private memory node
+	(see Documentation/mm/numa_private_nodes.rst).  Pages on a private
+	node removed from "cpuset.mems.effective" stay there until they are
+	moved explicitly or the node is offlined.  Listing a private node in
+	"cpuset.mems" permits explicit private bindings to it, but tasks do
+	not otherwise allocate from it.
+
 	There is a cost for this memory migration.  The migration
 	may not be complete and some memory pages may be left behind.
 	So it is recommended that "cpuset.mems" should be set properly
@@ -2668,7 +2675,12 @@ Cpuset Interface Files
 	parent cgroup that will be available to be used by this cgroup.
 	Otherwise, it should be a subset of "cpuset.mems" unless none of
 	the memory nodes listed in "cpuset.mems" can be granted.  In this
-	case, it will be treated just like an empty "cpuset.mems".
+	case, it will be treated just like an empty "cpuset.mems", except
+	that the parent's private memory nodes are left out.
+
+	If the granted nodes are all private memory nodes, the parent's
+	other memory nodes are added, so that tasks always have memory for
+	ordinary allocations.
 
 	Its value will be affected by memory nodes hotplug events.
 
diff --git a/Documentation/mm/index.rst b/Documentation/mm/index.rst
index e9ae5cd82163..ecb83e1bdbf6 100644
--- a/Documentation/mm/index.rst
+++ b/Documentation/mm/index.rst
@@ -66,6 +66,7 @@ documentation, or deleted if it has served its purpose.
    mmu_notifier
    multigen_lru
    numa
+   numa_private_nodes
    overcommit-accounting
    page_migration
    page_frags
diff --git a/Documentation/mm/numa_private_nodes.rst b/Documentation/mm/numa_private_nodes.rst
new file mode 100644
index 000000000000..20718fcbfd41
--- /dev/null
+++ b/Documentation/mm/numa_private_nodes.rst
@@ -0,0 +1,281 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+Private memory nodes
+====================
+
+A private memory node is a NUMA node whose memory the kernel does not use for
+ordinary allocations. Applications place memory there only by asking for that
+node explicitly. This keeps specialized memory, such as HBM or coherent device
+memory, visible as a NUMA node without making it a general fallback for every
+allocation. Memory that is not private is called common memory.
+
+The kernel manages a private node's memory with the usual page allocator. The
+driver that provides the memory decides which memory management services the
+node also gets. The dax kmem private mode described below enables reclaim,
+compaction and explicit placement by applications.
+
+``/sys/devices/system/node/has_private_memory`` lists the private nodes, and
+``has_common_memory`` lists the others. Together they make up ``has_memory``.
+
+Creating a private node
+=======================
+
+Private memory is added through memory hotplug and requires ``CONFIG_NUMA``.
+With ``CONFIG_DEV_DAX_KMEM`` and ``CONFIG_MEMORY_HOTREMOVE``, a device-dax
+instance bound to ``kmem`` can be onlined as private memory. Select private mode
+while the device's memory is unplugged::
+
+    echo unplugged > /sys/bus/dax/devices/daxX.Y/state
+    echo 1 > /sys/bus/dax/devices/daxX.Y/private
+    echo online_movable > /sys/bus/dax/devices/daxX.Y/state
+
+The ``private`` attribute defaults to 0, which keeps ordinary kmem behavior,
+except on a node that already holds private memory, where it defaults to 1.
+Its value can change only while the device is unplugged. Unbinding kmem
+discards the setting. Bind the device with memory auto-onlining disabled, so
+that its memory is not onlined as common memory first. Memory blocks that are
+added offline can still be onlined by other means, such as a udev rule writing
+``online``, which places them according to the memory online policy.
+
+Private memory does not count toward the ``auto-movable`` memory online
+policy's ratio, since no kernel allocation can use it. Under that policy,
+``online`` places private memory in ``ZONE_MOVABLE``, which keeps it reliably
+offlinable, unless the ratio is 0 or its memory group already has memory in a
+kernel zone. Under the default ``contig-zones`` policy, ``online`` usually
+places it in a kernel zone.
+
+``ZONE_MOVABLE`` semantics apply to private memory as to any other: a
+long-term pin (``FOLL_LONGTERM``, as used by RDMA, VFIO or io_uring fixed
+buffers) migrates the page to common memory, and memory that cannot move,
+such as guest_memfd memory, cannot use it. Memory that must stay pinnable in
+place should be onlined with ``online_kernel``, at the cost of offline
+reliability, since an unmovable allocation can then keep the memory from
+being offlined.
+
+All System RAM on a node shares one configuration. Adding memory with a
+different configuration to a node that already has System RAM fails with
+``-EBUSY``. To change the configuration, remove every System RAM block on the
+node first. Offlining the blocks is not enough, since offline blocks keep their
+configuration so they can be onlined again.
+
+A private node may have CPUs. Like the CPUs of a memoryless node, they get
+ordinary memory from the nearest common nodes.
+
+Using private memory
+====================
+
+An application binds an anonymous or shmem-backed mapping to one private node
+with ``mbind(2)``, passing ``MPOL_BIND | MPOL_F_PRIVATE_NODES``, before it
+faults the pages in::
+
+    buf = mmap(NULL, length, PROT_READ | PROT_WRITE,
+               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    /* mask contains exactly the chosen private node */
+    mbind(buf, length, MPOL_BIND | MPOL_F_PRIVATE_NODES, mask, maxnode, 0);
+    memset(buf, 0, length);
+
+``mmap(2)`` charges a writable private mapping against the commit limit before
+``mbind(2)`` can bind it, and private memory does not count toward that limit
+(see `Accounting`_). In the default overcommit mode,
+``vm.overcommit_memory=0``, a mapping larger than common memory plus swap
+therefore fails with ``-ENOMEM``. Add ``MAP_NORESERVE`` to the ``mmap(2)``
+flags to create it. ``MAP_NORESERVE`` reserves nothing: a fault still gets
+``SIGBUS`` when the private node is exhausted. With ``vm.overcommit_memory=1``
+the flag is not needed. With ``vm.overcommit_memory=2`` it is ignored, and
+private mappings share the global commit limit with ordinary mappings.
+Raising ``vm.overcommit_kbytes`` makes room for them, but also for ordinary
+mappings: there is no commit limit for a private node.
+
+``mbind(2)`` rejects a private binding with ``-EINVAL`` if:
+
+- the mask names more than one node, or a node that is not private memory
+  with userspace placement enabled.
+- the mode is not ``MPOL_BIND``, or the flag is combined with
+  ``MPOL_F_STATIC_NODES``, ``MPOL_F_RELATIVE_NODES`` or
+  ``MPOL_F_NUMA_BALANCING``.
+- the mapping is a HugeTLB mapping. Private nodes hold no HugeTLB pages.
+- the node is not in the caller's cpuset.
+
+Kernels without private node support reject the flag with ``-EINVAL``, so
+applications can probe for it. ``get_mempolicy(2)`` reports the flag.
+
+Without ``MPOL_F_PRIVATE_NODES``, private nodes in a ``set_mempolicy(2)`` or
+``mbind(2)`` mask are ignored, as nodes outside the cpuset are. A mask that
+names only private nodes is therefore rejected with ``-EINVAL``.
+``set_mempolicy(2)`` does not accept the flag, because a task policy also
+applies to the kernel's allocations on behalf of the task. Preferred,
+interleave and preferred-many policies, tmpfs ``mpol=`` mount options, HugeTLB
+pools and automatic NUMA balancing use only common memory.
+
+``move_pages(2)`` and ``migrate_pages(2)`` can move pages to a private node
+with userspace placement enabled, subject to their usual permission checks.
+They take no flag. ``move_pages(2)`` rejects other private nodes with
+``-ENODEV``, and ``migrate_pages(2)`` ignores them, as it ignores nodes outside
+the caller's cpuset.
+
+Page cache for regular files is never allocated from private memory.
+Copy-on-write pages of a private file mapping follow a binding like anonymous
+memory, and explicit migration can move existing file pages to a private node.
+A private binding on a shmem-backed mapping allocates its pages from the
+private node, and reclaim swaps them out like other shmem pages.
+
+guest_memfd memory cannot be moved, so a binding places it on a private node
+only if the node has memory in a kernel zone: memory onlined as
+``online_kernel``, or as ``online`` under the default ``contig-zones`` online
+policy.
+
+Controlling access
+==================
+
+``cpuset.mems`` includes private nodes by default, so any task can bind to a
+private node and use up its capacity. Use ``cpuset.mems`` to limit which tasks
+may use a private node. Listing a private node in ``cpuset.mems`` permits
+private bindings to it. Tasks do not otherwise allocate from it.
+
+In cgroup v2, a ``cpuset.mems`` that names only private nodes is accepted, and
+the parent's common nodes are added to ``cpuset.mems.effective`` so that tasks
+always have memory for ordinary allocations. The parent's other private nodes
+are not added. An empty ``cpuset.mems`` inherits the parent's effective nodes,
+private nodes included.
+
+In cgroup v1, writing a ``cpuset.mems`` that names only private nodes, or
+attaching a task to such a cpuset, fails with ``-ENOSPC``. When memory hotplug
+leaves a v1 cpuset with only private memory, its tasks move to an ancestor.
+
+Cpuset memory migration never moves pages to or from a private node.
+Revoking a private node suspends bindings to it, and its existing pages stay
+there until they are moved explicitly or the node is offlined.
+
+When a node becomes unavailable
+===============================
+
+A private binding applies while its node is online private memory with
+userspace placement enabled and the task's cpuset allows it. While it applies,
+allocations use only that node and never fall back to common memory.
+
+Otherwise the binding is suspended and allocations use the task's common
+memory. The binding is never rebound to another node. It applies again when
+its node becomes available again. If the node comes back as common memory, the
+binding acts like an ordinary binding to that node. ``get_mempolicy(2)`` keeps
+reporting the original binding throughout.
+
+==============================  ==================  =========================
+Event                           New allocations     Existing private pages
+==============================  ==================  =========================
+cpuset removes the node         common memory       stay on the node
+cpuset allows the node again    the private node    not migrated back
+node is being hot-removed       the private node    migrated to common memory
+node is removed                 common memory       none remain
+node returns as private memory  the private node
+node returns as common memory   that common node
+==============================  ==================  =========================
+
+While a node is being hot-removed, its free memory is no longer available, so
+faults on mappings bound to it can fail with ``SIGBUS`` until removal finishes.
+
+Allocations that cannot use ``ZONE_MOVABLE``, such as guest_memfd memory, ignore
+a binding to a private node whose memory is all movable and use common memory.
+A long-term pin migrates a page out of ``ZONE_MOVABLE`` to common memory.
+
+An ordinary policy that is not rebound, such as a static binding or a shared
+memory policy, can name a node that later comes back as private memory. If the
+task may use no common node in such a policy, the policy is ignored and the
+allocation uses common memory.
+
+Exhaustion and OOM
+==================
+
+A private node is a fixed pool, like a HugeTLB pool. When the node is full and
+reclaim cannot free enough memory on it, an allocation for a private binding
+fails without invoking the OOM killer and without falling back to common
+memory. An access that faults in user mode then gets ``SIGBUS``. Kernel
+fault callers keep their usual allocation failure: ``MADV_POPULATE_READ``,
+``MADV_POPULATE_WRITE`` and kernel requests to unshare a page return
+``-ENOMEM``. Remote-access interfaces may translate the error or return a
+short transfer. Allocations succeed again once memory on the node is freed.
+
+A failed attempt to allocate a huge page falls back to smaller pages as usual.
+A memory cgroup charge that fails after a successful allocation is handled as
+a memory cgroup OOM, not as private-pool exhaustion.
+
+kswapd on a private node that permits reclaim never invokes the OOM killer,
+even when the multi-gen LRU's ``min_ttl_ms`` protects every page on the node.
+
+Private pages are charged to memory cgroups like other memory. Reaching a
+memory cgroup limit causes reclaim and OOM handling as usual, and memcg reclaim
+also reclaims private nodes that permit reclaim.
+
+Tasks whose cpusets overlap only on private nodes are not chosen as OOM victims
+for each other.
+
+Shared memory
+=============
+
+A private binding on a shmem-backed mapping, such as memfd, tmpfs or shared
+anonymous memory, applies to the file's offset range, not to each task that
+maps it. Whether a new page is allocated on the private node depends on the
+cpuset of the task that faults it in. A task whose cpuset excludes the node
+allocates the page on common memory, and every task that maps the file then
+uses that page. A file can therefore hold both private and common pages.
+
+Shared pages keep using private memory until they are freed. Unmapping the
+file does not free them while the file still exists or another task keeps it
+open. Truncate the file or punch holes in it to return the memory.
+
+Memory management services
+==========================
+
+kswapd and kcompactd run on a private node only if its driver enables reclaim
+and compaction, as the dax kmem private mode does. Writing to ``nodeN/reclaim``
+or ``nodeN/compact`` fails with ``-EOPNOTSUPP`` for a private node without the
+service. ``MADV_COLD``, ``MADV_PAGEOUT`` and ``MADV_FREE`` act only on pages on
+nodes that permit reclaim.
+
+A private node holds no emergency reserve. Its zones' minimum watermark is 0,
+and allocations from it are never granted access to memory reserves. A node
+that permits reclaim gets low and high watermarks, at which kswapd starts and
+stops. The node's memory does not count toward ``min_free_kbytes`` or the
+other system reserves.
+
+Free page reporting leaves private memory alone: its free pages are never
+reported to the hypervisor.
+
+Private nodes are excluded from KSM merging, THP collapse, automatic NUMA
+balancing, DAMON actions, demotion between memory tiers and HugeTLB pool
+growth. A KSM page that is explicitly migrated to a private node remains
+shareable while it is mapped.
+
+Memory hot-remove and soft offline migrate pages on a private node to common
+memory. Pinned or otherwise unmovable pages can still prevent removal.
+
+Accounting
+==========
+
+``MemTotal`` and ``MemFree`` in ``/proc/meminfo``, and the totals that
+``sysinfo(2)`` reports, count common memory only, since only common memory
+serves ordinary allocations. They also leave out private memory that
+applications can bind to, such as dax kmem private memory: a mapping is
+charged when it is created, before any binding, and the charge is not tied to
+a node. The overcommit limit (``CommitLimit``), default tmpfs sizes, the zswap
+pool limit, DAMON's free-memory watermarks and other limits sized from total
+memory follow ``MemTotal``, so adding a private node does not raise them.
+
+``MemAvailable`` counts free memory and file pages on common nodes only. The
+dirty page limits count free common memory and file pages on every node, since
+file pages on a private node need writeback like any others.
+
+Other ``/proc/meminfo`` fields, such as ``AnonPages`` and the LRU sizes, count
+pages on every node, private memory included. So do per-node statistics,
+including ``nodeN/meminfo``, ``/proc/vmstat`` and ``memory.numa_stat``.
+
+Limitations
+===========
+
+- A task's OOM score includes its resident private pages, although freeing
+  them does not relieve a shortage of common memory. Since ``MemTotal`` leaves
+  private memory out, ``/proc/<pid>/oom_score`` can exceed its documented
+  maximum of 2000 for a task with more resident private memory than common
+  memory and swap. Resident device-private memory is counted the same way.
+- Commit accounting is not per node. There is no commit limit for a private
+  node, and under strict overcommit private mappings share the global limit.

-- 
2.56.1



