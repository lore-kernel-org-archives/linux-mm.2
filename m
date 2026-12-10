Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60222606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=B9nxeo7p
Received: by kanga.kvack.org (Postfix)
	id 7E81D6B07FB; Thu, 10 Dec 2026 07:22:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BF6D6B07FD; Thu, 10 Dec 2026 07:22:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6ADE46B07FE; Thu, 10 Dec 2026 07:22:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 488906B07FB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:22:43 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 68972406DF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:22:42 +0000 (UTC)
X-FDA: 85527986964.18.1D4F1D0
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6472F4000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:22:40 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=B9nxeo7p;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905360;
	b=qtPNmrBcTdMmrZibp6Jh5wjOWauwJrMVwYUh1r/TD0ZpqEALseond2ulNskMimlf07a1s3
	KZzUw5ER0MIznzkxKlXJO/eHqmx+mSJbHDrydE34N8M1TmsZqcc3ywqUBHA9ppuMibozWJ
	a/8xdt6qr/8n7/SlE+IW24QbA5H9Gm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
	b=EkJWyE4SITTsYo2Q06mdjFpXhAbb4zivbljyBslFfla0T3NfLOLjN7xKCNMnXfPYLAQY/2
	m7hcstNQSVap45LR1P6pLn/By9+QmW5nR0sopAdpg50fN58k6Ax9EJ/eTrKwV7APW1IPC0
	X8WHPzrZmUvd2o/iTQDfyAOc93h61jg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=B9nxeo7p;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8242465e9.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905359; x=1797510159; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=B9nxeo7p1HUnRvcngqZdPDTJjRxCtsOswKPE9KvaLShA/jQ7ZA0JLt2KMesrI+DWEL
         c6wXdCRqWfqT/Gpirm9UlyCQwT8q2cMi0m9PhuiLc4R+wzOcJ8Cnpdpp9Pc5nfBSQLXi
         kbCDeEbtFR0GE58Hb/pKtYpEtn+FihiJWvwcTBsFP7uCiYr2xkuCFcGDyjoaoMzJBb1m
         pArepOEebds2X/u9HECI7OclnMOJHA9J0KcU5cXkCnqsTrbnS/L/ZiKhTIi1yzsDNLYi
         Fiv1IKOfuVITwS76DRNHvSJAgolqGj82mFTj0yZk2RuS7oCh0sETHvq1patFALc8EHpW
         TuZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905359; x=1797510159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=0zHJj0vffjwqy44S151JQWx4VU8FU54wa6Zt6OVpxkVfAYLp3SOsP9XRx3BM4oTZ9e
         PBxEBRAG7eLV4hAuFOXqfVNo3wT0+dLoLBAC6Nt6HfI28lcWR3C0Dx/Z7E5mC9quEOeQ
         zAx+Er7QDKABB8pQHNeKZyvWcxm5Uns536h+JPjXmF7IXQ8vkWoRxf6fCDT3QQwyCVyF
         aO4GXp81M60iZZbBqy1vF+oYDASKBqajiG9eBwehgxqTQL68iFc2xCAjTXb44Pt2RA1O
         G/JfAbsDjQWtcuDHufWmOE9IBzY5WYlKMdTQ3N+/0GPYf0YoKiLpGOtF0/0fM9vjfYvY
         3xyQ==
X-Gm-Message-State: APuU4Z+Vx1xIBb6uIDVm+73m5tSOXq/ppcWHb1rPDScgjRuX0DZjWpoT
	stBwWeyA826A4GYpMNQBPa0YIHUZMjYpLFfVAwyMKI3qbgm6nL276IhWUeVxcH3Npw0=
