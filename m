Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED357606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYFauSyV
Received: by kanga.kvack.org (Postfix)
	id A5C766B05B0; Sun, 29 Nov 2026 16:25:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0D406B05B1; Sun, 29 Nov 2026 16:25:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 923A26B05B2; Sun, 29 Nov 2026 16:25:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 72C986B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:25:57 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E6DA61A084B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:25:56 +0000 (UTC)
X-FDA: 85489439112.30.3AC50C5
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3571E20002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:25:55 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NYFauSyV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3YZgMawgKCCQRIENTJESGOOGLE.COMLINUX-MMKVACK.ORG@flex--rientjes.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3YZgMawgKCCQRIENTJESGOOGLE.COMLINUX-MMKVACK.ORG@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795987555;
	b=zhk1sOBpSob93VTEGnehD0ojanfy6Xu6N4W+dRjSiZVtCHu/2tfSBpqzEGMArW80rg92iQ
	A4E1MWDi1rJwmdkWL37wLakiCnGvwxVbjlmPcYQTBT8JtjUdldyO3zue5+aNy51jlXeWbp
	Bb4yUxep94CKbJWd7KG7l5QAxH+DBoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795987555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HeIngroGT7KJQl1IJ6Hy1iIfXfJlc1/EomOVWe69EvQ=;
	b=xM6Gz8cVtffdTxEi+fjNumD3xI9spQT/BGZmbDxYXUkbHZFM+/ksfgPfUp/q2KAMGx0g1X
	2EA9oX6DqgQNUd29kgVngvNl+ux9Q+/oSKDxR7XruqRmjkaSmWytJNA7Gao5arKUvejujb
	JZxo7qLSJRV5x6xICiwN+LJxVlbfrr8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NYFauSyV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3YZgMawgKCCQRIENTJESGOOGLE.COMLINUX-MMKVACK.ORG@flex--rientjes.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3YZgMawgKCCQRIENTJESGOOGLE.COMLINUX-MMKVACK.ORG@flex--rientjes.bounces.google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso124922015ad.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795987554; x=1796592354; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeIngroGT7KJQl1IJ6Hy1iIfXfJlc1/EomOVWe69EvQ=;
        b=NYFauSyVc59lv4nbP2TW+ax61XKICn1OSpWIGlAd+n1YSB6f464BrJnj9/HeqvgRuB
         xo93qDp3bWTsNikSF0cSRCcVuLeNShBs61qutMWJWzSpr52mskSSHeK1YIMOVoEfFpVW
         iynypyhHt+zEzuosIhyB3T8uBNAW49vOtVSltsy1ZujDx2aU9bvPxrsMLG3mB6dYHMrf
         nDlSO0W+/VEuXtl+ePYh37XEiwNeDLRYUQAcx/xvN7k0zWknf6/EL7XiKGEtPEcuSxuE
         EHzKf+Jl2qEEWnbTN8CuIL6L7wl0wZaumHYyP/sm0VWEO5F9ASQ32RzFfTCq6eLx3g/5
         FRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987554; x=1796592354;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeIngroGT7KJQl1IJ6Hy1iIfXfJlc1/EomOVWe69EvQ=;
        b=R4Fm5nr2FhN6e7F6UHByKtr9Hyk3YAC1U0fE6gzCOuzF6/HzmyiUQkMk3x/ycIfcgc
         wGcmDxQoF474RnRyhG0Ya/5hSc4vyEqXpI3MR8iGjAC8urpPi4nAFAGcr+qfXdNEIR7e
         clrYqggmCBDNV84Xe4w9G3Fd9iQv77AAqpj0vX7JLz4miHlhUJx+NgaERSkqu3R0Tkxh
         WMp2dWYPUafrOpCTP0L2Hkq7QZbEqOeSD00eqD/1JafbEXtzkRV087Xp7ChCFY7cWrPJ
         d6BnFXnBvKaP3yw0iWFzyBh78O24g/z712A4kYKSVspsfBIWCwsA9Zkw6ZGClGcOgojK
         LBkw==
X-Forwarded-Encrypted: i=1; AL+hErGWg1GP+zyh4kK3fXu1IMh50fiODSH/ADz0vOLbkSwRQoKu6I0QI25sJPZAtOCcgAqJQ+YVUpb/hg==@kvack.org
X-Gm-Message-State: APuU4Z/38YPg+9Vev4i94ImsR/0gCYF7DmsMHycQtym9nCfDi/uPnn+k
	wsmXvXGXF3Y9AggfxySr5vcYzxudoHVj/URfKLvskCPtq0PukH5pnNiQHp/mYOIDz5zN4B3t8m3
	cI/rSKaXYFDnAXA==
X-Received: from plrd18.prod.google.com ([2002:a17:902:aa92:b0:2eb:50b1:b505])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e551:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f03ee6f09dmr352687735ad.0.1795987553491;
 Sun, 29 Nov 2026 13:25:53 -0800 (PST)
