Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90C8A606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wREaI+XA
Received: by kanga.kvack.org (Postfix)
	id BFA306B05F3; Fri, 11 Dec 2026 11:35:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA9C26B05F4; Fri, 11 Dec 2026 11:35:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A97F06B05F5; Fri, 11 Dec 2026 11:35:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 68B756B05F3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C8B6FA87CF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:02 +0000 (UTC)
X-FDA: 85532251644.27.289CB14
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	by imf01.hostedemail.com (Postfix) with ESMTP id F01604000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wREaI+XA;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006901;
	b=KNzvPPaRuMxjvQNlnyIcS8BwMCn+hEPcB3iRQb3X6qKUAwse9406Z+GGGOvcVPbXRyG3q7
	5hCFP7OusD5ZLDOQQoXZKiTGy+YTK8NV//OZZ8k/MR/usvPNxFVgyKwYSJKt+Zb4mhKusX
	IiHxk9hVeA7vYTVWr7dbzBxLzwN335E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
	b=jFsx3YQQGeahSwH3du7eDKdkXWMn5BeGMRYPG1Rw1tt4U32kBecfFGEI0ml6jrVQbwDd8b
	Z0Aw8CO3l7LyhD1WJFVm5CHcXctvBZnOYOIiPLclva+hZPYYQDTvazgNgsnVXXP7zoXPeq
	m557Y8ulKteK/jUKcwkfRnJk4RfsoLg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wREaI+XA;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4d198f1a591so1177706b6e.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006900; x=1797611700; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=wREaI+XAg2kwlOYb+3WH6MCYRZH8NhyYOhAl7qCCJnnm1hVTwH+vn2z85LD9IZqxdb
         V283j8DAUst1jHq+tOP3hg16Kui3BV9pQP+U+S65knosrnKBmU4hnCz8/bWcwr2FvHIE
         02CmlI9Q0Hlh1V+/MaftWVsDNqcLeisnbHIu75RbQESOGQwgcZ4nEYX0HrGVDP+hHEs3
         RPNhsu7VhFUq1V2vd0xIcOM72Q/akTOU3Yf9p1vdP62AVJyQi9Ll4rLnfU+OnuqpHg9S
         JcYicRqcl8CxPrWteqQMFlN9YHuo+5ncFQ+O0pJhI/86IYl+cGummKc5AWv8qPbhfGbq
         QDZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006900; x=1797611700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=0hZkJq0rqq0/xQK5It4ZB4HeJo8YGLGHU1t6lp0KmYiNWGhjM4N4+aBsvxON4T36gv
         QpopmC7YttWNskq1ik1L3gCfuN35bmqgRdE3zxaxXrBiYmdwlq9u60sHz5AWMaT4VDGM
         UUBeWsPRd5hv0M2uCi1c2fGDLLzLvPzMLPtYF8uEuZiDFhSFr7HDyYsngShUp+3rJrN9
         5FV7rKii+0ecEzV5XvvxUWfylkENZALm0g1TjCQr6yAFofJYW7JRx8rxumoXed4WG9yD
         cOLEz706e3N6nBV3wRzXwm+z4oDd4RUCKPDFgFq9e9tbhap+V7sZZbUYklImuoSFzv7c
         mEuw==
X-Forwarded-Encrypted: i=1; AL+hErF9dHscGWsp06oPAka31SOwy8WO7FDRzWMRoioxFSV4s9vrzqbGaNsCmyxDmqeC8egsYunuzSU5Ww==@kvack.org
X-Gm-Message-State: APuU4Z+mkvbDQkEGNUNAMSJ8cTaGqmtls+xR+jv6ZKUv1Ju51HE0trfC
	uVzt3ZcLf51G0hiFXM4wP4nHExPlvz9CPm0sNIHsTv+HXGq/QBzZQsfN
