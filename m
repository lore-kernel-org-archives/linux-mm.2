Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C3FC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HpONTWTB
Received: by kanga.kvack.org (Postfix)
	id 9EB8B6B05B2; Wed,  9 Dec 2026 06:30:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99C976B05B3; Wed,  9 Dec 2026 06:30:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 864606B05B4; Wed,  9 Dec 2026 06:30:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 594966B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:36 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D21D1160370
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:35 +0000 (UTC)
X-FDA: 85524226830.11.826C981
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3F98814000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:32 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HpONTWTB;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815834;
	b=7277s0rpETy9b4Pxvkp+mPTTBA6lNNTv8ZR6BiZZJ2fG07xXW+scWvGzW52vboTt1HTgLv
	UqLe8ENOuzDucP7aeML/I/wF83eb6ntUhVm6NtGSyl7BpQtbeYW3opcHCRlBKaxFItYQg8
	av0cmBZu2BpyVY/U5eiKH25YNgI27GQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=0+aeaNUVfVIvhxieB4RgvomdkwzsAsNR47pDpkndkd4=;
	b=ze4vMU/ht/3XLYnVP1hI2GqezPB0/OwcuLyq39vTJ7tYRdK/6IyH2zuJXbau9i8HG1iKbL
	K/7RZmtHTm+eH4TGOtDlitedDaSL3ad9uephd1sHeuzoQlW0hHRWIGYICcMkk1Hf55VksF
	cL1QYNK81BNh8I4t5HUE7FJeEsrLkok=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=HpONTWTB;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf09.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1816433eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815831; x=1797420631; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0+aeaNUVfVIvhxieB4RgvomdkwzsAsNR47pDpkndkd4=;
        b=HpONTWTB0svPfNAnRkZLZ1LDuK3icY3Dr5Z52nnIkqWoo5Of6CjvyYC9I5oPCVKix4
         efOrEg5BJ6iKtmf5MkMwkgAkkc4qDeXSfP41p82WZLKSRPu2vR7tE6x0W4noG8kLSkFD
         N5SGE1Td1gg/txQNcmxYTW03oJsIuA6iCxq9X28CXFub2aweNoOLIHweVdBCXVfdAeQy
         wq/YkI96DhyYdosAnvQnNaTdrHwN8k4ioU2yjvPso2IQSN69+7UrUTTS24VR+4iR/rKY
         XtZUexS4kB8KzEZM9XFZ+OkQrQai+dcZJfmrkh5wZBhY84YBTETdgRQiwDBCqorjc12b
         hbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815831; x=1797420631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+aeaNUVfVIvhxieB4RgvomdkwzsAsNR47pDpkndkd4=;
        b=x96dSRR75MoVYoscd37ToHO6bSuWhbB/fogngfRDwn6zJNA/mlXd2nydacqMkVeaVj
         gByC3zSR9CeIdX0TlEZIgiie/v8uz6LX7zWSdPcagAdHvI99ebCo6ahg90IORh/0JLgA
         kD1f6/pynn128RaEPyESVW4BsvOS7k7SQTtnyoDlkdSazYITN+yOlLN46Y5WvNyWLUBG
         y+4PmjW8l+pSMRepBQWbRfBvr9pAzqoiQRbJm3LRuSPscNM40ZNOwp7IyMlbwJI/ZTKc
         pVovj30YcWu9sQg9HJU7JNAKMXPYoUr9h9Il0fdc2rXHvtTikJx4Z0AfnCas74E/EtNg
         c8Bw==
X-Forwarded-Encrypted: i=1; AL+hErFoSicHW/SQoDSDAQKp5toIqXPsaHCzUivOnnI0Y4t2fqqQ1RSoFGVuLQEG0NMw2r/GfPW1HrTd3w==@kvack.org
X-Gm-Message-State: AB4q+uEkh+D9qpCUCchX8WjN90uELZfw8YoD2QC7qRN+E3HeZikuyHH7
	OiXhROKsYQhx2A5jgE0At5whiWBuaZwaLq9Lr+WhW9LgmRYm+/aGw8uOmB+WcRx2x+4=
