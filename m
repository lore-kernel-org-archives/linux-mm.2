Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEB25606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it9GKTYD
Received: by kanga.kvack.org (Postfix)
	id DF8726B05BF; Mon,  7 Dec 2026 15:14:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCEF36B05C0; Mon,  7 Dec 2026 15:14:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C96A46B05C1; Mon,  7 Dec 2026 15:14:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A58176B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:14:01 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2DCA3C0AD0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:14:01 +0000 (UTC)
X-FDA: 85518288282.27.FBCF722
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4E7A4180010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:13:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=it9GKTYD;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674439;
	b=XL+wn8B3RtonAplj1203STIosGoCccBeeIasoo21fzeE1ediBY2sDgB+nKAJUJVHvtKeTm
	zefIdYU1iqJtwJ+naX1Y0wuyILXmKVX8xGZcAp40pCt97qMcg81XsPrBanJuVcbFXfv4y4
	dcLqk9GqCrjEci1kX+9cHP+r9F4Z+vQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qg+K8BIJI5U42QO3atU7Jp/pufA3CQ32S2VDpnsjC8A=;
	b=OXJu9OwKmzRtFeniP8ygzZ9GpmMA0G9dz+dX2sgSLxZfLUb4vGtgAno1l5ASXYoyg1dmao
	RThoeWik7HDe6zdogpNV5clVTvz/pvcEd8NiW6fmXlaWxESHht3ZsRT3sGLqrxllpTRhVu
	18ygNvCflBYzWlxbrfJXYEafcnvK00E=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=it9GKTYD;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEE2F62468;
	Mon,  7 Dec 2026 20:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5E41F00A04;
	Mon,  7 Dec 2026 20:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674438;
	bh=Qg+K8BIJI5U42QO3atU7Jp/pufA3CQ32S2VDpnsjC8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=it9GKTYD3lBPu9JbkNah9hLk/b5sdyq59UWrBj3LUVEj1myBEgObiouSlq91kMoRh
	 /FGLym6TnOasv1ijDhYC5qk18Q2DVTznU2X3G56f1do8yc7eiVQhU9UZo+mrjJpaQb
	 kVWf7W73PfJduVj1pl9vgthQj/J8PaC+np3zABeb+1T/NQvbihBLheBqMHTaCcYZ6b
	 tSDsuCa+oxOb8V5tOOg83hzrcKkmg2SzHiPmxeQhtZ2Q9+2QHUASm7+N9aVzQwyCT5
	 b5Q9voAkQilIELeV/+NduyzQkMHXjIamTKJCzjHFc17PlofrXcKl++1HcmquZku5bW
	 TFHo0NIUnucfA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:13:33 +0000
Subject: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4831; i=ljs@kernel.org;
 h=from:subject:message-id; bh=ZnNobEo5aV/7CcobmTcoKYwsCI/NsEeWKcCZ8Nq1X+E=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFheuMpxcZi3jKH3m5l2XRD1YjN3dGqX1xkRrm00JzS
 zkeXT3fUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIlUfWNkeN2xUuHBebv1LxVS
 J9yUCMpwS4i2+FMn/VK/6vChTz1WOxh+MS9rYDB12jDlea40j3ZG0G7Wa257tgYKR2+XC8rx6F3
 DCgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E7A4180010
