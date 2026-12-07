Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 369F3606A690
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pt2tFE9C
Received: by kanga.kvack.org (Postfix)
	id 7FFDE6B05B9; Mon,  7 Dec 2026 08:38:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AFF96B05BB; Mon,  7 Dec 2026 08:38:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C5F56B05BC; Mon,  7 Dec 2026 08:38:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEEE96B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 680891408B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:14 +0000 (UTC)
X-FDA: 85517290908.19.0DE9EA3
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9C16740009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=pt2tFE9C;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650692;
	b=1IeDJj8zaLexjFBfuFaYi6dP4MoFJkvkYvptReZBWbpCcKNPXV4pqgdIixjJxF1dSHEDc2
	jN+JYI5qavagF26UJcFt/jutfmPsMnFRoIcmErAwPIExvvjcGsl9OQgknOVXrPS7FeSUrn
	xiPoLSVYPNxeLmrwC7AZMFhaSP+NJSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
	b=8Epxe9K0itho/jwB6qsJfs70R/8tndrheHnMGjpXynx+WOmuc+qPOwniHIslpyezMSZkjD
	gIzxgvMMDwmIZra0McE0v3vhHeQNelr9KgRML+k9monScciE0BK9d6myw2o9x5eA5Gm11U
	f3Xdsxjxuc/fzceLhYJYJjEzdFqFCzg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=pt2tFE9C;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2813904f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650691; x=1797255491; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
        b=pt2tFE9Ce5Vnv15KHwzzVNNio5wC30DvbRXtf6UKnWP+fyYcttoT910TlLRacWtyOd
         aoc4u1+FSFNuYvWueqGjr94rnEXOpo0wOceJxXItNsVLt4mvFn3z+CtOgFOkL9ksUj8Y
         0tdRkWk7CEyymWp3rB+HMvZ5kmP2WOBbeOLNIZXEVwSEkw/AZKiPqSXKTFbfKHTZcVRt
         h/3CdgI8m2R/coApOM418ke1W6+JBzhmlxqdySig5p1O8GErVLqGv5yuCGflAoVGjOka
         dpIm8cuoHc9/eyoKK5+ulQvrf7GkIn/11Gd4Y5YXuPmQlGq2O+liaKJKdj/ISgk9f4mH
         4QCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650691; x=1797255491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
        b=CruXXmdcGEhGs11V4G7/6SrWU2rbKv8FmOTAJG9iKvF/yQ0lXvJKLLNe3qJDN35naN
         A4slFtLqULf322d++yJ0t24Ww3pTlySLz3GbekP9uZCBXN8pKF/wNN7pvE9cXFXLpmIv
         mrX+Lp2CMZ2llYsM2DnUtxoyOqpdy2Ys5OchGtm6boQF8dKfJLxDAgYVqrYoZItltT8r
         Edq94EVrP+TXUJQkQ+r6tVaYgK4OZwj/nNhS5kHeFHaPJKcqem5dvqhyo5+yQa6JtRYO
         IYzn00nHWt8B3+UgYz32DB/k+8pdFa26F24+1fG8UZOYZvRwMlUV5C4+5vJADy43Zk0X
         1Rbg==
X-Forwarded-Encrypted: i=1; AL+hErEm9IENhOY43bzvsa7HcmFjT5EpQT7Jigj3aeHUnM9DEP0YNBMzF+7l+I2LKDmCAv6MRcLLpRhJmQ==@kvack.org
X-Gm-Message-State: AB4q+uF5HC4CJYB4VGhhM2KXgp1hn4Mun/LG2y9FVAJcRq/zqvBT75mP
	8u4HWJTMQqL3FiUy47uwwszJYp/zDImzvz2BBFdtDXbvGBKzkT6M+SGq/Sg+eb62QSc=
X-Gm-Gg: AZFdTZeTRxnUWmYmPeYdKmOhjPmwIXk/nwkpWcZe2G9ZzThrcGNQZkD+v6QGKkPGHn0
	S+IXIqLUAe2HE+/Q8nZ0PdIFp5cGcJuWaawhLK5R0Y4vMZn54OO3FbM9+Y24ltagqHrAzKEEea/
	O626u50oaBCLKeSOiQmBOWclkwsujsHsHmNjdZRBhXmFLvPFay1RbKKUp3TddBKNHZ1UCXnty2P
	G+PfzsfGBT3rUW561JukONpeOzifIWfujcTrOjEEVKcy6aLfo1nH50YMt2/7GfVuQ3abk/XpZgV
	X982X7JfBGMNE9ErlIOB0x+WK6K/HxLzOq0NhHeF7FH2UTms2GIHbdCUIKPMZhsQHi4HGv2OPTk
	K7bQS/5CpLntdqsv5O85+wQDI6Zsivb5wBc4qzss9rLww5YGZEmsuWhoaXCj02c5kSLUgt4AojB
	JR8Q1VwMBTUCQLn8WhMr3MAENmBGINUtJHNpPXrijWS1GTIVggi4KqmQ/vEQxjCxeDeLgQh4EoB
	YleE9qdlRmt2cvs9EkvMFx0ipb12lbMqhLv3FpPpV9a139ysF27TeG2VCromu1cUxvaPdu2YUQ5
	7EUCQYFZzl55zfQtjnakAfSOjabopt7u
