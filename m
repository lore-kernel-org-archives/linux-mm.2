Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD21606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0NGj3xX
Received: by kanga.kvack.org (Postfix)
	id 1B6556B05B4; Thu,  3 Dec 2026 20:56:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18E7C6B05B5; Thu,  3 Dec 2026 20:56:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A3FA6B05B6; Thu,  3 Dec 2026 20:56:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DD1B06B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:56:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 76401160226
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:37 +0000 (UTC)
X-FDA: 85504636434.21.C816497
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf23.hostedemail.com (Postfix) with ESMTP id BDD34140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:35 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=h0NGj3xX;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 30R0SawYKCLQmolYhVaiiafY.Wigfchor-ggepUWe.ila@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=30R0SawYKCLQmolYhVaiiafY.Wigfchor-ggepUWe.ila@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349395;
	b=ksBjVjJC7hRbBvDvVNRQSDS3sp8XX1GRdd0Y+siZYOMDAT3Y/KN455159CtbNOd2wy2FV2
	5ZfIROu8Uqe10yWrOrplO2Sf5MrzRxD0IHWqWBFXSX7MA5RX07PN/m5QTXzW2PO0T+Q5N+
	vL1Wi0Yrd9X9X6HesUl2tqMQ6DaItZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349395;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MBMJJjKR9vUuzSuub2i0MLlZ53xWz+cVIVQ3tFOXM2c=;
	b=x//BeF184hmTRb98SwggJwDNa6RXZT94X9gO2QqE7qhD8K382RIkrfjpuQu+VNnRvr8yZd
	3pk6Us1x5LiVCf8adL/jPButPxpJfhajKRMrh3tOTs5INl4mA3jQkmMcp207TS6z8fj98D
	4D83gVCcagmcdbEd0J+vyr4OdJkEcW0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=h0NGj3xX;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 30R0SawYKCLQmolYhVaiiafY.Wigfchor-ggepUWe.ila@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=30R0SawYKCLQmolYhVaiiafY.Wigfchor-ggepUWe.ila@flex--surenb.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so788516eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 17:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796349394; x=1796954194; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MBMJJjKR9vUuzSuub2i0MLlZ53xWz+cVIVQ3tFOXM2c=;
        b=h0NGj3xXZ3uBoh+l+wak5eWS/bwXxe3Iw9SLpJi0kBaxYKMbghk7oxumDh11rr5/ZQ
         azBwRVL7bGvCDMWa8Wve4CxheT347jgdz8nGLoPPCeunwHNEDP+P+dXmGgCC/CYqhTlz
         kia9TQ0/R/wBdZXNxQgsPQHePnLspGrhmXX8WcCGWc3XDTGoHlLpeJIFB3CrbdxM9V6S
         2K0Owq8MmgllH8RCNu9VcG8uiyWUdqxb5cYIoBArm7kB78LCCXqXQi/9rNAl4xHCEX7B
         hzs4F4UbDdbg/XYKT1yKLxSg/A32Z2dtH3Zo7N6sFtdiIJJWNfE+ttw/txRqm0JbZFaa
         Tyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349394; x=1796954194;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MBMJJjKR9vUuzSuub2i0MLlZ53xWz+cVIVQ3tFOXM2c=;
        b=gH+92+wdX4XF+VaaNiIHnSiSNbBP+4Eil41+0zgasL7yJOqc7y+lO2ZnG4F2SD++WT
         fbOAA4MVmw1rAw0Um69klTdHLO/A11ov9ZuZJfVQpyIyi/gCazZpufMj6DsrKMG1Tpkk
         qWYmcAfdyu7aZch3+8cgmNsSPfMwd+Wn/frTiQeVDIIJTS6LHswodyh+xI8N5w1ir130
         fvLZ98N0ZHcNfqGZvjp0SlUS1fuw+f32GV72WKBnAKtZaiWSg/zwVExK4D3eiPlRR+9q
         29lOYXU6rZvFmlgukBsCzo9rCkDPN6hMVksHMe6BfP89/+1YTqb5mVs0NQ9gj/v4qEcJ
         Al7w==
X-Forwarded-Encrypted: i=1; AL+hErHSkYYnJkh+WZqQ9ZB3/uIvthRevAH6hyeBv4SCn7oUNLQ/XjNTu4Dn+uUekgUf4C9mCj6lNmtuSw==@kvack.org
X-Gm-Message-State: APuU4Z+sNGaKjyVrIqTir3bGINSH1rQ0yFbAy++8YQtdv6ZczY5w1bP+
	6cA2QKhyfZq4pGrhsHaJkg7gzThsX80Ncupi6TfhRrEwF3NOsVlWxkl9j/4BweN4xpyqIBDrXTK
	33RqqgQ==
X-Received: from dycmb2-n2.prod.google.com ([2002:a05:693c:20c2:20b0:373:6c70:7c9c])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8108:b0:386:a1ae:6762
 with SMTP id 5a478bee46e88-38752204559mr605294eec.36.1796349393922; Thu, 03
 Dec 2026 17:56:33 -0800 (PST)
