Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B219606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/nC77rU
Received: by kanga.kvack.org (Postfix)
	id DE4256B05B3; Sun,  6 Dec 2026 10:49:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D95416B05B4; Sun,  6 Dec 2026 10:49:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD2A16B05B5; Sun,  6 Dec 2026 10:49:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 984466B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:49:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2E0BFA822E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:49:36 +0000 (UTC)
X-FDA: 85513993152.30.C9662E9
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf30.hostedemail.com (Postfix) with ESMTP id 65DC780005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:49:34 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="a/nC77rU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796572174;
	b=1dF9CC0hSjGkNMuH6fH++q2SklfVBTaLookryHRLenEO1ks0ckUsooc540E4iNcvgUt4hj
	C9OaREG+/QxbjK5LJOkBF+Cul2Q1nK2U2CJQzyk7tCLLimdzAKWD9fmrPR055A9u48ghkK
	Qax3+95t1UF/MGtH4A07Cwm1gyqOeh8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796572174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
	b=kidINPdvqMAeJqParSh9Oq8P9BkCnk7bKSyxXmhSP0HtUoqKYX5t9IK+yeXQDlWj48rYg9
	FDFU46p1lreG7K1t+KMLdNgxHNI2AZYDtOAVEeQAIC8v2pYug5sBx+ZNmvzagVPXnZohsd
	m55zR++4i0n2GCoS5PTCym/f3EDUGx0=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="a/nC77rU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso20900095e9.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796572173; cv=none;
        d=google.com; s=arc-20260327;
        b=d5IgMq/eEY93bzAEzKP9VZJ6mJYqufWDw4OgCw9ml0NXT0P81k+F67NmTSp1AB0Am+
         75I58w+C5Dp8MQo8sq/IKcaAFacu2KQfOJX00302Z0ACqJYe/N5+MTvx0JswyPr+244F
         5p+wkZ+EzWgg5QIYk+PtjQhvuuxW6N+7afZlliQRDeU3DL1dS091yo7aGq+XmGYxGxhl
         7m/CAq8+ssACPPnGvgETW08C9CByOj+0OPMOjiGXvZS/U1Sh790vyfvtGZrvk277wyEj
         FBX4y5Fm7lZRmANVUOPCPI01so286r+lWqdTZelf/rZM7hPOrlLsbOev5wypZc9HYGE0
         2UMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        fh=rK4UM7FGMaOk/GMsGrogdsJ9qnZXrm4Pa27C6fgqQow=;
        b=A/vt5icU8CH4YTRZCrt3ORmFd4pPtlN3wBCnCkBVWk7xgOJDrto94ikyuXlyzllOSH
         hh6NC0hUgUAIsnW+BBIivKKr+0aSk6EXkNDSg8OWoe0QpndDP6MnBkqz2BWZk6m/XAfx
         d8ZVy++B2yELscfE/XIFksGyZpSBXjh8tWsQlBIDGqZUsNGxMlknVq9HOdzLFEdfZ/VA
         fiQSMSQhCJMy4b7ZOYSfZvVVQ5f4cbbsDQ/CSE0e2z8giqLnOr3naDNPlWFPAiM3vKCB
         KNCRATMD21MKff54nVSJ45A5am5NmruygOLMPitN+hJlQ/JvD/n2IGg1XP5wHMJrhkeE
         JYOg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572173; x=1797176973; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=a/nC77rU4ss1n6EZye+6RQ+Dg6X9w96WgDwhD9aO6c+94qX0JvjBVUsyT7iDedBP2z
         z7pn1HSfpXKI8+dHzc/5uiE7VHaOsqilZ8NLcJpWGWNpSKLoPL1lfe5N6aZw3yfSA7xm
         nQV7mG2M+GIV8aIyPOkO3N1DyaJdyVlhWJMY03p1dN3ufvLoa6WaNGBt+vYf7o7X2+nH
         NOyB/bHQa+Ps4qb9G70PCp45E2xi+mDM7gOidmqJ8Re8PtXfaYaXm6rq144pxPb0LZw7
         LkUww0yCDYD6bo5MnciqcdGyqQyYNGOliVpc5Tx9TLiQ7+9QWR0N/EHa5CkxT9ox5e1L
         d4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572173; x=1797176973;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=yYTmKg4kjX1gGgP96tiscc+E9P41mP4JkmrJhpGGqPgz9Jp45OgUg0qra5xh2pHT1q
         BXejpRvGoBmZ3ZkJhQ9RdXSNx4P9kp86I+62Kq2qNlkA0A9YS1yVU/x3lDKHr05tE1Ek
         6a/7MH55zgM9dmxhV7AYAIoUZ3nHn0AWd8dQMeDyc25ihjDGCNyFUz0/rj1oN4foOJbJ
         lWfgawIG7FYoU3LaFKxNckAHwqnPImHo0LG2nGkXWEBXGdwMyJNqVMcSlDKmU1DyxtBe
         xTarpjFO9s5kseqn6EXtQshQ8k8r9lvnDK/s14fwenFCiFPmzSN/JMgW6rBemAXI57gF
         0d9Q==