X-Received: by 2002:a05:6000:2083:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4d1e263ea53mr22053651f8f.2.1796650690812;
        Mon, 07 Dec 2026 05:38:10 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:10 -0800 (PST)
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
Subject: [PATCH v5 00/10] stackdepot: store compressed frames in stack records
Date: Mon,  7 Dec 2026 13:37:57 +0000
Message-ID: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: byaz9ctdcexewxuji489ozyo4qcciajy
X-Rspam-User:
X-Rspamd-Queue-Id: 9C16740009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796650692-808920
X-HE-Meta: U2FsdGVkX1+LZj8kaVqWu4rV9S9x4zRCxcbGr51m6XfAfrSnd1g4OosIOvOMP4FPL+LAO1DugnL8mvJV5Kprbdvad5YaVZmcFZt/18wphfkRJQ8Jwa1q7zDGkI3ZIi7qiV40YqooerRfn/jJ62qANThk/BjU1sVLWSUNzvoaxrhRBV+FxJtTCQZklNGgB4HUBMp588B+OgfeOjkRzHTUnSYg53pG5rXXGdC3VYC+ECOcNy9HFb3vg6TjqXg4yIwxG4ZEiYGGP1h3Ta6h0AT0t39s7hIH0CeljMhVHV0mnAL0ledytS/DCojTuBycLKfIAaaJjueGxi5VzsEJhhVeDOEMGsYHauoDK6x16CWTxSTgQHaK8eZGgnBnDdwn3bN+Yjtjrk9Yev/W3NEJq+xmVRMrWP+ML3KDe1lpEJ42Eo2Woq6QUlb+WIRDSMYVWq9SuHTJdhMIL+/9HVeqrqsIIVUC9V6CrkjJTmHvd03mwx/aoBo0ewhn3ViLHZuhu6WrY2rFH3LsD1za21H2S14O4OguQqBSwTUAFsRdntjZ3R5svTBbfmUno4IO3uw1RvGmvwO2ij0kHlUg+oBOWTyJxBjNkCXQ6ECCaQpiFCAWjSHrANtoiBfXBUDT5nPLIzu+S4jwsKAiQzAdsKrxqR2H8ARepwcswjWzo8Iti3b8BAghdhDXPFuSu7hvcYpQASA5FHNIIr533QDCDaaN/BwWr8NXHIv9h7s3B0MIRktapXJqXetETzBXIFgDIyvOmYfZaMjkLljCi9hnNc8qtPinfBJAiEbIYef73e/Q3XrZeVvwhK/rXBlupxBpL8yYb5bY2uIwWmHMdvpW/YkEWmLFNf69/elhFCaGG7LBbDJBq6soInOilmCESuBsPjq2QCdFRXQY5nfD+MUcfClHRrGKfNGvep+dKQAN3sVql6BCQWiaFu5rtxCu+5TI2pRTJghQ6RRKswBx5LCoQL9kt+Y
 jYbr9xBI
 Ljj6U/dTJfqLYEueXGEaptV0p8vjQ0mLEfepudZylQAEwg4v/EQTNX55kdsjRXSEYygfaR8pQHa2kmWwXJCAoNFpYes0POSwTM4uV0XYSD7QfBhvoQ8zEK3t6s5xFL/RJMx8FJsCVhJvTyX9eDrUwCWxcSZxXj5aJ/N587YY18RahZyuQP/aoHe/wOfPmqGOGw/oIQ/ctGHNI4ZfQTaVdyw0vkpXmc5bzrF57ayZMolof8ntqg8oRLI8EOAT8U6KF2RdDpSFZZfULtjqBxOYGVxu9bGbGNzwxHW3RyiwqnZNJwWxK53dHw/PfuUqYHMAqmmuBGk+q1FU6cWvSP0nJ2Su/DrrUvIo5H5eGYsaHx3rOC/R9+/un3MvYWZsPqUBW1vKgT4Fr4966jR7cjB/wMQjFQ484ajjpO+/6Z9toyXPjN2JZ4XFZBvi7Qc0607HXeZRlOR+kDRvLwsdOVTYTz8oSLdJIbF9m9IGvD5MlwlI8RpWzVcWUglUoVbSm5/1/pFpzMuea6E2CYuM2PLqSam5J88vq9UxK5U9txydd8P3pxcLaoCfg/g+FJDaFO9vBxXw4FRV2b8mstqqqdlYmduvm5khCW2dGy4T/ywMngjr21bTStzM3O5euLeHuM5zCw8GG1Gkw/Yy6jyOPpmubkfhjyqHuRoVRUYV4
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
 include/linux/stackdepot.h         |  48 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 179 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 242 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  28 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 498 insertions(+), 75 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0


