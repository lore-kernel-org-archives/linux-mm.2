Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1224A606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jGc33v3Q
Received: by kanga.kvack.org (Postfix)
	id 010276B00EF; Sun,  6 Dec 2026 22:09:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F29E36B05B1; Sun,  6 Dec 2026 22:09:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3F7B6B05B3; Sun,  6 Dec 2026 22:09:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB306B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:21 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C509A408F0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:20 +0000 (UTC)
X-FDA: 85515706080.29.FCA68A7
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	by imf04.hostedemail.com (Postfix) with ESMTP id 013DF40005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:18 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jGc33v3Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf04.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612959;
	b=0BN6ctLH0sc//y2iLF4D8s1TYYHQlkAILl0U/MaGIv9k/r+bt2wRuH0ZMNuayat1Bk9iuc
	ney6D1/t/9iyjHWTRgDSOnxcJtJP7wJ+xpR9pp5O5MRnCAyvaBhbR7QhZWAnGzX5mNLAg4
	VglWIJyoikxt9VxV1tEL4g5Fj+33kZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
	b=4C/WzAdbx2Cd0b9VqqWRSSCLyfKK0razoBRcNMD/dZJdjDQCaYEAazFO2uoWH2L2nqPdp1
	Xc5UYYf0e5v6PoMUNe8ZIYqXWyK/fMmDbw9vBUdOERuTrVOd2QCvT9eo/zRpxmGXBLfFC4
	lrjY9W8hD1Gr2w/HnD4a3pI7epLv6Ds=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jGc33v3Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf04.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so1372887d50.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612958; x=1797217758; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
        b=jGc33v3QZKF5R+/53y+C8Q8ku/nXH9NCTsXsIHW51yva6UUjeQd6Mb+KhQzCvSrG+i
         wsnxk/K8K+JFGuVjl3SKl2yyYjOo8NfJegaCAF7OyL9lWicrAwdnMapAgMZdMI9aRVpS
         kAnxEXWni/oO1SAXkDQSJZttUAH25SCPLVyQE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612958; x=1797217758;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
        b=MS7v0cB4og0E0pA7Me1/AXXooCimNwxK5mRGEihNTucYOAWhu4qLGlmNTqFteB+fSq
         JEIwVy9rJd1YcYEDAz7odzDCtaZoF5lSXqEe6LVRRP80pJbeZrFSOLKBgiEHD6F2OGnc
         nh4oYbDk9/5sBExQ8AhwSf0XHJLVExUuT6A/TPhTu54F2i7NXKI0fmOUoSq8uuqQI9sq
         BFv1QctX6ykagWqSK+i8NcPag5/AVBM3tVNwW83PbIXF3plyRpi/phbVqJCObnMcP9rs
         /geZbcO7XSXJHeLyeoMkE7HWQTXi3lNi+45m0d9du2g1pCzDz4/HaSjTs1EXrEMlLYO6
         7BpQ==
X-Forwarded-Encrypted: i=1; AL+hErHMAnwNZ4sLcdfBuqW9uCErz8+kLSvf+39f+aO4Owe/8DsNCxDzM9HGgjQ0sHRdXQYeq1NgwzLpHg==@kvack.org
X-Gm-Message-State: AB4q+uFQkZF/MdzkFRGLTrRn7nhQCb+ChXHrpg7hsmQolLeWSg68iIOs
	H9iseyfEhcbUIOgq6e2GjmHZXqtBALfr4ao3/GRmQfrm9n4pxXlkfnkEr0/QHFp39tpBLA1dx2K
	LaEdnVpEJeeDu5T1Yyg==
X-Gm-Gg: AZFdTZdnK6bJRay+hnhAf1+5RC34MEO6uFL5xVkqHuL9x+D2bshbLAsOQRskc6/lBkt
	XTvCZE+I3gjpW5oKxy9+goT8sIRapE2hhPgbCCibe0GOI4ZGxxxlTN3Yqry5OVFZEEVFiHYZLUP
	3EqI5osrrgWDWyIUBdwNptLeuxV1Hz53ILSccd08/LjzM/2CBzuaByH/UR5jnfAbojwNVUxq0Sp
	8XsteHqZc5ZLdvkHfZm57ePelVXMDlY6d0+JxXxvZ+BuhWMw5ztr+ZXSKclqJAM1N8246h53aEe
	zgDtMM7JBDFsgFU0btALiawYxiVjEVEpS+tpY5IrZmbFJ4kkPuZRLYJeFLWLjbijU+Pnq9EAfin
	v/zJiiS0WYhclyCAe40StoRWnm745NMj6VcjrAJQh+AsbwD2Es1J38LkHBGExLkHconffVUGcO4
	EbFQd+iwEIn6B2R9cIwo2jQrSw8bj0l4w3FGTiAzojURIqHomPG50fg9VN0nuhu6AZxK2J8VX7V
	l5v8bUt0KiABOBEu4QRwTakvxmFDXxouoFwU9fl7hqScBqlgJw5OLv/s/JghMhdIwm7kULFaPU5
	XCdrLvAJvG6OjQMX4yVY9tb6YJxkEMaB94BjcQReFlAgzbdlNMSgWYesJS5sbEtCKOLNqs4kpEn
	ewq2stHVl73FY6bxLG6hJpcTMz6rTh0HZV0bY2oaet+s3//dppMmPtbPL5qJ9Gcgec/ndWfa2uH
	PODBHQLSUfYh8QnbzKB0TOcxLQCmDEo2Sj7vY0crDzdITqd0tgD3OPZAK2OPHoeNvXMaG/ICwIx
	Y4DxSPi147eimhPeMFSr6rl5FN3Lpm2HrVxB8k6XDaO
