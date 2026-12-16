Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE475606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 01:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Rj1NXysc
Received: by kanga.kvack.org (Postfix)
	id AB9766B00EF; Tue, 15 Dec 2026 20:54:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6A766B05B1; Tue, 15 Dec 2026 20:54:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 980B16B05B2; Tue, 15 Dec 2026 20:54:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6E13C6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:54:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EB8DFA06A2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:54:16 +0000 (UTC)
X-FDA: 85548176112.25.110B6F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 054DA180006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:54:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Rj1NXysc;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797386055;
	b=pq8TpOFS/wQ5FT58Tw8t8x4dwkaLOG0TIBZfA5m+ZIZKpm6mFOLlLRf9Y+0DJ9GYkhr2qK
	BCPEOYEPnAR5n3iTNmEvRR+znkD39cnhnFe6XLsJ6edBpRXdvCXDVPqZzhJwgFAjZR4aw6
	GEc4sNm373p+V0zeMcCW7/TqkwvfzLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797386055;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1IUiVj67VSJrDuOlhB9+6Z/DX3LV+aFJB1J1yzu2eJA=;
	b=Yh2L112WdjH9tnkyMvlTj9cLgePwEtMcIxbJTrFb2ofXtOZxbjBEwGA+sv3xStoL/AXAeQ
	pDgvrMa9RXJc3GA6Bnob8O3G0tQ5VBC56BgUvtf6kd23JKKWPuwZVS14loLe1zf5TT5RxH
	UrtXMIruX3tqMOlnKNS5YE85o0C5his=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Rj1NXysc;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25776415C3;
	Wed, 16 Dec 2026 01:54:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FFE1F01565;
	Wed, 16 Dec 2026 01:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797386054;
	bh=1IUiVj67VSJrDuOlhB9+6Z/DX3LV+aFJB1J1yzu2eJA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rj1NXyscj2YuXfU2NyJb0IVLBfbNDrSXDvIN3+yR4UUH6teUFfrKygoTF3jjsnJ9g
	 xR3M+fABQKABljOoMjpF9NYZI4oYxxfFASTcloCU669fLdr99YOCv7E5FlN5FGj50m
	 Ey4YWqN1Ff49DMXDYUL8IEyaiaKPAXFiV0tiRXWo=
Date: Tue, 15 Dec 2026 17:54:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, oe-kbuild-all@lists.linux.dev, David
 Hildenbrand <david@kernel.org>, Linux Memory Management List
 <linux-mm@kvack.org>, mm-commits@vger.kernel.org,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>, binutils@sourceware.org,
 Chenghua Xu <xuchenghua@loongson.cn>, Zhensong Liu
 <liuzhensong@loongson.cn>
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text)
 -> hung_task_init (section: .init.text)
