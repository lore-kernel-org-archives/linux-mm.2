Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4A82606A334
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY3C2e3+
Received: by kanga.kvack.org (Postfix)
	id B20016B05B2; Thu, 24 Dec 2026 15:28:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD12F6B05B3; Thu, 24 Dec 2026 15:28:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BF546B05B4; Thu, 24 Dec 2026 15:28:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 757746B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D7AC2140C2B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
X-FDA: 85580015136.22.C962065
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3618940005
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:47 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PY3C2e3+;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144127;
	b=A6GLuZ9fxI316grMR+ETzBdO2lVrip7FXxPQuDzWSSPSus5uRbpbVGoo6in45//ydUNhoo
	NsavTezYCjdJ9cpxMzPMmGOtlJNPLJkB2fJ9uZ7FvwiWZ41ZiM7SPgHjzzDFbV4iTffE+t
	rEcBHDPPcr2WHahqXDu9er2up5K6sEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cwzu/p8QS20MybeNb64ffVBqO/0YWBuMLg9vMV1ftJ4=;
	b=3AG5uUcBUMV+B7IP3gQlugcqL7oWGvwjVev2XKABMzvPFD7i/IgPNdp3w7L4I8Nr6NDDkB
	G86Dli7UFM2OGHysJpSiCLJKx3bSXVfBA0HviQHEFnrknlngteoNNohKkZVaDZ8vq8dQeU
	VcvCjU34KuojFTvoTpD/6YpEGC13iFE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PY3C2e3+;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A04B438FD;
	Thu, 24 Dec 2026 20:28:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064E51F000DC;
	Thu, 24 Dec 2026 20:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144126;
	bh=Cwzu/p8QS20MybeNb64ffVBqO/0YWBuMLg9vMV1ftJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PY3C2e3+qwSSwgbyvUl4K3LVcZkOjFQSUDsX6Jm5UosJGmWuJYd4wJmGGx2AY66MY
	 N3j/Kd4q5wMCpIHo92c13ln8XflD4/fOLtakmbw/XHtJ41d8+Dd8dWxQRUhZRc4AI3
	 dUX7odtfY7YMqXZpiAXFyH178ixCOWKh1d5k0jnfYKNm/xFLi1s8B/6fiA33p6Z2Vx
	 87oNDKoKFUZKnQU6UtAp5tAr8e2sl/aEPEwjzDWtKzQC5ZGfvQ6UyR1CVVrOtF6LSV
	 RBeoo9F7RY28VPkru1QPIBm5d0cGDFnrH36gPpuVDMI9qwaegsF2hzlIiggJVXFw3z
	 4cKSHXhQShEnA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 2/7] kho: account restored vmalloc pages in NR_VMALLOC
Date: Thu, 24 Dec 2026 15:28:34 -0500
Message-ID: <20261224202839.438231-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3618940005
X-Rspam-User:
X-Stat-Signature: aj3p5xfrzh9rc5b95bfejq1ab7oa4qzd
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798144127-430005
X-HE-Meta: U2FsdGVkX18ZU2FI747mYpAwtr6m4/1fijDfMCbD/QZMJmSTgpq+PBNudQDdyZGTbvafb9tDR71HAguqwwny45k0AvQOHfOOyGhzH+re1RSq2dvweXOrXxXpZT1exxezsiQyD8OWLRt/IHZR/sHN/t/CAAVdulcirssaBwUYf1FQkNVlpaiYi319lgEa/D1PTxV2fxp7udTDn3KyFu1YlFzKEtLVqlb/HNQJY+D6wBcGIGPe08vVnaSRgkRmyKrFLZNEK3UY83KAUzJsCiRCehrpwbr8eV5QyiUgBNsK/zlzhkO0+uKoyQGtR71y0hqb7mGxw1RtvHqk7Jnic2H5XGA7KWd1/qbOyHhorgzq6ud93dy4RMoP2+gVzXUKNsB0GVByXk+0WPkAhGK9C4JiLs2aaR78Ygn66F8dNiwPdTsi8H+ct8TCwAgEvWrjtpGlHnF9/K8mPS2dEYeiZYKOMLlI8SNov+D+vgZhAR1g4nWzTPo54SICgw/I0VndNg3ntCUSl+Rx9zYqNrQdJdNh/OleRQn4G1XCR53v9Z03G6BgX9cu0K8aQkSA6XLnkgDM+tBYPVyYP5sfFc4Umd3IJjz6GMYkX2w6FveZob0exBznhfVlbPBTSBH9qvKdevqxNJGN4DmuszzsBE+1mjYnZuBk/8T0aKOkAoFWR9OUejhuuZb88IRPAYf+hb2wChT5cy4Cnbv9fapclhE7zyUyv+vT5yihWTgNE08nhpSkjXHt8GFcphsEQTZl9NzJCaye2u7TTGpgLpzLll6zWN2G4wusJkLMHYgd5uFRUWj7cDtZ7xc2VakPiyhLBbs4dOezrnmpVD+zc63YG+L7mnuow1FvqcoqABUx0VOvg0oth3j0Nh0V3nT/5S5q9GyIiXKU9Y93ohTO2vBIxhNgYGXhC9/5oOApQdyhSLAU+VcR8OJ1jx+/oknrGgvrNC/+kRyj/q6ixljyEuWMiypImwr
 C8xWtvw+
 IpCJVz2Ij3DPrRyvNhnKSbwQPYft49arH5UdnorWHMcpUX+sGiZS1mhQwSHaCNAH/TKDBqceg7FsMpHGweBIqyF3ZGb19jFsBahVgRKRM27yrR+I8kgTC0RjlpJC9sgHKrJHeIKi7L3UEyNhISPApcoHSM5D/yqPqeNUQk5tdVmLNdkhTpMCJJebbIyy16S/eCI7UeoLRFsjh4I0xfgLbfWaV9s5lIl1xlU4d+J3rhJhYMbrel93Z7bHC9cRSLYwISXhDqD+/w0XRy4gkvoMpTSGsG+phzAufxRx9DkpMXNSk3MsTj9RTLgHlG+Jr+yjd8XbpHQk1kBKj1qLZg06NcwoyJJo1K0HeS/nQCvIfXHOkc+BnMas/5Llgvhxi/DZZxge0+aYOabxzYDRYwGPYdoalU6nN+iJZQQJHK0COnPaOQTH32Kt99gdk8sWqdbrExEqllL8MbSUlRX0Vfxs/apQK9qoQKcFVoh1g+e9kRXM+J83NTy3GD7wBA47Vmq1hNYn0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Restoring a vmalloc area bypasses the allocator that charges
NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
vfree() eventually subtracts them, the counter stays too low even after
the area is gone.

Charge the pages after the mapping succeeds and before publishing the
vm_struct. This leaves the failure paths with no charge to undo.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index f185cf24f7d9..282821eab729 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -27,9 +27,11 @@
 #include <linux/list.h>
 #include <linux/memblock.h>
 #include <linux/page-isolation.h>
+#include <linux/sched.h>
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
+#include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
 
@@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 	if (err)
 		goto err_free_vm_area;
 
+	/* Balance vm_area_free_pages() when the restored mapping is freed. */
+	for (unsigned long i = 0; i < total_pages; i++) {
+		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
+		cond_resched();
+	}
+
 	area->nr_pages = total_pages;
 	area->pages = pages;
 

