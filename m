Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04F42606A6AA
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V9tgkPMS
Received: by kanga.kvack.org (Postfix)
	id 1F67B6B06A3; Fri, 11 Dec 2026 04:43:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A7AF6B06A5; Fri, 11 Dec 2026 04:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 096E96B06A6; Fri, 11 Dec 2026 04:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D032C6B06A3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4B30F120971
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:37 +0000 (UTC)
X-FDA: 85531214874.14.A9CD1EC
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	by imf01.hostedemail.com (Postfix) with ESMTP id C2A2B40003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V9tgkPMS;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982215;
	b=0FFSyXZFN7tY6tVwhx/MnV66/VTJgR/bvgaYPMr7+VZZksLmbL7qWB8eGBFyRD6YT7Aa2j
	qarARTtTq/tpuL8mP3RrucqSG33lhA7q/VjyrLDj6vMwi6Cgiaxk8M6ISyoGrNQlzwY1P2
	Op+C9BT4iCpUopkG6Xx5KkUip7T8JVQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=SRuY6FzHzuwYZzTGuTLvlIb5f7l0nAhSeRGM9J02PP0=;
	b=zAlYJxhHjEqTAHYrlhHnc1KQ9OnrrCg5r7ZrL1LYHYM4aeKxVeJLxp4h+G3+6H1xT15RIN
	7Ny60UYli0cu/D5kP/RY9p+fCHAIYbp2Fl/tlf+d2msSrMuj8SslsSwo5JOU4Vv6+UuYF3
	LWv15op7CsyEo1vyrj1+IkAyBDUzbYg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V9tgkPMS;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so517299a12.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982212; x=1797587012; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRuY6FzHzuwYZzTGuTLvlIb5f7l0nAhSeRGM9J02PP0=;
        b=V9tgkPMSHtsePDLE7lR86kJjzs+giQoW7HZNjxTh/RmocpBDlkd9PbaODjjk+cRTjz
         r/4NwGVfo7Rw419hKeYxNKkDABtofbiamnrsuMV5gKRXKJGsw+R3cORbl0kXF6mN3Xs2
         T2jWicmNuWBjV+m3WvmyQaIGDfPtWA68tU3/RYYYh/VpuXtIku/YH8tUhN+PIpcG+X6w
         eWmiQAFlxuOg31pzzKyk5y4RSkkz94n1IPEcFu+nfhL0xps97zKV8QL43ZCawtjK0ZoL
         T0lUOnCZIOr1lhUen+3+eamMGDPbM4jFrEiaG5hPiL9zFScMvcNMzpMN4R6FVC5zESC0
         tr/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982212; x=1797587012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRuY6FzHzuwYZzTGuTLvlIb5f7l0nAhSeRGM9J02PP0=;
        b=QTLPny3uO7+1UjGuIstlkClPg2G+/1fVKtcxRA8ySXQ0XeBlBRUjlUrySR91jKkckL
         V+CF+YiOLXzL5Dg5cR+HDKrpN0ugDGQkAD3CeSqt0PxIcR+OJ5Vn+v1VKbnh8B00PiLt
         lUqUOF3+l6EiA3hMQ1NyhhZG3t+njkN8gMkS3Y5py0Lxhm1Ykpl5IKJbJDbq/ut3/TX2
         gvqfU+xakv+69yOdVupW7A4vyJnUea4728vbC7ieZZxDH3VoCS6GGIn0ONqJA9HDrDcj
         gclioIcFN2hGr02cT5l1T+yTrPn5sg9P58BVwgQbCIyFV8gjYF4VJec67L5MD4jCY9GA
         hMbA==
X-Forwarded-Encrypted: i=1; AL+hErGNXB8r2e0AM6YgoCDNYxnaCvuu0xPxdr04uV9mqKpgXbCJI7pgUK+98/0mzqqvCL7tWb0U7+93SA==@kvack.org
X-Gm-Message-State: AB4q+uGfT60tCEf3VF1WH+RY8/DtJJD5E6r4pJA/FCNpzt2T55J3hRWN
	9BR3MHT36d5D+Rz0IJpvmjONAA/R9oe65kXl1stXHh/mj9fsMVqsnd8sRsxQSXigKvo=
