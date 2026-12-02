Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17E9F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FwXSe0uZ
Received: by kanga.kvack.org (Postfix)
	id 3C2F56B061A; Tue,  1 Dec 2026 23:39:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3744F6B0622; Tue,  1 Dec 2026 23:39:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 289996B0624; Tue,  1 Dec 2026 23:39:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 01E736B061A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:39:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8F4A0A53C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:39:17 +0000 (UTC)
X-FDA: 85497788754.25.66C6342
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf04.hostedemail.com (Postfix) with ESMTP id E4A9640004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:39:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FwXSe0uZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 38qAPawoKCNE61A4xBz41A3BB381.zB985AHK-997Ixz7.BE3@flex--jenhaochen.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=38qAPawoKCNE61A4xBz41A3BB381.zB985AHK-997Ixz7.BE3@flex--jenhaochen.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796186356;
	b=w0H0V9M4Sg2qns79cyAv/ruqXN03mMLkMhetfKpME4UUMoS8DzIK50f7mBgYY2fAeww0+o
	PzSWf9ZDR3dpNrIwF6j8MuA96OoA00gugECuybuyV4nt3xbEcqnP0xBB7olbtumODhc/zA
	Uzlc48yGHNMLHX+eCNbgl8CWACrL0/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=v+T0ef4fuXdeqemycZx5zjZd8lddu0p1gqFp3glWggY=;
	b=liu8uCybfIEeKoJ4qRNJOeuEi/HoG0TrAj3Ez59IG15xeMrHq3Xrgfck/PbIkYuLD6wJO4
	6gPSOmGjl730w4J/DfkcbeT3owaguRAdvyinq7hMrgnyhz1O6QOEEQr91eyxAjAdX4/vFa
	HU4+IkjdUL72793gZxr7Vvglw81px7Q=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FwXSe0uZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 38qAPawoKCNE61A4xBz41A3BB381.zB985AHK-997Ixz7.BE3@flex--jenhaochen.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=38qAPawoKCNE61A4xBz41A3BB381.zB985AHK-997Ixz7.BE3@flex--jenhaochen.bounces.google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8931aeeaso6028951a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186355; x=1796791155; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+T0ef4fuXdeqemycZx5zjZd8lddu0p1gqFp3glWggY=;
        b=FwXSe0uZrbtJ5RKVDhyDjZCuDn5Zrkoxg3PK1gZ0zwTL1PLyeq3flCHfb5wZceuxC1
         J3ITKnMGBtnN/0ats5BswayMq11l0fLLpHOeoktbtqVSo1vEowvSpLWYE3adk/e2J5GR
         Mf2ECmN0JfRV0/PL2aUm5j7xCqplOspjp9xpxdpQMCXW8+bnhAOpB48rDGFrbGGIqxT6
         e1PXRNGzbEbh6kuSWY2h3RKkU/aOfaxf7dClWBQiG66wEGaSLgy0lEr4En/RJknBcaVG
         PwLuQCJmP3yFaJqUpsxFn+/sjLWkQJ3deyWXdnvBVrdcNInTUORq3ohxpXP3l0OShh2p
         n+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186355; x=1796791155;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+T0ef4fuXdeqemycZx5zjZd8lddu0p1gqFp3glWggY=;
        b=WVd9DEqEuKR5k8tTBuURngFSSTEa7fKceZliRawAFS9ovDHVvgY5ATUsv9s5vbZ6lS
         cEFb9FlZZVvaKHJIkCp5vhrFkRgABBdxiyFPGwoP5wk+QCZLhXIdFOcy3TsgR7tv2o2d
         pI8Y222QjK3zzqtRt96oAwYaZ5dYAaE1EXsNHdbe863phcDqGGs+ZoNzOEbxx50x9L5c
         DaGO/8I426+UfARabRbG/aJvz2X+UIG8madT9n/KfPKdyDecGsLQXUlhWmidyap5RNdB
         4tA9SsIBbOJjBcTPn93siFFM3FkIEoJuhclAo4D6+UUfFXL+vhCaTBGW/5EG9bH0tFSX
         UkVg==
