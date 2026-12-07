Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A21C8606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LXrTFSIm
Received: by kanga.kvack.org (Postfix)
	id 69CEB6B05C2; Mon,  7 Dec 2026 14:05:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 674386B05C3; Mon,  7 Dec 2026 14:05:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53BE26B05C4; Mon,  7 Dec 2026 14:05:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2B0E06B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:05:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7C0191A062D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:16 +0000 (UTC)
X-FDA: 85518115032.06.FA56D2C
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9073E180009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LXrTFSIm;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670314;
	b=q2Xz8lQ1PMzFqCo9bz8l26E6wYFwQwOAGt40YTysULz7OZ5Ku6MaxPK3uT8k4pgji4FnsE
	lANKEYb6wLQIRTSRVG7L0MsAdFKwVstXRlXpVg9grf6PgoqZHnPlZdfnHdpBZmPiGBkVRg
	l0oUsi29n6y5F/uIOAPI4qnmzt8cIzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
	b=bOXEZY2Fe47V6gV1eVzVSPLE+3Mx41LxWfRowusQFeHdT8BCW1jcRahEZhOqyTnrsjP9oS
	88Ck74zizK0MU5k5gqdFhYAJbaxQTUtTL89qfiVu251bg3Y6zmHy18ryYyZXZ5+UnZVG2u
	2K3ucV7ibMTyEPfPwx5RcnZzr75HjkE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LXrTFSIm;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b0dba37a7fso27144577b3.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670313; x=1797275113; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=LXrTFSIm9FPolEJjkQ4CEeniimM/jDTL8Rxdl6XQ6VnXmfs/ahqEjnCkvjaC3IJ5wu
         FkVq+wwcuQJvD5JJtvDcjwEePkwgTC5Q68qnePInM3ghqacJfH+CIoQbMiy9Zsvj+bZL
         kK18cxAbnYdf2T8rlkD3CfKu143LI3UvlEmFA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670313; x=1797275113;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=JTzzDUEcRYfPLEzGhBW3UIJlAIhDqfLtsgpkm1Vr2zrhmasbG5kwGjeEzc8ZR3gcqi
         Oj3LZGF8jc2maXyrvrT6wgDMWtMB9t6bZIJa8s7oljOV3o4cwInWco/G2d+4xvnMswUF
         Rc71HqNcy65tPC/68ZSLkivIiaMKn1Nvxa1fu0qt+nqefOabhLCjVw/Q/QpYF2UApWwd
         hN1sCOgGWWvjl9GVplz75gWyDSMcHMVrVdxacbF5nYdADezMEyzfxJbuGVUT5icC421v
         nYky9XzIIVpxCNW593NfERbZxG8CF8o4nVm8P5QAyCNBQWV1rcVqHnalF01BdCI/J46V
         0BuQ==
X-Forwarded-Encrypted: i=1; AL+hErHtlb3myahFCfwyytNy2v3SKF19qsmPyt7qwXab0GA4sasDphxPYgelnEH67HT18vCFyMInDR7Zdw==@kvack.org
X-Gm-Message-State: AB4q+uEe9vQ635VxRJIPE9ockOrPczPeOvMAjDwZLCPcObH8pucBBcuK
	f5uf+rr/8ildtbKQygL998FuBgNLGDUL6zXipAP6HhpF8gAjUWZ7bMqUqVujVMGHefI=
X-Gm-Gg: AZFdTZcoGbnyzxINPiTH4dXocFy2pKiM50Y7FsDa+wgT2ho2T0leJivQffYFnRHbdJS
	5CCClko4wbmkpeiCTW+JQVThzh6Fj1Z0T3hQ/v16cj4GUk0D9lt4lsGIPr4HFIWMTssHPm1ZBAA
	lPLUkfCflUfyoCe1Bg1XIdK2CBK5a8VFup2BIJiZ24zPCedpHnBe/37kURVPOjdFOYoiAwD3o5M
	ou1o9UmjZfv39C9MMFwy3sEca5Z22MRFjeiGxKMtR49YQ7uNGn6mY+S3s0V8JCANWLLcNoT1Vkj
	SKxSqL9Nfj9WPXwD17cjK0Iz6KXTeMZuwc0si5JlVM2l2U5HnrVQFXMsSNh9V8lmE5DOf1QD0kh
	+UnsQdMHS//Axz6eV+8XEvDDnqHq++fp79mULUmL+zCt8Qz0fOT6/Mkuni2JjzqkhOJD7NClVDG
	tt0CRFIq9gK+yGh8opZlL507226StEW85LmT7BFrp2rdYgjijfKJbUfokGWRTijkhnOrXrIYG2C
	ILrWUp95tIAGp2c3qCwH6XdmrdCEYrKwtSokr5H6DoCFTG1/ydfsHjIgfV4Etcv5xNf4FvIkVTc
	47PxkO6nbDmdjCEXuARJh8eMMRpwghWk2lXaqAYZsk12Ktop/n++Sb9s16E7Nt18DobKGqqWTML
	h06r/GJlcBhbaKay+pgjJhsxZZXVnpNh7YM/xW8F4W9UI+4ThgP4Va/t1Xulo2q6w7LkQdjbmjz
	Vr1dl2oO8UuOVdIQkj0IR4jRJJYwX3yKIhDCPmmlxbUVJwZcX5v+MMZ3YG7VmKfOWZ1j3vi5A9p
	Rc4Igw8yNqk16yleJS75vQ=