X-Received: by 2002:a05:690e:4148:b0:67d:9bce:53b6 with SMTP id 956f58d0204a3-67f72495280mr4484983d50.68.1796612957970;
        Sun, 06 Dec 2026 19:09:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm4253301d50.9.2026.12.06.19.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:16 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:13 -0800
Message-ID: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/6] mm/slab: Support selecting slab hardening features at
	boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 013DF40005
X-Stat-Signature: k7h83wsgoy4mrgpohec4o1gzmsopjinn
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796612958-152265
X-HE-Meta: U2FsdGVkX19mgXPnHSnuRBq68YoekXxTGmLmaVgzA55dElL1kRUuwY303eHbtsGXs++XUOKm7/s2vx6lkCnxhc85Ftf59FPtOJnqxA3arpdIoDxdDa3L530QZYpiIAhLLwdpVj50rnuDd7P35e+kgIcTQp+FtiYndFMGVlWBus/Xjs0+nJIDem5cx7vO0YLYvmCy9rBJlqRYwdSXN9g5wt6xUBtP/w5IpeyiKjxVIhSSL6GY8jtJbpelXGavTGuStYOonLGJwY/e7NuXrxsur2IzK2nRV9gITmIgFUdxPa2gEkWx0ycJxG/s0t9fAZcbPQQPSf5IowBjn7yIhN3ur8nAOOfYp9mM5rZYP2b1LBbhxT+wV7ZjQx9E2SSfh1TOb8sVMM3n8wqvj41aVyi3VF4HlOLGr5Sa8+2+1kY6LZr0DPbaLa60iTHOutrkd4AvR0eRfi7/ZgaZaAW/5FRbUCekIrAa4pztUcwhAnDbAlUEg3iLC/nwRgBC5nQoLNUB5KFeb32W/jKwye8sEOIJic7+xtYSK3mvzR0UYXir1FIaDbIueXwim7eGply1bIatDqt06Ze+RTBebtNLlJKvi2Ku114vnu6Cw1wgRW5Ch/ank68LWz9icbz8UG8jc1Vs1Q/QUXtmAhQl5kay2h9g1dm8Ugim9IKUFFFVOHcDUEPUTdb8UqWLq67P36yKKvx2SFOvqOZc8faiv62JJ263uLC8nIwJvd3Nc40zGYMqvYu+Fl9Hz4HwWRfiW7eBOXs1RHk7ehR0Z178RNBs3nG1Bs5OCzJ+nehwxOyH84r9+1jXmbpjtkZlHc2eMt+H7U1El3iN0r4oPnrbiQrzbcmC9Jb9hdCtQc8ibcUBfZMHY1ay7rH6pauk/+NwG/XY5vZH3PAVFa7vaRJQqAp+iFSTkQtGo9/ydnQ11/H0KwP7CLvfC3aXC3uP/TxxIMm2rd1WcUOStvHHPV7u61iK07f
 lbTaLSWJ
 SoXrvJJCsO2DE9E26jHWzrrfTzXkNCagDbaz+bkKIDZccHum/1mFO6YYSYsql2JC6ZU2VmaaPgKj9Ri1kI62frwqjIgMVTq/qqVjr5sxETKwTouGaQn8SNn+WkwmFhDJdossPNjB5r8i2epj0ASVBEZOsG9CCfCjH95GDVd2B2h68mPguDhXlyAHZRFrCNfaxn2N2MoRjiLjRsmvIdJj9CQZscmFY6fDyFeSNAHtGDQYEBmf+OuL7kifD3TiKgpue1gHbYkTFE8EV5B1Nuf7a73m3tw65rQC/IeSLt/UUANgCV6eaCo4zxna+NtipGd2aLsFP9/2baKkNhc/eNkUsMM0VqO+jDcNl3DQ09j5PafH5v3jbCtCmrpOjzJ3BgzrntYcMJWRFrL7M8ijLjS9paxlSDyenCbNa2f2T/C25FctPI4OXOShFmEWbsK98IesI87sJS3TKlebFHfVn5hvZKTu9SAtlWAfWE9JQwgAikzdG+ru4L9cYpcu6gSUzKp3O6vCvr3gAyW/HyizfbDseRBFQTEWxIaR0OSa6VeTQHGn7hlWI8LRzEcj59F0YBG8kjqgv3vGDP7KV7p9h3Tys5Einjswsc39gIrem0KnEpjhmsB2PdKmxDiN0MAmativwLhSsqIROojtqgI+fF1uonwnJVqTAoMRo4/QV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Slab hardening settings are currently all build time choices. This means
