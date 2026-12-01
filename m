Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43FAC606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d2QEm2hV
Received: by kanga.kvack.org (Postfix)
	id 8BA096B05B8; Tue,  1 Dec 2026 04:58:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8915B6B05BA; Tue,  1 Dec 2026 04:58:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AA006B05B8; Tue,  1 Dec 2026 04:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EE05F6B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:56 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8710E1C360A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:56 +0000 (UTC)
X-FDA: 85494965472.14.47726BE
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf04.hostedemail.com (Postfix) with ESMTP id 62E1E40006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:54 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=d2QEm2hV;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119134;
	b=pi+smuctNh0OyfBZtzGYCtB83kgiVeW6EnnIC4vhvZwJhbzuN0cJ9gVIom7hon1YP6QOpP
	uiy5xRIYGmBEiIcKSoP5Zkyd2nJtPpO1TF0qLAToiA3lYssoMrmUpTMQCxTpUEqfS14EC9
	+fh5oMs+wGrxyMVWRSiZX1PC3AX/dho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=btNwBTrZEsLaxJ2flPsfVd0l0esPjenN/yVV0DCJg50=;
	b=MG0quZXwvZNdgAQsYZUHt+3DSUKfEIIpf807FQBerMMbNcR4pN04HKBrXnO8Uh4Tc2xd2W
	vG7OzOeLWgHQ3ITKc1NFPR3E5p/DOMM2TVT9lgTJF+6dLJq/wRyQJzAkDNhrpxj0eK1BMA
	7rzwUCnHLtr9u4U6QNL/Ujio2tY+47A=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=d2QEm2hV;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so68897515ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119133; x=1796723933; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btNwBTrZEsLaxJ2flPsfVd0l0esPjenN/yVV0DCJg50=;
        b=d2QEm2hV/YYwk27jCGkSA8mZD2Rnnl73wiQ3plE0AVSQXYp8bbzLKHP6S8/yDDVdVG
         e6Muic8Qb0cDfoXstwEx0lUpVSa99ZhhgoX1hkgIYqvI0kcs/z/04ynGZSHZSQpxByae
         qRO0O4Fwp+HfB1THo9KisJYy6txdxrp38Ygjf9h0cZ3n1KTVa3Y4X9YYZibU89wU+4Ta
         e2J9j4PEfaPYLrxm2ZwWkjNda+fpkSf8zS7rieKeqUjfYv6vJDPsg+/b3Ix545xVu7OC
         qZCRYl18FU7qaeXlEonGZK/vuUB4AtKvQ2LMk6tg2zdv6RgR0EYgzdU4WkM2tiLHK+qb
         H2xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119133; x=1796723933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btNwBTrZEsLaxJ2flPsfVd0l0esPjenN/yVV0DCJg50=;
        b=PzXDOU4t9cCj77lzqvoEXT6XXyS443jB09lj9CYILjENQvM02kXX230uDMgKxgUjOK
         ccgsupxgPn0SPkQCOMOAMwCDjfh5TJprZsEfNDcv+2Y7twMCqiMqDFeidff2ugVuOKR4
         1xA6hnYM8NVEMeAJMyNyi03KmqlxbkhPxwqq6S/0CVp8kUwKB20F2bjUzAvFDb9cM9xY
         iYY/mGQuFe0gzIGCj7MFmN+jdfMTsNAlUpV7rW2QNsRX5iEOfRTp85XM8bVLRMm+hZmm
         AZjyAtUMJC+YTIUmG+eV3hvwplSADx2e7tXY3CB6s0+R4Fwf1/xCWqAqjwxwg3mSgtgX
         hcaA==
X-Forwarded-Encrypted: i=1; AL+hErHXCEKi2fDUqZ37IPko5LFRBPGNr8evUoLjRzMH6cwYKGCAHxhjh0stAnIu1qO3LNyrbSLAk6lWUQ==@kvack.org
X-Gm-Message-State: APuU4Z8h0ZWnBM42a5MtpwiBP8zKJvymp38MfvplNs/NzVdKLtdZEOor
	vLnpPRsqZtUFXPJ9s8r6u2TvTFJ1vHEVAQe9AK46S+jbYwQih56pl6sREaE3yoAxmcc=