Message-Id: <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
In-Reply-To: <20261215194853.JJ9WajCp-lkp@intel.com>
References: <20261215194853.JJ9WajCp-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 054DA180006
X-Stat-Signature: fewi55h5y6swrrxb7wygxjwaupxwq6rq
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797386054-226793
X-HE-Meta: U2FsdGVkX1/WdwMbuPa2JMW8/o9/LKzJowoYiqGhGM0vHq+rktPOQCxn5ciZZqLhUTGjogUKxXEoAjAF/IPLrpan6dmM3jazt0inhTvLrcNcsvS4tSEIRTm9yQcqdUdsCoO/NxepZk8aYKE5QyFn0KVMpuf2d6ASfS0kcLLlMju4O20QGu5+hJzeDTbKDG2d2pXpbvKu1qGEEsOCpxQLhglNb+FclO9szAP4x4UJ76LmpJwkq4LTS+0FohTjfT2H2l23+3yGawSsxo3bLco60TCUmuJQEK8O0lbE+vQwqP/M6MukMZKOzuOyBfEk7UV9AWpzZJ3iusKZxgh4OQdSw46k9YjZJgfz/vCThHbPzva1w1NZRirjVTggEuztk6eYEoMdLiRdfEEBeabG++UnvwenpG2H527gbVdQEYKcKDmMNXQ1fvyUdBHzeugJFQM6WBxKv1TTiDHLbqJARpQ8/01ceRYC3RhYyZJmF58x4AbIgKA92q4k0QblWQihRXbUXTb5VWvmLbVIycpF+SP+aCqeVrknIBlrk9WuPgbrpAxpdrHbVOPHoSB9ze4Vxil+6Hd4nCHMBLtnZuCKrSububv3dxCx74hUpuL5fQlIkpd+s0Tv2ZGLTcm+962NqZ7DMAllkZCm3iD5/ZntV3/lEVuENgHMnu2Yz9ByfvFaJeFez2uWKRz4QRsvJnaH06PAIICpQ6PG9mUy6miiQeUvYrxQ9g5ZzJCChijRLvVo4fk/KL3J91vTM8A1rTVQhXGUlB9KxXM/IzfesCPWSG55eNZ6hfpnSvaEaL2zoloT+1SDlOZAvVUR6eV1V+GTjlPRgfjoi/n1l0+8WFGJR2palJ2S4OFFdjnUtY+A4Bp2pgL+grAl7JlzkqyQCdilWaF+iSm4/0rhajNAUTM6eeIZOwDinKM0dTwle5O4xBbEQ7UJObexL+KGA8fMYJmArmve6ACVJg1jfQSkgllaHEd
 zcXnLIOh
 2H06eCrnKlyjGNjaNAffp1lB8d+K2mm1YEK5FQcin1ZY2fFXI/X8uLFTCM2F0jZcl5gNf3bfTOrn9UEU5HHDiDNz9VkM6DSJeHif9/NeDJGGm0o6V4URrr/Of3hJmaWEj8bewc6zlQAU1wzk1VIIYBjXOLZcEbPvTEtBi2eic1lNFLoS8tXSYbNhGqf4K43ZUGtBfWDsSXGn0wtyBUVLIM2PpoQUD9bXp/rVICENHBACdBnWbPGxAZevvY257AHvvagH3A8y8LkRvEDROmhdFNjoa77zkOngOQqHr5JBYF6rmLOvyunRQEZ/3I/DI9/QayJTY5Ce1cb/7XHfAnPRFiZfcaEzlpGLaOiL0RWjYIlAUj0F5MgYdvE3Zr4LU1MdvvoB1k2B+CtK3J368lRtiowvqUTA4SqdxApkUebcqEkCNjnZXsEgRSKTWq8ImC26AcV2o1J9RoB46tU0J3TAq8hNQsxYtgK5fXwts5D0vtLSeeFfvLIfjEcmYR0b2HGbxFcwvFdYPLM6jtCSILsnf72A/IimmJRhdcExtkqTT2nUJci/08NXOZyKBH2U7nApJ+BBNIhgVD+o4oawDP6hoitpI1PrgOq6kZA85O5zzTm6GCYhW/VIHH7YFjVWduPk8RkCiULMTSSQ71Gs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 19:50:05 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> head:   975abc6aeb25995e4f55de6872f055e66734b2c6
> commit: 187ac67229d69ddb39d773c66a7f36d86d31ec86 [174/211] mm/vmalloc: acquire init_mm write lock in vread_iter()
> config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215194853.JJ9WajCp-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215194853.JJ9WajCp-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>, old ones prefixed by <<):
> 
> WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get_parse+0x108 (section: .text) -> .LBI3713 (section: .init.text)
>
> [200 more warnings]
>

Hoo boy. loongarch again.  LLM tells me

: LoongArch's assembler retains millions of unnecessary local symbols
: for DWARF debugging information.
: 
: This causes vmlinux.o to exceed ELF32's 24-bit relocation symbol
: index limit.  The linker silently truncates those indices, causing
: relocations to reference unrelated symbols.
: 
: Consequently modpost reports nonsense.  Even an unrelated kernel
: change alters the symbol numbering and hence which warnings appear,
: confusing the kernel test robot's bisection.

and it suggested a patch for loongarch gas, appended.

For a shorter-term kernel workaround it suggested this:

--- a/arch/loongarch/Makefile~loongarch-avoid-elf32-relocation-overflow-in-debug-builds
+++ a/arch/loongarch/Makefile
@@ -76,6 +76,11 @@ else  # CONFIG_32BIT_REDUCED
 ld-emul			= $(32bit-emul)
 cflags-y		+= -march=la32rv1.0 -mabi=ilp32s -mcmodel=normal
 endif
+
+# Keep .debug_str labels from exhausting the 24-bit ELF32 relocation index.
+ifdef CONFIG_DEBUG_INFO
+KBUILD_CFLAGS			+= $(call cc-option,-fno-merge-debug-strings)
+endif
 endif
 
 ifdef CONFIG_64BIT
_

which I'll toss onto the pile for bugging the loongarch maintainers
with.






From: Andrew Morton <akpm@linux-foundation.org>
Subject: gas: LoongArch: use section-relative relocations for DWARF strings
Date: Tue, 15 Dec 2026 17:20:18 -0800

LoongArch GAS keeps a local symbol for each referenced DWARF string.
A relocatable link of a 32-bit Linux kernel with debug information can
then require more than 24 bits for the symbol index in r_info.  If the
linker truncates the index, even relocations in .text can end up
referring to unrelated symbols.

With relaxation disabled, let GAS resolve simple 32-bit references to
local labels in .debug_str to the section symbol plus an offset.  The
generic adjustment code already excludes references with a nonzero
addend in mergeable sections.  Leave references to code and unwind
data alone.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp@intel.com/
Cc: Chenghua Xu <xuchenghua@loongson.cn>
Cc: Zhensong Liu <liuzhensong@loongson.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 gas/config/tc-loongarch.c               |   13 +++++++++++++
 gas/config/tc-loongarch.h               |    3 ++-
 gas/testsuite/gas/loongarch/debug-str.d |    5 +++++
 gas/testsuite/gas/loongarch/debug-str.s |    7 +++++++
 4 files changed, 27 insertions(+), 1 deletion(-)

--- a/gas/config/tc-loongarch.c
+++ b/gas/config/tc-loongarch.c
@@ -1565,5 +1565,18 @@
 }
 
+/* Use section-relative offsets for references to DWARF strings.
+   Keeping every such label can exhaust the 24-bit ELF32 relocation
+   symbol index.  Do not adjust references to code or unwind data.  */
+bool
+loongarch_fix_adjustable (fixS *fixp)
+{
+  return (!LARCH_opts.relax
+	  && fixp->fx_r_type == BFD_RELOC_32
+	  && !fixp->fx_subsy
+	  && strcmp (segment_name (S_GET_SEGMENT (fixp->fx_addsy)),
+		     ".debug_str") == 0);
+}
+
 /* Return 1 if the relocation must be forced, and 0 if the relocation
    should never be forced.  */
 int
--- a/gas/config/tc-loongarch.h
+++ b/gas/config/tc-loongarch.h
@@ -66,7 +66,8 @@
 
    If relax and norelax have different value may cause ld ".eh_frame_hdr
    refers to overlapping FDEs" error when link relax .o and norelax .o.  */
-#define tc_fix_adjustable(fixp) 0
+#define tc_fix_adjustable(fixp) loongarch_fix_adjustable (fixp)
+extern bool loongarch_fix_adjustable (struct fix *);
 
 /* Tne difference between same-section symbols may be affected by linker
    relaxation, so do not resolve such expressions in the assembler.  */
--- /dev/null
+++ b/gas/testsuite/gas/loongarch/debug-str.d
@@ -0,0 +1,5 @@
+#as: -mno-relax -mabi=ilp32s
+#readelf: -rW
+
+#...
+0+ +[0-9a-f]+ +R_LARCH_32 +0+ +\.debug_str \+ 7
--- /dev/null
+++ b/gas/testsuite/gas/loongarch/debug-str.s
@@ -0,0 +1,7 @@
+	.section .debug_str,"MS",@progbits,1
+	.asciz "abcdef"
+.Lstring:
+	.asciz "xyz"
+
+	.section .debug_info,"",@progbits
+	.4byte .Lstring


