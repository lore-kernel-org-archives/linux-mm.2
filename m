Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CDF0606A680
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=foxY7ls1
Received: by kanga.kvack.org (Postfix)
	id F226E6B00EF; Sat, 12 Dec 2026 23:06:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED2116B05B1; Sat, 12 Dec 2026 23:06:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9A886B05B2; Sat, 12 Dec 2026 23:06:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4ED866B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:06:41 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A06B31C3D13
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:40 +0000 (UTC)
X-FDA: 85537623360.08.732DB48
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2F8B9100004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:38 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=foxY7ls1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797134799;
	b=YdN90j7Ga3t1vESrRuA2zSFKs5zvMoK9Mhz6A6y06gSgjq94kxpHAoj9NF+D9tz7EgcBZd
	7ELOKJyj9XdK0Nru0eNNiwPLA9mz8OVprnS2LBsKLIPetcKvO1ipgmDXan0MX/ebDd0Bg1
	kQiOZT+4No4os/8ruFnAQq45O6hsWmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797134799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
	b=vqBy7EJZ53kWg1chfIr/KHOYhTf9Wezd/s/zi4Obn0YHkIr1Ss7GMufcnuUTDZTtvL295M
	SwBY8FIcCRPLjJmFB10/NFzegIhuaM5abgCVWAKIPvAJS5zyj+TiNFRAN3PE27Z6RjGh0o
	ZGlfJc8eQaglkkSjlIhyoqvQv5bFAF4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=foxY7ls1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02f04a426so19067585ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134797; x=1797739597; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=foxY7ls1vhwg+3fWcvvU/f4v/OtsTt+7BX+2MfHEAp/xFWT+C5ayG0VkOodpsmH3iZ
         0+T0eMfvbVqky83iO5u4kbxbkUjzsK5u3Z4DXE/rXw+4IGdGOEOyi2f30+Fnte+8kYEG
         wLFMrEVCKE5cMuv9TCqy2SROIsIzF5Yo8bzTUT4JwxmMN9dXf2t8v0myseajO0KKzjQy
         8GGcHmBIxnW5GTL5QHryx6bowwAR5UD1CGNr0RMVoYY32934CCg9Ni60noqsKRur9/BZ
         l8xhFesbDox9tqpV6nc+7ZqEnCiM+oVcifNzgdu7TB9urleo8Cn+veancsGMxXNB6STO
         Nqqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134797; x=1797739597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=Ie8san2pqViloyUFi0SJzJ2PbUnCtlnt1T6uxvVykcb8hgKbO7xXvt9eT70fTuRdQP
         3wF8hJTh6qVo3eb3FQBPSjIE4rELsPf2tJpKA3HDG3XuYh1aiSTv+Hy/RPgrsloDZavU
         gFmHEog1/sRT2pv5Rbt6HqsQwnzxq9q55UDJJJXQ42SWZfwjZbRIyUulgoL1PUlZIGHQ
         HrspzJnCmm+oZOqXlkSI2+1rAG8YuVnJ/09e7vwx3afsWR6o40nmPY/W+GyTlUpj2+PP
         TDkPiSkinMxzdoZR0eXlRWJbfyIfBZDv3SPEFy9kjm/t10v/irjZ1mCqdWJYtlaGDVef
         fdvg==
X-Gm-Message-State: AB4q+uE3Cv319TX9/zB2gZhx3UBlZozSLRZc6jX3vIcrtBQVp6eYCFEW
	7hb/9dE14wPvDosTbd7KvN40trlrWVin4HxetzrTlZ4L9InVdhYu/iUNfELOPKuPsPE=