X-Gm-Gg: AZFdTZc8cDYbJYW5gqn8b8bZz19t35LLpGoLSZSe+RJF/XY5hXmze99KonGTlzzuSHU
	hGtKYsUdGjPBryACfX87VLTnb3O2k1H41I7RztiBhzRHF0EqV5+8lYZaz1k8vNEkHrpLGw4qqLZ
	fROfBo0zoZAkB2qZnKcUzEvYpdPl1bBhv27A6f/DXgr7qKAxfRfXBhOWrFO41lg0OPzt9nDcBuO
	fb5GE6cJRXuWgdZRLD72y4irLQe0NDtvm9UITjgyFaaukw80TwypxZyy1C0BtoZCWQx/F7iGMWu
	IU2CWEu9nYwReRPtThJPLrrx7EVy2rw7bT9/e11dfvFm9mDacvnm2J2ZAaOe7dyeU2IjB5xZoqF
	bJbHXIw1aYtkaMk4g+utzlsMFSFIyia+tPO/Jkgz8ul38a/mHXqbtoCCTFIci6r9kkAYHcncnJv
	22DEjZA+tJ5cODor5IbAVZ0zF7WUdOKgFTKLkaTQquvElnELssZ0bLpDeAdM/TbGrAEOoGNLZ0V
	1//Z0GK7cHyCtpXfkFzvdsM9GAM3NO2BzEcyRJOXYJj2ogffp4duHKpQXlCR0ag08ihO5CDP63x
	E+7UJ6qhx//72vKpjwwC1R0NQQDtPDJ+Oot9NpPVLbOSvOMOTA==
X-Received: by 2002:a17:902:f545:b0:2f0:585b:8d8e with SMTP id d9443c01a7336-2f0585b8e12mr348458235ad.60.1796119132973;
        Tue, 01 Dec 2026 01:58:52 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:58:52 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/6] mm/hugetlb_vmemmap: remove the vmemmap savings boot message
Date: Tue,  1 Dec 2026 17:58:35 +0800
Message-ID: <20261201095840.3034368-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 62E1E40006
X-Stat-Signature: f4q817twyfihdbn73ej357ypms36467g
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796119134-352906
X-HE-Meta: U2FsdGVkX19l14lxTvjyvK8gXca6J3TZYWnyqVhkkj9JNaRu91ZC9cpwcowhnJ/jfld81ZkOFp8Cr924gUSUP+NGGUN7Sw5xoJ6X15Oxf+kjo1cyrPjM3WuZje9wL+4sPZfBZd+xFhUWOabSL01tCNGGf+d+YGdS3km/5EVTLIXFr5ckak+w6FfH1jE1UmiNNtfjYOpvKzxLs6wNhnebKe97J5jkM6Nq6wF1DFVBTWBKESn/692usDCwFlzlEJi/ogiCYMHHman1O/O5NUz6dnwD0i+P/Keqabb/067oykP2mNqpU89Zx6O5RGeidSt9ZIjJM1SobIYG43UUJA4RE0r1NgAYCe6XUtKjZ5KcYxKB3vAlTz8IBRwHWuA1k3a4PM/83eG+xlBTBQjdErmBqc/18oJwYgHwdl40PcDdgfS4fk+H5iLM2Gi3bhsDm8r4BVTmGwQyj8BoNb/3gVPTjG/G6H7z7ikfh5DO9mxA10UoV70SprfSNbbIqCA4KUY9mAuMXH+pnssnKvxswBkjywCk+cgygrieUCVRGtn8OBFKuL4cMSBkqEyJxKqn18jQ0tIe8wFAju/Gv79wM9Fr7Uo1JhjNQoVuRCXO6f7MygR5cOj6M5vuhg4V+/xg83pYqRmG2gSBmTfaiV6aY9iYeFWWI1hgHA7EDP09GbdMQ8oyCJ8GqOjo7kYcSle8ZUD/SiczFJXqX6BTJqXmx54tPLmGbdz7hR3DY+T/j2WwPPva87xXJZTinO0InPBPdtRQbet+S8t95RikrQigmHQgmXc3zOfxjZNwo9JNDI1pz7CFmMCBNKSh26Mo8kYqDrfQIgvE2oif8GCwCkx4cNkD9mcpi2HReML+nkeLs7nchRBzWn7a84ttH79x8eNBB59I3zHg/r+FPEOwHB31YT33yYHDJxFUSFjhx+PJ1GHYwk8MkboNNo2zqQvx18cEndT4z4WOLhrIHx7PS756YXP
 wniEzI4Y
 PePpWuZN2kJGxUDzVnb6NVWk1c/ugVB84j99h3VFzmhMMRTot+hf1PeuwfXhaGr1KtBH4QFsaEaU57YCAp2ELmB0MYZgiiqCJycNElINGA8PpwSWvILP6D1KlR8avabRTlOT3hKAtIK58pgepyrDoFi3CYuhRc6c7EinwaSg/0LIHNLzVLlb2bjeSE+pE3k6YqfB3/n26pDOBwyj7Puov7jHaD/hpTHnvU9as2xeBdgbrS4UDj3RwMbFw7bB0efArmjjhtsWmvrEHKGuqvThzxqsFsQzRzmhR+nlIVoc4O1t2NbApvRWl42QZj4Rm7TwtTNoe6N6N+/dMv6lj6f0g2JEpP1Pa7t2zc+BHqybTsG/6MJqb7cZsBINH+Zp+of7vKbuEFNXwlTojoeZiu2tfznbpa02Tsixv2k7lSptfiNF79euhp8PoKql8Ssb1A76AXZlk067DEhbHjf9FibjZDlI5aYQISe986QVPk6nE0CfYb+Jf5ve1IYFLvS8sLgi+xcd1IWaeY8zvWI+XJSJ5kp7rrbW3czrqeVWgRNt9pTuJNzwAZaCR9aSQfziKomexrRiHinkbmZyVNaE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boot message reports the potential vmemmap savings for each HugeTLB