X-Gm-Message-State: APuU4Z/mJg+qjZ2ITxxhRTEQwx7NYlwP+Lkmvvnr/XBgQk96LMQLhGwk
	fVjpar7yzrMQgB1d15jIEiragAxmL6UmD0xwo+72qncVnJgBcSGX1MgTXCWIZRV47RnZ3O9zsAj
	pCvJ71ZMF+1F8GQw7l+07bg==
X-Received: from pgbq38.prod.google.com ([2002:a63:5c26:0:b0:cd6:23e7:ad7a])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:a708:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-4014d45ee7emr34267193637.37.1796186354411;
 Tue, 01 Dec 2026 20:39:14 -0800 (PST)
Date: Wed,  2 Dec 2026 04:39:09 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202043911.2556266-1-jenhaochen@google.com>
Subject: [PATCH v2 0/2] mm/zsmalloc: optimize zs_store() fast path
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Brian Geffon <bgeffon@google.com>, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E4A9640004
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 1ogydamyj8d8z7h5np6jyihicn449te5
X-HE-Tag: 1796186355-751794
X-HE-Meta: U2FsdGVkX193aI6DYYtxlnQa+hSB4LuDJh8hBAvZmctuTSpp7jIxFk/eSrpXQYoEzsbN4ybKx0wivkNI5hwcGsuI44YgprknO4esDttoiN6ykZfy6P33vKsU+CAaPlwiQblJfow/jeD8FnuqDolz6l+Lp7TGa4giCaqZBXncdLEnYgVuJPyx0sqUGxtczRRjBZ5gQxPm2StWCuEhiAobH9nvP3AAkfIFiuyj0YASqDfNWV3ut05zfMgxxOK5hBrIVSzssSJ3GZuG9/Y0jrd/KBk1SrpDy/vKcCyVeTKajYHJ8NKs1lfb9XOeFiWmi+nOcXjaHlQYKcEBQWLV6Am9En20kW43tVK55W0w45Eu7QUtQSs3hutRyQC6MFeudo2GXWZliAXNChpyOcJNsFcB7XkGXlOVc+7xo2IWjPWOcZMfIzr65/RvQ/z9WuV3llG1eD0hLHdQ8sdGYCuT9jtwloqNgddnVkC6+iL+QA6ZFmldlYIiYJD7kOcwRWrxkciNsKEI/0vmm6AVuQMuDjp/2KSDCTnRRL5GsrgqbI1ELTr2VB+sriDWvT9Oa11LUsBltL8XoDPcCS9yuzHJaQsn+1323BPddpsLIYc9/H6nbJuQ16844DjQtsrbveG2ji/fY0vk02VlKJMb8ePDsUTrPxExzx28ODwBNcQRtZsL/Rjntf6QhtI2dR8bXJ0/IcaEQkE3JpEiXSjVS326/dHV0Z9HOuUSX7MmDEUdDO/X2zhPWuNqe8xhT+j985hZ91Ul0/U1Ay4z0lM/oDmGhgR/hamztYvnhUcD0gOyG1g+pw4ARFONStcz1CjODZwhqQXsNdkZDN+p9HoEoJYb79c50plf1t0UwW7Bn2jYRLVsXvg83RjoiMwZDjGWxWUO7zEeujmoZGyej6MjhN9D/ntbmfzyrGpEU92Lq7bB44jn/p0BmpzI5x5OPj37lX/+LJzAvRM1yQ7vUStKdXzxzIU
 RInjlS/c
 aFR8vrud2DcBXw123rsGOv+TH49UCL+kl1o0axzZ1KyME3nOHVbLaEVreQCN/87A0qjJzmbCRjmwgiuumk2MsnuIWbzYEuIfzOIpI3h3CpEZ1XJxzi30Spkj4Y29jkU6q6ZVGybM67Y1OMHYkD1ekiYhjJXxr1Wazjdx3upPl3prkuU/yQElVgcILVqOaONub7vH9bjvBt/koeS8Rq4okPjrEnZ0hVjpUJhUA5S3GDXlCCpE7qLcYry90/nmzBikDK00S1UMwa1mlLjOa7JFY/0BOw+72DctvcYhLLK/GzYc/Nflhl2F/eEAgeLvhG2R6Z43EhDlRAMOPJ0g5pf4VCZIDQmW7fPWNwuEBMTOx9YFyV+OB2ZHqWG0vhSD2UnNtGfm+I6YLmL7oa4rsFrstoidqw0mEsCBv7XkC3NTKYUWjR1Cr5aSnKn1LY0B/VYpyG6plwRnRduBZaB5sjkB1hCD/Q88gAyAhmPUBGjgPQb+e3C1SiufX9p7iZHZQNhXu2sx2W2Nzfp9DhP+Iyrq+TiN+ZW1dpzb35hCYrJI2HAhRjtasxO9+2hnONyMAfnIQ9q4b9eZmHYs8YUmph1H0SRndrSK4LZbxKBZcbSttW40Adw8EEr58LzXR0cRL9567VphIniIoswsTsC2HPEJ9QS0/aFBQn88dNbyI2K60jN//lcr0tggQlfhacJvVFyH7+Mp+v8QqiwJbl01BCZXF1IPTFXi193RIX9oUUHbFEp9hRXMZGAppdyni19+vM/NSC0VRY1M7rU7VpTJ4A+6xi5nGiNsQK/xLLPLFgnkoQjBsRGFIEH+cTgdnT73Szgeb265lavzruxaHfgoniswR09XmxjNQBy9JDLUXNNdDhRmnNLb2d2Xsj0rsng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series optimizes the zs_store() fast path on top of the
