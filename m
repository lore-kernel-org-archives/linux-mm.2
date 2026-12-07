Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29689606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUehFYm8
Received: by kanga.kvack.org (Postfix)
	id F08E66B05B2; Mon,  7 Dec 2026 15:13:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB9206B05BF; Mon,  7 Dec 2026 15:13:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCF8D6B05C0; Mon,  7 Dec 2026 15:13:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B4A9D6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:13:58 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F255B40B04
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:13:57 +0000 (UTC)
X-FDA: 85518288114.15.6073D3B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 29C48A0011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:13:56 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUehFYm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674436;
	b=NYRhvaJ/Av679eBIV2s48ypfN2jhiZEVGuNrvBuAn3gNgAbjqD1KKi3SJLMA/RNp1cx3h0
	EkU2zceq60JbRxRjDcMeZSRsDHTWqOy9KlsMSeUhLbhhR6zK4tZ0psqaMdQAFkpn5FdWkn
	VvcJPcFv/UrtG0Icx20+ewcZeHvBgrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=IEBUcXm8FbtU67zWqXhHuyQGxgEizBqNREdK9l8eIIE=;
	b=8qnH6b5O7nUqLLs4I9Wcu6gSUZA2VJo0E3CM1Xk63AxzgC7KT0+RR+9SJdmS7T6mOilCKV
	gpHTSYKOEkTyR13Gx9tgwj2B0sP5h3cLYc1C/W3DMEsZNM6ABVFTiSg9Y75ZxN17jh229g
	/CK/LXhqGXhYhyJPNA5SKHBab9IVQEU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUehFYm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6AD062040;
	Mon,  7 Dec 2026 20:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21F31F00936;
	Mon,  7 Dec 2026 20:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674434;
	bh=IEBUcXm8FbtU67zWqXhHuyQGxgEizBqNREdK9l8eIIE=;
	h=From:Subject:Date:To:Cc;
	b=XUehFYm8GX24qYYB0LOD9dChlw0DvkjRYcz0nYHHjPIzb43U5vZQd29KuAfqJHlb2
	 p9KKQ11NwvcSwddqamm5/isXqvLmwhyvdd+2iF6KPGcV7HZiSwLVKGC3SV/gOlQQvD
	 al12taCsaaHfYaldbkhG7iX64cHVUeA3RcwuU/DnBUm/wQra3W7YHdUahD0dDEsFlF
	 92IUIzaV8oIxUrAgbAGy9brzNt3bdq+SwTmTMiDzuAom3x4gomC43B/tNlvF8bTPXe
	 YAEWSD68Hbu+BaoesgyicMwA3a70KUxut29HAJMSPuE8zZ8L3Jm9kZ0vsw/tBCuaj6
	 VYnO3OKbyExFg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/2] mm/vma: ensure VMA flag operations are constant-folded
Date: Mon, 07 Dec 2026 20:13:32 +0000
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwAwK+EnA3UglvpVxYPNSY14FZpQQTx7
 8LOA+bGJtWkYYQbq5zWbC8Yoe8AeU0lC9mCEdA7/+m9C6R2UWam85dIt5Qb6b4tVjINHFjG2YV
 BFTvAo4ra9b+/0/O85iHGQWsAAAA=