X-Forwarded-Encrypted: i=1; AL+hErESNpV3qkFKJ+VjUcgt6/2e38wQcpyAlHowk1axEgPgVKdllLCSfTyGNmB3UiK/7gibVtHagJEJgQ==@kvack.org
X-Gm-Message-State: APuU4Z9wc30KCgD9THIB9xQWNUCHm9CcT1r6xQEKHx/9+amjEVtDFeUB
	/WgxmGk0PRr0WDdglEvtnrdMjQvExDFXbeISIZHBogVJx3xcNQIVlQMS8syiJK8CXLCPL8LI/cL
	Aw43y+l6AA8v9O1d8RTJIxQ4LzadTNLsOV6zP
X-Gm-Gg: AZFdTZfYP30TyIPvu9c9w29v9NajYFMkYE1Miv0gg2lWDQZMrgJjW+7rvBnWBZLDw5P
	UIYjeMlgHO5ooGd55kVhOZvW3oMsXrwKhssCtcb9h8ZkK7gXaPZY1yVI9KxDBECJrD9IBDEOcwO
	ASGP8z6fd5i0Zl5mtG6zdThP9IAheeEYFNFAgEVHBDRgof2kX44E3j0PVFC98nYB5QvQaU3wHD3
	RJdsxv+1jAn4yLsccfBXpb9dnkMTT2VCrNz690HKruwyT1gjvBeBxx5zeyuHHdUe5HX72TJCLVS
	ngLtDxCGzyYsL0zpvjJNb6xZuvcrF2LjoJ5WFgYw2UKLtaxFDsYYrYx/68Vbb8XgXze9diLP3iw
	iE5VrOGGAo/nxqso5G2Ga8zGSQpXXkZwB5c8weSvydvT6Do6XLHgx7Vlx8Q1vn5HB18rbIizNqV
	o1qHF4w5i5rBgbMM0X5n0cVtfe6GsAzL2R4UoFcgqoN3ViDctWKukAffj0odRL8jq2IAf+LDs9y
	elcf6Ae5vvRlx9C1KwNUGiDJ2fy+W+obXTuXtfpIpw89FgpggHFKnY5rtxbSCJvxoiN7/duyMGy
	Iwx91hkATPk8AUxmOznx5cT4/XBsRMUA93F9BXd1bhzunpYtGAd1vw==
X-Received: by 2002:a05:600c:4692:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bbeb8f783dmr155126495e9.32.1796572172651; Sun, 06 Dec 2026
 07:49:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Sun, 6 Dec 2026 16:49:16 +0100
X-Gm-Features: Aa3M54qX4-fZAcZR3mf5aov2YnNHFX6Oeroj5xkKJwYjErFyuUmsYN1jqq-O0z0
Message-ID: <CAD56fSakQSULFfrKpq6Cqor=AO3fMzVS99vKOVoKam0ORccY3Q@mail.gmail.com>
Subject: Re: WARN_ON_ONCE: (PF_MEMALLOC && nofail) in __alloc_pages_slowpath
 via ext4, iput, kswapd