X-Gm-Gg: AZFdTZdbyiL5D8j+M1w1IGORdey5of1v2ugIcr8mN31ce3HLLams6uEq+6DCF1sjkgK
	imh8gmcqCdSlbnGMxtkHRfA5n0D1pqQAFLL53Vze+t1bCW1M3aXUw49/qJEGtDNF56Bwx/nOigq
	5z0jHaN8/ADW51FBLE9MRy/L3L5vcaNKoN48GwNSMe/OYU5UqHRTX2dePjkve6oYemiRCx7CWVF
	u8RkpwpkVB3OsZw6LXk5T+QldD7pi5YHE3id23dTGDDwzeru0vhU+2H1ZgjD+tOjnMBkFtMo186
	I3IUPsNCW+ORDVYM2x+Itar7ig6WgNvl8/paLC9J2js4/fntRqfRcAKpoNyEvFt5TcsACJAPgWy
	exVAgZScytKP6yFfGoofP7llhsnlKwvI8p7SAfJ6QfbQX5T+mNyX8Qa3dCdxLi6A4yVfCaOPGbD
	g8ky/ipJZI5deVqwTCb4s26+kFa4l1m8TAwc4qg7/sySVTe+e4o6SYGe3YyzL3MrCsFu8Sltub6
	rn1QGtTr5cVYVpP4ptbtxFk79rqYwQEPxY5dQS5oUDI3jg6CuQH/N/jNlj4cnb60ys3qAo0qa02
	ydEZaUx8147XFNAto58b/8lBTWIIoYKfYYhEMvaSIpjtTDJze9sMx9jsR3j/PzU=
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389bc3bcec9mr2320723eec.41.1796815830545;
        Wed, 09 Dec 2026 03:30:30 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:30 -0800 (PST)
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
Subject: [PATCH 0/7] mm: Centralize vmemmap optimization code
Date: Wed,  9 Dec 2026 19:30:02 +0800
Message-ID: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nshm171p9b9o91ep7ik5eh4eor7he4jk
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3F98814000E
X-HE-Tag: 1796815832-117888
X-HE-Meta: U2FsdGVkX18YJGPiPVVnDMsjqdX3mBQVEV/PSQdmpYtJL3INawgUmoTUILglTYjrdBFijx8Ukm3Ty1ub1kJp4aX5aHLwOM+3K8alMxpkKpQ1f0iwQLM1CAJsEj5gDZOROh9shz8J45H5VFp1EKYtG4FHgVexK5b11s7T0frXkNf4ztFxm4mTsCCc1OYDhU6rghTLmO+ECzffZB7IfsxPPN8ZWsiZohI+nRs4wqr1P/hqTz5ueviTvhR9Z3dzrRTWgOZArROMNgDAj5LPloSvfnofekSBwCBNBJCqahJIvBAu8CMvatOVVf3TLjrRlLhXO63/oZppcrt2ONJa5Z9//0ASFHWE5FDdhWY4rnwR8RJq25GSgcvYDG5pkpoHua3rHZBhegOa/1BlbvPRsQackGX5GjxpLMT88x8AlFWmMiuaiUHSwTSPk1AHt4mUQvaSiX6o9RNMb4Owt4fcHzSzKUQ9mfZXwUvMGKhHCSY/ReP+ZuN9Kdss7v8nAZKonmABviAeC/GGeu6Ei7xK3/WTlkGA1cMD0oXbkyRiFjNiQckwl/MalsWs0NWRyvasOcHT8ukmf8BgXrywfAlCJAApRfa776jpQ6HVgt8prx/+Y+thDXC7ofKk8qdTHMrkHsQf/+x6jRsi7QMUZqWB0skISbVhSbYIYduEnOl3FQIwWh+BKd2Jh1+caAhk6G/eAY5qa3gqncLypbvraVhF7kKkt8moliMlwDRtSYrt7Ssn1wW9KLWAlf2QdKo0mDAmgyYRaTwlfiRwp+TIW62b8cc8pCKxJwr2qyWfC1jW52JpI8p7EIw1yf+OKXao4Xl9E2vNe2V7JCgO0k8HvNa5bW5GkE/i2soX8d0Fsp1wnZMKeywBitMpmcnReMgOJ5tkeV+E2RI8CBgo5JfzJ6MHpb6Pc8mP5lp3fNYuyPspmZZLI79GoXZpp54PGcRr7VPi63i1/xVRFGEbT7MuDuP0Hgz
 rq8Bh7By
 /zoBVzvsHR7m3nb9SeC0U6aVkM1Mgtam/ehQDMrInYTwbunvFmi5+g7VuvntVEZBbm/ey6EYoUkgAx0oFgNWoSp3FuyKGb3uMTyXUItKTH2WMNmHVc26yVn6aHltTein3hEipI6BnhitZ5U1Hey2TGKH8D4BiV7tVrpavlcG1VYLiWpth09U3j4cRl3l5UzSVIfiWRwbaPtxaogh7ROabIvLGuvWUcbyzM8z3LzTBquiAOE8SbMAD4Bp+DddxcX7mMBidNlJca74NjA48AE8ZVbxbrZRgM4WCF2DinbL6kjVi8ob6cBVcHJQoXMTU1DTRUxzp4U39Py8/zh5+3LcXzl1YC+jwQ8kxPaypkfeoL78+wwqUQLdETZX8CRNtgtUJx6X9haKWf0NXe78cSSFWUrSw4OKwi8J3t7X9KiljuM/sXhNiOFh18VmcjxPyqZCOnuiKtG+RQSKySxqcY7W49cehYzjaG26unuHRLgmEEbOmWn7SryhweINJ25MUROi+uANp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series is based on mm-new commit 5de611897f30.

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
 mm/vmemmap-optimization.c            | 553 +++++++++++++++++++++++++++
 7 files changed, 602 insertions(+), 574 deletions(-)
 create mode 100644 mm/vmemmap-optimization.c


base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
-- 
2.54.0


