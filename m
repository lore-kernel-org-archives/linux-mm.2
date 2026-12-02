Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DF72606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d4Ooh/QS
Received: by kanga.kvack.org (Postfix)
	id 8D4CB6B05F3; Tue,  1 Dec 2026 23:59:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AB9F6B0611; Tue,  1 Dec 2026 23:59:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C09C6B0617; Tue,  1 Dec 2026 23:59:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 546736B05F3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:59:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5E0661401C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:16 +0000 (UTC)
X-FDA: 85497839112.28.14EC1C2
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 400F040005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:14 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="d4Ooh/QS";
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796187554;
	b=5HoyMyONI/9HxeSAM3ovWqGoCjoseJt4u+DfymKBUJ/aFefQU+hDpSWvEGdZt2J0i5ba0E
	mbJZgt4+3V4/drNn9peZVe50fXdahkgrWfmxbLmpWa9CC4HpY0KEntQ8S3mAuZraZEzttQ
	YLe4LTqo9vDAHIv75ixA0BBnJh0a+ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796187554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=iFOEaCm9MEOGQ91TVVmWorwd+S5Ihy2tMx8B7TjPSw4=;
	b=bLtuhkSpTLI09uZxr66rRoMZmsT8Pu5v49KifcIoCdI2+QY+msIvOIzVo+3YQPWlLbZTef
	y78d52qqfoBmGDtlG/xnPZuJG4+RNeksGkHJ02eJNrDM7YjdiAm8Ta8X0/cu3Ye5ckeRpt
	Yti6gm2jqF1gsQC0KG4Hgmo5eoMvgE4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="d4Ooh/QS";
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b2d14968c9so122543167b3.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796187553; x=1796792353; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iFOEaCm9MEOGQ91TVVmWorwd+S5Ihy2tMx8B7TjPSw4=;
        b=d4Ooh/QSoUzyaLq1U8wYJd0OwqK8E/8AeuYAVBl0aY07T15TV9mWQlpp2spVBBPeit
         Ks2Y9w9Vr1eKePwjn0TZQI5uMZE6C0rFlTiaVwQneOC9HhOBDTtgtC8nEXrQeJ2XDhqK
         Y8aTLmBV59720iffwl22M4KZ+hpuGv9HnxZis=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187553; x=1796792353;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFOEaCm9MEOGQ91TVVmWorwd+S5Ihy2tMx8B7TjPSw4=;
        b=j1MHJNJMb0W0Tkh/4OubiMmMuhTUCjM8KQbngMKyfvJgrqiYmQlMpvZI6pW1eCsVWq
         Kks1UuuSow1qeCJKrYreJeNpMNWpqXT1m+FJO9HpvY3sJaIUVFgIzWCDPifGjss9kviU
         NlY6RyghsxPrIFXN7/W2n+0F7GNamarvHMVR6xGfNnghIT3xF2M9TZ6UZgoBIEYhn3tW
         vkr2RiCIWNKAuC3qKqXwLgTYE90ig3NZUzLAi7tPxeo3tnV0Ei/Gs3OqF+0OD2DjdKCs
         KJ5uVvK4BjpPrfXWQG1oe2yFy6x/YGmzo91l9SZEzHQ8MYg4xIOhJTDFKjPsAVdNN2wL
         2z4g==
X-Forwarded-Encrypted: i=1; AL+hErH5m0vHD9DA16AJOaCCcjZBMWQfmCt6CwixewzDlf1l8k9x8v8mB00+8fTI1LqRyitf0oj1QSLi4w==@kvack.org
X-Gm-Message-State: APuU4Z8cBc3PQu30LxRqMjr9CBVglzkAqMSVav+SdshZMMVTjfGs2edc
	IX8FQxDDDGl/EzxkW3r8vwyTpG4KU4ZJVpaZLbHEJcdtZBjlF/RJ+GwfQCgpkEaMrwE=
X-Gm-Gg: AZFdTZcQFzaMHlfKy2NeHGVmBAYdezAOJKEuB/LdqVrvuNEcdLjzXiIu7kBDMAlzV0n
	jtGrSv+T6+LFV28czRe+V8IIbbahYu77HMjLvlKvBJXnHVUo0tRkdsB9XfJ+ROHlJXocq7Bc8CU
	ELoJUmj/YRziUPExByp/SL6SwaMqP2wz/cK/2YE4CAO1ZYRdckPyMloaaRII1m+/BBfhLVVLzWU
	kTbGFhT/BRNIObejHq0wn5JTHGTGtm4rzyUSGPsya5rhre4+zyJS/SnRc11q6//TQRk+z/b10Mx
	J+q2yEWt2wntC2nsqC1TTKTOPgasMF1HOoMOvBvAri5wpWqY/5D4rKaagy1yr/9NeCQbK6T57u8
	hwQkRnNHon4SuABbGVZS1AB1Og24WSqQke601sLoutRGzC/JEksDt1UBocIut7RTiCytnXCpRsE
	QUNOznEnvLz9jP7i7SeJoELPjzJrzbL6czq5JpWcWCH1A+LMUcWaetH3ev+L3dDZVUV3t2gIhHa
	MDff8F8R5guMWpQi7AR+/3khcbQN6T1jgtMpDX5MVYcFo/kZmnBcmUkFITf6DS2JyzP04+plDKE
	r6J+x0b7PC2Rlk/i/p7+GwW/rzNYiuoNaCkvhe1o6/x4dNEBuoGmYosaF1/LA3kbngwysKthc8F
	vJgG8hMXaa4dXiP4mafmand5465dGN+YjFtMYAGdG08Somb3kDyBQ/xVRt7SJq2QEGMa8uXgdSu
	Msr0DjCS/SFvXxw5xb/Xj3KCm8nmUTmrFzL4HACcMlu7+seyzir/b/s6pb/dBYWcjoasipq80nL
	/BqhwiViDXfJ2clGReoQNY=