To: barrdetwix@gmail.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 65DC780005
X-Rspamd-Server: rspam03
X-Stat-Signature: gyca6i1pgnkzi1iprqszzf45tdy3rn6j
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796572174-129883
X-HE-Meta: U2FsdGVkX18dI8rFox1yanu2WDI4sTScGTq+wYluh19xvBtoCyOs1rsjwIKk9Ho2nROtFiJF2u5Hu/A7FvUw+WAozBUcGGWLgsk/P6ha6HmBNi097aRWWxrh5dfxVGztg88Kcw14Qq2jdjYPPEfl8gvrGakZfoNwjhZLy6mrVT41XLkAHi6q/DhikI8XQw1AZkLClQAf9tf0lk9qWplmnBfL6uOWTrCJUlGNNzb0thsrAbrQePUgJTjFy1BiNoqfcFQOodvFYK1HXdk0jGibglUlp4OOHRaziRqYlqoZLsBosR9w9x/MgKhojB4uEPQMmT9wGGU8i8EFhJ5Nknv8UIFC53yCBoEjKyvgUi6CJidMv9tL2Agr6JTD8axGpB6iTorwZFTKyR8e9S2LzfjkNcFPrJeJFhnOnnRJZBnuZjt0rLwwjC66nRGLUHtx4jcIjrPfQXySEIcpAhbn20rxN6iEcy9rv//mkr/qW3D8b1wd5R8nYs4ZleFeObjOIlPa16FDNfQW0tEG3e2VWLq5V0IdFY9cUI1OBr2u3mdpp26oONp+LjRLWu9H7yuC8OhiV1AhcIuN6zjpoicB6e5lTQkRqEeF9pAR2QEuEzqLmcPCt2P6/fkbtKvsa0FDb56FqHebBS0X9JyJSKX6s2Lk4yKFmLdLVDjcznNo/tdgKez2pxKnAnzczSwLCg9i9s2C2THwLKDJO/Nc0g4OnSHA/g7BrBqopug39zYH6eq+vZyEQus3c/NyzTRb7f/90hzRvmo1yVgSuk7HcXozyhDVMPHXe8QsYNKQdV1AMNovutL+A6aV7DiyZa7xQT4FLYn5yJDkr7aQolmI0kP/hBM6PmorTpMqYQ8J8I/wZcZnrlYZLxnRZ2yu5LP7YdLEJd85BLewS4qKjJhDmKPxlZa2nWjKAKtwh2qA7hf/ziTFPxpYxq/E2mweRHdu6OfcJPK3NbpIe/LVsvamy5SgcVA
 gYd4nnFD
 +0H3Q8aeS5XqluJ3Qgyn+wrcKclc9QAUiKZC3BUtZIMd+AWe3gcBazuaZqBSkP5xYYBsWC2QrC0A1XrOsgxP/Y05jPHlNl0G/lvBnXGF8joD85Wi7K19JtK9fYCSK39aE3tI2eI9ioOrmFagAJAppEjFx5b1VdE8V0XyvLymtaaWW6+P41Fly5xPQPAbIggabFKwWJI+rEpgPn4ZegN0lX5BL70IxbpyxeH2dVxbqMleEaR9beUotvAT+/BuUpjYlnUpIa3yauY9qqSAc455EVLI51ymiqZXlI3zDqqMZXnXWMX3bR6YHMBp4Eb6l/EPunrmAGoL8baVMCYgw03lXo8Bi8qRBC9m20QW/2ILvt1ZN65Q+lFIMjTUoxXyA3Y5t3OKlcmJY3KrF9szOyLGx3TSC1kk5+pGp1DnNYkpNEfOTG809ZQ9v+PpfzYO/R+Gl/basSU2MWqmqSzy/PsvT0F1tGz2uqDyP0IRBpIZOdzBmjxJg32Odrhb70RjSUChyc0duBjXyw3ms+ga3ksHsPC00fWtlZjckNQ4J4wGEaIXZyYxcH3OuQDZM3BqLOG4XqAr/RKnmmOlgLfGpqpWIoY5313m5L7eFHZ6lwxmEjutf/w2tB4n/kXcJsX8dBAP7D2Kf4kqJni8bndbMhk3eL+gmaJnvouoM/PPPSLaKtqaZ1hv65mDoyV34eLa886y7WTZXiHF1gpvv0djezrFC0lEwNALIwGSaozqD5ICXRFdGSlXXKKLZCkL5RrFhKmUTK1v1Kgm8wT8oISQll6i1edD9BwteVbO4CE9g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply to the thread at
https://lore.kernel.org/all/820e29bb-38ee-447e-b77b-9ca2bf46b2f6@gmail.com/

Another data point on 7.3.6 (distribution build of 7.3.y). It is hit
once per boot, from kswapd0, on an ext4 file system mounted
noatime,lazytime,commit=60 (a Docker data disk). Inode reclaim from the
dcache shrinker writes back a lazytime timestamp, which starts a journal
handle and allocates the inode table buffer with __GFP_NOFAIL:

  WARNING: mm/page_alloc.c:4857 at __alloc_pages_slowpath.constprop.1,
  CPU#19: kswapd0/243
  __alloc_frozen_pages_noprof
  folio_alloc_noprof
  __filemap_get_folio_mpol
  bdev_getblk
  __ext4_get_inode_loc
  ext4_reserve_inode_write
  __ext4_mark_inode_dirty
  ext4_dirty_inode
  __mark_inode_dirty
  sync_lazytime
  iput.part.0
  dentry_kill
  shrink_dentry_list
  prune_dcache_sb
  super_cache_scan
  do_shrink_slab
  shrink_slab
  shrink_node
  balance_pgdat
  kswapd

It appeared both times this machine ran with the classic LRU (MGLRU off)
and kswapd was actively shrinking slab: 2026-12-06 10:30:18 and 13:04:58
UTC on two boots. We measured no stall around it: compositor round trips
stayed under 2 ms, and kswapd kept running. So for us it is noise rather
than harm. But it is the same path as in this thread, and it is reached
through sync_lazytime, as in the XFS syzbot report
(https://lkml.iu.edu/2603.1/05955.html). Is there a merged fix or a
preferred workaround (for example, skipping the lazytime write-back from
reclaim context and leaving it to the flusher)? We can test patches on
7.3.y.

Thanks.