Date: Sun, 29 Nov 2026 13:25:49 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129212551.1812084-1-rientjes@google.com>
Subject: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite trifecta
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 3571E20002
X-Rspam-User:
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 84seqwux84ue1uda4skdy5qaqf4e8xzh
X-HE-Tag: 1795987555-116938
X-HE-Meta: U2FsdGVkX1/tGvXCGjPPdxtw+d6lWE0jVtQ+PmQ0Ki+n47oKivhCMBzBUdE/76I97G/vliYMMEo8Y61vjSeRvSVUmSpq/LCS8q2qkQGvomKZtd1f+KdMAZP33N6ftuLgZ81GkM2UiB9dn8qmxbVkJWvBWXcGpLrWzVczWXzuVb5rI/0jGdxqPYWOxA0BlpyFg8PjevLJZipHL6AR3V7rm9IXmaHHDaKStUZJYzDPzpxX8YIRnK2nOIuiu3lLQ13YuhrHzFSd2jeW8uHaKmAnJ6AmMZ4QU6TM+ADrwYpTC8OK3Ph64VsXvm00m3i4U7WV+Xpz4kPMiRsecOu19sZDHY5ljmaeUH9LF36/va4hCSJ2FuDDwTS9Neg8n4az3hE+mmkpXLRcwfJZoSh9ct+gGW9781dQcrgZSJNn23rKYPIqfJfaJahn+8BnSLpNwdbsBJtDujVRtQz9pFaXkWYlKhR4WURS5pohU4l2T7OJ04TPaap21obVR+5FGdZoUJoMKsOZ11gXXSPaUryqbi2S1Wf5avDgCauEmKrh2h+KmZGfGyVTPXmU4+XjsXNbxuuACHkyiQpMvp91ePg6siARgmLlG3wfh+wOR0VxNIPlmGhzxA7B1Jwgb9j4AkZsVazyuD0P3TbvFRvyDD+3z8ti3PtawwJlPOIzukMkRTTwMaRbkkY/C+OYcawj0QVxsEt5c3nMwpY5pJEhv5HPDlqI4LpVRQGn/NaQYZZR+zT/tgf4+7cfylItoZwGYSSi3436QPmWYmzhAuDk4nuvq8MBvZ2EWsbwbv8v6hhCcaHOO9CTRYcoo36mxJLx3+rFUKoh0WsFjgFWdM1SaUDvs+D4unvl5YZFR6gjSsk9syCEf9d5g3Xe1Lpvs9UMODEyM4eFckOtB+kR6hzyqMK3Bx+BAIOdlxi7wVFgqVQ3KN2tyP6m8B437DnWJhk5yVGG9YMbD4hDZibMlThBeyhH617
 jyVg/yDA
 n+NU2e0WCBVRpTuugOYb/QNeuohHGdJEwj4CPjG5Atou5fmsIwFaXuB5CQE4kGanCyx+QKWaOwDxWoAvzL8Zn5n9KbDfIfmgHqU/hs4AmR2qfuWlDAMOBfStAPmvhMyZAAW2Dr/DhmwTpfS2TWFvdZGZ/RDpwminuwSQZpqzNGWm9kmUj3Mr+NcW7cAQnnedgjzHwvvHK6ELnMC2ZM4Q6mKBTDgV19qlzwLzS25Oxhg0Sc4UL4ba1ImN10P/qs3kTTA8ACKR91HfeTNt9CADxFTvnKvKCaMPPJ0U/Y0CrEOPt5/laSxGBfyZOcIRIUe+rK8hRqyRBsjeitSlnhV1LyK8FZkZ8HjT2uRv6sURJbWDDdeS4j2cUIDwny9NTbTWy0AhaiDfKvxU2tASxMRug26T5cfK3apKPcri7/fycIpo0MmV76x/yojAvrmJOPHsugCb1jMgVG5j0yAY4L6fNgdZEh6KpI/sGTXr6XGC+L++MyFoJauR+fWnpxz8MM7AWNq+umptayKJE2TulFfV4g8iHFUCoZiuHl3uaj3pHq4/mC1TceXoobZFb0N/LDAcTl9wFfG9OIGC3EEfehPAR2sM1bwA2bCW3EDOnpB/wCqGuDc66YobojkNtt2E6YKJCK9zy7oGypnd+gaMeeOaAdvXUwsK7m0fVYxZLqb8TSoeAO3yPu8lZ1oS62MY8NwahsQdmU4jff0Pkb1qDvFNYB2DKHNpt7S5aw6htfwBVVduwvvfDmom4FzwW9T2u2Hd1L6AvvKKyoSxEblA+ZjRa84NsjlcB6cUcOjrDcP19A9v0Zxc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
staged in mm-unstable.

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.

Christoph Lameter (2):
  mm: page_alloc_kunit: add synthetic benchmark for the page allocator
  mm: slab_kunit: add synthetic benchmark for the slab allocator

 MAINTAINERS                 |   2 +
 mm/Kconfig                  |  26 ++
 mm/Makefile                 |   2 +
 mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++
 mm/tests/slab_kunit.c       | 614 ++++++++++++++++++++++++++++++++++++
 5 files changed, 1134 insertions(+)
 create mode 100644 mm/tests/page_alloc_kunit.c
 create mode 100644 mm/tests/slab_kunit.c

-- 
2.56.1.839.g22a8290db9-goog