X-Gm-Gg: AZFdTZc7XYK38y+Yt06UC5f00De8733l6m9iLAi4Mp4rFgatP4sVo3fmyneqMoO5zwi
	BkUhytz6k0W+OBQJYVlAXaZntATU6wtKgzU5I8cxW0FBVlsLNgwZxsbrqHvrjCAfcTHiQMysZBX
	AEZ8OlFxz1SRgIvB8/e9EMWF5I4ShZlxU4ZeWWrrul91O+AI/VtTZIj7OmhKGe2ZpYE+tkJa5zG
	kpGNFmrwL0Yx4cNcykm7DiWhHuNFhvsMDUWAIZV0fRCtTtCZBAupvXwYG354HmNOSP8PMXOSQLP
	A7yo8ci7fmALHArpoOV9lcYdZc2dDG9jDl+KUYWMuFSodWcFkVOX+Hbi6YBNTMVXP47NYjWlGlQ
	k3QdIUOqp3gkMtp7Yk2BxQmoyLYOzXTwzsbIFPr16ScuzyBb1p1lgjc/Hj4Ojh/iEOykVJD8pR7
	UWeLoB23SuOw1KH+KBK/7cj4/w4VHtvGDZCsAS7obEx+98t8bGfgZo9Og0fQNVVBn2ZoWRG+Kzj
	pvU6ivfyL6qTi2XuOEueleGzLu8umwoCvOl3e6BavNEVa5THrzeJJzupexU9NhErVQNzd8kB+M6
	WUIFUvNd18mZhcavQJu1OcGvAvK9//2bRRx4kIX3rYanelrbkfcjOE1FCsjx
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr26367145ad.4.1797134796850;
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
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
Subject: [PATCH 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 12:05:55 +0800
Message-ID: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: p3ymkoa6w48spznef7gjw3s4cqmwiu9e
X-Rspamd-Queue-Id: 2F8B9100004
X-HE-Tag: 1797134798-216036
X-HE-Meta: U2FsdGVkX1+ya+aVnDEbIWCnRNcH5t+heJ3wdy3Z/FWcfahYz7brqhawsUYYVnRrlcuZdgBlcyiwQWOcyFpC+jhnn+aUMLj+ZUhXIgZfBLxaaA49LQqqGoxf1IwBKTwelOhtQwHIqbm3AztroztjWdss0abK2We1uYl7ZshVmhzDSnneVOMjSwQh3DNXFG24hi0+aQzl5F+ld/Wge1LvL2RZkaBGOhbHyBAZFPdEO/ftZJ6YNFZ1xFlC0O7zX7lmFuJsUW3w9i4zmo9m75AQ3WHwwxOav114pdIDY4p2ni+Ra5BabW8Q3cv3MzfutabkzpIUNILvpyXONsuoDE7L/9urpayqo6QZ9vKf7i/cKGUhtOQdkas+E5yI7tL7VIogg8CmX5EIasAXohrjyDnj9jBnoYjsF8Cynu2v2ST/beRJAjFPfq13mVJSk9+NHg+jc9mbUpCDWJ6LhZmJ2fnGtDZqpk0xKAo7bnrKU9nFhjbIo+kkppZIgIG2SdIdMauGVHiyEuMMs7cCH3jOEF9DhSQX54PhjhQFrO+PQ8ZloIMdLmlQibNX6x3IkRZAqK23u1qUq5x5cz+CC1+KH+toCWlzoRSleU+kF+JsbaW0aq4uxa1Zn5iIybCSiuRYy+CAVnJVBMgYtmF9wWDnOWz2ij7PY5HcQb0qeZyTR6xUsNoK9ZBwqGX6XQ8iyPTtTa0eFx6JgfMyStWfo0RmMsjce6+hcwxHpUHz1JPWyFE3LXXYN8+gGovyEr456zSH4X7YwqJxO7cTNyYjgK4qGy13OnhKyYrXWpJu1ArNeTb3p91NHwpDizNEpa0Eo+Pz+pbqsEXHfcVQ8dFTsbQ8VMBq/95IFqPTQPZ3EJPLpU20ChZa2enIfo4DRlvR1lhjv3hCD80IZZUPURI/D6yhKh7nhWmYBScq5C81c3twbK25kFuYoZdttgJMvl20Rq5XNEWE1quwbaMgAGnOHM2v9ic
 TAdPM1Ig
 BBDI1yEwZOpJiI2QXg5QHcgzVupwK1s++ozNkvgQiA9QP4rebwd6BuWjHAPOfEhstIyJJ7BR9ZRq4LErgpgl3lbUiXqvw3tkpBQtQDq8cgFND3sodgBQdH0vL4OYOOAtdpPNj66RSHv15KI05kq4DDDwOVEEq5lIHzi+atdyG2bH2dO97Znri4TPO9UDeITVBpg5rkoiGtG7Vo2vnVr36QxHx2DK6WXB9NFbSjeyuzERVDW4Qn0Chm1STRE0gmb3toKfEihsCtOenyUGUpeMDXb1EFe1EvYL7V08p9LArTt+XqkC/cbYF9dLV3htaXaTsQHh1ivUQiXDRdog1pLMfrWBS63ULgXDx+l6/dKDWPPvZDsJs3xeQdAbdFyIwHNPRDgUNqF8L76hQvbL6TG+FXiT3mjq3UhyEIHuL8TybH9iL8JexJnVJlImtEWMP+AM62es3dLEyEIdrA48zEbLJtW60JBwUN4wb7sGjmONs2g0jDG0uqJ8DAdVd9JHEFb1uVszVMPEVw3YdCCrAqOMQzQtQvhQ5/NbRgmmFcPdrHzXpZqd4doLqOB1a5A==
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
uses the generic interface, and replaces
Documentation/mm/vmemmap_dedup.rst with a generic vmemmap optimization
document. The new document covers the HVO design, the section-based and
folio-based interfaces, and the architecture and hardware requirements
for enabling HVO.

No functional change.

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ----
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 249 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 ---------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |   2 +-
 15 files changed, 267 insertions(+), 271 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0


