Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C32A606A69C
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 00:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aEMKbVcm
Received: by kanga.kvack.org (Postfix)
	id BF32D6B09C0; Thu, 10 Dec 2026 19:20:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA3F86B09C1; Thu, 10 Dec 2026 19:20:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A92AD6B09C2; Thu, 10 Dec 2026 19:20:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 71F126B09C0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:20:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A1E381A0864
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:35 +0000 (UTC)
X-FDA: 85529796030.01.D804810
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf20.hostedemail.com (Postfix) with ESMTP id D755E1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=aEMKbVcm;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.216.49 as permitted sender) smtp.mailfrom=jeffxu@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796948434;
	b=0EOjSZyik7rtmwiU59R/shKbL+9n7gn6J7X0+3sroJJqkGOfn9ksCbag51gnz3yTacUUVk
	aszvJ6xH3hXD6/LqVzB/aGq9D9asNKafnpIvigPWgbSJkrRgb0bzpAQ4Oj5vm/QvHjk9ia
	15nq50KC0QL+dnAWwBaqudmagZa7Yks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796948434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
	b=BtXWZ6dhDEBHwwI2v2n90t9V4GDzBYrIqTR78hOVwI3A7ODj3gk9MfRo089UUG3Nr9MU5L
	qiQ6l4989jmxP17R+0HeObTGdTHdaD+czPf4Wbthb/C9J7SNAJ7FE5Z3Z0Dll//A8eUnzX
	qrhVPvLnx0rJPX4FBmnxctDaj9CQKIE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=aEMKbVcm;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.216.49 as permitted sender) smtp.mailfrom=jeffxu@chromium.org
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b47c8930efso24826a91.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948433; x=1797553233; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=aEMKbVcmKOnIdgyTsbMK00KN2Dra/HQT5//SKMT9FF8kfYCjs5765Uqz/v7OwTi+J4
         yv+EVUEhiYZ32i0f0mFJtTtxhTNgoY8e2a3ryD1QyjfX/BCnKHTr997qGjJeycwLxqfK
         cwJBE+ADoydU/tBB89HwLg1UDndWsSLXJWfZQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948433; x=1797553233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=JgzrZ4WXrkbtQRTEspIHJ/ZMQJo7B9FW+3ISr7GE9YmL2t6OcN3Wqwnjt4/C1+7MI5
         gC7RCbgqY8pmsrNeViwXtzHYBp+j6m8E1FzZuh/T9IMGlKSkK7TbY90EUlTnAA2AFrCt
         VwenRugFUy6iIji/pZ3xZZZkRghhEebjR4RA9sUOb1a7+rRqCE++55RKQ4RRHYsVBKH4
         s2eyUakSBmG2VM8Es9IAfyXCeZjQLm6xzeJvDO1DfeHQpMxcuXOwzNQNqeMxNxtTevwy
         qmwZIcWzkTlnQa1jBf30H9BtsDOqWP0XRUiqCCuXNv+T1SM+uuPW345h7v+O2gHBtd2J
         7FYg==
X-Forwarded-Encrypted: i=1; AL+hErF1YbdGAYhyk22DS+aZeMMaAgsBNRA48bmkvcnPT7WT44lZzQrFT1aJbA/Q7HshbFSWxwy2x/wutQ==@kvack.org
X-Gm-Message-State: AB4q+uH5j1LU5PtRHfcW92alyMu6I0khmN0Q8wjRD2IPrwidFvqUZMe2
	7PTn2gNRoXYTxsVFlUyemUMp+jh8QzzUhrRgL5cdkJY8jRK0BvkIbZW/263ob6WTEQ==
X-Gm-Gg: AZFdTZcYhCf81Nj2f5m12eSrl6ZE7w6vFSG6dRdxy+pZ4VKEIkcIJ3cwCHsvwkKFvWV
	qTymWJTgvomBdHgfX607uyASFjq5IEfY+GiXlmCbQLeG6NoGJk7OQBTUlUNNEuBwibJxWC8ggeu
	ELT3l0tgljLfpQMqvyusOQViHMikcQ3n0OXO0yAjfaN64L/lBEGc5d2Bfw/ojo1BhRvn4xKZzzH
	JYlyM9burodf5UHJb37n53OfYAPCfMIK/9oYpaLURAFSfSEqEx4Dx6XhcRA3hj842FdYZdL2oCt
	cLslaUVKmajGcjf1CB4ywQOmDjAWA1J74R70TAZLuI608RXjEbDTXyqOc/5K2KXMV0I/2a7r3i6
	Td88aPxAhlPcvXUA1eZb7a+NofgmAhJ6BSl4wDs0gCkN26tMfn13tcrUY259HeLCb07thEAe9MP
	81Nfp30pKwGFg7XwYTy3rC48VXEk3Oqv7ylk5SlEvQzLkWEv3OajB+89eMudQH2xJuHGbmCOj2e
	nioFga4WHYMIVBeqag3QztmDet1ZPf/wTG5jz4bV2DQYL0nou6XLXuJza/BVjT5EWdGfvxXeYQQ
	O0onvlti8/jqcGiHx14KrxHrXDL3W65l3Yp4eVmLeJDfFkPkAod7frXfbOGgp8Qr3VihVg==