X-Received: by 2002:a05:690c:b99:b0:8b4:da1a:8f6e with SMTP id 00721157ae682-8b520436e71mr141332737b3.17.1796187553161;
        Tue, 01 Dec 2026 20:59:13 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5db89abafsm10372467b3.0.2026.12.01.20.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:59:12 -0800 (PST)
Date: Tue, 01 Dec 2026 20:59:09 -0800
Message-ID: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm: use softleaf_migration_mkreadable() in
 change_protection()
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    David Hildenbrand <david@kernel.org>,
    Zi Yan <ziy@nvidia.com>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    "Liam R. Howlett" <liam@infradead.org>,
    Nico Pache <nico.pache@linux.dev>,
    Ryan Roberts <ryan.roberts@arm.com>,
    Dev Jain <dev.jain@arm.com>,
    Barry Song <baohua@kernel.org>,
    Lance Yang <lance.yang@linux.dev>,
    Usama Arif <usama.arif@linux.dev>,
    Kiryl Shutsemau <kas@kernel.org>,
    Lorenzo Stoakes <ljs@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Pedro Falcato <pfalcato@suse.de>,
    Jann Horn <jannh@google.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Tal Zussman <tz2294@columbia.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 400F040005
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: jh6k84tdzgpji6fnpwc6jooax5km45ij
X-HE-Tag: 1796187554-227984
X-HE-Meta: U2FsdGVkX1+4gBW1giY9qqMfoGkWW27B3qVWtRfyzWBgavmOEfEkmPPiIeic4Nh1w+9tWsqGdvLrcRCMzGA9QqaUtiEo4rObuvXBfDDfEuNbPrUmm4M0uuzGhEWMNKuFtJ3APgUJEcv37C//hfcSXGIAq/gZGlZikzjWQXdRz51iSs5oZ6PWqOAXo0+8IV2TJBPY0xXgoW92ZvIYr6nsnmxin44Y7PBwaNvap9a0SVZjaKzjBICqJlbAWrMD3oQDiTBmldtEOM6JaxyARhBPL/RNFwopMn+0PVE1AbCDTSmptEsImrhxh8VtxGLL+OmUyOygwSuPxI82AEpu1z5cu2qfgVf8qCuhjDy2SmUjY7PBkJUlH1q49D6OPzEXo6OyKxT4n6gX4TdM7lBAvtvsbvv2DCXQsl2roLP4ZRoEfUP7I5uzMgpemioLOupKje+hPuHOnzxVEhLHa+udq/xecxAIK/mzt5oTaINZqP60nsnsOytfw7tSrc+2efDHH3J+tKAfh4SQi3IW7wRQs0uTHOVBAkLbquLtOfQsSk11G06qHf5p/rntOHK3VAkbdYwAD7X+Y4dHTi5Ke3hJKdlTI0MckHYtw6Nk7OE7Yz916IciGirkUeDW3tSn0ljm8K3qyAwpCBgnly4lXT1wIYt1nZNQqmh7bt64K6LXrenHFnn768tMh+0LGSHeTaB0Hs/MHRYxe/uUcrIPaNzizaV4tVgSmbtRJYHnDnP6r5BhpIFyOpR9uBBiDk4WFoODCP8a3DfGC680JfcDt4nQLNfrm/j7IMH7bLiBcfmxVsgyL4dLT5aqNJUSxe/KY3Yur2QVgH4TytoKBULPBcf92yIQUh/ep9utj0JAMRSMAUOYCP9vKNyJ9OUjbTUVu6pnFCERU4WhvkllVi2t88eHNd1zqKT1sOC8EOjpuGseN7Y6pA0xO+1P3cBBKh/RiB2C/MBG5PmkHLIqjks5krNPJKy
 n0cSsAql
 P7KjMk/GxKX5CAA58jlCBweyiO3R08hoystmw74moAcUNqOoRpa9VkIFOn7ukEDUWjvki0JOvsqZaInR3yt81ul631VWqnObtAWkRDzYg7Ypx/RTqyh5tUp+BT2CWUM46GDbOyidpVnenOfMrrZSGfHuOWodypcaQWwRXuzExB5+yjUjaSB5BUC3BjCkNdbZ24G3pR27T1hTbBfmopBBlRvOvbkfjUi5Rus9gkZRULrLD/uxmi+s5+YjNim0N1vhtUIuiA75XjilBYcB9upTHKeYmPnVKFMskyYJhhyVAl0qjH5U+1qxUq2CX3hZaGFS+CvYvpr/3pO+qn7zBnMj8dWrWk8HuSRtQjlGEh1iQm7BaF4YetmjUcO96R6ykhf1x97CuKEAkSD0xJ7alc2ZMf2l4LjgwxZX5Zr8w0yHE+HJnTkSG6EQYbal5yJuIH9NCrG6LLw0ozib8kts0SWFUgQrItYQwMcZ7gzYGo3flCoiN27JacBsxS2noNsbk5k9lPod+KrZt836EDuck6YxIFlfSeIi0ftN28mxmbONCtPBS/a1C0tLr2rHOgRDz/xiWnI0Z6s4k1mDwQXfpWk30kmfmS2VGrAZEbEU9cavwAlop5wwijzjOrAsFWTkyikqDQvfHZRNxpuSfN3kYVaHfONCIP2TMFXZi1UDfDhQv/WyyTKx3UQD8sc4HcVglzMcK1UWot1hWQBcMRV80Jzxskc8LKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