that, unfortunately, hosts with different requirements end up needing
separate kernel images. At Meta, for example, some hosts are built with
these options and the rest of the fleet isn't, and that's one of the
things that keeps those kernels apart.

This series does two things:

- SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM are cheap enough with
  sheaves that it makes more sense to just enable them by default than
  to make them switchable. With both on, system level benchmarks didn't
  change measurably, only slowpath heavy microbenchmarks did [1].

- SLAB_BUCKETS and KMALLOC_PARTITION_CACHES cost memory (Harry measured
  about 1 MiB and 18 MiB respectively after boot on a 64 CPU VM [2]), so
  they can now be selected at boot with slab_hardening=. It takes "on",
  "off", and [no]buckets and [no]partition as a comma separated list.
  The buckets code is now always built and CONFIG_SLAB_BUCKETS only sets
  the default. The partitions are on by default when they're built in.

This is based on slab/for-next with Vlastimil's kmem_buckets entry point
rework [3] applied, which 3/6 needs in order to always build the buckets
code.

v4:

- Rebase onto slab/for-next, where slab_tiny changes the Kconfig entries
  that 1/6 and 2/6 touch, and onto the kmem_buckets entry point rework
  [3].
- Leave SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM off by default
  with SLUB_TINY, now that it no longer rules them out. slab_tiny=1
  doesn't change what slab_hardening= selects, so a system booted with
  it can pass slab_hardening=off as well to leave out the buckets and
  partitions.
- Replace slab_buckets= and kmalloc_partition= with a single
  slab_hardening=, which takes "on" and "off" for everything it
  controls, and [no]buckets and [no]partition for each feature (Harry,
  Marco).
- Always build the buckets code and have CONFIG_SLAB_BUCKETS only set
  the default, so that kernels built without it can still enable the
  buckets at boot (Vlastimil, Harry). kmem_buckets_create() now returns
  NULL instead of ZERO_SIZE_PTR on those kernels when the buckets are
  off.
- Fix a clang -Wtautological-overlap-compare warning in
  new_kmalloc_cache() when KMALLOC_PARTITION_CACHES isn't built in
  (kernel test robot).

v3:

- Rebase onto slab/for-next.
- Always build the slab_buckets and kmalloc_partition tests and skip them
  at runtime when the option isn't built in, instead of leaving them out
  with #ifdef (Kees).
- Declare slab_buckets_enabled and kmalloc_partition_enabled in
  mm/slab.h without any #if (Kees).
- Drop the remaining #ifdefs around slab_buckets= and
  kmalloc_partition=. Both are now always registered and ignored when
  the option isn't built in (Kees).
- Keep both flags as plain __ro_after_init bools rather than static
  keys, since they're only read when caches are created and not on the
  allocation path.

v2:

- Make SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM default y instead
  of adding boot parameters for them (Vlastimil).
- Skip the memdup_user() part of the slab_buckets test on !MMU
  (Sashiko).
- Keep slab_buckets= and kmalloc_partition= separate for now. We can
  discuss whether to merge them into slab_hardening= or similar, as
  Harry suggested.

v3: https://lore.kernel.org/r/cover.1794506262.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793253633.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793086056.git.chris@chrisdown.name

[1]: https://lore.kernel.org/r/auITixAJMfLtfa7i@chrisdown.name
[2]: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org
[3]: https://lore.kernel.org/r/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org

This goes on top of this, which no tree has yet:

  kmem_buckets entry point rework
  https://lore.kernel.org/r/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org

Chris Down (6):
  mm/slab: Enable SLAB_FREELIST_HARDENED by default
  mm/slab: Enable SLAB_FREELIST_RANDOM by default
  mm/slab: Support selecting SLAB_BUCKETS at boot
  slub_kunit: Add a test for selecting SLAB_BUCKETS at boot
  mm/slab: Support disabling KMALLOC_PARTITION_CACHES at boot
  slub_kunit: Add a test for disabling KMALLOC_PARTITION_CACHES at boot

 .../admin-guide/kernel-parameters.txt         | 22 +++++
 lib/tests/slub_kunit.c                        | 82 +++++++++++++++++++
 mm/Kconfig                                    | 14 +++-
 mm/slab.h                                     |  3 +
 mm/slab_common.c                              | 77 +++++++++++++----
 mm/slub.c                                     |  9 --
 6 files changed, 181 insertions(+), 26 deletions(-)


base-commit: f09f31fe9feee64cc91be9a7641048e9d6f6c11d
prerequisite-patch-id: 9814da555d4fb13364b8d2831445b48bee808788
prerequisite-patch-id: 55dcf516d0b06420486cfbeafdf6665a7a8130de
prerequisite-patch-id: 0e1c68e23e27136e01518284593dbe9deacf3cad
-- 
2.56.1