page size. It is a static estimate and does not indicate whether HVO is
enabled or how much vmemmap memory is actually in use.

Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
for the actual vmemmap usage.

Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
only used to calculate the reported estimate.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Make the !CONFIG_HUGETLB_PAGE huge_page_order() stub const-correct
  (reported by Sashiko)
- Collect Reviewed-by from Lance Yang
---
 include/linux/hugetlb.h |  4 ++--
 mm/hugetlb.c            |  2 --
 mm/hugetlb_vmemmap.h    | 27 ++++-----------------------
 3 files changed, 6 insertions(+), 27 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index aea18895e145..14af4396de7e 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -814,7 +814,7 @@ static inline unsigned long huge_page_mask(struct hstate *h)
 	return h->mask;
 }
 
-static inline unsigned int huge_page_order(struct hstate *h)
+static inline unsigned int huge_page_order(const struct hstate *h)
 {
 	return h->order;
 }
@@ -1233,7 +1233,7 @@ static inline unsigned long huge_page_mask(struct hstate *h)
 	return PAGE_MASK;
 }
 
-static inline unsigned int huge_page_order(struct hstate *h)
+static inline unsigned int huge_page_order(const struct hstate *h)
 {
 	return 0;
 }
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 6a4af46ddded..688854ac732e 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3759,8 +3759,6 @@ static void __init report_hugepages(void)
 		string_get_size(huge_page_size(h), 1, STRING_UNITS_2, buf, sizeof(buf));
 		pr_info("registered %s page size, pre-allocated %ld pages\n",
 			buf, h->nr_huge_pages);
-		pr_info("%d KiB vmemmap can be freed for a %s page\n",
-			hugetlb_vmemmap_optimizable_size(h) / SZ_1K, buf);
 	}
 }
 
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 8b28063d78cc..b7781baa2ce0 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -33,23 +33,6 @@ static inline void hugetlb_vmemmap_write_unlock(void)
 	up_write(&vmemmap_remap_rwsem);
 }
 
-static inline unsigned int hugetlb_vmemmap_size(const struct hstate *h)
-{
-	return pages_per_huge_page(h) * sizeof(struct page);
-}
-
-/*
- * Return how many vmemmap size associated with a HugeTLB page that can be
- * optimized and can be freed to the buddy allocator.
- */
-static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate *h)
-{
-	int size = hugetlb_vmemmap_size(h) - VMEMMAP_OPTIMIZATION_SIZE;
-
-	if (!is_power_of_2(sizeof(struct page)))
-		return 0;
-	return size > 0 ? size : 0;
-}
 #else
 static inline int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio)
 {
@@ -80,11 +63,6 @@ static inline void hugetlb_vmemmap_write_unlock(void)
 {
 }
 
-static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate *h)
-{
-	return 0;
-}
-
 static inline void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
 {
 }
@@ -95,6 +73,9 @@ DEFINE_LOCK_GUARD_0(vmemmap_remap,
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
-	return hugetlb_vmemmap_optimizable_size(h) != 0;
+	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
+		return false;
+
+	return vmemmap_optimizable_order(huge_page_order(h));
 }
 #endif /* _LINUX_HUGETLB_VMEMMAP_H */
-- 
2.54.0