X-Gm-Gg: AZFdTZdWBLQ0/Ea3ASk4GsNxJvBpGFpWzsMVlQJHFBSgPeZBK4L0cOJh5Sk7BrtHhIk
	2JK3KFh8O1G3dev9gHKmkF204H2ZyOobltNRFocpg+O959XjWS5q0eEyD0NCqFbUcj66z9ZsGqk
	JYg3jhoV0E/87kY51Eg0eXehQB8tMAqkEK5o4ZJuhXsLwpwnrt/fqE2dLC6R76dBsyUVlcqeCOF
	drRAyAHpmUwuDV1mwIVD5s1zk95prL83V2tOYeyrhyygRzLs3hH3G0PaH+eo/vvHDuMoy6+TTC1
	WOYpsa1OFZLyp2dVxPgzEsW9NL8kHN4/n9wKPdt71oF5HTmwcsvMudgKmrqFskMt7bn5k20ffrN
	Wya5HJfzuNqg+hWifzEEo3MWjo10MvilMeSOqGSDTfLr2xNZ1pl85IMZsFA5QDDbp2/9LMjEce9
	BXQIJr10jcsQLvh9NIJ7zeHm58v8PLwmLg037DnmPnrHX3n9DlwjzmVmeAgr1NpB15kMz4geWMp
	43PXqdSg0Gs2FUzp17fLQ2EOMsEdKJnXomjLL0AEKH2DJbaee5ihh8E4LpU1KEBmG9Y+9uS0WW2
	GOPpzG9pniNWatzs6LYA9XgaUNQSXDRaVHYweeIlPxbUfJSIYsBTL7pILEXxnIA=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr49429695e9.0.1796905358881;
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v4 0/2] (no cover subject)
Date: Thu, 10 Dec 2026 14:22:26 +0200
Message-Id: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2ZMf0iLrLyHcVHaURqBmhaJh
 HB3AytjjNu3+N4CmVKgDDVbINEUcogD1KwsGLjWDjfC4KFmILnUQnKD9zZieg5j6Al9yLbpCIU
 sLSllveYGCgaPRNfw2tXzpWDQhjzGNO+TSW71vzdJ5KidrwR3qjTanLKbu8765uBiDxs5qQ9G8
 N+MQo4VWcMb0RxLq7+YdV3fKp/ekAABAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=3734;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=N7wk7QurY4zneyZT0vv6a7gvnBSBpgcOxYOwBa0c1wY=;
 b=NFUnoDqhG7x6vxt8Z1FBFe8qbHJV6TsAMhjrbCejnaySgD4dNQUqzlINO8TYEUJ8gUt1Yoj51
 Mekp46of9DeCuTKlHlQUO+20HALBgSjrImngc2zvPwbes9pJdorxnKM
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: t8cpq5eteedjizs6xcys9jqh8zir8jyk
X-Rspamd-Queue-Id: 6472F4000E
X-HE-Tag: 1796905360-864383
X-HE-Meta: U2FsdGVkX1+dnZhunMfj9/77z7p9UC1a1EmrdBArUjNTt/HeH8NwBbqj4iwJDmxRMrjflmVwTdk04W23FXE6HOtlF/Q3KFivdqTKQ0lZQ4/oEn34n8Duq9GbiX2Nnc/QhNLoBRU0ucXsAZXZO+5SnDLBiPUTQxp8GpnfxUgXEj7E/hummZktbm+AzeKVKXNycnHWSdrKxG8qAcxsXR85byF8zNbmUEzNpbDIgXOeGe8YGCHwIKxOZpobYLe2BsWXONis0xROeBagmBGogUbdtGTjoANOLk61FHRSYJtFwnf1VqxcSklRvKJTGNJQV+V5RgXTLQPyhzAEbaRTklqsmpXlP9fInMmNcmvKDdWpusuXmNQ1bKs5oQt0iHcQ4wY4Iu/REpIhrIdRbqmxHy+Am5OQAWKHeWYGgQ/aBMmNTANJTs5h98dU5P28+Uhrw8HkDVn3C9CxkasijxkwD+d2T+qml7HBrahMSHv0Bwq+dqh7O8sjXk6X0f0LMZatVzDyzEv5Gc7W6iJHcFFds3f3dFd5AKTtIHjeMcvYppW/ISD+9s63k+0NFjoUr7XzkiyiOE2FVrnYtv/kUaEroy8mCaiN0LTdRxOC5iX4S3d/OGp6Da0ms1srnQFZtX1tRawbcfp/vQnjX/G/hrtnFnwZSHgT7FNKcXhu6k8tspv3Ho/Pl1xeoyxUQr0lt9bQl+Tme3lMi2+3bXJ1eaIOvUsrUQQaJVEhMY1QQkplvG/LhqvYH3t3fVRrkog9nc4oRrRJlV3WVQkxikjDqeCUDvHeenubWGbTy8XIwaaYHkkc4ITlLTbjBCGiBqD1nIY92u2Ox9hAotUX0NbkC8sc6AfhmscE/gFCtmisABjG0OEOc/vT7X5LAnLmnugGJ4N5zWbh3kBFpjMaTXF0GpVaPHFC7OCBPqzlyGxrAgeDU/Ewkw9taBwwpPeE5yGujdfvdSfcA/yyfV99/ieaIYb+eVp
 xSJ/WGgz
 pLEggUke60OhCnqwz3w75+pWMALRDUlSW/nKNtx7sRnAB8U5HshyKkn+rTPYkzZKdo7fSChg7xgk/3v6bZviEEGSsWWs53JMxPkWY6cXWFXJwMYcx8jeCXDn6qWOBVgTVfSCPdssQqd5IhDcPT4uJ6zEv08wO4Utl4IDCXpFYbzi+BZFyzxahStaCmh+f2Wxo4nsrJIkm25l683DGnmqeqKxJDEyKqCTGNSNakqT2bH0FS37XXNosuSaLX6hGYsnF6YLq8MkGI9wfYvZkQBO5lUYR4mF+YfvNcU46iZdgEKsZZiEGFWwKTQz3XZMo73VO8qWLHhSN1QWm/RNHbe98MaTpvGAr6iPY200GGDaXjbDldeLme0L1aVOCzKYlFQ7WAkMUjMBQy5wQB7T1uBpcznWue0gRVk+Qrh2aMlh6+ZIxwio/YRk5w3ewOfLYBiFmcEcDXLp3e5IMCt76erzwpnJFCHnTYkKbMSF6ZINBPDV3nLbRV+O2U+/cWIHYyri4ihndvDVyR3tlPTy6Ow4Arf9IdX7e2sq2VBKOEkffJ2QjaZJnZ/vQ3vfneZzPsjl3cjrWLMYHvEtEXAMXP3mD2pmAA99WGvQVrSmET3vlmwmGiwdEiI1bdQ4HMcV4DRKsZsziTK7rv+vtxYot6I79e9DHkV2MlVpKJrqKsycvioAJ9bLAo4A4xFl3WkS1vbJUjaaUJYFx3jFj05th+H+IljQwi+3c6/dwR3MN6BA2OgEStC+JWmGtJlPnRYrUwn1dVFEIp8e2zAqbumI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v4:
- replace release_cma_pageblocks(), which took an arbitrary pfn range, with
  struct cma_pageblocks handles: the page allocator sets up the bootmem
  areas (cma_pageblocks_init_reserved(), or cma_pageblocks_claim() after a
  KHO boot), decides then which MAX_PAGE_ORDER chunks can be released, and
  undoes exactly that in cma_pageblocks_release() (David Hildenbrand)
- KHO no longer touches zone->cma_pages and totalcma_pages, nor looks for
  CMA areas inside bootmem
- retested in a VM with the same scenarios as v3
- Link to v3: https://lore.kernel.org/r/20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com

kho: allow disabling at runtime

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add cma_pageblocks handles
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 208 +++++++++++++++++++-----
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   7 +
 mm/page_alloc.c                                 | 195 ++++++++++++++++++++++
 8 files changed, 399 insertions(+), 43 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>


