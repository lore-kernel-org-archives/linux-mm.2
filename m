Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC3D4606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QMt1okhW
Received: by kanga.kvack.org (Postfix)
	id EF4AD6B05EB; Tue,  1 Dec 2026 10:08:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECC776B05EC; Tue,  1 Dec 2026 10:08:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D46466B05ED; Tue,  1 Dec 2026 10:08:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 968996B05EB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:16 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0A0A5C0F3D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:16 +0000 (UTC)
X-FDA: 85495744992.01.E156868
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3003940002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:14 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QMt1okhW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 33OIOawoKCD0isgntfgsnmfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=33OIOawoKCD0isgntfgsnmfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137694;
	b=kfHb7u3v+Z0UeZqzYNsoQjNeuqCJ8qdOpk1ij304h/Cvn8qOJgga8uUog/vGh9R22IFmWf
	oZemVn6WfD0Sy6URSo8s0QLWEM8o0cbkg7LRS8LmWOX04X1e0Hw+YQkthSJs78x4mnQOkf
	VURmFR1TO1panhvYcJyxOt8iKGybcaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=;
	b=sFG6fsLn7yBxOe/9Qp4+xrIoORF16zgRPK8DKmrvO4KRHwrRFVQ/s3oOIVjBuInUTF/Fhy
	55oVytvcKV3xurrE5sUEXVD8XJdrMcyeFRrBUlrK1cmybONPk1tQzVRJntIolnzSjq/4ww
	b1PpjOa7I2skU0c9Nzf0nmriZW8oECQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QMt1okhW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 33OIOawoKCD0isgntfgsnmfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=33OIOawoKCD0isgntfgsnmfnnfkd.bnlkhmtw-lljuZbj.nqf@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so3084921a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137693; x=1796742493; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=;
        b=QMt1okhWxUMzq4gzJd9cDoR359Y3IT75V2GBP92YvBMQiwH3lbgfqh1uLp9mV3eh1t
         ZR1V7GxftScFIPaUWOpSdV1WfYQSCLrfYk3CC5sJNNlqcp5qSBgbD6qNOXm3avbIL0/G
         FHwrrM/zhaAxtlwT2o9AKJUR0eHB81rc3qWMz9UoCRK7GDvdD8kOjkNxYxUeTPKeUOqW
         Ym1W77a0dor2CnedDpZFaNs5LzEnnbZu3yboGMBUF/anEjc78xWoRwS1cmILt9Y5zyHe
         nI0NmgZP8Zw3hiyslxjfDRk6+YW0kvF37ouTtGAYmKaBVnkvFl/zToDH3eGslufi4Kpn
         nqbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137693; x=1796742493;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PZ1DPXQI31bbZTsuXtRqAigiuVHvCZHbQibPlOovu0=;
        b=E1iB5MFahjcX7R6uXfG/c0X/JuwNaHbXeMjMMhEIWz06SIQBpfZWBXgeAa2ydg7SjG
         WKDTynewz0T09OatnV6+Gza5UEeX0PBBbAdWhGdcBZktnSrIl/n/wfWygnoXLuyD4ZVd
         kjjADtJrGenwewz1HvjXI5tvgrvGxWHSGe8XnmD+VGkPjE+2IVF/U2EZdLG+Y41ir0So
         86OsJYEFWpU38cCMO1WAjOiiN9hZlrekB4cHDOZOD5m47eq2sBj6gTc7wmSdxw8Whomm
         D6VkIVMlJcmd8WtLyYfyAWDBdiZvSM3wAziSfDI1LzbUCXZJ7xjDespa+iHZzlHOp3cE
         9yYg==
X-Forwarded-Encrypted: i=1; AL+hErF+QUZsbBeXomB1XEEKtEB8MBJ8T56WxTiqvqsQpm6QMx3jvBADvEwyy+pk/6H4I2/2BB5/USaUuQ==@kvack.org
X-Gm-Message-State: APuU4Z/Ehe7UO5iprgTgdP+auF+6Pk3BI/lAdUS4BbDNGu17RJHiKjMV
	5Yzu09aUIyJBlbwOAm2GvCqEEPJv3nWTCdNZgdvSqccRC/f29rWnHKsC/OHEN+qWZZxQKd2zNGt
	9FuGr9joRIBo7fX0UNssp3g==
X-Received: from pgp3-n1.prod.google.com ([2002:a05:6a02:62c3:10b0:cdd:ad4c:6247])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f8f:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b41c9325b1mr36999020a91.40.1796137692260;
 Tue, 01 Dec 2026 07:08:12 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:47 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-6-jthoughton@google.com>