X-Received: by 2002:a05:690e:c85:b0:67b:f3b8:aef2 with SMTP id 956f58d0204a3-67f72437888mr4369592d50.25.1796670313329;
        Mon, 07 Dec 2026 11:05:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4651011d50.13.2026.12.07.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:12 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:11 -0800
Message-ID: <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9073E180009
X-Rspam-User:
X-Stat-Signature: tor9a4uuj4j4dtp63f7kmkzpeqfrnmgk
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796670314-686322
X-HE-Meta: U2FsdGVkX1/e0HgB6QR9mRdx1BjEbaXb46K2jLv681isc/p3juPf39Lvxi60PtUsQTTDhHdX2RO+cLVnn7s3wSt1qf9In37Xy5w/WWVZEXqtKsJVJpAcPJC6fdVTDOdEP/uuj0NS7dqnJjIZJ/LcdKqc67FURmTDlMwkIgzQ9Oz0f2VtxDRgVjdnrIWXg6DqisYJGh/KyqrcS0TbZTiuDHz3A6Ti0cFzVNcxZ/WT0fdBpJeukNQvnor6RC2ieSmTBvnlJnVDozwox7YlHSyBokcQxzKkSCFR5Mzfv9S0ImmbZb4u6L1BSj+NlScl/WyrDDJmtkaOd+D0IFsJeijb2YDjjBTGVAJgSoCu4ikdAxfpbV935oGHm7HB9Yl8leoebkMZT6QL3e6Bw7dOIsyagUwMIEVFNhwvhn0pmlhEaFVzShzGE9r8cLaJS9vu6BPP9CUgi9oH+XOFQ6yL3k89RWzjXSk6JFsz9GKsFPeIi8rt9q7dWFfXDgbawuf2c2BQA8JBSKVw/9rMOlzQyxU5ezNLjb41GZ56EcFaaRGKB5C07BTgysorlAg60xNNS7DCH2xAuv1TWmxWRjnGKhEOEw9IN/WFmkUvoqB0/NfG3Xb4CqtHo2AKOeA2epjbyICEWUiEIYqn6u/RGeaJw7Ok0SXv8hih8SLATzScjBdJXGQ4r+X6z80uDAonBU1YSEgXMaSInrbSSDBEgjANFHCxV3pPVDwhcur/RjbL9mxvaJmtXyuNtKbxEFPXMwvHGLF9LbQjybFoaQrYtLWYBo5jJOk/FCKulDfLIMYYtwdtPdku9tGiOT0NsoCKAjbe4ZrVEgk+JglX8yTj9Y+1MZJWV0OYVxpRDd+zHVyxxyeLb4k1gUjMnfOPXYWiN2uNgxCuZ2aVXyVbeM139x4Cwo4oaiRuT2xGJdzUn9aF1Hcr98umWagJHcgHC194QLO2zu1k6KUE+o9vD3/pDb1fH+o
 Aeu5UB/L
 2oJwGE8L20CaIxVkPK0c9p8akdaPuLyOke7+bcEKP8tmPoY6ASQ/AJCm2CgRbXEfxjFcXZzztdTFwY6XlmL5Lt63dCgSfwCdMwHRDfIfaW6mYNzfVWbXqXH8OAa+ZKAMR6/0J4iUXTUorPDjXR3Qimmubl0pGTkFViqfayLKf+L7KL8t6E9POSz96+E7u8q7FQjwSb6TW91tnHFT4EULpPhF79a5LRYMOZS9OKNtEU7VW0GH+9N+BGxA2MIZZonZQLdHVNbVjLwJW6vM8PXb0g8f7dg46qqy9SMU2rjYXJyrw/fe6BZElZof5Ky1Wn4vCVxPv9lUaUyWcfT0AS1v97x8FJGpr9P70xm00ZGQiFIL3D1RIii1kfnIJvwZAqv3SMF5BL4Zxhc3JuK8HzeMF+s1bFH4ockpyLNs0VST7SW9tBk0Wh9CU1ni2BpvQw1By3s98unLCx1iK4l9qXuGxt+O2qOi3i8LS3N5jK4AEVqZWEf+2txufEV0gJVQPg2FWr9LqWcyB8ivHVoCFZdop5r0n8rnRBgV25kcFy9AoDbPY3flIJlDdVjl+4f1ed4J1BfVrnC98/meot4S62kLOtOapuUG44rAWkIPbVrfRcnat3Gz5fAeD5scWlRYUiDgCqejhaM8ZRS6yXMa6t3VZidXWn2sWvCs4asYlMa3u/vna4FX4STh9SWx44nQVZgQmHMYCNzj8/+joxwUJobgH0670tQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

Doing that then leaves obj_cgroup_uncharge_pages() having
__refill_obj_stock() as its only caller. gcc then unhelpfully inlines it
there, which made kmalloc() and kfree() pairs 1 to 2 ns slower, so let's
also mark it noinline.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index fb766ef066e4..d47c1d98282e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3273,8 +3273,8 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
  */
-static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+static noinline void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
+					       unsigned int nr_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -3348,7 +3348,7 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3366,12 +3366,11 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 	struct obj_cgroup *objcg = page_objcg(page);
-	unsigned int nr_pages = 1 << order;
 
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1