X-Received: by 2002:a17:90a:c2ce:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8bd529243mr680206a91.2.1796948432614;
        Thu, 10 Dec 2026 16:20:32 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm356398a91.0.2026.12.10.16.20.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:31 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:25 -0800
Message-ID: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: xkpuw7dehg4trcyq5x4po1ojhsrms9fd
X-Rspamd-Queue-Id: D755E1C0004
X-HE-Tag: 1796948433-416003
X-HE-Meta: U2FsdGVkX1+tP5M5d4RP53YUCutfrQJBzZ0fhmK56D4xH7BRc3f8tnx0ousKhMPLUX2RtBP79mFnkHkIomyuArIbJwZSaxiqcRpH1+UK2y4WCtb/S/F04gu4E2x/kTvTuD95XamhXTaB7qYpGERGck8JPHvGg4lPGxasroYWdChJ/GpJiPML0WEoggUEF9aleyPlUVta8IEiDDzXMEFrKPDYDINd7NnO3EuVZO5WdW9R7b7HPb209pfIFkSxum0dsL/auG0GS33p2xz5V9KbybWq8Tkg+/cCuSN+R/P6D0Y2gQ5weZXnoCtKdkL0/Ew8WxT51lf1Nj6JPtdTggUn+yp5TGxn44R2PuwyNVuSimHWWy3CAhhDzHivztAVo0aOUPRd8HaiXk6PhT6w0ar7vA6/6IbOyI1PngoCRoVSuLVdaHWJqgiEPoGAtbx/IXsQ1sd7qr0if3/23GCkz4w10fxTbimSq9qqQPoj3pE9ciNASseBVi0s6zpZsOL6FHKKj586viWJYYxfGryIChPZIomMLu7fYq7c2OePgTsVCT20OssfZQO8Fb6PBYzr1QG/Bpv/Fsbt7EhiBxF9A0jOdV4Awz3mgdbTuqZySVUqkIyNbNxuRTK3RKSuXLCoLe15/PpzOJUWhFqsEeMOwqH6NsIYzDmSNcEp5EhApDohyDnZfDATkqMiJXgf6DHBU0x3OPBExlKLnTWxXCB9EQ1FzyUUyAhzTSl02KwSOmr6M4Xp/htOm5xOE13WfRpGZZMX2ihV5JNGtvIhW1zaqAK4sFNacLke63K0E0twmndN6zhVbsitiV/USdZ+fG1YmANut4THuaD3QOPMoKi6u0H0IokXWgztjWyKVnboIf3fdnVPgz9UGc5nK9ont0xiktt81WgFP7/iqNTATT7LMSau1yQ0BVMJMmEqScYDQpIEkWp63CW9gqdH5ptuQw3sGZoTYLvFlc3NCp0xA7YVeJz
 OeuZ1cQz
 aI2pCe7QUnuqtd0ExvytnBOsIsctE3MAdqvZxtu5gMmiEtd/yMYY2PnLthIvCCsaONJNm70sWPSfSsfn0zIWiHrO5/vhl3/t9jEsvbKRATl9lOkdLPSxf4uDHp7uWPzl0YyBom1gMjdFT5snl+yVePS84wnHqi6bO0DEw1T2//UdoxGhKyaoNoDq9sat8DV2DPe9D5b4dOQ4dRro55FRf5LbQfjd+iVqAR+Zru9sDyH7s+6+6HpF2TkmMS2gjAVPZHy4Meigr2deexofhWexmKTm27PFlI8tvsXdpopbgDvfjj60c39hoTFwYq4Vip6UsLAdSm8Py48hpbhsDiAT95phRLsztWuhsiYgtNaO6QcKVE21THQFJkVdGLf/3QyhnUaYjGeMgdY87WmyqucLLpW3bCdqlLK24+4kjCMxXxFKvso/udpY0SWwRVmn0LmYeQntGLr8AnKj2zou5DaG7MuQwUQ6lD7PXGH5Laau8fTBbN6aikblJuaf11JNfRpCwLDpKsjVvHbuRx/o0P/oi2Uax8zeDGiM110v2GOWYxrXC3Xbe3Y+7VuW/xpi81qbOERq4sMOXZHIyoWjM4PrZgkycSkWL7sWYJXzVBOkhCh7gI9uMDexg9jazZK747dqVnSPdF/2Zqm0ww0SZY27b86SHdTAkifdPVZ9qoqBh4coLweY/QUGNPJCNBqfrpGAlTy1+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series moves __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to