stabilized zsmalloc changes in mm-new / next-20261201 (mm tree commit
5973b750e388):

1. Outline zs_store()'s new-zspage allocation path into a 6-arg noinline
   zs_store_slow(), matching free_page_chain().  This keeps alloc_zspage()
   and its zpdescs[] array off the fast path, enables sibling tail calls
   on x86_64, and shrinks zs_store() by 19-73%.

2. Pass size_class and a payload struct obj_loc directly from obj_malloc()
   to obj_write() and mark both __always_inline, eliminating the
   location_to_obj() -> obj_to_location() / class->size * obj_idx /
   ZsHugePage() round-trip and two out-of-line calls per store.

Cumulative results (base -> patch 2; 4K pages, chain size 8):
- arm64  Clang 22 -O2:  -5.2% insns/pair, net .text +858 B
- arm64  Clang 22 AFDO: -6.4% insns/pair, zs_store -56%, net .text +930 B
- x86_64 Clang 22 -O2:  -5.9% insns/pair, -6.0% pair / -7.3% zs_store()
  cycles, -5.0% pool growth, net .text +430 B
- x86_64 Clang 22 AFDO: -6.9% insns/pair, -4.7% pair / -6.9% zs_store()
  cycles, -4.3% pool growth, zs_store -45%, net .text +446 B
- x86_64 GCC 15   -O2:  -4.1% insns/pair, zs_store() cycles neutral,
  -3.1% pool growth, zs_store -56%, net .text +372 B

Verified byte-for-byte read-back via zs_obj_read_sg_begin()/end() across
1,024 regular objects (384..3136 B, including page-spanning slots) plus
4096 B huge objects, and clean builds across default, CONFIG_COMPACTION=n,
and CONFIG_DEBUG_VM=y.

Changes in v2:
- Rebased onto next-20261201 (Sergey's object alloc API redesign and
  Wenchao's ZS_OBJ_CLASS_BITS lockless zs_free()).
- Split into 2 patches separating slow-path outlining from the payload
  location handoff and inlining.
- Outlined the full slow path into a 6-arg noinline zs_store_slow()
  instead of only marking alloc_zspage() noinline.
- Passed size_class and struct obj_loc directly to obj_write() instead of
  relying on compiler CSE across lock calls.
- Dropped __always_inline on obj_free(): on next-20261201, Clang 22
  already inlines obj_free(), while forcing it inline on GCC 15 spills
  handle across _raw_spin_lock and regresses zs_free() (~+5 cycles).
- Added bloat-o-meter / net .text deltas and cold pool growth numbers.
- Link to v1: https://lore.kernel.org/r/20261030121700.260975-1-jenhaochen@google.com

Jenhao Chen (2):
  mm/zsmalloc: outline slow path in zs_store()
  mm/zsmalloc: pass payload location to obj_write()

 mm/zsmalloc.c | 126 ++++++++++++++++++++++++++++++--------------------
 1 file changed, 77 insertions(+), 49 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