X-Gm-Gg: AZFdTZfgpKyZKmQYaz7c1tSIC0pv61yuCGjyKG6KAzDx1Zl6sOjxrTlmtM1Da3Q6GBe
	t9NXmmRAndMBZeKra2Aofk7GMiwYuAc7nMDXcZlBGfohjTRDuES1qZFW5Wid8h4IjO5f/iX2HGN
	g9rVAGE6jffwuTJvD2o7OTbqQTklOWSKt5QJS4V33TiMCLP3b6UvTqvkrM47P0XExeXfNjeXwhF
	rVTl4tecp7SY3XZdtLElC+cgbk0hWEM6uRYyoAnWHcHRBxtHh8lLMaBeR03TszU+W6agHwR9rVz
	5oGcwWF5c1720ZuSNoG7RAVUQcMjB7HEOwV7hj7cEMaoAcGuFKn97gg3w3B8iR+h3uGqUkLTaQU
	is8YROU8FiYmIT0j62l9vbjYiYcoDCLD3kJrtKuG6bD10YXewY96pCHFdpgTvrZt9QEtnnkZe/X
	z/7gfsYeGU8W4QxMrFk3SBoEpvVitJcngPmtif/Aqowr79Hc00smDRpJBgHBeyFC6ZhTKM7jTuL
	dkK1L8KN20nqKhP9Qsy0ks/HJgSAOAzGBf/JrKVqY05XeLcMJf9Tb2lIy+83CPU6LCZKQkz+bhS
	zvVvO4n9aMz0Y5azK72mfyObr0iHQpzPPEhOwUCE39Ym9bHgq/PNoZFkWrGE
X-Received: by 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id 5614622812f47-57fc5e791b8mr3329273b6e.6.1797006899827;
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2244828fac.0.2026.12.11.08.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 3/7] mm/page_counter: make page_counter_try_charge() stock-aware
Date: Fri, 11 Dec 2026 08:34:50 -0800
Message-ID: <20261211163455.2088401-4-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F01604000E
X-Rspam-User:
X-Stat-Signature: 17bnjfu4k8wbp4r1ifemuhzfkhaghaj7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797006900-447265
X-HE-Meta: U2FsdGVkX19hh/EX3yxBnY/a+sEzsqtmnnBKhx8hncLt4W9B3VGc6Hv5HpHVqrr/ZkVpZxzEpHmFsK/SejRgjwz7zS81AqfUbROdNQcXyRTcAy3uRWnT5/PsN/9Ucs2eZhhzvD2Rhtu3wxrGn4SDBqDH124OJJ18x5K/jnUuxNZHptz+y4uPySGZiKk2CxItHDXkcQoXJV63gcy9hOStl+s2AMn3RFy53WtyzZPpvNOdbFjn6udKA0qz8r19/nQq23IxOgeR1MwSILNdiWTj4U9wgnZGKrj/rbt9SPvXED+RmyFCmEbMcoTvelrwLWLEYjSlMCWGIuBXib+pi/azqpN5C+MH9sS3p0CLIINZan5tHx64GFsH8Oz68xh6Cq0+EuIsT8TPsvV+QpScDSOiIpQCR0QXc+aDIxtJdp4NsWJXaZeRwIOHe/jzkxHWsy0+nkmCWRG2qk6tOB1YpvzBzsaRz3Qz6SJY5wwrd9X37rmaZRoHkOCYJThyAtbjuXst7xb3JohLpbfDdgllsKfjjy/ryVn5z7W6j3yry12RSZILQL6Sxve50i//t97+GrY5a/FVaMKXht0ZQippQ7iFap9Ourh0Brkg/O0SuaOS5UFF7pmPYIhLJ3VhgUCPsdNfjPeyQIfLRZTQ+dFHWvhOCiT7CaZ37/2Ce7QarDR6lzhRmhUqX+obr7lx6NpgOZOZ3ckeROA1SbxaVqjZAkSP802S13wHkoTT5VbcIEddlrPF1qMvCuE1tteMQu7oTHKRFbqFp+IP9VdyuN/ipPgboupZblv+BJXC4Y7ou5yWg9xuZcw1dSpPRhYBb10QC4NNfiHYvJGKxKsQXPc1btucKSEGWkbVufIEmF1Oaln1Eh2HY74FzgoYnZjATP5ti/ssYXdz3iKUYrWekR4SUtUtUrd64jXCSDj9XVXSJKVRMC64L6t/8l+mEuehX9PeSyDgWGzeG5IDErnNcf5+Msh
 9HZbuRU3
 Tj4yfi+z9dAJ2laTfEEFZEWOlW6SzqBWcFsfh4IZR4nRa4GtAZ0SrXxfM8H7WL0XzvVeIzz7wRU3c1KGXX83JB0FxNs1ROZf9WZ8Wu576/FF7eF3S2gC8B8EZIFGEEI0YHL0bozHXsA9WwB/34oBNr7ehYKNmEZ5BQFy1PdAt5RCW1ks5qaOxxwuZMiVwWR68RNEl9h0frSwZXG8DOMhvvYZzHfdJtoOiCYBo7QMhlYBO+xNE6BdNiRFi2L2gqiqPkIgXdPgQjs5MEliaqh0YT/MfvoOhyClNDtBucByp7v9z0+80vCDZDBL6abwf2vqkA7AbJu/OEzC78O7k5rnS8exmwASW4r5lspv21UmPUDxrSmWd4xiUGv06C5bCSVULPFRJU7ONv8kl0ZToKiLP04XW2fwVPWAsnU47GOyPrSb2bHfGC5Uw4uFyKw1wlUizqV8eNQCDB+c76Zq4rHtqPYKdWb5Tyd1Cauo+b5iS6+b4NbzBQjKsuZa11vwLcS5C0dmP37ej59xUBE/jGGmTIftmprpEIYC5kub1grj+gVI3+5EYzA6AGvTm8bY2UR/uZD5jaFLzZmCa9J/0iNSD+uJRsap1VAoBxx0igzMmsvO8ehg19V90eUKdp8jbaYJaXNMhJAUKhZZmCxIbHAXTrSDvsoeZLKbZsUgp2myX+75aGPP8J/hbaLiQ6yNLkmZhjqaVqr2XL2IUWbQghcn3fVO/BKqEDbWHWPA3yh2vvxXKDZ+beBCY53/HtBaSbYgeYQv1VyDDktN1DUg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make page_counter_try_charge() consume stock transparently to callers
