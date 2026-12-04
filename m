Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AF1C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bgygWWuP
Received: by kanga.kvack.org (Postfix)
	id 9F0936B05B2; Fri,  4 Dec 2026 16:57:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A14E6B05B3; Fri,  4 Dec 2026 16:57:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 891FE6B05B4; Fri,  4 Dec 2026 16:57:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F26436B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:57:27 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3D351160608
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:27 +0000 (UTC)
X-FDA: 85507662534.26.6E1B83E
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	by imf26.hostedemail.com (Postfix) with ESMTP id 58C9F140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bgygWWuP;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.57 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796421445;
	b=2/trB5LtNMKP25XIfO1tv2Nzb7ahEzZPKnx8KQcQ3m8QPvzevqfIiAoAgQRdSKWrjEYn33
	FBGxuYRjvfCbJeBj2IEM3SiJeUoLQh0CE18IkAItjzGw3pYcCSMud8hlswo7SGIYfx+pry
	3uNFcN05D3cKVcN+OCRaAWqwxtNHX44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796421445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HHEmSlaN43qz0bxCivdNWjI8Bfv326motVfgEh6z1YI=;
	b=phgE09E8K5/fTdbJokO5cQK0kwlq1KKKtOnw6R7Zc28VLenhRhzWBU2tw0IMcReiTN3J+k
	2uRcZ80Ca/uFhp55VdwJ9w/963Mib1c7MZ/O7GN67VgdLHoowKPWdDWz8SlgGoLoQx/Qrr
	jJ/b/NnRaJ76P05nowk/fG8dh9xYN5k=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bgygWWuP;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.57 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RpabAeC60+IvT000vSmswQYbo6b9UKjFMs0CeeqCFdg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796421444; v=1; x=1797026244;
 b=bgygWWuPKwnn4qJaQhnIGRg3WucOYjdCSgqaduORnIaT5HSeKtev7TUciAQFxFy5C9fDZQlU
 QPF4Z7R+GO6i4OawbyvJJ+jrSktroUWDrOZ55VyCTdT7F1CPNE46YWu1xBao7AYVK7N7ME+cYLi
 CpvfQSF//evyuceLbtbW0znY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id dd04475811b1da30;
	Fri, 04 Dec 2026 21:57:23 +0000