Subject: [PATCH v4 05/18] hugetlb_vmemmap: Allow architectures to dynamically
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
X-Stat-Signature: fsjadjgfr65pi96ezqgrxog1haefn354
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3003940002
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137694-38675
X-HE-Meta: U2FsdGVkX18aHKh3+ZHGNhaWVRNsE5zwSjxb0nfFnaoidHMQrY35Z9uevHtYW1WsZwzmzJnrgObuWDcjMWc/d68zXe6q6H9U2RwLHyb7eVn2Cy9YSpYqe/nLje0V9myoyizQUkpE1zB/6vhTVsAG45rISFA5Ztg6C16+UVJ4tuQo6XCkCiFCXrlUo2ZaNV76JxqBMk6H8GtZAhxvQxrPtOmh3BtAEicl3IfGKxv/D99fTrbCq0qPB63s3UDBon0e/P6P7u+440WeDcdO2U1+HSh7roVy8gePjCHes02s5ckROOSCZO//264LTFfWZVzwUcJrXPzydyOlSzs4umd3ks0/uM2rE4M5u/Gz+DkZyD1u7Bm6mcZYuj/udTapRXCEHlv8ZPtKiSoH91HgsOlRKsvqM39t3XXW20AfWrnwPrW6vqctqiJlcLSthH8fAyc5qFeehVJntGmc4JATYRauZs94rPA3XGIBbh28OlneLGS3MWNnP1CCWXb8pYaEaJdiRoTU2TcdHTTZOL2ugEHwkHIl2DufaN2O8f+2TW9PN7VQEYEDThgK24s66b7FPVtEKPZZPhTkpkGjqjCwRyTGffHyQS+ARL8OshtAJiHfZSUGO0x0hBFs4o96wgW3Y8oz7PW6G7fUE4O+d+GbI1cm6/tjK2bXVo1sdqDVhHwuxNPoqgOMUlIQbQaSN5bo/ohirESx1TTHqR01ny7+VjqAJpv6/U7LzqVL2ge+mr1G07519jVDbo2UPtWFIulaUdCNLjQO5NZpzZShWAuT3jVtE1Rk/A0tYg7r6IJcpDXGtOpFRYcc0MOWMXcuaqrCmd0sCC1qfo+uBfJCAuNFhMABIG0u/XfMHtq7Ssx4XcmaBkYKD0Ydi6c7T8PUvIaCyh0pMJDfz/b9LDKaXn+E4sPNgBnG97ReYbgx38VTtv9uh7dgB2rfB0BS11KEa32S+gp/e3hZKuvD9qGWJblmixr
 QeIu0WmM
 HxAR0eDXneCBPvw9zrB3NWTUIUzgz8J3yPE+IHZJyoy9qk9Sccn/eFbqlNVCXb8oHndM9rFEHtlzgdb0sFgavHE3PECuQfAV189LAqrS/I/466cRGggWkezkdwGN/LR3+c763f82HJRUXpXDCCZJEkA55wGkkDUaTA2K2JRCJe/XEPKPmqdKetoQkN+XqhKkggPEcw9GvyV9hl5AWpJ0MdfpZcSPjxwqqStyV3wfg4AjDoHe4ifKbmR+D6cKyLHy52L0Oevm8+BcEYHcy0cSNANw8mt0lDaI3t6ObJ5KwgTO3gFmvjeYPr+5Gk/fEbeRTwPk7+nw6cY6/XmM5OYQQObHwLqMEx4XCcmCjjxJ0K4mUkbkbwggJ94ngBcj72Aufe/J700Uyl+FcY1OQJjAPeNJC78d5A+Dr0nXmNy0aiHC2JjVA/sKToChJ87XQn903k+T2c5LqpMixNYtXISJCSadMDJ9L2i9MYq+x3cvdqLJQYJn4ivKNPkiPbfg/nsVerZVZ97otq6Q++j1hkFbhnBcSyJJuNeSJMfYAZQCljb1IS4b8pSvstZyCp97K1uG9TpQWI+QcEo26jJEWXFx4qJx33h4taXfLGKHsUwYXG/4+sy+0BJXkMKVnL8ZunOpRozkqgZWlYYAyX1yBMEiaP/1zMGqM8lUcg8lsMHLyx1z2c9pD/dHGcK6/Xc3Irn2RbMVoErgVLohTjSoJbQzEXRaWhk0gxGIJMLsaTocCj7R/i4/OUttxHWmtns7SxiyijC8UsMMMZ54GKqIPQ0eYkUz/3U1OysDCDKfkr22j6S1fxi2DfyeLRZggrW+fzb8fDTI4YN0CB/00fMm/0gkD3DMUpQ==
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

Check it in hugetlb_vmemmap_optimizable_size(), so that hstates are not
reported or treated as optimizable (e.g. by report_hugepages() and the
HugeTLB allocation and freeing paths) when the architecture does not
support HVO.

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
 mm/hugetlb_vmemmap.h    |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 13edae56c7e0..1ecfef54a2db 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -481,6 +481,22 @@ static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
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
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 8b28063d78cc..5d4ad1b1d423 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -48,6 +48,8 @@ static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate
 
 	if (!is_power_of_2(sizeof(struct page)))
 		return 0;
+	if (!arch_supports_vmemmap_remap())
+		return 0;
 	return size > 0 ? size : 0;
 }
 #else
-- 
2.56.1.839.g22a8290db9-goog


