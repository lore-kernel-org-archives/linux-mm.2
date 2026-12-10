Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74C8060A2628
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=of07fbiI
Received: by kanga.kvack.org (Postfix)
	id 39FE26B0690; Wed,  9 Dec 2026 22:24:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 377E86B0693; Wed,  9 Dec 2026 22:24:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28E666B0694; Wed,  9 Dec 2026 22:24:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA33B6B0690
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:46 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3EB878061B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:46 +0000 (UTC)
X-FDA: 85526631372.03.60C8B44
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8FDE51C0002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=of07fbiI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3exsaawoKCHohrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3exsaawoKCHohrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873084;
	b=I9vgwPJpdj6j7z+WOUQGESK5Uu0XzhgrCMICAX8lrS65EocJpKIk1dcrDX9ROk/Wzsu9eh
	Gze/GDBhXD5V0tg8b/rS4y80fSCWP2XTwBs1BuwyzvPTZgKKLwlp1ZYR6U9oG2AOWPDir5
	pW94HO0yCgXIi+VZUm4vrfEsU84/s8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
	b=1YXhKtmjstFR6OEQJdqYtT5ZhC1jPIE64/KViime6q218gLqzVm/nbqTfRl6g3lZwuPJHk
	jqcqa50lwv5PNCLCbwbfETsz+HjoTJfO+ZWf34cKsWCaxaN6Bpv+PPATGHEh/fORGKbaaP
	ccNOn03OnH76gZACsSc0K8lo2GDmdNs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=of07fbiI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3exsaawoKCHohrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3exsaawoKCHohrfmsefrmlemmejc.amkjglsv-kkitYai.mpe@flex--jthoughton.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86452e0ce56so34597a34.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873083; x=1797477883; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=of07fbiIeK3FkVwTo04Bzeb/tD1gOkLA4oEp5Jk6s/Ezcvh5fEl0DgGtD7xv7ypx79
         PepV6gBo5tKAY5/ldHW4IbAgzMZNYpbMqGiA/OHE1inBPcVZfjKeieQ15bqbiFNv60GB
         BSmeIOhNf5CXL5x7WP2N8ZQ9VW2AO9/K9SAn3rdZDNT2ZTuh7Np0N3BMLAHUmXnrR7c2
         48zk6MW1yzZr6EpOVc3AkgGWKUtEm5UCblTMsawVPTLVdrgXlvbY/iBq4mhC7f9MP9dI
         1u50GpcY5pldAzLI7Rl0rpMYNiX9rRSjARgp8WDAgazVMJzRG6q5eXC1bh0X2Z5/9gRU
         zwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873083; x=1797477883;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=wCVRelsPoKOAs8mrvj1uYV2PN1KMJBXn2WSYBQwblZXWeskTtM3nzV+wwA4FB0HRto
         hkQLMVaVeEGas5P+KxzGIK4DkUlDqJBYH7VKBhy/HYkn7/bwRvCwiuhIqxqnPXq5oaA/
         FeEX/itD+lNrMebGvH/yBsPUeDSQdudwhnG3//2ba0NbZ6yEByf3XXE/nMBH30m5YOah
         VbW78m6bd0G6xYgRs9/eSk+0oIK6IrCtOcupFTNC/90u9TZfeuXqBC+LOUgdpkhnIzd8
         rdEDArj8uB+hJKCmSbipZe+97WfuFzCIWBiyZARJ7yL984DeD7ND+CnK0phGM8HrptrK
         1vxQ==
X-Forwarded-Encrypted: i=1; AL+hErFB6i5r0bKhjLY2FvN1GEeyQBfxac9/S4sHFdmePFb0zSb9I8Z4JinsRyCIv8tvrsuRzkQLCjZTeg==@kvack.org
X-Gm-Message-State: AB4q+uGYVpL/erxxJB+rK0o5pc19o3rRIlnGWGZ5fd3C2qucnHLsJJsp
	TLpCSh4QH2z3x/Jn0txyNLlXzI7ZetwoX7NZ1CUiVRLf/+QbLzeHXqjuJBY66cfDc4FxkyGn8iD
	FHIB6zstAeIMQz28wJbclEQ==
