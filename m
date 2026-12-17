Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEAB0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sG6lkubr
Received: by kanga.kvack.org (Postfix)
	id 9229E6B05B6; Thu, 17 Dec 2026 07:03:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A4B76B05B7; Thu, 17 Dec 2026 07:03:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71E3D6B05B8; Thu, 17 Dec 2026 07:03:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 496E06B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:03:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DA644A02B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:38 +0000 (UTC)
X-FDA: 85553340516.07.10A0D3E
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0058CC001E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:36 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sG6lkubr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509017;
	b=R2BqiJF3ApY/scVMQsHh6XoCr0Rx1vM8tdRecX24T2+lteXsDS5fmp6Ffy9JZ2X0Nx7lA+
	vz63chRj/QUzxznydU2CPnDkj9Its71hFrMHzGSSjd73Aeqf1LSv81iBrmBpKMxF8KrX6k
	UzY+GLRhKgDApUndkJFVs4geIm8kDbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
	b=ENUirCa+sLiEHkLEICrWfPtL3yxVNX/ovg1usdEWXhxjx+EbOA0ZacXaTBp+iiPZRtq+fO
	XOpvva/9cQEerxaDbmh7YQ39NV8OTHRuoxGXVMDTziA55ni9FIQLMWYT7Vw43MOB5QiyDw
	Xlrani470ZxUBe+EpmfGNYb0G4zEs0I=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sG6lkubr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso66467b3a.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509016; x=1798113816; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=sG6lkubrDDXhzcjfk/Lh40n1Qvs1rTeQuc6ZakMleaOXrq7wuRl3aE47kblgJeyA1/
         FECbflRGpengepLc4wdy+2HGdVkWg+pjtg98RYPXSKGI6zxHNZcJhyl4ekSX0/kxXpPr
         y0jx9Ke6yOQ+IbFTigwlyBtxt0JyY8EE8Wum9Vi28Jue8uwTfgay+1G/CU4sNaW4oUcT
         aANUxAAay7sJlQ44IsMnEjj6+2afthOVF1UiKXdCDh25/uDZgCl05MSneq8smM3ezgEi
         yLsQp+GhF6cXaC6uHk8j7slSscwsnRxYlqSrN1yw/VNuWIB0R9WnLaOzG3X92Vf2Fz8k
         X1Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509016; x=1798113816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=yd/YS2/asGjV+aQRtjDpvQsVioJpfwRPH6iXsz1aneO3TPwqHtxNHXpXI1Dd/Oal5I
         FPVi+hnVm8ia6UUmOBCTykaDMf84qR+Agza9QwmvXO3q3e+GKjvuHRRxSmLETK29BJcR
         kT6M0qDFMAzUUID3YGm8i2v3Hva87fIfQZBm/Bn13iw47rm/pqYaHhvA8/OPaCXrrI7X
         /wVCdrS13SF9DSXvYD7yFR6rSfDr5nnDS2I/c+rBOr6W++ZIDckiQEL4et8RhBr+qS8p
         XhVwafacnhklkv4xg2Ym0Y0bmV4koBqXqFWobvtePG9bIpI1Waat9GknelUXZ2sFdfLD
         itSg==
X-Forwarded-Encrypted: i=1; AL+hErEgi8ykKRRuxThfAqnPd0Qz1wv39TYv9vjhRtw1cmg10zEW0BXYHGX2w6bia1HV7fG/WwiMylx3qA==@kvack.org
X-Gm-Message-State: AB4q+uG7XvMTqw9ACb5/RIg+YxDbuY1vRKtxTwyl7GtEFssvfIdmhexY
	nVuc8+aj+TXWK+I4gF5Q43jUuWk3BuNqRh3HtEGYEw8DnqYFJVORil9X
