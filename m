Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F39F0606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK5LVOUc
Received: by kanga.kvack.org (Postfix)
	id 0D85C6B05BE; Wed, 16 Dec 2026 12:52:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 089CF6B05BF; Wed, 16 Dec 2026 12:52:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE0C26B05C0; Wed, 16 Dec 2026 12:52:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C19F56B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:52:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 43A1D1A0A6A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:19 +0000 (UTC)
X-FDA: 85550590398.23.9F1DCCF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 76C702000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:17 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mK5LVOUc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443537;
	b=Fkw4LZuQaFKKtjxGUn90n2/X/tQGteoEKgVXOTEFeuohyrmLp+TYbLXPvu/Q/5pSVE4Ex1
	3AbqS0jcYkh/qqeNvuoetGmquS7BbcG8HgDs/wTWt0Olt1dnFqvyoB+vGqd2BVnSK7Ysu6
	81xg1gK2yvRpXI2Dan847OVmZJbYQfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=CPqwPaXLksZ8fg2pBSOFxuiLnc2c71uFcAmsm3iWYzs=;
	b=asiti0g9WlbUdXnFN4cgZud468+I2X300KeRL1Rfl0X290wicBhE3BindgZPwnh+WsKjU5
	Tt0ZjT4UdShNOf9VpzYcXLaNDd2DS/FUuDXQiEOatW/cm6t4oBda4QtvPbVqil5tYPL+Kr
	D7PoxlYq7ybzym7BrGkspdUovN9ZBUQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mK5LVOUc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6CD6D60CC0;
	Wed, 16 Dec 2026 17:52:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A82D1F00936;
	Wed, 16 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443536;
	bh=CPqwPaXLksZ8fg2pBSOFxuiLnc2c71uFcAmsm3iWYzs=;
	h=From:Subject:Date:To:Cc;
	b=mK5LVOUc03mMyXIagquieJkxB48Npp6eNTG4OOgG4/ysN5ImD6YCctFiZ2t7UwlxJ
	 1ZMPaAttvnFNkUn4BHZwtTRy3yGGvBKhgo0vvuxl03fRtyEujeKaf0no0MOmHXBWrP
	 rPZ2cwxIKTQuxmGX9Z2mgz4zz8sjghryPuwhsrl+WdPE0Y3tWSA2xmg7l+4TRW0Jp2
	 jxRVUYgOJ0+6tURwelhAsYaZa0gk6m1WS3wM5Z1tWuPO61QiU37OOJ+Nr7Um3LjidV
	 Lvm3l3vKqPGgK6TdJng4isJSdDp3PV0DOKN4bFEWT63np3vOg3P6ZptRe5pEhszuAB
	 nWOqBMTmeHIDg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 0/4] mm: yet further AI fixes
Date: Wed, 16 Dec 2026 17:52:02 +0000
Message-Id: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32NQQ6CMBAAv7LZM2toBUJ78h+GA6kLbBRqtqbRk
 P7dyAO8ziQzOyZW4YQedlTOkiRu6MFWgGEZt5lJbugBbW07Y01LKa5Ma1SmUWiSNydque+n3na
 uNTVWgE/lQ6CH61ABLpJeUT/HI5sf/ZvLhmrirmkcT86dQ7jcWTd+nKLOOJRSvggh80O1AAAA
X-Change-ID: 20261215-some-more-ai-fixes-5e88f8269510
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HihEyP/ducDrlP2blA2lVPLziMMVwbegljFuDmEI5xs=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp9MfvUxR1iV5YX4fffSMMVO4+kvDBas2uPCVabZl
 35aWUOoo5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABOZYsDIsDard85XlXzWLPcw
 lUAfj4o9t26/ynl0YIVA4RvpOSX+6xkZDk35z768n2H2d0Nzg1lyaTxrxLim/U5OklzLc/7tVuF
 ARgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: gun4qn66d5jumkdqjtygex98m4iq7ruj