X-Received: from iock20.prod.google.com ([2002:a05:6602:8754:b0:9ea:45c1:e7a2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1820:b0:500:5e36:3a9d with SMTP id 5614622812f47-57f93eb1f9cmr4285902b6e.30.1796873083445;
 Wed, 09 Dec 2026 19:24:43 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:13 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-6-jthoughton@google.com>
Subject: [PATCH v5 05/18] hugetlb_vmemmap: Allow architectures to dynamically
 disallow HVO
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
X-Rspamd-Queue-Id: 8FDE51C0002
X-Stat-Signature: e4q656tdsaqzh3nza3osufbw43mfs7mg
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796873084-852839
X-HE-Meta: U2FsdGVkX18YO9scO20M3HjqQxE62TkrDcAVt227tP2/7P3Ew88kLtWOOfZ/InM4RKm0Z2kBlTO8172l0IYcNcU4m+gmrR37AK2NYJVyDo+tKy3SFaisnKdqYiXOH4aUzQ8YfcClZa8XlCdV9zLy/qgPZnTEFg8q6ROknH+zKqvFAXAWrcnKnP1lZ69bBfIBzj9laEZRtDG7uM52X3HC05IXxgiTPhjXw9A3Fl6+bUN4JRirVtZ0gsrrirqCMtJpUMAMd+1T8ABp1iKbjNkCViS05X4CXZxRTt7Wqtw3aXZR+oQx7ZfAwUcgLHmBGXVFN4t9StAB+T9XfP2bZtIO2hSy39Syow28nztnV3rFYJaaphGBY2Uj0klbPCs5cI/RsTwcq30x7EMqlYwsSs7RmXl9oQjzLj9jBfKfCwrFWalDnSMx8S90PYn0w0Q1c2RS8JGC7hw5oab81HOyD3RW08cnqn5psk9drbCKSnRsfVOeJzzQ11WHL7chLT6u/RuEUJFUIbf6v2luEvi/+T+fJaAYEihyWILTpqnRx6+AnOqWkr7WapDT8Ewb1jn0Mk4MDuYttdcuEmvx+Z1VXmGwMzCZurjiBe5YEaq+HAcgiuRZ2OEZ0VqRd7CtiRCTMUyUBxfDK1e60cbdowi/sjktf0fJ2S7QJA9OpePzZdceqI+cvE6HtCfzWmyZMzyL2Zl6Dl8uRRwWQOatS2ty/7UI3nKTN+IRrFsy+gkCYPjFzKN3hAmpwzPRhRJ9LeIFtFqsgX5PntoLLNWV/HLELc4FIpQ6cDAu/HMf/tnQ1xmUa/jCjCK4Ij1P83+kiYr7FLzgEix+vy8V/HbdWb9V/pa0JCmHjZhDEXmvRunJkCC9qj3tptsNzec1mLC4lbPjSBkCfa7aksTDL92zKMdzi0hM4z08HaTvbBr8Y6VwvDd41EDxrIfwIonsu5bjSskVZfC4qinAcPb5nZklW1rIGIj
 uSfrGQkU
 ZB2D6RVp9ki3NA2R/icoTw06YkRXrGL3HP38NGKWDhYzZmwY0JwkKnrCLDS/664jotc4Q2ptJdeGrdQPcCNKlTTcgldTsRQgk/7AVg42YZw7r7OdXt/l2NnH41dqcGHfZu5bFxz3a0UtI2wTksfYAXhsPdQY6HOlmo/KcVu6XhWcpD+fSVuSj8CR/PwTX2XFFzzHvetkV7xm8IJuFwB3aHDC1cgVoXih/9I2GJ6Vp6nJ4vpKI4UP2hQTeANinWK7RxTDSB+MBE1toSqg2zKM2dFoJ8p7Gw2kB99+7RJy+GvU5fLwMToNSs/oNuxnJzrfQZu2zjnJ10vyYwdSjBEx2ukXBh8qYeq/G4QL+myAoPAZCn+5oVHZLyU4h09LaFczzPcV3LA1m+OoEASzm+QZpHv27jjXCw92sZW0pJ5UNDvAkipc0WjiMcb68GLP0AyvR/9OvdSvTu1BDx1pg17Pu/HYFuyrrzILR6afmD1amy9+b8IIS0tz8gOkPR6zNy85/o3GTwAp371UHUKsc5jVG9ZBwJ1j7EpeP1SugEB2HofjG+XZ32Vcp6NqzRRAsGwDUW9bdWvO1Wev3JH/QofONjM3p5y/gsiWqeOsO0alba8SivOJB4k2NZlcZ7g8nIiJu/J0Or8ozdkztPl6Q6ueRZSoc3PZvHwHZdAtAMlBe3Lb37Zxrku9fx5QxdIOv9BSECxWNJK27PbI96ue+0KWO15G7GynJOlFGjjqUBUOlrUhMclAf1ivZ6Qh+pbUNmlYm/TBccjwoTW+rwlm7Vr0hgg98OA96SJ4q3uvN13RQuws+UD+fMfpSW33AxHf3U8jFXq6P3/vqpc2b4xlxQ3iTpftT+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For arm64, only some platforms support HVO. Add an arch hook,
arch_supports_vmemmap_remap(), to prevent HVO from taking effect if the
architecture lacks support. The hook is not HugeTLB-specific, so it can
also be used by other users of in-place vmemmap remapping (e.g. FS-DAX).

Check it in hugetlb_vmemmap_optimizable(), so that hstates are not
treated as optimizable (e.g. by the HugeTLB allocation and freeing paths,
or when registering the HVO sysctl) when the architecture does not
support HVO. Also check it in hugetlb_vmemmap_optimize_folio(), which
does not check the hstate.

It may be the case that arch_supports_vmemmap_remap() returns false at
first but eventually returns true. This is the case on arm64, where
support depends on a system-wide CPU capability that is not yet known
when bootmem hugepages are allocated. Such architectures cannot pre-HVO
bootmem hugepages, so they must disable the section-based vmemmap
optimization in their vmemmap population path with
section_vmemmap_optimization_disable(). Their bootmem hugepages are then
optimized when they are gathered instead.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.c    |  3 +++
 mm/hugetlb_vmemmap.h    |  3 +++
 3 files changed, 22 insertions(+)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index d785dcd06a89..4ecb3c358c98 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -485,6 +485,22 @@ static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 }
 #endif
 
+#ifndef arch_supports_vmemmap_remap
+/*
+ * arch_supports_vmemmap_remap - Whether in-use vmemmap mappings may be remapped.
+ *
+ * Vmemmap optimizations, such as the HugeTLB vmemmap optimization (HVO),
+ * remap vmemmap page table entries while they are in use. Architectures that
+ * can only do this under certain runtime conditions may override
+ * this hook. It may return false early during boot and true later. Once
+ * it becomes true, it must not start returning false.
+ */
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION);
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index a4fe5e835333..440692f8cc3d 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -576,6 +576,9 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
+	if (!arch_supports_vmemmap_remap())
+		return;
+
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index c75faf3e5510..09d69da7aba7 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -74,6 +74,9 @@ static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
 		return false;
 
+	if (!arch_supports_vmemmap_remap())
+		return false;
+
 	return vmemmap_optimizable_order(huge_page_order(h));
 }
 #endif /* _LINUX_HUGETLB_VMEMMAP_H */
-- 
2.56.1.987.g2ec0ab4260-goog


