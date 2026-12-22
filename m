Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAEAB606A33D
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l4NsMfMH
Received: by kanga.kvack.org (Postfix)
	id 9AB0D6B05B4; Tue, 22 Dec 2026 11:24:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95BCE6B05B5; Tue, 22 Dec 2026 11:24:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84A126B05B7; Tue, 22 Dec 2026 11:24:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 179566B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:24:58 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 72B80C0347
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:57 +0000 (UTC)
X-FDA: 85572143034.12.EFA9D52
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9E3BD180016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=l4NsMfMH;
	spf=none (imf16.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956695;
	b=y7KkL/OKU9dEO2Y3v3ZS2/GHzkX2AP/IaOvjKwDlmc/OGHwwcFsPA31uAAzZorgh5YTb/q
	22RjdrUApxBtv7oqkZo6iow6xBGNxJKi8qcrtFzQ763maA/rlurmOpXjNIrFbBVCgT9siR
	PDQ1H9v6+MlZEsZyBiklz+OiB4n7/3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
	b=E1ESURSDEGFCuKdNGvbV17sIJnTPL+D9CP97zIQKip/c7vI6MXG0vkZg0dB5IXvPTf6eQo
	MhGlubq/Nkq7sUAvoUvtQ8w6ECJqUEYAzCwoMA5w2hshCp977lvo5vpVp3/dDuu0BtL21d
	cv3s8LiW1ZcuY8o/437PdnWpZci4wAs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=l4NsMfMH;
	spf=none (imf16.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso550788f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956694; x=1798561494; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
        b=l4NsMfMHR2HMRXQpWMewHTDAPuIy5D0lsXbeq3iE1ntsDS0mxfM8aCUyFNaiVu5WIt
         Jv1alAiaCV5DIm2I1GZuRhGzooJhkwi0nkEy+l60svVEVSdsfNJi8lhiSEH/DoZsIpol
         ylgeGF6ifnbw7j6+NkAFgjgFQ+ByBrcc0xVE4rYQfuinRR3vAy62kNuAq4thUE2f9Afv
         18oXKu98n8ijNQ+xhFvvUIpxOyAc3JQ+47WxJ0urMKcIqyTt0lf+YoU94vf8U/gvzuhD
         3v7hmebmjuh8PiA1Z+DNsusD3yKg3N34KLn5fAAK3ATPqZe9nI2q3MgGStCkkN64NDHP
         6+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956694; x=1798561494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
        b=Q1fyIGCtiDMefjnKDRQEDAoBL5mS7E3YFjqV+pjou01QiTGZ1ay5DDKShIGFrasXCC
         rtWOmVz/m1wsSmqmQo2QFs9EWkASdAAI/GiZHLjhAd3LvjYH0WOc9thokx8xSoAO7EtB
         A6/s9D+4A+D3b8dTK4H2mS52rIZkREbochyep+P28e8pFdM38O/1galfqs8ZUjbxHFUe
         SLwVrR5Gi6C1wEmtjLEfvNm8dLWyFbY6T3ljap7ptMxqvJa6fdZxCx4W9glWkMhlgurY
         z+MFCDszD/P/CKCFY3ZNctBScc8wz9YJNEwS9/uIYvngwy0TkyC0HyXODSzEZgIOKrHj
         EeeQ==
X-Forwarded-Encrypted: i=1; AL+hErGEtNC3w8dvzAScvaBEPYOGtvWwG3rJdh1tCqAteD/JCFrRVF7ZpJaj9AMNvzMGUj8tciRBrw9Y/Q==@kvack.org
X-Gm-Message-State: AB4q+uEGBiscDQUY0aiEiAEDq+6EWD/odyRxSW8Px2fyWVs9Cr+ASEP6
	kWUuGyQTgTyf4ncvvfbmKPDiy8+tgDYVKh1wDxtMD9x8pzOJ4BrKJ/GoMtOgfWLkrjs=
X-Gm-Gg: AZFdTZewsUkPOzNb1ljPc3uIehMxQgGfGL7IWhoDxnixeg0CET389xlhb6t+autO++D
	m+aLNlltlVOXwB5R3yWUEw+araOEwCFFPsmLPOGkAMoJOb9LTIVezK4JCrcT04QrcY65xyDUxGs
	pkN+bv0kVxKNff6Itc6Xh+ZYygUhj3DXkFj/yFQMtjwrMbXTIwU2kM7goAlNw+IIuXRQeWtxxvK
	bwN1ku525p7HWNck5A1FrKk6++YP6kNJnEvTjVBexw3mBfG/x6WIWtufed2LcU0FdLFhvDvufa1
	LRJimtWT1EITQ4AWgrNv+1kJblKwtWVBVcwQQa8yG7HgvD9yoGOeV+Rig5b234A/CYT2Am1FjHL
	wpUKbKLJHoZkyUJ5aJuSNIjtLH5pO9Z5rr18RukWQHDGzDX/d1F04P7rTly8wyqQxmonFy+uvwN
	p5XPr/7HDT9CVnwo0B+iil7nXy7McjwyQwerHK/9cPUuOCQeA2pZL/m2QlXkrO2UQhEP/dFyLmC
	Xhj+EKp9vHTgnf/4F5XYR3Nf5+6qjedolGdw9/kQgyyTfsdgeSNHdOoPqoDdqIJ25FOT6gJF2yY
	cT79tbDC0FRbf568ILBZyBr+4kE7YvyJ3eqyAwUbf4FrkayyDXZecMtSQMX6HBJneaI6hiSzFnV
	Ppg==
X-Received: by 2002:a5d:584f:0:b0:4ef:f799:ceac with SMTP id ffacd0b85a97d-4f00dc011c8mr5162509f8f.32.1797956693814;
        Tue, 22 Dec 2026 08:24:53 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:53 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 00/10] stackdepot: store compressed frames in stack records
Date: Tue, 22 Dec 2026 16:24:41 +0000
Message-ID: <20261222162451.986282-1-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9E3BD180016
X-Rspam-User:
X-Stat-Signature: 4kfr86ib8t4bk99mnqgf7ytzi8npzdoa
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797956695-517569
X-HE-Meta: U2FsdGVkX19d+ZU70nUH9T5KkLqm1k2xZ29mvV722PqSClQZOl5VFdBO+qq6RRapoVhUnQjL5BAfwKWvlUDa8HZPPDKGypi/2t5uwtpBdyOKiwkL/laA8w/Xp7xniavO2Z97/l3832DWab4TpXT7PD2XCoARYDp52lCny0tDJU4L7Pmj/WpwLVMQqPdBwMCRGOjbuCURp7YgOwOZ9MY/GwlCLGvS1t21mv57xRTzO1V32xEVfot+DAh7VkkJSy7fbEqzsQ5JbwHPON/hJhkGRYScthBc88h6KLblT3sjHvujW0TFGevQbsa1TJKL+BWXAyWmaSV3C3IawBFhIc1mpWTrUiCobuGWgu8xI/joA8JAUgS7UBakKRmg31K343tWMHbT2rRavenbYEztVR/2s7B2fX7I8aWnP0TjgOqoI4b8kjV6ElOpcHQN1EprHptGjHp/yCMqfuYQSbg5PisxK0hioZmBnaEdyvfCZfCpysjY1PZE6t8uZRfVua/wC2E5IDqvikD0j+SWhiZ32HkClRUdP7XuHSDFG+w8Oek0n/YWswUn4+rPGIIaiQyb0I9YFmcgGQ5hmc5njf3Ot8aKlTA+pWGsOflOAcEFHoqUisvyfVSDvkWbRi97Ep/1RN1k8usGNZH7b9VecSYU0qHXskI8/KatymIJQOF8RD9XMimJ1VyYH7UcyY7qQI11NyEmyq6At+cM76HON8lojWVjNFqGubGUJQHxEVBhVBIyFfJRb52fivEqzAlFZ0D74DZQx+rUc8NPZGTf9Z5Sw8aCfmqKC/PbYSJLmH/sD4vCq2MCDODwFE3KiANppi2Y8MZFrZAJKOazB/31ET3NQQf+D0uT9rJKcTvZq4HILZSOmBFbeXCxxBwffaO/2Zr/mRVZW8Z7atWFf4DqPGdydHsDO34qqnGEF6eOIAZSJsTaGCsjKRx0FVIu9BAEmXhqEqOt+s0m84CNwqi25Pf3C1S
 S9AkfXws
 WFiQfsTexrjjYmFOwwI6G6K/3vIYyty3kh9h9D0D+v69F2VRHeL0y1ri+fLk+PhtdD/AQrSPdH2kPG2pZPnieLGfD73PVcgT1DfvaG0LH0GRX8eVaGWHY18k9bgULBkDAbo1eVy9+IV3KcG8G4h3Z48J1dYRNt/ER3L8Kle1BAzqHbZtwwFbuLkobuW55QBaPe6M7JrJFz7p6N6TPerFLx8GvwFVI8OpYUteQEnqFH1hzfr835CZqx+wXqepGCKtszQ33OnZbNEF9iplxSFYHzdbMXu2tuqcPH3A9IyM4GTM/G3gJYb4xwCbXt5+ckaLdBcGF6CKxZzc//R1e8cwuZi1zqqR5Hmxh47uoreKYD/aIQ1G0crT8Dxp7eWEVxz/9OhkSVPKdK0aSJxu0oUQYGG8Eu9wBshB3jEomhle2XHxHVqoaEC1WcZtVqB+3fgiJSxD+0Vrx/8gG4IsTlgzru4y41+WDEbKYiPL8lIiHsP3iCnG1ai+x5IkOeQ6vg8VSmIQ7U47zLsSRVM3zC4Vcbbp9xYDjWUztsVqCKnOeFdQNj+LENihNpjQh07rCW6xWJYiARTdTKB15lXgKQBg3bkMedZzrny98gwhJj+JxEwxFt9uA1fp9Kf2QZqOC+9vC9uOYz2MRCHx+UWfc6SZwfMyHBNUhQKYPwE/O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

Hi,

Cloudflare runs KASAN on pre-production servers, and on some of them
stack depot keeps running out of pools even with stack_depot_max_pools
raised to 65,536. Once the depot is full, new persistent traces get no
handle and later KASAN reports lose the allocation and free history.

v2 of this series tackled that with a trie that shares common frame
prefixes. Marco asked how much of the saving came from compressed frames
alone [1]. It turns out we can get a decent saving with just frame
compression and none of the trie complexity.

When every frame of a persistent record is within +/-2 GiB of _stext,
the record stores 32-bit offsets from _stext instead of unsigned longs.
Evictable records are always allocated at maximum size, so they stay
uncompressed.

On our production KASAN hosts this reduced stack depot pools per 1000
stacks by 41.5% on x86-64 and 27.1% on arm64. arm64 saves less because
we run a lot of BPF programs, and their code lives outside the +/-2 GiB
range around _stext that can be compressed.

Compressed records aren't contiguous unsigned long arrays, so callers
can no longer borrow stack depot's storage. Patch 1 fixes an existing
bug in DRM code the series touches. Patches 2-8 move every
stack_depot_fetch() user to stack_depot_fetch_into() or the print
helpers and then remove stack_depot_fetch(). Patch 9 stores compressed
frames, and patch 10 teaches the GDB helper to decode them. Debuggers
outside the tree that read stack_record->entries directly, such as
drgn's stack_depot_fetch() helper, will need to check
STACK_RECORD_COMPRESSED.

Changes in v6:
- KUnit: skip the tests when stack depot is disabled, for example with
  stack_depot_disable=on (sashiko, Alexander).
  stack_depot_disabled is no longer static so the tests can check it.
- KUnit: truncate the stack_depot_snprint() output at half its length
  and check that it was truncated, so truncation is tested on every
  configuration (sashiko).
- KUnit: use fake frames below _stext so filter_irq_stacks() cannot
  mistake one for IRQ entry text and shorten the trace (sashiko).
- kmsan: pass the buffer size to kmsan_print_origin_with_buf()
  (Alexander).
- Call kmsan_unpoison_memory() once before the loop in
  stack_depot_print() and stack_depot_snprint() (Alexander).
- Add Alexander's Reviewed-by to patches 1, 2, 4, 8 and 9, and
  Catalin's Acked-by to patch 3.
- Rebase onto v7.4-rc7.

Changes in v5:
- Drop the per-architecture hooks and store frames as signed 32-bit
  offsets from _stext on all 64-bit kernels (Andrew). This compresses
  the same frames on x86-64 and arm64, and extends compression to other
  64-bit architectures, including UML.
- The GDB helper decodes frames with a single _stext-relative decoder.
- stack_depot_fetch_into() now WARNs if the caller's buffer is smaller
  than the stored trace, instead of silently returning 0.
- New patch 1 zeroes the DRM contended lock backtrace buffer, which
  printed uninitialized memory when the stack depot save failed.
- Rebase onto v7.4-rc4.

Changes in v4:
- Write *frame in the generic arch_stack_depot_frame_decompress() stub
  so callers never use an uninitialized value (sashiko).
- Use the address of _text in the GDB helper rather than relying on its
  debug info type (sashiko).
- Rebase onto v7.4-rc3.

Changes in v3:
- Drop the trie backend, the stackdepot.trie_enabled boot parameter and
  the trie KUnit tests.
- Drop STACK_DEPOT_FLAG_COUNTABLE. page_owner reads traces with
  stack_depot_fetch_into() instead.
- Remove stack_depot_fetch() now that it has no users.
- stack_depot_print() and stack_depot_snprint() decompress one frame at
  a time instead of copying 16-frame chunks.
- Store compressed frames directly in hash records, using the u16 size
  and u16 flags header layout from v2's COUNTABLE patch.
- The GDB helper decodes compressed frames instead of rejecting trie
  handles.
- v2's patch 1 landed as 8f56ea8e0706 ("stackdepot: stop preallocating
  after the final pool").

Thanks to Caleb, who wrote v1 and v2.

[1] https://lore.kernel.org/all/CANpmjNMP=NdD8ZE9rPwikUBcLwc8V=J648X05YGPn41yAZ5hmw@mail.gmail.com/

v1: https://lore.kernel.org/all/20260817-stackdepot-trie-v1-0-53870ca1651b@cloudflare.com/
v2: https://lore.kernel.org/all/20260908-stackdepot-trie-v2-0-1996d5cef732@cloudflare.com/
v3: https://lore.kernel.org/all/20261113185702.1332171-1-matt@readmodwrite.com/
v4: https://lore.kernel.org/all/20261119153143.4099483-1-matt@readmodwrite.com/
v5: https://lore.kernel.org/all/20261207133807.3175503-1-matt@readmodwrite.com/


Caleb Kan (5):
  stackdepot: add caller-owned stack trace fetching
  mm/kmemleak: use stack_depot_fetch_into() for leak reports
  kmsan: use stack_depot_fetch_into() for origin reports
  mm/slub: use stack_depot_fetch_into() for owner tracking
  drm/locking: print deadlock backtraces with stack_depot_snprint()

Matt Fleming (5):
  drm/locking: Zero the contended lock backtrace buffer
  mm/page_owner: Read stack traces with stack_depot_fetch_into()
  stackdepot: Remove stack_depot_fetch()
  stackdepot: Store compressed frames in stack records
  scripts/gdb: Decode compressed stack depot frames

 drivers/gpu/drm/drm_modeset_lock.c |   7 +-
 include/linux/stackdepot.h         |  51 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 181 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 249 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  29 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 510 insertions(+), 76 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0