X-Rspamd-Queue-Id: 76C702000A
X-HE-Tag: 1797443537-759794
X-HE-Meta: U2FsdGVkX18Ceu0jUqWcbACLgjoZnFrC8YIw9ubYjGD2O9gpNC7cMOaNjYkCQkBBD9onvcq5Z0QnQ3HAwe0xEBr321ntw2b00aWpD1lFIW2G4hAE0/VxbJkEQnhDvU3MQwST1w3rAWJQNRUsTs0CGz9cV7Duy1bvB2WZq8+qmznP7usica2WAoYyAxTLVt1o3Jj0A0h7wrGA4pnvLB0qTrkbAp/N4xi1oKYqkfWI3ewXxKYuYmh9K9xTWG9mw5BGKgeXK3A1Em+aaoTivkfmxeGGu3lW7jrjhfwfpro5LojWLseGNgKr+Bgt+EpM4I3wS99dkJLhnHkXRzgIZrGXMd0FDdcnz+yvdSr9a7Mot9RcyuyhnMMhjX+8DShnNEaz2jl6V0v9DSt1jR+FGSyj5x8x45CMO1SvPfw+yAWpsfJ+swWJ2F75O6YQW+Y64r02eNRRsdLpLg1II1XYo2ntcZPGR+hHg14HGRfeGFDhJHmWIJzKJ9o1LSHYe4bnwKREd0Cprh+8v3m9H+ll2RQZ3rjK5XpTwS44gTnIStNSH5JaEw1VLwVHYczYtRRFoiDGg2lkzbnXxLeKs6KmMq0HiECf/sIgSu5wz5lf4e/rjMDEEK1bG34em7adkgasvg2KP0oYnt6II3xBqQvc0MgKQEYFaM2ScBx2uhXVsdco3TI5yEJEmm7v4g2j5p3dQmnCgSPOpgl4YHxy1CeNynFh/Ubr5fFXt42Qb82ITnZT9lmbpoEi2W/VfgbW35cGupNcg7Nct6ZZv3OZHtOtGYyiziicLNA38NXEGfMbt3UckZ+b2GO1zemsfFf0E8RlpkCDPOCSNmRIEMN3g3t0NE/1ulAG2rpRvEGdLVfvNhiuB3ZhzpezY2ai3nLyhinkWqw6Ikv2Wb8dJTvwQAj0aKU8s4U7RTb4XBTb0LD1fkRm5NiLjXTnT12q0mR9X9m44U9HxjO4TWxXDXSweLBqM+9
 GADLskx/
 heOLZ93rDighbXykvDZFMbB5eaCNr0lR3UbQBatfPhb0B/F/RJe7dzrIoFehLNRQzcfa4ZvUxdFJxgDTs0cxEG/vN0irXEhsbqec2a5S/pNQQCnlyh9nbiH4xq0Ktick0k2jeiaYJVb9sa6slJ59w+LWMhfWM9+D+J5aa+aot/kyTTo1Ji3/7NwNwcDPTSlCGhLr+kp0V7le5QP9xlZCrItPQLNOE/YjCfoy47pEz6eEnLMcsv9h6Q/xB6+3dMenfruHd4zF6cIJo1rOGs0OiXcLQ3mVdUuzpqW+Y16qP5kPlVsT00pvjH2H2393KVASMlJMIZN1bY2x1BgSxpE2S5iw8COm8ZKlk2t/S5PewjVHJWB3O+3PGw4pbTf11mZ12Nril8jLxKrCEK+eZ0caYrgNOYE03FPwkyOI/mnrgi6JUwUpESC2nKQGwOHvhSZwnF1bQ8rq3FHBqJUPsVq1d/F+LOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The usual deal - some more fixes found by our algorithmic overlords,
filtered and beat into shape for your viewing pleasure.

I filtered 11 patches down to 4 (!), and we're left with:

* mlock (~medium priority) - per-CPU mlock batching could race in such
  a way that folios are left mlock()'d even after being munlock()'d.

* mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
  ever munlocks, leaving the Mlocked count too high.

* madvise (low priority) - don't hold zapped pages while waiting for
  uffd.

* madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.

None really need to be prioritised for 7.4, can send all for the 7.5 merge
window.

Please take a look and make sure it all makes sense. Thanks!

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags (thanks everyone!)
* Fix lruvec slowdown in 1/4, as per Andrew.
* Fix folio undercount issue by draining local batch before second mlock of
  a folio in 1/4, as per Andrew.
* Skip ZONE_DEVICE folios in munlock_vma_folio() too in 2/4, as per
  Gregory.
* Tweaked mlock_may_batch() code for clarity.
* Don't let a direct mlock which set PG_mlocked add to a non-zero
  mlock_count in 1/4, as per Sashiko.
* Benchmarked 1/4 with 64 processes mlocking the same memfd - now ~2x
  faster than without the series.
* Tested 1/4 with lockdep, CONFIG_DEBUG_VM and CONFIG_DEBUG_LIST enabled.

v1:
https://lore.kernel.org/r/20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org

---
Chris Mason (2):
      mm/mlock: don't mlock ZONE_DEVICE folios
      mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal

Lorenzo Stoakes (ARM) (2):
      mm/mlock: cap mlock_count at 1 for batched mlocks
      mm/madvise: don't hold zapped pages over a uffd wait

 Documentation/mm/unevictable-lru.rst |  5 ++-
 mm/internal.h                        |  6 ++-
 mm/madvise.c                         |  7 ++++
 mm/mlock.c                           | 81 ++++++++++++++++++++++++++++--------
 4 files changed, 78 insertions(+), 21 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-some-more-ai-fixes-5e88f8269510

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