X-Change-ID: 20261207-fix-gcc-vma-flags-folding-5c7ce8b075ff
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
 llvm@lists.linux.dev, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3079; i=ljs@kernel.org;
 h=from:subject:message-id; bh=s7SoaQPgIErPx1Gw5cd/0s860CVHR7W+b/k8UANbAHQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFheu2JXfP2Pdhbs/mZ4xzn2++N7M7PkDY9te1y8f2z
 ViwcOt8lY5SFgYxLgZZMUWW51/E9weJhM3rvODvBjOHlQlkCAMXpwBMpCeVkWGm0eL3cSKhT/ui
 A0Nb+5fNFNwUzfSheiH/loYa4UsTdjIwMpxS/pBW3TZ1v1+ev0LWYeYrqz0y2Qq5Sv5vuX5v3eU
 7GawA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dbykzjg4mz3f7fgkedfxo4zo6ogh8i1q
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 29C48A0011
X-HE-Tag: 1796674436-972335
X-HE-Meta: U2FsdGVkX19K3yP6xFl2P82eVn0i3Iw0dQsX7scN2bmDO3V2vSW/PCGQruBOMKs0myeGrqvKzVVjDuMAn9/ptrXMn5xEYaXNU3koG+5rRkU9kowQK+GlIuA8OF2FfVy5e4ichR5h+kczWF3zsw3nMP/JCaQPenlkQTssXbdvOllwhRSIu/LFWV0O1T2t/xxzvgTQYYdUsxXHEmlysELwu3YAahpeaZfCDsPKre4WLqWyLO8LXse5HsJapVsKKCmnkUjvSgpsM8CjC2hZzXpRG8mdptEoppvO/wbfAAzPJhPFX0TLqCSTdSxmwFkyBRfdmE6xgLUDM+mbbxf70vScT3FdHe7Sr9hg7hnvHAfUHOM+w9VU/iUGTGihNWNLqXiWF4yX+DtffEqSctrigC75/BC0iMCQpbk4ERBd9INtaw6BlUSfX3xeHmtIuexigSbD/lesQlUwlsdqkcekZ4b+jlTy3rkwRmd4faN3luf2XZ5VGxDvL1I20TkXaEIu2WcRNV8f3VZvY3VWXt9VYRrW2TDzYpGt62qF7ZunCBe95cNCckgxIwo/67ok0qAOnZjWjZDaijkAIXJ5jgMjut+l6cE+8RNeWkUi7XjIODY+CYoXy/2N1oVHWRjsods/Od4SYoB8VoZtYs5mTb2TJSkCnFJx9FojlSDDRvFoap4E2QEBYHCZHnPs6PohgIi16XmVJv611cZsatKV33jcVVEXNEULuugZTvbCbc8eGAcD26yOGNF1TjoZLeZz3Z9TsTmXKtscPY6R7NOoptGbslliMzrpf3ItC6NvjXozHuvRdfXWflYzs6Ln0H16KyfIFDX6qrj/yp/FqxRYLLLZs/U9uyo6S3YNHTOUGvHJLqjmauaV/AZp6XnTA1FVGCAfPIOYIo0n7xW6Zs+j9JQMqJOc/50f84KCht3SC6Bq+6M8PPsEZUn7lxQcBPyxxzEHMOmO5kdAQg0bdLi/asTI4uk
 Y9wqWSg5
 aIDiO4oocK7TLSynfIelc1RhoDODs5OmtfB4S2LBb2OIqfmhabJYxQDRpj3fQmPWQ/W6b+hKUkmC59GmUdSkTi4mf9JupSHOw2AnY9FNbXwq7yKqUijJ5bUckCn4Uh1j2OKGSGOdfqGQ9vttL1UuYGUHDdnb0FOMRQEFJSRJ4vnd8t2jrfSN1JyBSSd5ZqeBLlx8f6Gilin0zMXYKyLqsdHKSMTFlyIAe04TYANrTw1YjP7hWMgGY3cu42/QwFU1LG5HQ0ZYPeVB2V/jQs0mYVw354KMnS2l1BzBsO4+XdlAJ444mGHDA+9NVK5rsdbZMUech64yLmT7feJMu4ED+fMnjprwJOi6Y46WiUqslxtJEmc6meU2w7C13a7s56k2KnFsKpT+lh08amqm2IbtW++AzPM80nKojnek59MTBux2VxlHfjCT242kq8gb/kWhe5qKLwTvZhJ/pBoYLedi7n5/+/t62z4pinDGWyA9pF/Nm9UIripgZy3NDUrqDGxIL50Ajom6qc0Bk02FS/WWWZphWUZwKgWmOhjwGnYqbjZSjRhCxIWKNYLals6gU6xlv0rYh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vma_flags_t helpers are intended to generate the same code as the
vm_flags_t bitwise operations they replace, that is, operations on
compile-time constant flags should result in constants in the generated
code.

Andrii reported [0] that GCC does not do this for mk_vma_flags(), instead
constructing the flags on the stack at runtime. clang does the same in some
cases.

Patch 1 fixes this, and patch 2 does the same for every other VMA flag
helper found to have the same problem, also ensuring that they fold should
vma_flags_t ever grow beyond a single system word.

Patch 1 has a Fixes tag but intentionally no Cc: stable - the generated
code is larger and slower than intended but is correct, and there is no
measured user-visible impact, so this does not meet the bar for stable.

With the series applied:

            | Folds, 1 word | Folds, 2 words | Full build  |      | Boot +
            | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tests
============+===============+================+=============+======+========
x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    -
riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    -
loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    -

Y = folds / builds clean / tests pass with every compiler tested
    (GCC >= 11 and clang 23)
- = not tested
a = folds, but GCC 15.3 leaves a dead stack store in one case
b = folds only where inlined into the user
c = folds, but GCC 13.5 leaves an unused stack frame in some cases
d = build error in myri10ge only, which also occurs without this series
e = builds clean, but only nommu_virt_defconfig was built

See patch 2 for details of each.

An x86-64 defconfig vmlinux shrinks by around 5 KB with GCC 16.2 and 8 KB
with GCC 11.5, with clang and arm64 changing by less than 500 bytes.

[0]: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Lorenzo Stoakes (ARM) (2):
      mm/vma: fix mk_vma_flags() failing to constant-fold
      mm/vma: ensure constant-folding of VMA flag operations

 include/linux/mm.h                | 107 ++++++++++++++++++++++++++------------
 include/linux/mm_types.h          |  13 ++++-
 include/linux/userfaultfd_k.h     |  24 ++++-----
 mm/vma.h                          |   2 +-
 tools/testing/vma/include/dup.h   |  98 ++++++++++++++++++++++++----------
 tools/testing/vma/include/stubs.h |   3 ++
 6 files changed, 173 insertions(+), 74 deletions(-)
---
base-commit: f29bc496032191a1ba7a827124014d40ec2eb8bc
change-id: 20261207-fix-gcc-vma-flags-folding-5c7ce8b075ff

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


