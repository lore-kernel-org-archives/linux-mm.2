Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22CD1606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/X1Q7T1
Received: by kanga.kvack.org (Postfix)
	id D95626B05F6; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1EB46B05F7; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0CF46B05F8; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F8636B05F6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 801B780EF1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:16 +0000 (UTC)
X-FDA: 85495744992.28.45096C5
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by imf20.hostedemail.com (Postfix) with ESMTP id B14181C0016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="E/X1Q7T1";
	spf=pass (imf20.hostedemail.com: domain of 33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137694;
	b=epsNKEa8IiefaM/LRJWqTATslkfptEIwJvqiqkMek5fLeOtVZVXz2CZDG21ogbus344kR4
	nolwi9zp2tNhQaUQFFOt/MdLDzU4BqT/klMrqnFu7v7Brs4pa1b7D9v2VLvMnRg9tnXVCi
	RSYnU6kQd6IrXBGWN0lo8NTYyMqTlkQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NZirZQOliwfdI/VA4qoueHQKoRLI+p/Iu1qiZ1NHEX0=;
	b=m9I8GxJgcShJkNdKNA8s1/DPs8TydXy73S2iYf2MqNCNpaBVgDCBoz/s+7//Ok/322H2J6
	zdWj5waVukrf8l1ucNDxv9SIWH0J97DqD0lsEne/MhF9vJv8JO39aztGyGsFHGG8E5uGA9
	ZLpkzyDMeHXy1fwwUdWlTHp1BHZ9gsg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="E/X1Q7T1";
	spf=pass (imf20.hostedemail.com: domain of 33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=33eIOawoKCD4oymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso152772605ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137693; x=1796742493; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZirZQOliwfdI/VA4qoueHQKoRLI+p/Iu1qiZ1NHEX0=;
        b=E/X1Q7T1TLA0gH4+4q+DLGsGn2QlcXtsoB83+jbxuxNrOeN32iD7pRrqBafB/Rf3AL
         fosulN+OQr3+4V5rirZIDrHuhfX0SZpQhrrq24rButxBAwg5ff+O7dyEP/Vsf2dTmq3n
         mKBxOTLj0vBdXGoBd1Z/+MktwBWGSdbTySVls4jGj4QZ0hqlNUL5UfoIqHIsWQW9S9JI
         pOVigC54MUgxN6LHcp3Ddf0wmCrZasKgIxG25xQO5tjyN7xeFfsPOMBkVzgSMajvcW6H
         7O6FX2A44eHSMMjXp4FHOKgI7D1tc7DPSGEYmxtBYY5BhHhLcyPc6wSPmPRNOvybw92m
         F8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137693; x=1796742493;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZirZQOliwfdI/VA4qoueHQKoRLI+p/Iu1qiZ1NHEX0=;
        b=c7146LE2jp40ESpV20I2IASdW+jYKBwCwL7BJ5IjpF75FEPzTQbkvlztwDSu9UhilT
         kdDYvPbuA1c/eWx1V+zu+GIp5VtZD9bRV6MDUa6N9HD+ie0fUeNrYsz4sjumawycnYYG
         /BlYlp6Mc9FPPvjyQWPoL31/8yqolv2Yd4goZGUluW3xj6l7npZpETZET80dsRzETNJ4
         GF8WCfR4UwQ2OdHugm7RFENbJMC/BTt2B04TKRQ1sr0WY83XADB9gml6ix5YWEPxxka1
         zLuocXp+T79D7vigRdO3vYuxMWrxcAfryg0ZymZ1aRzRusr3eOp0BZICjxUW42j6jb+m
         8/mA==
X-Forwarded-Encrypted: i=1; AL+hErEF/yDkUJ8xDgQxjh3CXtU855xFPN14DHeD4apczFswHCfcLP8cim4GY+cY8/SAhXsXqOZLEZ7AdA==@kvack.org
X-Gm-Message-State: APuU4Z+yw+Lr2jLA55MFaJhNCkkORynUwhaGeWz3cefQ99Y/Q6Vc7swA
	ALiBdNAyD0GEvo4OjfuiZDTqGo+K7IRUbXo0AoSLNJaKgQg2zH7yucLsP/fWlcRRnK9HF550AzF
	zkAe/ZM8etPnSjEmj0Jzo/Q==
X-Received: from pjbmg4.prod.google.com ([2002:a17:90b:3704:b0:3b4:1351:6107])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3b52:b0:3b3:b9e4:e3f5 with SMTP id 98e67ed59e1d1-3b41c92a524mr36695543a91.30.1796137693033;
 Tue, 01 Dec 2026 07:08:13 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:48 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-7-jthoughton@google.com>
Subject: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B14181C0016
X-Stat-Signature: 6u7dutu5urhegc6wj1mh51dfyzfn4xt5
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137694-247912
X-HE-Meta: U2FsdGVkX1+7NLju8LJLPcHNWAyW1O5pMp/KNCxmFqsbZFa/hS8XZPxTTjrAdDEJ0QqBMa4wehqucsSGMnZkrq4oXMgBSAhA+sCJTzt8zV+Y6wkj5TJBkcqB+/qTtECjinDFGTkqOWVLzYkV0bupDTi964AcSODQ/n4k4mniC/phrxZxhj8xNuLksxWWiP+PnbPNmIyHfUYbz4jBNX3fYAm5Jw3O0cmtVHC/2QglOtBnnzbDeOlKxBt6SPp8DWb4vN1ImSGC6LPyKf7rlMehbqDeb73rNsoX/9lYLLJFoyY2VFl1nyT75f2A7pSVyd7ZHOUL4ZoQgC8k+WpjM/Q/0fzrjBF++vYw6OxgiXFGrabvv8O23V22SNZD72XKPkcog3ucgmlSXX+PjkER+UBrQWjl/8IyhgHb7WvM4013YVBvDI2TAXHtn4jyQNuWySfL/rr2Tvlws99mjbFaFr4um4TMq372O1/qPKJYvV3hKZ4XD+cR5yJrmOJ9x8KtJNl8kxyd82nPYShupyBqcmrenG9NxgHSnP4XNQ2sc03+DWrtnw+boqcMFIAIRZQsVIA4pzyDAaeHn/HFamV3wSn81yEnbk4nwEO41u+BByPolDWmla2B7o/Qe6CeIHwf25JokPyN5VMxgNAY/xRMh7ikBcDbDeWNzmynxeLvqacPVclldZerLtbB7qVGmRDCvhPXWhUU2UaPkpVn0d2ZF5BrGSI8n1VPi6vIz2YxZvSax9d1wVpaYu0S/o++cOz+d7mHi9NLtK7Nc9PydyEkFwSApkurktR5mkxzhIA4lgMNeoyG+EkBUTVcX5MIkyJkZYfb4HUNk6hzHk8OrTYaJRi43qOlCb5fcinDuhr0r2kSXJFWF2Bzb7DBqRzeUjLw2i4lwQIhxNEQsqpcXW+Ae9TYcwqv1X2KErrN9MNQGV0rlkyiB37B+srLk9ms/QJJzXp4SfoyG6B/lrEcnvlX5aH
 A3sb6fPj
 q6CLvTSvfwVUgiDCizlfZKUTVfTf5kpDEJsF61D1QU/xFzcBMvUca55Rgcxi27h/Elr22Gm5T5/CE7cxACKy4nMFe0RHQbxpV9F4ijNUWy7n9WkoxK+xFyDx6vggdA0f3LOYWWjjqjtGVnILofsXPBy5JwKziGXMXALPaUnuftCviXOAZMyBscJ0+OEtyg/QJNYddqVJ3xVM+ZIXH7YM4U6jmo7QKyKWITkLox+oNLHwnf29NOSJiZ0JGsLNx45z/xpKQ1xjrzdmuURFIjzGWUn7AF58zzSUh/92x2GeZHu2Av7xaSecx3j9TcvLyWNFxZSGxAx7NhA1TB8xNhL9vn6RluGQQ2ngpQz+kzP2BgH/W0hg515nu8TuhdmVL3ZpHIzV7ScEXILy75W6DNpnVtwm10BCpz6+ZNotlFnRj5Hh3tVQ2UigaMLlVRKmb/VSAzW0NXZxjQBbZzOHyD1Lv1rqNQmsfB8Gu0i6+SkgiFHQgFzj98W5/+T4sJaJ9OP/sYME/LoANeGMbGBDEqMXeY8EkbSB8mHRQ6Cbfty2Q6/Un3Jjy5w4eyN5BvSz7Ws/bHu/+mnhwBH7ZAuLXjZ53PkvX88QRP8ahJNbcEnpN6BuRFfyTwEBvIUX+8s4XNx+/viH2sLTB8kACvN+sEHXqx7L4IkDAUSc6+dOnypUs4gdZBbqF6/wDqfNk0F8W4D1NTmX3Vm/uIUyaVFkK4csIgbCqYk4U2gX3026HSkYovIjVNrFz1TQ4cx9GZ4aZcXkcjbk/lW4m7fHRHt8FwGtVROAbzK0pehkRmMAIOxlQZ3+86Fk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot-time gigantic folios are expected to be pre-HVOed through the
section-based vmemmap optimization, so the bulk optimization pass for
bootmem folios was dropped.

However, arch_supports_vmemmap_remap() may not yet
return true when bootmem folios are allocated (e.g. on arm64, where
support depends on a system-wide CPU capability), while it does return
true by the time the bootmem folios are gathered. Such architectures
disable the section-based vmemmap optimization in their vmemmap
population path (see section_vmemmap_optimization_disable()), so the
folios are not pre-HVOed and would never be optimized.

Optimize such folios when gathering bootmem folios. Their tail struct
pages have all been initialized by memmap_init_compound_page(),
as they were not pre-HVOed. Pre-HVOed folios are skipped by
vmemmap_should_optimize_folio().

Also restore the early return in hugetlb_vmemmap_optimize_folios() when
no folio needs to be optimized, so that systems where all bootmem
folios were optimized through the section-based optimization (or where
HVO is disabled) do not take vmemmap_remap_rwsem for write and flush the
TLB twice for nothing.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb.c         |  7 +++++++
 mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 6a4af46ddded..54c1dd955a29 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
 	unsigned long flags;
 	struct folio *folio, *tmp_f;
 
+	/*
+	 * Some architectures do not support section-based vmemmap optimization,
+	 * so their bootmem folios should be optimized here with folio-based
+	 * optimization.
+	 */
+	hugetlb_vmemmap_optimize_folios(h, folio_list);
+
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 8ec80f450123..df145776aa6b 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *fo
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
+	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
@@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
+		int ret;
+
+		if (!vmemmap_should_optimize_folio(h, folio))
+			continue;
+
+		nr_to_optimize++;
+
+		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
@@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 			break;
 	}
 
+	if (!nr_to_optimize) {
+		up_write(&vmemmap_remap_rwsem);
+		return;
+	}
+
 	flush_tlb_all();
 	downgrade_write(&vmemmap_remap_rwsem);
 
-- 
2.56.1.839.g22a8290db9-goog