while preserving the same semantics as try_charge_memcg's greedy
charge attempt, refill, and !allow_spinning special case.

page_counter_try_charge gets two new parameters, may_batch and
nr_charged.

may_batch is intended to preserve the behavior of !allow_spinning
scenarios in try_charge_memcg, where the goal is to charge as quickly
as possible, without evicting other stock slots or making a greedy
charge to refill the stock.

nr_charged is used to reflect the size of the successful hierarchy
charge, preserving the existing batch-based memory.high accounting
for current->memcg_nr_pages_over_high. As with refill_stock() today,
the full charge is reported even if the excess is later uncharged
because the stock could not accept it. This only affects memory.high
throttling heuristics and never fails a charge.

So this preserves the existing accounting heuristic. Accounting for
credits returned by refill would be a separate behavioral change which
may be addressed in a future follow-up.

As of this patch, no page_counter has stock yet, so there are no
functional changes intended.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  4 +-
 kernel/cgroup/dmem.c         |  2 +-
 mm/hugetlb_cgroup.c          |  2 +-
 mm/memcontrol-v1.c           |  3 +-
 mm/memcontrol.c              |  8 ++--
 mm/page_counter.c            | 85 +++++++++++++++++++++++++++++++-----
 6 files changed, 86 insertions(+), 18 deletions(-)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 9cec5b3aa3842..3be67bee4ceb7 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -105,8 +105,8 @@ long page_counter_margin(const struct page_counter *counter);
 void page_counter_cancel(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail);
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged);
 void page_counter_refill_stock(struct page_counter *counter,
 			       unsigned long nr_pages);
 void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
index d49ed5d4a9237..dd325e9413fb5 100644
--- a/kernel/cgroup/dmem.c
+++ b/kernel/cgroup/dmem.c
@@ -736,7 +736,7 @@ int dmem_cgroup_try_charge(struct dmem_cgroup_region *region, u64 size,
 		goto err;
 	}
 