X-Gm-Gg: AZFdTZdmTAbpuCaMwshfm953dhfUZh8mK0oSnfrsjQo79etFiPNYj0prd2bfTDt9myB
	/S82SskrEgxenN9NC/3D15wl/J08nclK6/2aOPL+SL4+UqyPo7RmbCDu9LhTfW3kzLIu47T5aRm
	8mLxzmIa+kXABZ+4oVGiXAiyXsJfWduqSNkcPtK+IOHFUoefTVtlQvha3c2sqcjnMIyVjvcjt97
	uYecDUuA68p06fbWbghc6EgLvpmga+2vvPc30DanwTah7lbFVltOPbx9UBzjaG0OKLypo+ieSa5
	Zz7eW0rW5D3hwFxvui+kJ1SKS9yJnVdNCQjtmyDuPZ9tv4g7Z1GiDvGVGtGP52H5m4ccPfZoIYI
	HXcxdVSMBOAA07ZHa5VT9URTi7uCYS2HRXxtuc+SZox6HqdT6fPQBNXcx5BHtAZsFIPEDo2+zmB
	9Pc71nWpaE9F2HD6fGu/3vihT4vXsTidzpd84mVYvEgxaiE2Df3xXQIFDsRDeXKlUERH84XmCjU
	liOztwKyl9lr3Qr0Qoi+TuX5BnnZ9aDyG3Rw75fMrjFpKVbd4eMwf4ZbyTcuSK+h89HXcq8htgB
	2tNP6vTyrTS9ZYb7ZQJiz4JFeJBiVDH3wt4aAT6JtyTiIRZreOmigYkQRnQIZBIlkBAV1mG2XED
	fferB447b
X-Received: by 2002:a17:90b:2243:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b96f3c0d6amr2228500a91.0.1797509015725;
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 4/4] mm/mglru: update the docs for the per-VMA lock walk
Date: Thu, 17 Dec 2026 20:02:21 +0800
Message-Id: <20261217120221.4124777-5-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0058CC001E
X-Stat-Signature: 5e6erdy5ijyo73no3ftzofh5awm3unep
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797509016-770534
X-HE-Meta: U2FsdGVkX1+JxW+s8dbd0waSe+yL72EH+z9xoY4UUt3vCOG9yqYsKNVh922gQMFcfNbWXMk3eZVBm2WBiZGTjEJMFkPdkZcCZ3rVDuIbDxUS94LYTmn+IbHI+MP2HS5gHy29t++N7wq+Fqn4XS25xHP6uuQfoylooLBIHiNsXE7FjNI9EDOWgzKCkiFeiSRf6kKLR/45qcIc1DkRh2d8/tq/FBTs8lAmp7PEZmLIyUz+jZzeW/+nW0elyA4QV3p7eHWnEklRxuvLfMwkGJMi3xm5RHRSOZM/iPngGNq8Gvi/v/c++qumBXgurYMJH68DR2C/Gqav9gbG/P1/qnVwiS4+rXKG4wii+WnokqmfyqD3EiQei8N2d4miqJPuPCv+5by7aoB8txXCeY1/DMQ5EtdWuNQGLDqakmYZv+o6S1rIRWQ78Q0DrwUHXm/MR3IcoUVmJRC6QeyzAV4lfZb5v/1eGeGjfYyxaODE2OIP4XBfKTJSWKchv/wgBS+7puZeqHGVC7P+IHAN+FHRjaRgFNZ0+oWg1npeLlIKQD1OgcvHO5MvgcL8S9diboi5vgzWtD2WciEHbZJJigBqDh/3dpwHZY3RElUrtMPKT559aiRpVUOXUk8MuCmcYP1Fn6JwDvSLWuuvNwJN1W39PrKvRdY/izCbc/04lgzTe7F7Ja/ok2mSgf77EeMMcRBNIzejsSqhoa7LdRnLnVBC54grhS0mXWpI3PIHu+SeM/h0bzBElCndW+pCUawcXw5tFevobyF2ddYENpH8AqIg1hiAhhgIBM21XrfpF4sWDNLLE50JNo71kXd3XCLcBVNL/N/3XBeSKCl8FARumUIQhyqlUQiiItxfY7ZdwcHtVhqInbwisw77L1TMOsIiMr7wIg4zJ5cTqc6FCfic4IJzxAnSy1l4Q2o3oASWna6FIrHWZxgdqxYEk9lEbCaXKLwyk9ITzWwtXZhNkPDeqKDBLi6
 OQru8f38
 97h9PGKpXwP/eZtrre7Wo41CA5vNonPkalRlFaS6bVa4l94ZRZSGPXsgTJWMDkGpOqis4SrWsPWoH7uPNQ49v4wQxBjtqZFCgGUATvZDSV2IyXxRbdM/ra4tFKExIqLGSln7xPZt7bKn1JG5ku+Jz2NMvQatpzBkhWnaBeoelfG8lSo6yV7RbnjVv7TQLa4wX9Ji065e4Kjn+VWw9ejwmzMgsXCOPbKTsDRQlcc/PLyuw+yVcNVBoX89OI/54xG+Ap3VKwuJwz7/vc1JxxZVTVX5ys//UNvHLfVhJz4aV7aaZ9yVw1UBpgjBXHH5JccaS/HYfvb0Fm6kNw7Q4aoZrbw6nCI3l1NqIIh5HMfCLk9k1me7OimeUAxTI19W8fAHb9VpEiUwk9P2+mCOSC62WgLvztFLqWu9CQ7qSfTZZd6mt2cUyclwasNhkQn3cKwgrKMZIk7cOIqBkWvxpl7mNaBhACJqf2BC63wlmndUwld6MrcrxsxZvxSuCmHRsxqHAN8VwIFnh8TNRDJ1G4nazszJpWIoKuxPdvZhBwIeMxPqOMHhVBV8Td5eoEqHgv9DJLeYpeu9VG8d5DAm7NmTt7g2VmVitdIWx8FTOe8ZcgBWEAV39RYbqh2hRILrZrzAKTzJZBWRSsCHMtsjL0at7fCRluobGXCOGqIHy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

