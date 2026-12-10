Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2783E606A6AE
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HEBsZq6L
Received: by kanga.kvack.org (Postfix)
	id 97D5B6B066C; Wed,  9 Dec 2026 22:14:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92D436B066D; Wed,  9 Dec 2026 22:14:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F4BC6B066E; Wed,  9 Dec 2026 22:14:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3A9966B066C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:14 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 692181A05E3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:13 +0000 (UTC)
X-FDA: 85526604786.02.FA5B965
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9906CC0007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:11 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HEBsZq6L;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872451;
	b=ZDj2UwKm4Y1ybrRLYfO8vgbG+JG2zpY63NNJvgspwPJl8y2zQcBZHzOG2+oFGm3QaUu8KT
	ABrLkZYjsPWWV61xH153vmd5w8ko2znqJyss3re7mIfopegZyjkwt2kCrDjNBeKhqr1G1x
	K1M7nxwytf7qahiwW5PAfkPYc7JsAUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
	b=z1P44DiIA/X75p+sar0Qzc2tixP2qZFi/JI/9qvqSNDEeGLCOkgJBQuzjts8raOT6fCvDX
	skxrilM6v+/ah8e5rhpUFohjLNPlMFXMV3JYr8Zq81DIBQntEzTnnlihdzZ666YstXjNvC
	kQpuQf6dXLPYJ5E1fzUwRsbnJnarpag=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=HEBsZq6L;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55b8cd4e2abso17186271cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872451; x=1797477251; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
        b=HEBsZq6LT4p1Sdd54uI4r08oFagLNB5C0Zj+toTQzMdYrNA11MzVLaoM/rxqLeplwC
         0mryV+z8FdThUHMdYaM+PHhIXuOBiPIlqKaCkXmedq9FJqVJSjfGlN7cEIgFcvJZ6Gxa
         stab85EXhNq6196LFxAQ4sKTpAYc0NCwWPzM02f7xDq//Fd45VeB67ORDO5/WxhKxJ2K
         RQZc91DtrZFWnVGQRcO9ikKYNguQ3iGL29qy2VEdXTMIOsHUwPULvoTvfcKLNvfIdOeS
         HS4QVl4x8dYjBZ46asch5B/C1ScEuU/EHfWFcs8g8pk06S2ENcLUoXvp+kDXjseAo+Sk
         9yDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872451; x=1797477251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZegjzbBYiDxYzsV0Hi7tSb4GpEfXpxmbaa6ogSasnng=;
        b=Mk0MJhHjBXPVTXd+HQEuyJXUfPlN+B7eRnofS450o0OeXj2fbqhwZGQCeMpdoko6FN
         LU+yTgUhgcSvDOHA3CTuEXTq3PkhDZmVG6SFLO6MU/dSmfP8+v68MrBnL5VNJHCMWRTY
         5saapw7cPAocKa2nNYPeu21WJ9RJlWlohARbmw/qvXjRwSm/Hdl9dHpVIZQadK0Q3S7B
         XGpnZML7oT0ayEhph9SN+6cZ43nZESNQhsWUnXDo2i0T7S6mXvIc8xhdyuX2GAs+JrtH
         YdxpTb3G23jJ6cpoX3j0t0lGfpczbYpqFNckDU2Ff6x4mM4W1AxyQbVZc6pxCoKa5W7/
         EhdQ==
X-Gm-Message-State: APuU4Z+ZrcyeNI+9nThY9xn3RPyNnH9oH9jwdI54TS9ltvRZvbuYVWZ3
	Mq187YSBIBmevMSAlGSlaljx+7ScsL6BatSiynjdEL3FwUTs/g1xAPLFJ95ldE5IkzDvPxiPejl
	HGkX9
X-Gm-Gg: AZFdTZfq3BjuH+bqM/mE2J8DkGHuUPYCMgSSy0KQpfEagLEAyItquf2y9sI/tjWPdRD
	yEXUR8oAYsdlP/2yog+JIb2zpwN88ffCn2yb2orhO9MhXYoGqub+2klz551qC+bgwSg1PuG9B/S
	I70NwKXzejDzvJJ3lFoBFvoCxXi3MJC2lwdtRq96f8VEtS7yfJPGepZlliR+AwUYiVRUaSy/0Qr
	LJEHNFSupa1hx7+2GWc8x6gj8hY2Y19vY9Jq1zBIkMLMe8xKqaXDJ86VUJ+Unzz9g+RINP6xz7Z
	ehphUnfjA4pODaRvGldyPaIPfi4a8pObKNBGEn3bLnphEG4jXFCnK8wfnVCd0jZAPZRKapEyP1g
	tioSy5iqfZWl5oB/M+NXJ40UdmO+S82xxUEnq1ww4R3/nYvEa7yYCIfDJPPQepRtGNQDipRDiRB
	N4fNgzL6s6HtPtsuS29oD+P0WO2Ik7eUW2jXxLtRRSkyiGSBAzm7+yQ3WD+2gLFze59kbmrwXFc
	w2bsQ1O7cpfLl7KCR9FXSoWI0yGd/aSH77hB91zn/LoPegwzyPBBXDqBL+u7s67PH0XO5beZ66G
	7WNRszi8FWSrfkNJd/EeATNCob5bmWta9Fwebsk5NP+1iUDkrds45sXCwvKjzZ/jLxqdBn8Oe2R
	dqne0+A3S9muRM1R3X67+x6xQvUDD
