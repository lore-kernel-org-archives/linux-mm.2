Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4177A606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HjOQINGk
Received: by kanga.kvack.org (Postfix)
	id 5185E6B05B2; Sun, 13 Dec 2026 03:54:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F02D6B05B3; Sun, 13 Dec 2026 03:54:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 406016B05B4; Sun, 13 Dec 2026 03:54:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1416C6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:54:25 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A046C1A0CD8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:24 +0000 (UTC)
X-FDA: 85538348448.15.7E925F3
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4D004C0002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HjOQINGk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797152063;
	b=WzHhxFNNTVHY87oUDCUSec/G1iX0izkoU5I+elsA1lRTQ4RrLIsOkFqkovW/VNzyCQsaHL
	dr7AWipin4o/GcQUUva/h6HkCyMJrCTdOCg5zRpOjm7cCYsMza+udgKaVll6g/CyI6wSNe
	P4SCJt0I7HTHQDjB12AEiegXRDIZTXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797152063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
	b=7nbIXoFCEfb1zMLRj0GyCVi2yqd9wT631AjYZsVpKGRuht4OfmpP/hmy3AB2bWKzqhNYZ+
	pNcHfFvydH9cLrkt9fn51v5knH5uqTQ+OwLhcNRz9KfVwu/zaNaf3TKZN+tseHijDr2bWx
	CHfnqvhNJ/T+bOVbfH+ZXa9akb3plw4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HjOQINGk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso966241a12.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152061; x=1797756861; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=HjOQINGkLkgBZTcU5fwK2ZX9W+Nwx7u3HYI6Dw+vU+Bzduv6XQ7tsUEI9yHPfEigr+
         25UTrKYYlj8r3tKEJJ+O7Uc8YP0p7FLfGyIiuNuEIxRzIuSp7P5b6YPzmBS21b6nsSP7
         /kYYCyDEmHE6fw9QuLbFSk93QBS8LUbWXHZP4T8XoPI84EDz5b4xy983uZGohWOmZ0hK
         RpvlbcGUZewjbKE33J4xkArUdSOnAajqtwK3Se3oxb0d3niToO7RTBUBFlambrF+w1De
         IN+xEFtzJXDFeekjoZLjQ0s0MnvFT5XYrszGy0QeAPG2VH7vLi+Xj5jRmOvKNtdIeRHA
         MPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152061; x=1797756861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=Gwl5fSN5qjvLKhg1XXlvJ9Jg3TXAH/eT3kzXPC743swtsbUVvT+ySiU38w/0cv9NTX
         ven6YCJ0vaIl3xIRnaK105idFt3/+7b6aYRWFx2rrd6CTPdEothulzdvA/OLErcnjAvp
         sQ7zKPTBr3l3tArk8iaxqnKwlQ8qy1vToI1QJ0tszyuHLSwbXdgbsB8uakoKmWfAB1HJ
         671wR7qNIKuAEGkHXxQfJrxGHG3ued2UjPsM3gCTLlDWRS/6L8ECvrJyO3nIYBxcOuOp
         PTs7WQionuJW90xzxYAB309X7s6olgSdCZpP7uNpdZWSxjKmwBqk/tTY9ytAc9na27qm
         275A==
X-Gm-Message-State: APuU4Z/+r9ZtANXQ8Pjg4WJEDeGL+yVmGlcN/78xOvLBHB4sZ441QX0m
	Q20FalC9JIbZDvYP9PwjCUDCIkqFFesSyHoaSpG7TY/voYB+N80S5ZJnKab68aG2TzM=
X-Gm-Gg: AZFdTZeRieYHHyIPqh4qexs9goIMrFWkSKUxwXpux/AxdpNhCSqKViN9VTUkWKS2mJd
	VV0sV+Ka39lZFcFv+Z6LLlBULySfRsZbOE57tf/PPpo9ziiH3EeSus/dU0bb1gNIbbQrPa9+NX4
	bpjJEXZKvpLVq+/fIVuq+GOtDICbbB9WYcDOcq4nw2M2ck7dmGtdl5to9LLNREmLBkeTCls8I+b
	jUBjn7xbP1zed7/qIkMHX4TBSnpHPz2pLaRJro6KAz4UjQogjq1uKlkjDhlRhco7NcijIRvZYei
	bp0b8k+Ctx+iaVx5d1xrQC5Bf6/dQbFnM1GHiHLAprfsTW+0MqVyL5G4q44X0MBd9iQSuS/TcJn
	qaK4fmn3z2bu4toOl+LBvigISr3aE5nNFI9bvOlPYk3uGzKnNbLdbeH7RqQR2i+iJqW8dC0ZoDi
	LGqH28xYGdwZfPrOMkYPKPnj9PzzYSrAiCF2VVf9QNS3C5UWFb9MdvM3Sto3i8sp4IU3L50Bbrz
	VMI9BaH5PyrORzYqrQUnztqCkwOM3N1TGXLvCTAj8DNoGiV3YnYI3LzKMqLrxPOZGFuyYcsbf0s
	achUlyAp9pmad3E5Dx60ZwwA4Et4UQIqCs5fSi71qwRFoRbPBeb52tH2cI6d4w==
