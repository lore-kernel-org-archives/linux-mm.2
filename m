Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2564A606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o62r76rQ
Received: by kanga.kvack.org (Postfix)
	id 288C66B05B2; Sun, 27 Dec 2026 14:24:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2135D6B05B3; Sun, 27 Dec 2026 14:24:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1010C6B05B4; Sun, 27 Dec 2026 14:24:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CA2C26B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:24:16 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3E93580529
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:16 +0000 (UTC)
X-FDA: 85590738912.01.0E86F15
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9ECDA160002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o62r76rQ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 33GUxawYKCM0BDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=33GUxawYKCM0BDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798399454;
	b=FGD9EaTKto7SQKD+eq+R/lspQsGXgOKsdVlmabPOFvXoaB8jdcCMyAC57UtAubZGOAcbLb
	kfrM7ZuM1E+TqC7+6kq0LT2S1d7DpnL+3jeuRfdSc7/TBMti/IoHVCLi+SKWbXHExTXUX4
	kZGD+WcGe0TGhUxURGp56efF2QIcboM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798399454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
	b=tyNHvVAWr4Ecwxn5l2ix6MiM80Pgk5IgsGRoqwUsEwbgzGLfmbVfrKk+oxPwavc9/IQnOV
	87fw1iT6C3x9kwuugDYEDs91jazXzb32d+Y6sxVlPJwWrrtO7JOCPyMZGXtZrZC5xyr1Dd
	pHdecqKuFpuCraYEfilUgqNCFbQyJuM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o62r76rQ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 33GUxawYKCM0BDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=33GUxawYKCM0BDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso3601398eec.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399453; x=1799004253; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
        b=o62r76rQYJi+MPxHvPL5K8WNWXI/ZE9rvRNKnFVFkAHQCz079e4lmzGAevIHCbjPY4
         +R7Uivbk5lP+SU+0y0KWKpCViYB3LW49Zkyjq7Ww+tBq+Oh2/2XjwazbhaBchSDrhOm6
         VxVqtZ36Q65ChZ7lEJB6m4t3ysmtAKrs/F8UJ5pbZE/PdSgLhnUidGgKuiRPuZgQI6i4
         lHF98ygTop403vc45JEyi7uENLblT2XOmQMqn4MH7Qq9YHTMoHcfIBAquN3fIosoo7DG
         IIdSx4g4kqbX51Mvc8P1JUIUaFGGSJAoS+jIaeAuJGfzRNIDb02HRcqwBeqOXQ9qwoa8
         B07g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399453; x=1799004253;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
        b=US46xrgI7mwm3yQpKTI87yZNwTLwyygR1AlnZ5mfpmAn7xAMEirRwWa9U8xhDA9xTs
         1+4eEWq070b1eY+pgA+Sb2Mix2DF57Nxevn4U+GbyW6qZMb4sUZqKh8mlmt6SeLgzxax
         r45MxuHKgtbtVIqN4Y3shYxvqXRpRvMNc2wxK8R4YW9gjOLr1dIzA8zsOpXKntl4EBGU
         RviljASYk5uIo29uixjrlOEtRrgBT6AJoHXONqkTfs5KhLD04cuB9pHQnrB21n4kZMji
         dLstl3aCzPDNjDyiAklsTNwn9nja4neO30TFuhz5Cx2J+XTT5hszOXBApAQx6X+0BHlY
         NUjw==
X-Forwarded-Encrypted: i=1; AL+hErHTnBXLszxb9iL2boZDyyIoBDR42BHWofkNKHfo256xU+pCcL41lz6Z+Dy5WRbSEGoJvF8B8ciaeA==@kvack.org
X-Gm-Message-State: AB4q+uHNfRBIkagbGFbLUlVnG6dc/xm7z7Tiv9qHAM/XD+nAmnMywZLc
	FPESPsi+i1HD2QF1Si/7xuWKLOBUsnZ1xZVa4N7kvYSBDVMrNsc8Oy72ZRGv/AQe2zAVyiyWzw8
	n9kKO0g==