X-Gm-Gg: AZFdTZd1daIZNw9MS3GM4Q1xHMAwQF07Z+HDMbK9VsXp0iatlSBsfXSFZKFyuOPYsFM
	laZrsMIRXfgkDybzACZj01w/q16CPZLxtLIgKeuA5rCZUZTcLdSG4Oh8mf/t3254I1/EquBVsGn
	EjBSP13jQvKHYXLQZV+mBSXUN0KByGUBBzTudNTnTdqmX9FoxXq8pAPrykfVTJ8KExtUK5J+kIC
	PGmMq9yIfw2eWUeXwIcn2yCnPNRnVE+CiyX1dzlhfwQp7XyI6MJwsTmCHnwGnvsUJlQDZlKAVJ8
	oDZhT62h8G3u0xSIY1TyhvnI+3NfvaeXmzbSQ6HZlxGEUvqY+93duisUM08BJRU0M0hiz9bu9vg
	/3Cw9qj6wkpNao6E1dHpSKqjzd+EbQS0u//QXSI5eRy48LmA2z0eQ/RNbmAR8i5fbDrd+WxvGBx
	zJfZjFNBqcQK2LXfhBrp5CeT1qmaftUnN7RdbCWXHGIEj9nWIoosCmk2G4nREEu72Dsn/dr0xLB
	f8N8nV1YZ5OFeHv20/IKkNCkU9OqAvPPWdsTPWlVNVn4S/RJU0Yl3YZPoW5F8Byz9k9/SW/snGX
	EYNHMAjQFzRZwDGS9wjR95zxOcv9KyXINU6xcQkGuZvjH7Qv9w==
X-Received: by 2002:a17:90b:48c6:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b8ba87c53dmr1633978a91.62.1796982212108;
        Fri, 11 Dec 2026 01:43:32 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:31 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 0/7] mm: Centralize vmemmap optimization code