X-Received: by 2002:a05:622a:4a8a:b0:537:af99:ad44 with SMTP id d75a77b69052e-55e7da61663mr71521321cf.57.1796872450572;
        Wed, 09 Dec 2026 19:14:10 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:10 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 01/10] mm/madvise: name the shared LRU PMD callback
Date: Wed,  9 Dec 2026 22:13:54 -0500
Message-ID: <20261210031403.3567263-2-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9xbm38kpwqwoxinr69pcfp5rgs1kc8qc
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9906CC0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796872451-121841
X-HE-Meta: U2FsdGVkX19GdPxj8aBaUmrgfn8lz1VuS1tAx3V8aPMzmCCkgDIv5Yy719pGH7D2eebS0fcm9WdLTLfIFB0oY+L0m7X1xSQPVP8rTtuUAXFATKAgCK9BhJm7+WVGS4VmvXBj+gJeUMLg4sQIx2K5WYosIMbV1DgrkvwxuxpugpI2Ew44BOnwypdOV1Q7en6s67iml7QyY8hbhHNSkbchE+Q1/ozNr+Z48elm4sAKpnkEsSI46wAgMjF3TeocI4jw4bWbggyZHxi3zqoW+V30rbiIOUS5wEdxduN6OOjqhKwyo+XSyF7zKDA/5Uhypu7r9z2e4DNub2dnJhOa4yQ7o6PMWhpg7X9Cu9+Q9vLTsz1jlV4BgO1aD0b0O5k5cNptrs0ugbfxI3p+/VyMvcAsuMYVrwMRH+AXdAca60gFcZgyCZDCnrUidPNbMu10DdQ1Flj6zmaK5NewgXbwOePVUJhWsKOZ2HNMUL+2VSjQp9k6NC88Ve+GNLsfHHshd8zhmM7E8MY3qYOh2AooHBkNV0uRKtY72lK2KnEQ9WwHu5NO9IRfZahMcf0bUK7k85K1K9X8AyJrtgc4KyBrr4WfYwVtDahJO1kH+/8wLrEnlFscNsCuOpHyjAmCsDFkx1B4oChJNQetFQo23wod9BsMAkSq0yq7Eloe/BmQtz4nohff87OLjPbTBXWqcdDP2BB8DFGvkk83/9rN80onAOXkGLqgFSrdJ/hb03cpYRK4Xr9B0/Fzb4f6mFE1hYnYnKMoeQ7Y0cKDAjOfmCGd3VkpB88F7jCF4ENACdwpLDnQGakajnCGU/YBK9M2+EsjTzx0ia7tQWwE1k6Yy5oDKUi9j3stAxiZFugQTOPKu97VCoyQdBIS8q9CWrwy2d0oXtMRARpFOoivFbd+uBrisiCNaieE4S2wRw/M+CkaMKbCinr/ugkkJSc99jWC9vQEXm1nrjYYz6I2PbuqBaJCtZZ
 +eDifuvH
 5veCWTvFsECX1cWlgdZ/KwNdnFweHbCpRI1oky1HrFdLDkQfGDIz0GvCzdWfuQGK2J5tkx3Zd3ND3XlnVHHEsYf2xjtd+8Y2ZY53ICymm6aunUgtyBgsr9cAttoWtewvgiO+EnN3XDAf6yUejVOwh6cvETLdCArXae2wgmPc5Ot+pJ91sV82jLQJ7Q3Scx4l0VoAwlepCZtirvaj33TpKsRUsfMXJ0WypXvoa2WqciNJImBmyvXjqsHRQu8aWUQrV3OyhR0OmhY/c5KqoRdAjAP54Wr2mD4HnjDlHlr3nYfFFQX4og6W1NfJpYNehjUgwZRdFVgr0abCaDI+QWW/zuOa3AIcqVqI34NnGnXggdQned9FiglyKAN395Rz3b3nV4CWCl2VkIcgQOK4Yj/kZo0i7P/1p8m14SrmRMskTypDA59iomTzKrkAREeWZryjWqH8lcASMYK0+AVghhUSEL32b6ENuZr1K8qngSgBTUI/Qf3f5EGSxSIvimSaRIC9hnUx5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MADV_COLD and MADV_PAGEOUT page-walk callback is named after its PTE
implementation even though it is registered as a PMD callback and serves
both LRU operations.

Rename it to madvise_lru_pmd_entry() before separating the PMD and PTE
paths.

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index ff6486573e83..bbec43652cc1 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -400,9 +400,8 @@ static void madvise_pageout_prep_folio(struct folio *folio)
 		__folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
 }
 
-static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
-				unsigned long addr, unsigned long end,
-				struct mm_walk *walk)
+static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
+		unsigned long end, struct mm_walk *walk)
 {
 	struct madvise_walk_private *private = walk->private;
 	struct mmu_gather *tlb = private->tlb;
@@ -608,7 +607,7 @@ static int madvise_cold_or_pageout_pte_range(pmd_t *pmd,
 }
 
 static const struct mm_walk_ops cold_walk_ops = {
-	.pmd_entry = madvise_cold_or_pageout_pte_range,
+	.pmd_entry = madvise_lru_pmd_entry,
 	.walk_lock = PGWALK_RDLOCK,
 };
 
-- 
2.56.1