change_protection() downgrades a writable migration entry to a readable
one in change_softleaf_pte(), change_non_present_huge_pmd() and
hugetlb_change_protection(). Each of them open codes the same choice:
the new entry is readable exclusive if the folio is anonymous, since a
writable anon migration entry implies AnonExclusive, and plain readable
otherwise.

PAGEMAP_SCAN's write-protect path needed the same downgrade, so
softleaf_migration_mkreadable() was added to leafops.h for it. Let's use
it in change_protection() too. Each site still handles the soft-dirty
and uffd bits itself as before. hugetlb_change_protection() only looked
up the folio for this choice, so its local goes away.

The other places that choose between readable exclusive and readable
migration entries, such as try_to_migrate_one() and
__split_huge_pmd_locked(), carry over the exclusive state of the page or
of the old entry rather than downgrade a writable one, so they are left
alone.

No functional change intended.

Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/huge_memory.c | 7 +------
 mm/hugetlb.c     | 8 +-------
 mm/mprotect.c    | 7 +------
 3 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4fc888ddfb69..ce028838bdba 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2704,16 +2704,11 @@ static void change_non_present_huge_pmd(struct mm_struct *mm,
 
 	VM_WARN_ON(!pmd_is_valid_softleaf(*pmd));
 	if (softleaf_is_migration_write(entry)) {
-		const struct folio *folio = softleaf_to_folio(entry);
-
 		/*
 		 * A protection check is difficult so
 		 * just be safe and disable write
 		 */
-		if (folio_test_anon(folio))
-			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
-		else
-			entry = make_readable_migration_entry(swp_offset(entry));
+		entry = softleaf_migration_mkreadable(entry);
 		newpmd = softleaf_to_pmd(entry);
 		if (pmd_swp_soft_dirty(*pmd))
 			newpmd = pmd_swp_mksoft_dirty(newpmd);
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 367c93f851d5..f1e0ed41af09 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6831,16 +6831,10 @@ long hugetlb_change_protection(struct vm_area_struct *vma,
 		if (unlikely(softleaf_is_hwpoison(entry))) {
 			/* Nothing to do. */
 		} else if (unlikely(softleaf_is_migration(entry))) {
-			struct folio *folio = softleaf_to_folio(entry);
 			pte_t newpte = pte;
 
 			if (softleaf_is_migration_write(entry)) {
-				if (folio_test_anon(folio))
-					entry = make_readable_exclusive_migration_entry(
-								swp_offset(entry));
-				else
-					entry = make_readable_migration_entry(
-								swp_offset(entry));
+				entry = softleaf_migration_mkreadable(entry);
 				newpte = swp_entry_to_pte(entry);
 				pages++;
 			}
diff --git a/mm/mprotect.c b/mm/mprotect.c
index ef4e7188e24d..e1c4f8fca4e8 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -221,16 +221,11 @@ static long change_softleaf_pte(struct vm_area_struct *vma,
 	pte_t newpte;
 
 	if (softleaf_is_migration_write(entry)) {
-		const struct folio *folio = softleaf_to_folio(entry);
-
 		/*
 		 * A protection check is difficult so
 		 * just be safe and disable write
 		 */
-		if (folio_test_anon(folio))
-			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
-		else
-			entry = make_readable_migration_entry(swp_offset(entry));
+		entry = softleaf_migration_mkreadable(entry);
 		newpte = swp_entry_to_pte(entry);
 		if (pte_swp_soft_dirty(oldpte))
 			newpte = pte_swp_mksoft_dirty(newpte);

base-commit: 4bffe3da0065e60f45a0b96f7460e5e7f7d2b63a
-- 
2.56.1