X-Rspam-User:
X-Stat-Signature: wdptnirybkjaxukm1w5yfr7mjwy5fb4d
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796674439-748280
X-HE-Meta: U2FsdGVkX1+4J1FO7NKzW9AnDMCVmNq7ECutx6HlvPF0nJ+6zJxSgTtCkE+S7Ukzazcu+M7RuCvXVggCMjseynSkCDAW2srSEDpkxZqAeHJdES2GPuYp+SCPSCmBPW0Z4WTfgsQLyZ3y9RR50dmTXHxvS3dgJHUIGKGjmh+ht3yFdSdyd9dSdvwhaZMAY9aYaINo8t12UX7sPnTXctCO/RKtvyT4Q2+NHQhHWl1BqYOZHzIffV1kx1KgWljbK3Osv5SCmldUUMqibhqNqMPLxjjsXQHloO8HmHGB2RRygZpYPGSL5i+52z1JYG5IktWNVj2ZZsDeOTMGNgUXpShick75jx2p6W0qnQB1ytcG59E/CYnLD1qQ4MsF925zfaGv9YsfbDCClXX+jrF9Arepwd3PV1q2QtK6AxungBhYMB4xvwk6BPo2EzsbKFo9cOV8N9IUzfriITd86PBhokRWqJIrMqAzKLHB5laDI8OL+X2kWbe4FZbq2MvS2yewHs1/WkCjmQB6owDCRKbWsppvsWFHVtDU8PysKbB4xWzRQ2TdhiGzYvopne8hSsi2KwkCNlBGqXOAKGVjunoDvXvaWc9vlCMtWkoL0R+2aelESqajmugfCT969qU3B0a8XotzDgfxOPh4yOwVsskTHsEV7D+VuZLpHBNy9sfBzftgAcODQbNj9v3dkjH4mIid/8gWrerATBj1TJW/1aEIXo0yKTGK8FGF7kobPhKrfwB1myoOT5fsNXeCsxTPXbm57K2cCoJ1+U+pscG6JNdWFTzVv7wpQkikyHJ6ZZbiIgeExRZDYkgaFj1imP1Zp6tw/iTJpNelWOcwAhPJ+Rsr5pBINW9zcKQtBqR/vEBkO6kZYaBIc25BAm+vjiNYeIc5DkbjvWEGWdUSorQzcdBlUqu0p2ur5EPgevtT2frtoO2/YSh0/6Dkq1CXVigGqcFx2A5/AzBGfuomPHklxUajeV0
 eD9uop7F
 dLA7U4XYmdvdz+khsPN8pobpMrUwquRgu4xlugllgzuUSKPXZhdfZq5Ak6zHuOEIXGxc4ptNZiyfKCvaBpQsymkXY1ejeK377chhUwXqJEWeCVnN57EDDV/H2m6r92g8KkB+kehihkbOLTBLnKwQupHvbTOjjUZDQ7j3guBZ/5RzPNfM7J80ss+mGWafpy8Wl5KhdD9n3MdCXYf67usRZFzpC8CqO5Gf7JpbC7jaHsc2YSya20Q5kgtisztNUes7JCe0wendc0nrPEk63teOi4wiVlLlZrWVn1YKYCiZmsf3loHrtE3x0scOf4cl/bcALR5XVoLwA2rnr9qyUFmabqwejllJHuNZKGlDCbdxFRwna3DjR9aleRNynBIyBrMSm7pcaAfQUE6NWDYvpeyBGn//dIy9KD+TTavLE7AKu+Vx1wCR75XVuCbpHHSi+Ilh62NOg/+lN+qWRFfZFFA4fMzH4k0iutokZwrpi6tfbhLtt2Q74Ht1+XHI6Ypjvi6OLnmD2yKIpQQWSJURFQs9gHIf9xndyrxwIt0GN9F8uTlx9Ud/UJK7G6jiqIutCUOoT9g7MnT0UPHReaz7p5eOerpMUJWi/cL1c9Q4FgE6QdXc4l8w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The intent of the new VMA flags helpers is that they are equivalent to the
legacy VMA flags interface, i.e. when establishing a constant flag mask,
that the compiler generate a constant value in the assembly.

This, however, is unfortunately broken in some versions of GCC where
arch___set_bit() does a memory clobber which can result in generated
instructions.

Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
which prevents constant-folding regardless of architecture.

clang is also affected, though to a lesser degree, primarily when
CONFIG_CC_OPTIMIZE_FOR_SIZE is set.

Force both the loop unrolling in __mk_vma_flags() and the use of the
generic bit setting API in vma_flags_set_flag() to ensure GCC does the
right thing under these circumstances.

After this patch:

            | Folds         | Full build  |      | Boot +
            | -O2  -Os  DBG | def  allmod | Size | tests
============+===============+=============+======+========
x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  -     -    |  -   |    -
loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y     -    |  -   |    -

Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
    clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
- = not tested
a = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch

bloat-o-meter on defconfig vmlinux:

  x86-64, GCC 11.5  -8254 bytes
  x86-64, GCC 15.3  -4986 bytes
  x86-64, GCC 16.2  -5106 bytes
  x86-64, clang 23   -454 bytes
  arm64, GCC 16.2    +104 bytes
  arm64, clang 23     +29 bytes

Also update the userland VMA tests to reflect the change.

Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/mm.h                | 6 +++++-
 tools/testing/vma/include/dup.h   | 5 ++++-
 tools/testing/vma/include/stubs.h | 3 +++
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..d0b304e69bc3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -39,6 +39,7 @@
 #include <linux/iommu-debug-pagealloc.h>
 #include <linux/kcsan-checks.h>
 #include <linux/vmemmap-optimization.h>
+#include <linux/unroll.h>
 
 struct mempolicy;
 struct anon_vma;
@@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = flags->__vma_flags;
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
@@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index dc4927d26296..6d850a79f03a 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
@@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index ce5df2ede891..c56501e6e8e1 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -31,6 +31,9 @@ struct unmap_desc;
 
 #define data_race(expr) expr
 
+#define unrolled_full
+#define generic___set_bit ___set_bit
+
 #define ASSERT_EXCLUSIVE_WRITER(x)
 
 struct vm_userfaultfd_ctx {};

-- 
2.56.1