Date: Thu,  3 Dec 2026 17:56:27 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204015630.4095988-1-surenb@google.com>
Subject: [PATCH 0/3] alloc_tag: fixes for module tag area handling and the
 show_mem() report
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: roiwaesxsgdoz88tsynrqhoe4aedo77m
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BDD34140004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796349395-936554
X-HE-Meta: U2FsdGVkX18gOlw74EfhvaeC5TiO1Fo/VAmsljOPMMV+ICjiEjwtuh/zjULajjUAkpcrByQHken4Ifk/iCfN6a/zAAPNMcjmvlcT82Xf+wYXL9QMzd8paVtCF4pyb24x55TzSwiD1KEE7cSH7DD+SdJD5W7w4r7Was4PFiSD0vYA5dNQ5zLjsoJ5mPyXxAEs+lbT9cOAYBnl/8wZUCRgykQ+lAokFTyQ2ZOrqmbEcPsJ83pyKcQ2bWrEtGy2C3zHCs34c/7pgWArVF2RKfDEEPAriJstL8ldo5iQt07OQXFE1xbdbH/SOqL9pwmPpDfRxnKUTQ+oLkFRX1ZDzpKUKRidPGMKzG/d68Gm/i/Pv6cGWdD59van2yXQQhE5XCdHgRvx4l7EQiWBcHQSWFm+ibn+k6aD5EJFJ5lcBy+63J6OG/eApZeV58rgAD242PWW//yLfbpXk43TrlzOSzfwXwBGOmV7JH2QDJ//PyPCd0j+iz9uzjGpK/xEaEnqgjtmav7JAtNx/7BDuSuP9B2jKVNdVSKqNot5X/xFnAtR7vE5sOOI4x70Yzzc7MJYcnuAnz9Gk1+aVPu3Ye5dNe/39X2VD6Xan2YkyVkOyjvi+1gdxByt1rbS37eRNWArmpyniDdpROFxLU4pEdLLfrFIS2g7XHV4l1kfuJNPJfL7WEFBdbx0hZwtXXDYnsLKG/Fy87UbHWXGir+E5gLvh2OPgn3cyleYZY1GEH5Z/e0m1/BFzOkZF9YeToN0xn4cT0Fp6F6inAPO/OxsGeO7yUwrCtNF5OhXj6rqCUl9OhEl5bcRDmDN2WPosVvoJK4QG858jrKcz7F0zWsNPaQ5CskcEKY3TNP6B8CqD8ZYz+9CSTmesKiO1oWQ1VdRwgDjmEuQXGRBVfRN3q29HtBztOZaN1eQSOSAzV1cGmZT2jDG6JqyP/H8io+7Bf3irrjCXK2GnKW8pvKMrxAwMOjqzc6
 0vwwHl+V
 ep8jxEVV8NNGs/j35cm5xV22UvAc5NijYWKGMh8yOgt6Cx1u6CnZwlKeBFNyJ1pTKHxNeC9iOi0mPm2ijGOnIlCcjlL35tL3ekV4WddpZ58cI7CgFDFY5pK3zoVym2C4SUjC3KKaEMr7NJpEE5066LxLT1nGQ95gJrb+hFclsg5K3clpXvyDRI6MwCddi5ptTynjI02qJsozCdrK+o1gV7Ymdc+fD2mbrqYwDlq1fe27ziQfeaCxU1WgR34+tkNukH0R+QMecLwWtYeHphWGDsmOPx79Sxs0sTSdgWReT8Oq2cpTC0uqAuBq3WFx9w0JghT9Ryf8jCgrGS1NfIOJpkHdZb6SmvFis4tg8O9C7HLVcTK0QY/a/gPpsGEfoH7OzSiLb9LL1ANSYPuC455q9XtQiBfncLICD+0WE6xeXgORrgjxrji/atwNYX3sgPLDpNBYXKCvnd3gfPC1jXIOp38N53loeiJM19WJZ9N6RgjQ2Wb1NflxRCRfl/Ko3PHP2W76DB47A5VbVkFoNhn3bO2F6arW5kil/daGXD+0+XfqVHvTGd7lbLum9/r6q8LB5caMO6AQJgzYNMmcPkphb2pbVu8nfOP2r0k0gNlMxrPtXlmNf6cCkcr4iKL10o3cRSF/f349LF3ApiRvDaV4zYIG4QDmZqiVQdn0iLv3Az6BpMjHJ+zua1cCDK8BcMK++4SxgUXFzxkGGOHWEnXgnYtjpZT/fik4mFJuMO4WUVfvpAAmGgDcnIdgw4vqcZy6ZxLH0WNkiMJ2E+xoE8VYyq+cHSZU2XOoUTPgRmlvsIW7gD3vfzH1Fll5bGCCW9z8NgPXwlYL1Swusn+4L+yHeaonUF4AZgwClonQN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags. Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT.

The series is based on mm-unstable.

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 mm/alloc_tag.c | 47 +++++++++++++++++++++++++++++++++++++++++++----
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 51 insertions(+), 7 deletions(-)


base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.56.1.987.g2ec0ab4260-goog