X-Received: from dlgy6-n2.prod.google.com ([2002:a05:7023:c9c6:20b0:197:f679:f62d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc92:20b0:1c2:f8ad:68b7
 with SMTP id a92af1059eb24-1c9adca534fmr16174314c88.0.1798399452845; Sun, 27
 Dec 2026 11:24:12 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:06 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-1-surenb@google.com>
Subject: [PATCH v2 0/3] mm/percpu: avoid unnecessary obj_exts allocations
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9ECDA160002
X-Stat-Signature: 6zwwatr9b9gkmbw9uy673a87m5d6et5t
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798399454-17492
X-HE-Meta: U2FsdGVkX1+SjQiXGFexRfj7sLUZ9xH3rYmPEofmN2FYPxgoe97aEoa4D1qqoE9r/r+6yh6otF8jKFwPcSxF3YYSBZujLKzPPdIxWbpofgiBL/zD3sQ/3jyK135sFp7cqc1ovNTFOjhIz0kvkyG3xH52pvEavgOxAz0sC3D2YrGroip4niQ7u9BbVutE1YWYd+W58lDpybs99vHZrgfx2gvW0XmTm8TzkpDqFTecd8IBzH+RkyS+RfINM7UvyxgcclekPpwwfzAy8HFgQmQaTHCVqPl3f9jR5jxYO0QBrzxJHh11sEGN+9BoVg0zTqaZzLkgt5YVQ/oul+jjGNTONXdq5IUCa9whKKVs47m2vFso/sEMEUYIzrS7reOAmSMcAVhIqVGJd/myKlCmy1vhlBQomC+O95KMK5bQzd+Fob3FDPIOtXQYPFVXiP3Nkf5da5RcrKQNqagZz6/z/2X/6ntgxEdoNrhMbmHO+uTEdhCYjwJaJhMukDz5t70CUSQ2g9f1s6IwkDkT6K2NXbItkXsXR9jYDsiP5K7haku2izVEOhsBrO9R7YSeLDpqThRe/3gPqRdVCIcuF1Gzh7cuATMW7QKLzzeL8RCponEOvrLUxnon30xPnNvTpnjNzTX61ZcAtrXmYNVk4202w+PQgkcXOaI3lLA6oDOwEI1CPTsc3cYf+AzRqVXtXyBBax0hfcBN4T/4gB0SDQhS8JCBKXm8/akKxhRtyKvV5KrnCxr9b150NWqUkTqd4umgEGdWPrVO80qAsY7Z3M0T+jcgtJ3p5EeCG7QrIIsh2ZiOLnNCIHRs8rqF+KCY5spjYb2lKF1277Ja6DmkL+LnIwH1UhHZ6BrQkt6cZvA0QTJ7OFEMCv6Sc9hQ1hObbw48T81UvyfudE2mVKuBe8OiHH8trJbQOjR5mEFurTnSMXENHV2OQ/9B8SVTyhU39L0ZMgDnIcrIQgJMfyx2DiVnaUx
 KfwcB3WX
 yAd4FoVuXVDNMJ+A6DHfsi3IV6INyk5/UBEnqNkKZcJ3JnIksOTOEhhn/09RNY2yU8Ctuu+O57SST1jk7nqvUL83d9l4E9axQ+JCc6Txw8qJ9ALqeF7BL8DYtPynlZTGvCJuP6ymxlp5G7cRVJ+vXpAgiUIz+4xj+i8Pc8V+8eU5wTu8bLYC48zZRtzGjFaFNCeoS8s/m9FNdYwTVDD+Lbxlr01F8MrPStvhe7KAA8Zic9DINiEnaG36AUiApryZ1F5TEdrpymB6iuMbDyiob0dzQYcrtA6Qg2pftDPRk5vo1FNInRCkVKtr9tTsRLhITYnIBqOv61F5EnFXpM30SsaNfkdtHcW3RqxJpQpl5lvl09w3jrZMcfq/aEwSS84BfFJaxREqYQXCKOpYbPFouK6k9+rjiJ+g06nZ1+7OdX2R8dck9fFiwMKKKr3L7AZcw3/97Trw6b3c/oKaHCkTe8d2xM7JgLMBNZ+NpPYPC7yA7+e+3wo+Q1PgZcH7Ze1rCFtC9yKonEjmNjiB961XCqM5XRkeKpehw6mijodE7aMV2o9Yn1w5B3Q0q+Z4PGJm3nK3AKtgD2j0adZKS/643jjQUIT1/VuxmMaV9lf0R6LyJKtB0OlErK60w817iAJxX1etRemM6skkqn6ggsv3CFoBWUDGre0Ac99WS4f1H5RjZvLqBs13CMkMSAimaOJ+ormNChtu6y9eIkKgdW4vPrRfQBNAfovP/ooapR6TjkZwg8sK0MWsDbOG2FfmVhaf7Z+nb6Gpnf/fDr0t9I6LPhKUxHFQoqqOOrkHWJ98ElDvsbSZBUWFNnXOnpdw2W9LXvTaXBqGMLWB7OjU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
enabled by default and not requested on the kernel command line, or shut
down due to an initialization failure), every percpu chunk still allocates
an obj_exts vector. If kmem accounting is disabled as well, this vector is
never used and its memory is wasted.

Even when profiling is disabled while kmem accounting remains enabled or
when cgroup.memory=nokmem is set while profiling is supported, every
dynamic chunk still allocates the full struct pcpuobj_ext including the
unused field, wasting half of its obj_exts vector.

First, move need_pcpuobj_ext() to mm/percpu.c where it is used and refactor
NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to remove
scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup does not introduce
any functional changes.

Next, skip obj_exts allocation completely when neither memory allocation
profiling nor kmem accounting can be used by checking whether profiling is
permanently disabled instead of relying on CONFIG_MEM_ALLOC_PROFILING.

Finally, shrink obj_exts when both CONFIG_MEMCG and
CONFIG_MEM_ALLOC_PROFILING are enabled but only one of the two is active at
runtime, by turning struct pcpuobj_ext into a union of the cgroup pointer
and codetag_ref (mirroring struct slabobj_ext) and tracking the present
entries per chunk in a u8 obj_exts_flags bitmask stored in an existing
2-byte padding hole in struct pcpu_chunk.

Changes since v1 [1]:
- Added Reviewed-by tags, per SJ Park, Hao Ge and Abhishek Bapat.
- Used READ_ONCE()/WRITE_ONCE() for mem_profiling_support accesses in
  mm/alloc_tag.c, per Sashiko and Abhishek Bapat.
- Added patch 3 to convert struct pcpuobj_ext into a union and allocate
  only the active field when either memory allocation profiling is
  permanently disabled or cgroup.memory=nokmem is set, per Hao Ge.
- Rebased onto mm-unstable.

[1] https://lore.kernel.org/all/20261217164853.3671152-1-surenb@google.com/

Suren Baghdasaryan (3):
  mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
  mm/percpu: allocate obj_exts only if memory profiling is supported
  mm/percpu: shrink obj_exts when profiling or kmemcg is disabled

 mm/alloc_tag.c       |   6 +-
 mm/percpu-internal.h |  36 ++++++----
 mm/percpu.c          | 161 +++++++++++++++++++++++++++++++++++--------
 3 files changed, 158 insertions(+), 45 deletions(-)


base-commit: dc513b992f7a7370eb61ff27f0a2986313dc3b80
-- 
2.98.0.rc2.307.g244b56dba8-goog


