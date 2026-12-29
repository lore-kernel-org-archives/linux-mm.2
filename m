Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B149606A68D
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=K1qNJAsC
Received: by kanga.kvack.org (Postfix)
	id E18416B00EF; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC9166B05B2; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE4BE6B05B3; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B111E6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1FAE71C42D7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:02 +0000 (UTC)
X-FDA: 85596506604.23.7C4FC4F
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf03.hostedemail.com (Postfix) with ESMTP id 90C3620002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:32:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=K1qNJAsC;
	spf=pass (imf03.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798536779;
	b=OBCsmVBQbPzwpinh42I2Lt6eemmkgXQ1a9zWkALsO76nfKVssO0QbBWpiD87RjsG6t8VDM
	uAV+XvHViKc9KvdvVA83sR3LZKX7Pb0nc2qXjxhwft/HejaDGhhcaGC9ahRHoxv4/Hqzvj
	YS8ePrnif5BQvvBhAhCAd1Gs7PoApO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798536779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=BwayxgowzsaXn23T8IhAGrRT3nR9/xBb/X9tknqHaQY=;
	b=B0GyGRxYCXSC3yZbAu7b4Hifs6qDienUN0znVntLHBWO6Mvsb7pdnOOGf9DNIfkdZYMNbt
	gtakeAfIAGf04trhddSNgKIJhHgSPyg6M1LGIyPwCJT36MR7t9lDAgQ86WI6nGGQPEfonW
	GwI6UkRbLLCchY6356qm14EPFmrb5aQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=K1qNJAsC;
	spf=pass (imf03.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536774; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=BwayxgowzsaXn23T8IhAGrRT3nR9/xBb/X9tknqHaQY=;
	b=K1qNJAsCkiUa5THCD8NipdgRWy/gZIY4322L07P2yRlSbmMSXGpq8IflXCcFnp0ViK56wEvl1nJeTSdbSgU51RtMUVHcusPs+GzKvYYrBkA6hS9zQ18ze4SoQFBpvZqNCBXhDAOhRjzk3Q0yi2+Vc6ieVTJNUsEBVf6aigN+/L8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fhr_1798536771;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fhr_1798536771 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:53 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 0/3] riscv: mm: Use the non-leaf G bit for shared kernel mappings
Date: Tue, 29 Dec 2026 17:32:46 +0800
Message-Id: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 90C3620002
X-Rspamd-Server: rspam03
X-Stat-Signature: 41ij6redui9w1szsnpwkmzy9g48chru4
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798536777-579902
X-HE-Meta: U2FsdGVkX198T6UYvM4gQaMZVagFtvYphVNSw05wdU195bE8IULX9AVgYKuxGLOvJ1+j14rqEcpRaZFyDp2eVFmg2fpgvT7BWstaNS2yBYqdyTumGmPs2BWfen5KGxoezGX/q/d0fCvocy67vMq9kYsDdqesi/NGqSwYHb4ITumQhHDmGRvWx+yFsYnha4Nz4lOuoaWevBKr4RCSEkwuS7nLn8iVjnb5ahuq4ReVq0Tk1h3+o1SNkF30d1UkAjQwrBIiBO7cHCAhwZZ45LfOYHskQuSfVqfWsoIJNkdUVujz5Q+sRfw0caQvSfVlNC9YccOn6INS/EJglpScPZSNjMlWyLQ1qb1VqiJit5sCXvJ3GoT9GUES1FbEF7jiG8jxTmFY9f2+Nyl0sJMREIPsHP/msUKuymtYdYfVloMD3KoR8Ormvp0EZKfeqVwvClWyQiDK5QX0ycUcFyDc0HkolbKyXfnbHR6MdqiwnHab12DO4qSGQO5PYtPT6/ksCioDi6dQDQkkwg7JGF2RDcpUgYgwl8vxlAPH/7x5PoYqOxnc/O8xcvyL5sug8FH9r8RYPntZ1msjx9K2ksbbp8G8GbJiXEzRrSetg3LJeiDpdql6c2bHx+Hdy6vwUxBp35kanVZ1IsVhRBPQTcIQNnioU4cFDhZLZ9opsAKDxy0aUmOWVnYn7XI03aMOWQ1lxER0xQY83TEG+jD40KUMhiZwTViRUmMBTBUjQkKt7bUPK/8c2qhbC7M8X7mG59flH8QMYpOW0ktOmIx9485A2FCnO7W581SHSZsi6Hf6RvkFKcmUv8AHUSLHRPXn2seW7NNBM+GCgP0X0x4CRCM5LKe3lU7jxkZTpA6VunuMlFt/VEFLxMxMDzrQxAsGW9rOyPnoBBlhKsCFZkLV/J6waqfdCf7P3GKs6xxCRoXdcO7qkaH+SMBZT8EsdfxPLSLdvt+mMSGuTd/k7SGhSxWbsVK
 eN/dcFqf
 xoL/JhWxYkCq+Q+f4041MmNs/qVe6nEIAyLso29qJD2rtwYwzg5o8lpq023Wmt4kupYTZ14thueBMgN74KJdXR9hC1JSlRGg3kuNSqfuewJAXWqkfCtjWIQLvxgeloVirq892k2xXJmIVF5yLczi4mKl0Pgws2GPlTgJWJLkOLnjuPbiBFtkHMFvyE5O88eHLIA0b0MajJQyivhF7GS3BhfFSd16DiP/+1/evlkJw5lubxqLGBWnnyYLXRakNttJ4dDPObR5cPnPmR2WOeucDrDiXmoJKcJXcubERl9VjYev2ZNsLas+Rhm6ZBHiaIm4eD/sB/C54pK+bsBB2q2rvqm3kchYp/zWhIhT0lB9CEIJl5zqEVCuCa10UYCdYbHiDovbtjKamXWx9TTMjOtgFhgpIlbiwpzuz06TDuVaA8tVXV/+FXudDJCjVkdN/016SRv2317wrp4Flx7fp/+vwPQs53Sm0AFZ6e1tJWMZ4hsFXF/ys0q21ZZuOkQypnwetXZaxh2QcMEWj/ZCc+0G/wEp41Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Global non-leaf PTEs and two-stage translation
==============================================

The RISC-V Privileged Architecture defines a global mapping as one
that exists in all address spaces. Setting G in a non-leaf PTE makes
every mapping below it global [1]. Clearing G in a descendant cannot
override that property.

Linux already marks the leaf PTEs for the linear map and kernel
image global. This allows hardware to reuse cached leaf translations
across ASIDs. When the requested leaf translation is not cached, the
walker may still need to traverse the intermediate page tables after
an ASID switch.

Marking shared non-leaf PTEs global allows the walker to reuse cached
page table pointers across ASIDs and skip the corresponding levels
of the walk.

With two-stage translation, accesses to VS-stage page tables are
subject to G-stage address translation [2]. A walker that reuses
global VS-stage pointers across guest ASIDs within the same VMID
can skip intermediate VS-stage PTE reads. Each skipped read may
also avoid a G-stage page table walk.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html
[2] https://docs.riscv.org/reference/isa/v20260120/priv/hypervisor.html

Changes to the linear map and kernel image
==========================================

The linear map and kernel image are shared across process address
spaces. Reusing their page table pointers can shorten walks for both
kernel data accesses and instruction fetches.

Patch 1 adds CONFIG_RISCV_NONLEAF_G as an opt-in feature for RV64
kernels with an MMU.

Patch 2 sets G on new table pointers at each level only if their
entire range lies within the linear map and below the KASAN shadow.

Patch 3 sets G only on the pointer to the kernel image's PMD table,
since higher levels can also cover the KASAN shadow.

---
LLM-based coding assistants were used for code exploration,
implementation, patch review, test execution, and drafting/editing
commit messages and this cover letter. I reviewed and finalized all
resulting code and text.

Fangyu Yu (XuanTie) (3):
  riscv: mm: Add an option for global non-leaf kernel PTEs
  riscv: mm: Mark shared linear map table pointers global
  riscv: mm: Mark the PMD table pointer for the kernel image global

 arch/riscv/Kconfig               |  11 ++++
 arch/riscv/mm/init.c             | 103 ++++++++++++++++++-------------
 arch/riscv/mm/pageattr.c         |  10 ++-
 arch/riscv/mm/pgtable-internal.h |  49 +++++++++++++++
 4 files changed, 129 insertions(+), 44 deletions(-)
 create mode 100644 arch/riscv/mm/pgtable-internal.h


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.50.1