-	if (!page_counter_try_charge(&pool->cnt, size, &fail)) {
+	if (!page_counter_try_charge(&pool->cnt, size, &fail, false, NULL)) {
 		if (ret_limit_pool) {
 			*ret_limit_pool = container_of(fail, struct dmem_cgroup_pool_state, cnt);
 			css_get(&(*ret_limit_pool)->cs->css);
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad417571..e92bff5e641fc 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -320,7 +320,7 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 
 	if (!page_counter_try_charge(
 		    __hugetlb_cgroup_counter_from_cgroup(h_cg, idx, rsvd),
-		    nr_pages, &counter)) {
+		    nr_pages, &counter, false, NULL)) {
 		ret = -ENOMEM;
 		hugetlb_event(h_cg, idx, HUGETLB_MAX);
 		css_put(&h_cg->css);
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f2868885071..a146e54c6f9f7 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -2193,7 +2193,8 @@ bool memcg1_charge_skmem(struct mem_cgroup *memcg, unsigned int nr_pages,
 {
 	struct page_counter *fail;
 
-	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail)) {
+	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail,
+				    false, NULL)) {
 		memcg->tcpmem_pressure = 0;
 		return true;
 	}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 926511a664130..cef6cc06d48aa 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2862,13 +2862,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter, false,
+				     NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
 		goto reclaim;
 	}
 
-	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+	if (page_counter_try_charge(&memcg->memory, batch, &counter, false, NULL))
 		goto done_restock;
 
 	if (do_memsw_account())
@@ -6093,7 +6094,8 @@ int __mem_cgroup_try_charge_swap(struct folio *folio)
 		private_id = mem_cgroup_private_id_get(memcg, nr_pages);
 
 		if (!mem_cgroup_private_id_is_root(private_id) &&
-		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter)) {
+		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter,
+					     false, NULL)) {
 			memcg_memory_event(memcg, MEMCG_SWAP_MAX);
 			memcg_memory_event(memcg, MEMCG_SWAP_FAIL);
 			mem_cgroup_private_id_put(private_id, nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 4d8c0751a55ad..e1d62f0fc7369 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -154,23 +154,79 @@ static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
 	css_put(counter->stock_css);
 }
 
+/*
+ * Consume the cached charge if enough nr_pages are present, otherwise return
+ * failure. Also return failure for charge requests larger than
+ * PAGE_COUNTER_STOCK_BATCH or if the local lock is already taken.
+ */
+static bool page_counter_consume_stock(struct page_counter *counter,
+				       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	u8 stock_pages;
+	bool ret = false;
+	int i;
+
+	if (!stock || unlikely(nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+			       !local_trylock(&stock->lock)))
+		return false;
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		struct page_counter *cached = pcp_stock->cached[i];
+
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i];
+		if (unlikely(stock_pages < nr_pages))
+			break;
+
+		stock_pages -= nr_pages;
+		WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+		if (unlikely(!stock_pages)) {
+			WRITE_ONCE(pcp_stock->cached[i], NULL);
+			css_put(counter->stock_css);
+		}
+		ret = true;
+		break;
+	}
+	local_unlock(&stock->lock);
+
+	return ret;
+}
+
 /**
- * page_counter_try_charge - try to hierarchically charge pages
+ * page_counter_try_charge - try to hierarchically charge pages using stock
  * @counter: counter
- * @nr_pages: number of pages to charge
- * @fail: points first counter to hit its limit, if any
+ * @nr_pages: number of pages requested
+ * @fail: points to the first counter to hit its limit, if any
+ * @may_batch: whether a stock miss may trigger a batch charge
+ * @nr_charged: optional; set to the hierarchy charge size on success
  *
- * Returns %true on success, or %false and @fail if the counter or one
- * of its ancestors has hit its configured limit.
+ * Return: %true if the request was satisfied. A failed batch charge may update
+ * @fail before an exact retry succeeds.
  */
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail)
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged)
 {
+	unsigned long charge = nr_pages;
 	struct page_counter *c;
 	bool protection = track_protection(counter);
 	bool track_failcnt = counter->track_failcnt;
 
+	if (READ_ONCE(counter->stock) && may_batch)
+		charge = max(nr_pages, PAGE_COUNTER_STOCK_BATCH);
+
+retry:
+	if (page_counter_consume_stock(counter, nr_pages)) {
+		if (nr_charged)
+			*nr_charged = 0;
+		return true;
+	}
+
 	for (c = counter; c; c = c->parent) {
 		long new;
 		/*
@@ -187,9 +243,9 @@ bool page_counter_try_charge(struct page_counter *counter,
 		 * we either see the new limit or the setter sees the
 		 * counter has changed and retries.
 		 */
-		new = atomic_long_add_return(nr_pages, &c->usage);
+		new = atomic_long_add_return(charge, &c->usage);
 		if (new > c->max) {
-			atomic_long_sub(nr_pages, &c->usage);
+			atomic_long_sub(charge, &c->usage);
 			/*
 			 * This is racy, but we can live with some
 			 * inaccuracy in the failcnt which is only used
@@ -210,11 +266,20 @@ bool page_counter_try_charge(struct page_counter *counter,
 				WRITE_ONCE(c->watermark, new);
 		}
 	}
+	if (charge > nr_pages)
+		page_counter_refill_stock(counter, charge - nr_pages);
+	if (nr_charged)
+		*nr_charged = charge;
 	return true;
 
 failed:
 	for (c = counter; c != *fail; c = c->parent)
-		page_counter_cancel(c, nr_pages);
+		page_counter_cancel(c, charge);
+
+	if (charge > nr_pages) {
+		charge = nr_pages;
+		goto retry;
+	}
 
 	return false;
 }
-- 
2.53.1-Meta