GFP_HIGHUSER (patch 1) and adds a KUnit test for it (patch 2).

Under CONFIG_KASAN_HW_TAGS, pages that userspace can map with PROT_MTE
must not carry an in-kernel KASAN tag. Moving __GFP_SKIP_KASAN to
GFP_HIGHUSER fixes PROT_MTE tag-mismatch false positives on non-movable
HugeTLB pages and GFP_HIGHUSER shmem mappings (such as
drm_gem_shmem_helper / panthor [1, 2]; the general swap-in readahead
issue for other gfp masks remains separate). It also avoids per-granule
tagging on large non-movable buffers like DMA-BUF and GPU/DRM memory.

Changes since v2 [4]:
- Patch 1 (David Hildenbrand, Andrey Ryabinin):
  - Added a comment above GFP_HIGHUSER covering the PROT_MTE requirement
    and the HW_TAGS security impact.
  - Reframed the commit message around the PROT_MTE false positive fix
    while keeping the DMA-BUF/OpenGL performance numbers.
  - Added Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support") and
    Cc: stable@vger.kernel.org.
  - Kept Ryan Roberts's Reviewed-by tag (no code change since v2).
- Patch 2 (David Hildenbrand):
  - Made order "const unsigned int order = 2;" with a brief comment,
    changed "1UL << order" to "1 << order", and put KUNIT_EXPECT_EQ() on
    one line.
  - Removed the redundant hardware match-all check (already covered by
    match_all_ptr_tag()) and the now-unused local ptr variable.
  - Added a comment noting that non-MTE hardware and kasan=off already
    abort in kasan_suite_init().
  - Dropped Ryan Roberts's Reviewed-by tag since the test body changed.
- Rebased onto mm-unstable (bdfd83064546).

Changes since v1 [3]:
- Dropped GFP_HIGHUSER_KASAN, caller conversions, and the extra KUnit
  test (2 patches instead of 7) (David Hildenbrand, Tomasz Figa).
- Tightened patch 1's commit message and moved AI tooling disclosure to
  the cover letter (Lorenzo Stoakes).

Testing (QEMU virt,mte=on; KUnit tests were not run on real hardware):
- arm64 CONFIG_KASAN_HW_TAGS: page_alloc_skip_kasan passed 9/9 across
  kasan.mode=sync, async, and asymm; failed 3/3 as expected with patch 1
  reverted (next test still passed).
- arm64 CONFIG_KASAN_HW_TAGS with mte=off and kasan=off:
  kasan_suite_init() aborted before running any test case.
- W=1 builds passed with 0 warnings across arm64 (HW_TAGS, generic,
  SW_TAGS, no KASAN) and x86_64 (generic, no KASAN).

Tooling: an AI coding assistant was used under the author's direction to
audit GFP_HIGHUSER callers, draft the KUnit test helper and changelog
revisions, and run the QEMU/KUnit build and test matrix.

Link: https://lore.kernel.org/r/20260519-panthor-kasan-v2-1-b7384458f076@gmail.com/ [1]
Link: https://lore.kernel.org/r/20260521105148.5497c281@fedora/ [2]
Link: https://lore.kernel.org/all/20261116230627.3537051-1-jeffxu@chromium.org/ [3]
Link: https://lore.kernel.org/all/20261123033111.2349160-1-jeffxu@chromium.org/ [4]

Jeff Xu (2):
  mm: kasan: skip KASAN for GFP_HIGHUSER
  mm/kasan/kunit: add page_alloc_skip_kasan test

 include/linux/gfp_types.h | 19 +++++++++++++++++--
 mm/kasan/kasan_test_c.c   | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 2 deletions(-)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.750.gf70dc682cf-goog