The aging walk no longer takes mmap_lock, and walks each VMA under
its per-VMA read lock instead.

Update the design doc, which says the walk calls walk_page_range()
with each mm_struct, and describe the VMA lock handoff. In the admin
guide, the page table walk no longer worsens mmap_lock contention,
but it can still delay a writer to the VMA it walks: say so instead.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 Documentation/admin-guide/mm/multigen_lru.rst |  2 +-
 Documentation/mm/multigen_lru.rst             | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index e59621fb052f..c36e6de1a010 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -38,7 +38,7 @@ Values Components
 0x0001 The main switch for the multi-gen LRU.
 0x0002 Clearing the accessed bit in leaf page table entries in large
        batches, when MMU sets it (e.g., on x86). This behavior can
-       theoretically worsen lock contention (mmap_lock). If it is
+       delay a writer to the VMA being walked. If it is
        disabled, the multi-gen LRU will suffer a minor performance
        degradation for workloads that contiguously map hot pages,
        whose accessed bits can be otherwise cleared by fewer larger
diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..c0b3a8e36a4d 100644
--- a/Documentation/mm/multigen_lru.rst
+++ b/Documentation/mm/multigen_lru.rst
@@ -118,8 +118,8 @@ generation when it finds them accessed through page tables; the
 demotion of cold pages happens consequently when it increments
 ``max_seq``. The aging uses page table walks and rmap walks to find
 young PTEs. For the former, it iterates ``lruvec_memcg()->mm_list``
-and calls ``walk_page_range()`` with each ``mm_struct`` on this list
-to scan PTEs, and after each iteration, it increments ``max_seq``. For
+and walks the page tables of each ``mm_struct`` on this list to scan
+PTEs, and after each iteration, it increments ``max_seq``. For
 the latter, when the eviction walks the rmap and finds a young PTE,
 the aging scans the adjacent PTEs. For both, on finding a young PTE,
 the aging clears the accessed bit and updates the gen counter of the
@@ -163,11 +163,19 @@ An ``mm_struct`` list is maintained for each memcg, and an
 ``mm_struct`` follows its owner task to the new memcg when this task
 is migrated.
 
-A page table walker iterates ``lruvec_memcg()->mm_list`` and calls
-``walk_page_range()`` with each ``mm_struct`` on this list to scan
-PTEs. When multiple page table walkers iterate the same list, each of
-them gets a unique ``mm_struct``, and therefore they can run in
-parallel.
+A page table walker iterates ``lruvec_memcg()->mm_list`` and walks
+each ``mm_struct`` on this list one VMA at a time, calling
+``walk_page_range_vma()`` on each VMA it locks to scan PTEs. When
+multiple page table walkers iterate the same list, each of them gets a
+unique ``mm_struct``, and therefore they can run in parallel.
+
+A page table walker holds the per-VMA read lock of the VMA it walks,
+not ``mmap_lock``, so a writer to an ``mm_struct`` only waits for the
+walk of the VMA it modifies. It skips a VMA that it cannot lock
+instead of waiting for it, and a later walk may age it. Within a
+page table, it hands the VMA lock off to the next VMA in that table:
+it locks the next VMA before it releases the current one, so the
+page table stays valid.
 
 Page table walkers ignore any misplaced pages, e.g., if an
 ``mm_struct`` was migrated, pages left in the previous memcg will be
-- 
2.34.1