Date: Fri, 11 Dec 2026 17:43:13 +0800
Message-ID: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zyk7zgcigjzkzwufb4ce66yg3po8kubp
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C2A2B40003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796982213-617303
X-HE-Meta: U2FsdGVkX19VI8hJXA6ADln/tb6mco8bo6GaL/Dx/QpayRXtotjytGchefDYAWpW6qSbR1Mu4rSaRx+gMY0Doq6+caG6tZjGLx6mrX9ijJ8qV88evw49WlX+HfsByfNL5ZnZLe0dhq69Ej55CJcMzGq1PPASQH5cEAswRBF6T8EUEjLJxhd7cCvWuf3A/VDZvZvSvLGybkGgBF1ETj5bslPrFK/4x0YDpRKwinNiEv4kCOUBoutIb6EzjQqhFyAfFgTvjXJA5QWLYTPKNMe4iqdpiHgehXwNJFwWeCsgAZKrl+sbZigDddaC+62PTAjl0Myluq+ZHyOnFKJyz0n6OeVE23uqIigC+9v5Vq64FqdF2Ubbfkk4EgXt8ElHOy+eCNT3kQCGkjc5FNYb+YO/E9H/9ZTYIGCJEa+OlSISkDWABSUjorPwTaJ2rphF7X41lIngOCqrtN1FXm6yhGGQ6UBz121e9Ioie7Y48buyDrV6wsRc63o6RYxJ1hcnhZMG6HhP27gSpnuV1TLHOGm90Wi+o1ULwZ+4UufWzXQsrGjTbJam2m6lg1d/d68nZGV/B76gEaAPVvj0sgVwW+1L73rzQUVDWLbi2eaRj2NDYgo1wTZtg5jXj0uTMoTpphFlLPYeW7V1BVkTKh8g7Yq6iHN4uCM/tFxw8u0XWJI2RZceaXSdoISnyuWE1p7VrUO77/ykEiD++CzF7ZG2+YY1ByR771hqKSe4+I3ob16PaOzlMwm+Olbu+9jVebY7oRUI+GFlA2RWAQCMPkVR6tKgwXtG7mw4jdwLQZucsvWbTcBwVNRQt0coJWsjBn6IN78c3i0tXVjUKWlFYHj7PptrRA5ShhkzW//S9WK64Crj6TPSX+VvVicqgY40GFPaNFloU/VZs6SjM1vixdoHhsD72suJ1VE469jLVzeDVV0gqW0+9QqbvUBfRVch6MRl/P03I1IbKth7B6f8yOn0AXo
 eXtO+HSc
 SFmqLQoNbqSzor4w3ZtLRhWIcCeJ98xGCTaeoScANhs2NOWatP1p5rRk9dSO+ZwtGpwIwV4Z0YiX0DenNUFKx7LnnknmRXFUGe3afjEHU3u55OfEVcdlN4dLSx+U3vYoOdHvf5kfXStC3UHMCkekRvUeSWDy1a8TE8Ss9iRKWXvATwJ+PgRNrc3c8wYzh4Zdo5W0gHP+8OFEElv6rALZV51B0JeZpoat55reNzqVgTNF3lteKlEbCpkctPwYv3tMMYcxn6Xnc0qtrAjCIbti76yigPMKEkdnhDEF57blADiqAxs7HxFewPaKgghzlPq/G+ZBAC/OMhHB6NV3Sso7p8CTM3+BSuJEytUFBZUINOaYPP6Ozw2nmdKKObLNUmT6M7vbrTbAWRBYhKcfWTC25vNHbchJ18edFLBHzlQQEeDUH+5QWT8us+Fc7tkpZA90BABdhvMidqnwH90Lr1xvxGODy/HYlavNUCPuw+BF09U7wwplvEvwCIxRSVdow0atjS3MiYpV1/4PfBuytJS4sUTQU+/UicH0TNAmUvHMIRL+Cz/dggo0r+zgngw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series is based on mm-new commit 4c0a6ba40323.

Vmemmap optimization code is currently split between hugetlb_vmemmap.c
and sparse-vmemmap.c. The remapping, shared-tail allocation and optimized
PTE population mechanisms belong to the common vmemmap optimization layer
rather than to HugeTLB policy or sparse vmemmap population.

Centralize these mechanics in a new mm/vmemmap-optimization.c. The first
three patches prepare the move by making comments and helper names generic.
The next three move the common HugeTLB and sparse-vmemmap implementations,
then localize the shared-tail helper. The final patch records the reviewers
who have agreed to help maintain the vmemmap optimization code.

No functional change is intended.

v2:
- Reword the self-hosted vmemmap comment (suggested by Lance Yang)
- Collect Reviewed-by and Acked-by tags from Lance Yang, David Hildenbrand
  and Qi Zheng

v1: https://lore.kernel.org/20261209113010.86993-1-songmuchun@bytedance.com

Muchun Song (7):
  mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
  mm/hugetlb_vmemmap: rename vmemmap page list helpers
  mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
  mm/vmemmap-optimization: move folio vmemmap remapping helpers
  mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
  mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
  MAINTAINERS: add vmemmap optimization reviewers

 MAINTAINERS                          |   7 +-
 include/linux/vmemmap-optimization.h |  41 +-
 mm/Makefile                          |   1 +
 mm/hugetlb_vmemmap.c                 | 406 +-------------------
 mm/hugetlb_vmemmap.h                 |  24 --
 mm/sparse-vmemmap.c                  | 144 -------
 mm/vmemmap-optimization.c            | 552 +++++++++++++++++++++++++++
 7 files changed, 601 insertions(+), 574 deletions(-)
 create mode 100644 mm/vmemmap-optimization.c


base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
-- 
2.54.0