X-Received: by 2002:a05:6a20:4311:b0:41b:5e47:874 with SMTP id adf61e73a8af0-42340c2a047mr2735959637.15.1797152060859;
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 16:53:58 +0800
Message-ID: <20261213085404.18807-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4D004C0002
X-Stat-Signature: jf3o9n8tiftzf34d96yppx51k4nhxzzo
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797152062-176605
X-HE-Meta: U2FsdGVkX193YTR8r1gaV367PNeUqyTk+kfi2+JwLYQI+xjyR6L47CaZSeOn7O4auD7Pjl31stkJpMWTfugCY3Cmtem7F1fmq79n7whFT66wukWfu7CteeuV0esSc8IR4zBIWLQE1P5YJ+FxxPyebKa+biwZ39hzkLvj1b42EA7TIIVw7hWtHoDlVEzM2fiLY3GmFSJ6qamX41auRtzps/PDUqBU8GyzaYCjQIPM3J1KG2H7T+iYDFYy7W5Y4x5V9IyhGT9td8GfwfTbI8XiXahqsO/AXid4DFW332H2gGMAvadlhcLT5mcqDYLpusGMS3MyMR8mKi/rcei28d08zr7Ql+Dr7Z9lXFyHonbyI4LBhNnyqTK9F3AUprPeYzSqPbtcXmvbGDslNebHABsjigYn+biNNsIjZ8dWrP0TtSkg+oUzEe4AE/36zIy/7x5CAHZHvb2Nxq8yEFsqzsCOTUmytQc4GqFO9asp0N5BbsFj4ul5SRt0N/AlsiMAOg3OzvVkBA5nSqvWbWve1LrahvkqVXvze11jf6Q5wu/ScOHINDeUzK91kx779fmyEssLtWtX9noPsNwJRgvqBPFtimqpD7FBUWBrBZk0Ys9bpOUMw7lJn/kdVNPcAZN7OhAAhOieYkyvyMf93xWHfjgVbO4UdvpoB/ed7+Bc5blKRbi6ZTutIuGYcwFHbHj6wf/MQJV1RB/aBE5pLWWG1HxL5H60rhH9rDPs2Y9XtdlUGg0Fybs6L2PJV/80oM6FfOgbPecbhHaTr6DSKI1hXsZUbfzPOEpdGxZzUTTgGe9mOemWhj4IKEdYJjHpQ6P6m2hHkjOUo3P/sVXoGMa3N0tCIQYlYLhlYvVGWlp6ygB8LgU7VeklkLJeqJ4VVR0JMX6I+3Km5R/A6T3oU8DsmRnfvZLLxc+jscOwWlyGMeMVBNW1S8tbxS/Xomxvr03vV0hsGLnBNfbSE3X2wV+kodF
 vyRVzoSZ
 3rrX4rg0i2eMxzYE5X04+YXgTNuRdF+iEH/O8enlSK/+trifeeZ+LpeBknFtHOCVFoHcLb/irTGTL7XBrVzeoBbuqIKh2dnXFRGz+Qdzq+rqX+zzirOfZ2250I2/PktFeHQywtPpNtJZrVVuznVj7C6k1nUkoNkzjyKYX0Kwe62muG1ztwuCfC8N4vDeKPqbQmm/XbJ/+5SQrwQkBFLzIBM572tTAQ/iTnvpC6pRRdAkGJ+l4eytBIOz1GIabif5dwM0J1VffTOeOQ00L2nXke49K70lCk17dw9Vghv4EvRD0U+81dvZqVksqr7+OIlVJz4lCajG3nII/eCLDfCNkl8vzSNzJg3Dga9riu8OMXIp0ur6jHd9kAEnocxbkmhyF+ZWQh1m2FInYAGmOM4FztMbt91Kj7Dll0WY1chXpjS+5F+RYiIJz/mg0y3Q8gQ53NiVxrvjufBSucnCbdMI9l4U3oVphjqXMDoxPU7MuT3Bki9lOUUN2ASw5KqPGxfT8wHBZuJfgjLXVIdwBtrP6Cn239zfcPpSWe62ezYfHxXibfoRmWITx0laOywvgRMPUXhuT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates the vmemmap optimization documentation to match the
current design. HVO no longer refers only to HugeTLB vmemmap optimization:
the same optimization is now used for large compound pages in general,
including device DAX, so the existing HugeTLB-focused terminology and
description are too narrow.

The series first redefines HVO as Hugepage Vmemmap Optimization and
updates the generic documentation, Kconfig text, and comments. It then
drops the powerpc-specific vmemmap_dedup.rst document, since PowerPC now
uses the generic interface, and replaces vmemmap_dedup.rst with a generic
vmemmap optimization document. The new document covers the HVO design,
the section-based and folio-based interfaces, their locking and TLB-flush
rules, and the architecture and hardware requirements for enabling HVO.
The interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

No functional change.

v2:
- Collect Reviewed-by from Qi Zheng for patch 1
- Drop the stale powerpc/vmemmap_dedup redirect entry from
  Documentation/.renames.txt (suggested by Sashiko)
- Rewrite the locking and deferred TLB flush rules for pteify,
  optimize, and restore separately (suggested by Sashiko)
- Drop the stale vm/vmemmap_dedup redirect entry from
  Documentation/.renames.txt
- Introduce the vmemmap concept in the introduction, reference
  memory-model.rst, and state that the optimization applies only to the
  sparse vmemmap
- Add kernel-doc comments and a reference section for the vmemmap
  optimization interfaces

v1: https://lore.kernel.org/20261213040601.93822-1-songmuchun@bytedance.com/

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 Documentation/.renames.txt                    |   2 -
 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ---
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 268 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 --------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 include/linux/vmemmap-optimization.h          |  33 ++-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |  22 +-
 17 files changed, 336 insertions(+), 276 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0