X-Mizu-Trace-ID: dd04475811b1da30
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] memcg: make memcg_uncharge_kmem() NMI safe
Date: Fri,  4 Dec 2026 13:57:09 -0800
Message-ID: <20261204215709.4129739-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204215709.4129739-1-shakeel.butt@linux.dev>
References: <20261204215709.4129739-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 58C9F140003
X-Rspamd-Server: rspam03
X-Stat-Signature: 53hw78mncegsji86haqrgbynbcmw8qt5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796421445-125754
X-HE-Meta: U2FsdGVkX19Rjb4TcYYVWL2Yc7U1OAQc6pPfbBcpHTYDLFm33kFjCJs2Cqz2VEyUTb5IKSqSVYD2h16+08einvHOu4QOUpXSumqREs9EiDW8801tp/x/1TK0Ry82dkgUD7PZJLBys3ZFveL0XO0yABMxuVhWk8FWQvyboBBRI3HCXAzWSK8Xl2duQZoZdGlwirPSvLX0Havt+0ILRRqG5Pp3vPnH+iXkwbSW8jpRIUkqKUlNhFkmV/RQmtjNvZE+WmluJJUbZ85ItRM/5pwBexOBxA23NKlgZ+VKHTVZDdEc7jlWOmJfLcn5ZazouvoX8w6WVslZsb/QXw0FzoKO3WAalLjBz/nse0p6mtl86gYRBRbpGxm+7Ko4sirzLE3VMJW4re3YScGEP5jLx25u4Pd1P+M1dshp6yHmplTk4v8bQnibJKHJ0TMgD6SXVUAfzxZbUoR11gwmNFu9/pl4uVd97TvLBa7X186NJ45XulaF4UZuX5VOe+USLnRyaomK5jxc8eCmHf8ZvveUS6J8ZCiODu++L5ei52F7kEiYSetCMwzNFs1q9UqeTkdlO/whFmcsifrswA6HXj9uQromuynBFohKym8UaZPABtBFRJWRgHouEvgVDSuutuiHCw36j4jZ8tEkOH2qEyoBtuuWvm6v2mdjfwwuk/L/heamk2lEh2uoqiUDeikcs98516FxxdJfhUtplKvs5vCksd3D1kcplYEF7D2B+qRgfAN4fySjC9jp9J2z2sx1YvyWtnLFmKbiIV57v0ovkIJ7JxayH2lipVrYTaw78Gd4qbyXOmwHbn1yRleMic3nZyXOKc4rzozGCpv7Q3tqflzQO+VPJB83buPpkg6fE+flrDw1tSr9SaU3iNUnIRC7lbmAQ71DcP77fNy86+yrzN1mJ6IZoTpVA165GOY49ZLPdmlOA2lcLKGmEm/qA+RzRkelB4Ldp1MMh08QGF9GEWRXcMz
 E+ySqwj2
 zEfQCuxVJ71aX6ROdddft40AqOQJ9YL36TPw0bE/fnG4EsJvpxsJkHReUHcRtJLiN8HHMOqTYtioumiU+KqAf0XpfizDjBcIcqLlH/nZjkKqBM+8vgoqJ7l6OD7fbvZWo+jybGk7cPOiTM3tepY+eMl82dHe8BT6VECMu6PCEBifJanFAwmuaxX0UGMW4Oj2egENObiOATZKRj6SdwpGokuqnghzpEwPP3/BpqdFJoBJrJi5geOiJ00lM4z2SFDdI4H27Pfp43y3n0fSWm4joH9rehJ6TrqTykRPO/jukoiL1VQqNP9dhS5v18uH4ERFvW8RIyHD/Zuyi2IJcWcR27VqMiaaTVlfSCMqtmefu8TB1eBtNUEW/EnatMyUR4eMvRPXVslZhv/0op8Exbn1lVc8yMfOmU5B+boHy9lagRHVsQ8VrdKGD7QgcpWO9iav3Gi+NOTogtJOtk2tZeNdz1adcOZkSzwNwnd4V7nVp4t9VU10=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On architectures where this_cpu operations are not NMI safe but atomics
are (CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC), MEMCG_KMEM updates that
can run in NMI must go through account_kmem_nmi_safe(). The objcg charge
and uncharge paths do, but memcg_uncharge_kmem() still calls
mod_memcg_state() directly.

memcg_uncharge_kmem() runs in NMI when kmalloc_nolock() or
kfree_nolock() has to evict an object stock slot that holds at least a
page of charged bytes:

  __refill_obj_stock()
    drain_obj_stock_slot()
      memcg_uncharge_kmem()
        mod_memcg_state()

If the NMI interrupted mod_memcg_state() on the same CPU, the nested
read-modify-write of the per-CPU MEMCG_KMEM counter, or of the rstat
update counter, loses one of the two updates.

Use account_kmem_nmi_safe() in memcg_uncharge_kmem(). Outside NMI it
still calls mod_memcg_state(), so nothing changes there.

Hitting this needs slub_debug, because on these architectures
kmalloc_nolock() only works on slab debug caches. It also needs a base
page size below 64K, because an object stock slot holds at most
U16_MAX bytes, and a kernel without PREEMPT_RT, where local_trylock()
always fails in NMI.

Kernels without commit afe9ae3fda96 ("mm: memcontrol: factor out memcg
kmem uncharge sequence") have the same mod_memcg_state() call
open-coded in drain_obj_stock_slot(), or in drain_obj_stock() in older
ones. Backports to them need the change there.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memcontrol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 53e688083350..4289eb5a6d06 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -136,10 +136,11 @@ bool mem_cgroup_kmem_disabled(void)
 }
 
 static void memcg_uncharge(struct mem_cgroup *memcg, unsigned int nr_pages);
+static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val);
 
 static void memcg_uncharge_kmem(struct mem_cgroup *memcg, unsigned int nr_pages)
 {
-	mod_memcg_state(memcg, MEMCG_KMEM, -nr_pages);
+	account_kmem_nmi_safe(memcg, -nr_pages);
 	memcg1_account_kmem(memcg, -nr_pages);
 	if (!mem_cgroup_is_root(memcg))
 		memcg_uncharge(memcg, nr_pages);
-- 
2.53.1-Meta


