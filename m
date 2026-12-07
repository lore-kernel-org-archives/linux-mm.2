Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37904606A332
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=SRY2yS+j
Received: by kanga.kvack.org (Postfix)
	id 4EB336B05DA; Mon,  7 Dec 2026 10:36:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C2806B05E6; Mon,  7 Dec 2026 10:36:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B1876B05E7; Mon,  7 Dec 2026 10:36:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1AEBB6B05E6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:36:15 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A7B4E40A5C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:14 +0000 (UTC)
X-FDA: 85517588268.29.DB61A80
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9DEE720008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:12 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=SRY2yS+j;
	spf=pass (imf13.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657772;
	b=xxxFNFwG0jWAy+DCK4J00bKC0QZpynmE7VHzsQi4YnR4vSdnDD+0HkGLA/8+k4C7ND/TXP
	tDisxplRv5C33O8yzYU/1b4NoUFzpvgAedViEJEw3a5iQP2dcF1IS1V2ycpKB8rcb+eR9h
	da1/eOxAJNlMWt2y+g+tg1K62p/VRso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657772;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
	b=PF/keLVz3/oi5DtT0lmKzU+U3TZELGGqiJjgwVMEFPgfmhYRqfOZ7SnB2LbhpdOkHizlhl
	1hwxg3VMXdXCILdHgCwTkVH31AA83ufKMsmrlcd4ZjM6gyWlmSqsF+bBBha0ZnohI4zLJ3
	n7zfHwOOe4J9pICiKrgJhrheCQNX2B8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=SRY2yS+j;
	spf=pass (imf13.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so3694868f8f.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657771; x=1797262571; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=SRY2yS+juaPGyyrdu58iMy7mAruTHdRx4Ew2LJR8ICzoj6lTQeRQfiI8vDi4MQ7NhI
         wDkN/d3GgflgUhJaGUe69pNeOyKdwix+ChMxDLzsH1fSgfnWIHwMWyabhBJCaMNhTpHC
         3GMHaJHxELvKusZ22a49EZEuxfCY64tve3flUMPzq7WqmAmBHU9hMYYVHXni8I6Dxe1H
         xNwuzHmyjjEBRFWGCKzmW4XDojW4C6e0819pnSpib8foxHzDD4paZoOz/sW9IjwUrq86
         394jm3ifEE7yDGLb1kA/I7XgpWXVtgNeS6qc+1B+nRawLouFLJOfZHI7GOyRVhc1UZYl
         jppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657771; x=1797262571;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=xUxqyQJedrAfs0CEuC7nlH1SId34GH7kQs8H1iKHmCftNxtujLe+wRiaOPGKNvMfca
         VZJuzHWPsxpwESB1+3jrZVa1olx/EXgykfX9oSEy8YouTuVWosavjaWdUYI01jWyFwJ+
         AlRHt55vrdZgFsH1NAG2JeNXSpyuidKA8GysURcC0tff6OTOhB935Du1ZPZxareVkZGT
         +wUB2AWHa2sVGzey+mnGV+bFxMYv9uQLXmbnXPwDlovErBpAcogzoB44mdJGrDQfWSUy
         ndbDFUolpxpSrOfyI1mzJnDARJo0cIEAINx1CPr58XvOHX/cXumMXdHmRCwYht26TwUm
         Nosg==
X-Gm-Message-State: APuU4Z+VVT6OPDhWi4mQeiKA3TSjE6rVEZ2/3U7bi2ZcaD9U4V4tBpxL
	OcFLfKrUj+y0KtqsVG3F8NeVeSosoQtyqlONVFCtgp8emsLuZowmN6Cb6HuPKKOeTK8=
X-Gm-Gg: AZFdTZce7n1v9xSrCfHJIDY6FVkBk7NsJaLrHH84hmO4gvc+PUZq+GdBcBmHTxX4hmS
	pKQdpxQSJiOHvhXpYG9QTJqcFrsMBOzVajXNz82U+UMdmQTqaOMkqqmUdRcmQmkIA0RHElpRSou
	LUQ/nygolayEoMcpfUGnZDv7V4j+XpTfiTQPZY7iBBehoMUyxxmrijMdHmo5PcboPBZ+N/Gm0i2
	kZD7vpsaGStrY+vBEkbhATAsnzBzvcU+D/AIFI2qbTZzB6QQcEWpmlRzY9PE0RK9SmbokDTYl8W
	MTTi4Wg1odfbLPgx8yEjTM0uOcV+Lj9pHVGJXgqEwNkIM0GhHyczLFOuWFVr8PlK0JbeNpJdRPX
	2itWXdA6txG7PWjljinlaANYMkr5ATh1XdldiPyD5FMsNVZcVmfJfgjkcbcJCTIIoj1H4BkVWRo
	hfYA9LyHVJChKNW5MQG/prOg/tyjr91+3WhYL45EtWyT1houtT/P5ulKJbcEUCYAu9w8pg/gjN6
	eMAzVwBEObjsrIUXl/2m4P302LShGrXJSix4pH6t/+whSEe3g4J1Ht2x8tWRTCES+FteARUPvDo
	s/D0hj5zFoIE4j01Mtl/g7oyM2/WU7yhQwdAlK63e21OejwTv9RahTJrndpCO2LG
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr228434075e9.30.1796657771093;
        Mon, 07 Dec 2026 07:36:11 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v2 0/2] kho: allow disabling at runtime
Date: Mon, 07 Dec 2026 17:35:50 +0200
Message-Id: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHEUhVyldpGbUoW0siRVBv
 LvgO8A7UDSbFng6kHWzYkuCJ6kIwxzSpGwRniBOulpcz+954fxPq32Vo5Xw+ijX0gZtmhA716M
 i/LKOtt/r43meF2LQQwVlAAAA
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=1853;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=Xm4TQ0wNqxpkn0hjXsejxaPEVdJONCZ9yY6DuEdTOBo=;
 b=QyPt1PGZOoDFXa70If/JEbKQ8ONT+W8CxJxMKS4HS5shW6D8ZdEuHy+VKEefrcoPYwhuu/2At
 ZnY9vPQD00MAMAhvXH/5YH2YzgeIaHerT/LkwLFloQ4gv37Xx0f95gp
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Stat-Signature: gn1g3o3y6438bry8h8rdjpokhe9oqx54
X-Rspam-User:
X-Rspamd-Queue-Id: 9DEE720008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796657772-800323
X-HE-Meta: U2FsdGVkX1+PwOrNn52qsuUxaMsjJjVr0CjSRkiJDG8lLEwaenkkk6jmDYzRFLmQuDhKjeTbX/g373Jy1ZvI9vRBI+MFYUtr8zUl43I6xm6A+vsg0AMvmljGd3JNQiTckRi5OMJfTzK+FH5ZGvxIoYnRYJy14mPGdQqP5WzmSLVjdmzb8aKkX5W1KU3b8XMJLzRSxksiyGe6Oc4Oq1OS5EmusSoQZEmhvsxQA8AlMpYiesxrCC40874NKqECc8l5FmY3GEAhP5zst6pBBjGv8QEOtghy4VGDjW2awHtStnQOIIgv6YbpEg9vb7rg21nmpLWfA/8ElOAAY4nNsKjXplCFYusNkDHyYzZDJZhbpKEqMVxchDjGrlfQGYC6LOwgo3QBUrF192kNlU9idJnz7uaIO7pyCz90qfaBhrrSOIsaivqfAI8jiVfcp/Y7vGlYPYNYBYDv9r5wE1xzTYKM8DcCr3uS5wBRTGxTHvQjOY0Aurzi5pmBavTfLlZWuBNJb2ZD85rlITeld3XfscfWgncCfrq50n2SeJsN1/OunJohreNrHn1Lrnwm1mT0GGU2rm/vIsu8fWxAdQWTx1RG64GS1Jz49wFo2bhlcpbbmc3oGTPlbQ32PY6Eu3Ip+c/dLh8pRwqMmX10cWKJWzclCx4xMaalJ4NpESxNGIrP6GrQ211g+diERaMCSFUpOd4Mb7e/fd8t5pZQdrUAYTooflOqxBr1+P7qqBe9PlaOd8b5GpuL5Eh1wnj+hoHLrO6Fv83vfNclHcYGp9mdBixkvBknO49KznXqZon3B2I/GvARd8/0ZsHdwkfKTv6lYlb6/nZlUuLALtup3gkZcxJ1j//JO5XgyVlJEn3tO25DHmkl79f4nmWUhNXSG2L6s/x05Uqyah1uMXgHeK+W72/FwfcS2A63zBbz5K7NwtETvSoP477Y4g2wJ43ncjhqYnWXo/xsoAM7KRNQTGbDgkp
 iVV+cxqs
 SUCnvDGDPEWDdz7QLyRynBsQdOExGjCehDlulklQNmjx6Zmzqq/cKxNfZ9FjBW0zds8n/zRQzfY/s3cK3Hf6Y3jTF2fiijsOXQwOXR/9k4z6cqBpV2QhhT8MXBkpavYUAccps7h/4uTx3+2OIt8V2KwKWC3z0HtspwT2amfNRnNE1MPYmlVX3DyrOiIqivA5oTc3se+yC/MN3eGl1SuUEnVFIuJDM5pJ2atTQKeudklyRETnlSLsrDAIyK1T+yePp1Y4Ri6WyR4vabRY3mLtD6R46RAkLqePpSpQppGCJ99gJr2XYVZhCz10vwUjfNMLSV4zTVORP8IMRK7bwnSPNPprr17BuWtseLuSZHy8rRaa9BkEUkZBMEU5IZj4ZZo8MqwojbA3V7njyKRy90VvYjCCkw4eM5bSw3RetVjkfXI8peffg61fnc9RJeGTO/ZjzBQ+setn7w4kCBsWYRNvqWSvZXoSOXsgScUnO15vVIa/Rzis4AbAROqyod99k7zzjvKfRGY+kfUZfQTT486V7m7SSCQwVL2EM4cEnS0klGmcbxtBkTX0owIDr4GT5Tu+Hex35kPmejnczQo6B/aOA6ULhwb+5K8IiLvq0Rij+jBO/4l99ESgqfS7iY6X8pBHzwC9eX1v+XTOBXhQnvbOyUo+3HIT8m/SNjfSFDtSgDynTJ5NDf9APbjZHE31ddYwS7j4pgXXZJxkNyKo7jfjR4MkE8ArHISLWA3e1a3/TFFyHHhUXVldJAJe/k1F+N+x+LmnyN2bdCevNGNM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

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
      mm/page_alloc: add release_cma_pageblocks()
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   1 +
 mm/page_alloc.c                                 |  85 ++++++++++++++
 8 files changed, 254 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>


