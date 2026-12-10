Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 690B5606A689
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a9wySOAR
Received: by kanga.kvack.org (Postfix)
	id 6101D6B062B; Wed,  9 Dec 2026 22:24:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C0F66B062E; Wed,  9 Dec 2026 22:24:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B00D6B0630; Wed,  9 Dec 2026 22:24:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FB276B062B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B54DD1C3C9F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:35 +0000 (UTC)
X-FDA: 85526630910.23.921C706
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf25.hostedemail.com (Postfix) with ESMTP id EF81AA000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=a9wySOAR;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 3cBsaawoKCG8WgUbhTUgbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3cBsaawoKCG8WgUbhTUgbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873074;
	b=bjg7qU68y6OE0gFoup7pJj0VkG5eavFLPZzll7sCPpXYlsS9PHlgI8ob+zlPc6R1HkaS0a
	eWvigE6ApwOdm5MA69jxJ3ngvnQ1DnMizm+uO5MKfP9/6s1gN7L7+R7QcDxbp9Y4PZapQo
	ALLJWfRFp4l4I7mnoGIOKMm8HRN+GS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
	b=prE/tapylRVhxGnjnofexvMjOk2WY3F39e29XlbZjeG+faw4sCWBqA8uq9UTOVEASjX2Tc
	+jUmpSqG0skeASWGAHqufVtBHe48OVK10NEswTNzeiJXAX4gImaicvVrxwpXxtEvyw43xc
	pvOMUNMpDkcFlkX0tDWki0agFgns9es=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=a9wySOAR;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of 3cBsaawoKCG8WgUbhTUgbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3cBsaawoKCG8WgUbhTUgbaTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so152348a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873073; x=1797477873; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=a9wySOARMtTqS35EKEWwlp0K1NDCB0IGT+gt7+diS5UYRQ/n+un9V0RCcVqKFobTx9
         m4JgLgCuwH3wlnVYwDq1z4/N0wa6vyIlQ1Ph4ubf7iaLStzgiszXETfbCs4EIv9xkEs4
         ErZWwj/0/REhkqWPF1+MLbGi8Az87Xo+Z0ADhZqaSCFKF9OFBmU7kH30jpq/K4rbjvus
         IpEHxnxC7YO/IRcD0ei3e2I+1M02lTXAshrSNCJVHX0yuDTy6qImK0beOxnOsA+E68PN
         7Mtff4XOCrBb7mrWF9eqMWg/+U6KCXCJ9cGx81TVrZlNmA6NULCAEM9kNuu6AFFYy6oJ
         OuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873073; x=1797477873;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=h6KO73ARnU8xQogxlDPJMI+6dmxbXbChvxc7UlADnct8J5FrkezouZUGNPRaz012An
         VkwarFXfByfG4/M4LBUA1Er8sOezP/dk9ViMgDsK9p5uLMShuY3460RTj6Fu5Ezc84Hg
         CCfH/bIlHJEYj8v3H1U10GTR6DiRGgvJS5zlVn0/4OnaUzWuycMxxkliauNBqhSOcmZi
         DXiml8mia3j1HX+ZaqCNO6qnn6ORbhpV+qYYVkdGwZOG9+9s0L11/TgmzcWIz4eAdLwH
         Wl8BLIsmy4bCfh1aAUgOf5kH72Z+nZYnUmzR0WFR6+ZfsTdKWb8Q0yImmJX7N3oRsw4G
         0rBQ==
X-Forwarded-Encrypted: i=1; AL+hErFnnhyOJuD/zj8qGf9ZBgBUN2/5mjRXeTSlYmC9+5iBZcj+6vwh6O0xBDd6M+GhFcC8dNMcZPs7Bg==@kvack.org
X-Gm-Message-State: AB4q+uGmfHMoBrZdFa/n4AuqkK41QZcCSbxkZN6LXqaBLgmYfsIUdbpW
	KDnGGGPdD1TUpRKx0ddAfzs7BlUYnS5OA/+9MGd1J6gKZZRKcJ1PjQfyshzltAVzjbuHg3dGzPy
	A7Ea8ZQh1TOGCN/KaulsylQ==
X-Received: from pjzb5.prod.google.com ([2002:a17:90a:e385:b0:3b5:8d70:10ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:58ed:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b86f6ce7dbmr4945848a91.21.1796873072581;
 Wed, 09 Dec 2026 19:24:32 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:08 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-1-jthoughton@google.com>
Subject: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EF81AA000A
X-Stat-Signature: 79u6c1njatjowtdhaw8cp1fye5weepb3
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873073-264357
X-HE-Meta: U2FsdGVkX19siNZ4s3Bor6B6DyPLSgbAILSqAXfUXHO1GBvfsR9ZwHhg05ytYrFSopvx8YlGB+cqHxgS+yOPnyhHOdH3aGn1XtHqtqsEo9bYGm+6T82l+UigVCQfb0PxnkUx4N9YKq5vR9dZUiS3fxIrBWT9JTZSZCSc/520o3QiUVScCZ0v0T0NZqQ8O1LNLS7b25DkdQjOqcdORrQ7YDXD8ebSJ2LwAQqRLDkQl/A1DbvNgQ9AdTeiFV8U5rUdFrMfb12aKSgyuZAjohPyJU14aM69FaaKWZEV7K2ai9Lwdo+CeB3vN8d5qi4FghhXPtw0BtotiZAPVLh1PZX0CrNukf4pacgwkhAl0sY6sp3IP7JUUg7z/LSdNZbK2Eojt9bz7YL1Oq0egFYMX5lNBeBF06W14PW+H1rQBAiYptVRBzHB/gk75crUmea+qjEPW6cLiyiv6y+etDUE2r6RXXSvrqM/oadDTlTDqTwZrcj0oRsDt8s122gGP4q3wgJVA1jOVEYS1b2bf0nM36yiXjGG5OO9nFrsDjynNYGTr1GD0MwE9V0ZYUEBtSVThvhZygpOiizJg3vdjMzwQHE0uZKLRkAdSTPiVOI2+cWdGL8++z9BZHb+M6LWUY1e1fGhPTZ9zk6EzMesqGEWeTnDq3gnppPOCvZor1HuKP3z5BDfhWVbqkEkNaCCgeDMEs2qbRUuz+ra/1rFRq01jaQjvZ1qiXgzdJ51DP9q5g/+hI+3GuRnlyM3ZybQU6FHPR4GplU1/9gdKEaHEOEYVvGBCzYQ7sXmOk1tZ60fVbFnNFvhkbz8SeT1nybV2dUy1lGiuvhIlLbEleqtsJqo5KVSEJC6rPcdeAlFvirhBT2ars4h1mLttkpBzEaF+rjrCXejBmln0HlpvLcrxA+TaoRZNev52b5JX4JJTyVyMQ5mb/qXuGz93Z8vbM+5A80xIpywkc8nNTfiGvkAopYl24x
 1Hj4SrGf
 qVtp19YW4pV/1mf1VukqkLnnb6IGu6XZee5vHF+T6I/VsUt82uobeJKWgair1JT99qyG1XOA/BFh7q83E3mcOoxnHOpJ0xzsHzJ476M5KWJMjZUbQzB+WOyBjVes4ULHFZP3i0/M1OyMzj7xwfWh90NgaDEV5aWPn3GsAEBqwj9f4qeTyDAPl8Ul7sD1MJ+zs3ieuzTa2BEC1v9g9SkqB6Av9apDq9Nee2J04IzWJHKuf6PGvIm0fbyulSXt/AT9kxOpB7xj2yGza1tyixJQ1i/4pSBOY9BxTFPRNyrCqilirXNJkkqTmy1xv0FSdnRAw0ZJnxshYP1uMuzQbMof6Rz9swoKSKdJSZGd/hqZJgJL+kszseyE8Vqa3+DaUJhThLs5FjqeGbrrP2EtHivmBOMAWftKTHWoqGKOy50Dx5VD6Ci5jYn39fztNQZcC5/vs+vvGuIE7AOthFOlz3vMrg27EQLbXAzcooa0FBbUEYsL/rlbWl3HHtTIhC+POcTJITjpgFu57VT2htgmQRVG8pwWI8/Yk6iMUfAB1Dah8YIc4kJVmFL0N2ZxyzdzpTJZxoERiVMz8K+e/kG/dnPvbr4EAolXFlcgKv+7ug4x5oGr0GigCi0EpAmhVJkpBSgL9w9Ey3HU9QNIF9AXfXc7OgSJQ/x2MurZSqByYiI1nqQr4EdipA80tvHO9Xew/MZmrJppKyzFMvsOqi58+Nlfc1+WPMur5wxcmUzbn5GLtjG+aJKgBFbpSVqLiX1L+dG/tKQ/eIi3+d2xwvVTjM8mDML/ETcklgN9qMztRx9J1VTZ676esTPyPHv4N0x5y/Wf43vnGqO1hDmEKUXyAf8cGwu+h5oBylniyGtpCfNcBz73r3ak=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v5 of the series to enable HVO on arm64.

This version of the series is based on mm-new (fb7215802075), which now
includes Muchun's "mm: Simplify HugeTLB vmemmap optimization code" v2.

I've uploaded the series here as well:
  http://github.com/48ca/linux hvo-v5

As with last time, the last 5 patches are optional, and I've tagged
them as RFC, as it's unclear if using the AF trick to do BBM-less block
-> table transitions is architecturally sound without BBML3. The patches
should be mergeable if it is in fact sound.

Changes since v4:

- Rebased onto Muchun's "mm: Simplify HugeTLB vmemmap optimization
  code" v2:

  - Patch 5: hugetlb_vmemmap_optimizable_size() is gone, so
    arch_supports_vmemmap_remap() is now checked in
    hugetlb_vmemmap_optimizable(), and also in
    hugetlb_vmemmap_optimize_folio(), which no longer checks the hstate.

  - Patch 6: hugetlb_vmemmap_optimize_folios() no longer skips
    already-optimized folios, so this patch now skips pre-HVOed bootmem
    folios in both passes itself. It also checks for an empty list
    before checking the hstate, which is NULL for nodes without bootmem
    folios. (Thanks Kefeng!) The checks before taking
    vmemmap_remap_rwsem that Sashiko asked for on v4 are now part of
    mm-new.

- Patches 2 and 4: flush the remapped range on error in
  vmemmap_remap_range() even when VMEMMAP_DEFER_TLB_FLUSH is set,
  instead of flushing in hugetlb_vmemmap_restore_folios() on any error.
  This avoids spurious flush_tlb_all() broadcasts when restore fails
  with -ENOMEM before modifying any PTEs. (internal Sashiko review)

- Patch 3: restoring a partially optimized folio no longer splits
  vmemmap PMDs that are still block mappings, as they cannot map the
  shared tail page. (internal Sashiko review)

- Patches 4 and 14: documented the return value and calling context of
  vmemmap_update_pte() and vmemmap_update_pmd(). (internal Sashiko
  review)

- Patch 11: HVO is not supported with 36-bit VAs, where the 16G
  memstart alignment needed for vmemmap optimization would waste half
  of the linear region. (internal Sashiko review)

- Patch 13 (selftest): enable HVO through the sysctl if it is disabled
  and writable instead of skipping, don't start workers whose /proc
  files are missing, avoid spinning in the hotplug worker when there
  are no removable memory blocks, fall back to full dmesg if the marker
  is missing, and add the fault injection and HVO default-on options to
  the mm selftest config. (internal Sashiko review)

- Patch 14 [RFC]: the generic vmemmap_update_pmd() is now only defined
  with CONFIG_MMU, fixing the build for CONFIG_MMU=n. (Sashiko)

I have not changed vmemmap_update_pte() to return void, as Muchun
suggested; please see my reply from v2[2]. I'd appreciate any thoughts
from the arm64 folks on this.

v4: https://lore.kernel.org/linux-mm/20261201150801.2239894-1-jthoughton@google.com/
v3: https://lore.kernel.org/linux-mm/20261122184453.2668189-1-jthoughton@google.com/
v2: https://lore.kernel.org/linux-mm/20261003002123.505555-1-jthoughton@google.com/
v1: https://lore.kernel.org/linux-mm/20260708031129.3503195-1-jthoughton@google.com/

Claude Opus 5.5 was used while drafting this version of the series.
Like the last versions, it was used to draft the selftests, and in this
version, it helped address review feedback.

Thanks!

And now for the rest of the background of these patches, updated from
v4's cover letter:

-- Background and Structure --

This patch series uses a trick with the Access Flag on CPUs that support
hardware update of the AF to update vmemmap page table entries without
introducing a time window where CPUs accessing the vmemmap might fault.

By avoiding faults, the HugeTLB vmemmap optimization (HVO) can be
implemented correctly on arm64 in a much more straightforward way than
previously attempted, most recently here[1] (please see [1] for a
breakdown of the other approaches attempted before).

For large-memory systems that allocate most of their available memory to
HugeTLB, HVO saves a huge amount of memory (1.5% of system memory).

This series has a few parts:
  1. Use LDCLR to clear the AF for PTEs (patch 1).
  2. Some preliminary HVO changes to support HVO on Arm (patches 2-7).
  3. arm64 changes to enable HVO (patches 8-11).
  4. Fault injection and a stress test (patches 12-13).
  5. Drop the BBML3 requirement for HVO (patches 14-18).

Part 5 is optional, and whether or not the claims it makes about the Arm
memory model are accurate is not 100% clear.

-- The AF trick --

The trick is that translations with the AF unset cannot be cached in the
TLB (see Rule R_DWZCQ in the Arm ARM), so they can be atomically updated
without needing a full break-before-make sequence.

So the PTE update sequence becomes:
  1. Atomically clear the AF on the existing PTE.
  2. Invalidate the TLB.
  3. cmpxchg the AF=0 PTE with the new PTE. If this fails, goto 1.

If there is a CPU on the system that does not support hardware access
flag updates, clearing the AF is problematic, as those CPUs might fault
on the vmemmap usage. Therefore, HVO compatibility checks all CPUs for
HW AF updates.

-- Application to HVO --

HVO relies on the following page table transitions:
  - When enabling HVO for a page, PMD block entries in the vmemmap are
    shattered into PMD table entries. The first vmemmap page of the
    folio is copied to a newly allocated page and remapped to it, and
    the remaining PTEs are remapped to a shared page of tail struct
    pages (that is, there is an OA change for every PTE).
  - When disabling HVO for a page, the PTEs that map the shared tail
    page are remapped to newly reallocated pages of struct pages. The
    PMD block -> table transition is not undone.

In part 3 of this series, I use the Access Flag trick to do the PTE
updates. We rely on BBML3 for the PMD block -> table transition.

In part 5, I re-use the Access Flag trick to do the PMD block -> table
transition without needing BBML3. For systems that support BBML3, the
logic is unchanged.

Because the in-place updates can fail (if the cmpxchg keeps losing the
race with hardware AF updates), HVO now handles failures at any point:
a failed optimization is rolled back, and if the rollback or a later
restore fails, the folio is left partially optimized (and remains marked
as such) rather than being freed with a broken vmemmap.

-- Late-onlining of CPUs that do not support HW AF --

HVO support is modeled as an early local CPU feature (called "BBM
through AF"). It is checked on every early CPU. If not all early CPUs
support the feature, attempts to HVO pages will fail, and the HVO sysctl
will be hidden. If it is enabled, late CPUs that do not support it are
rejected.

To avoid penalizing systems that have asymmetric support for
BBM-through-AF (i.e., HW AF, as BBML3 cannot be mismatched),
BBM-through-AF will check that HVO is in fact enabled.

Because BBM-through-AF needs to know if HVO will be enabled when CPU
features are detected, HVO cannot be dynamically enabled, hence the
patches that do this. (There are other ways to solve this, please see
v1).

-- Litmus test --

The following Herd litmus test demonstrates the PTE update routine:

  AArch64 TTDFaultlessUpdate
  Variant=vmsa
  TTHM=HA
  {
   uint64_t x=1;
   uint64_t y=2;
   [PTE(x)]=(oa:PA(x), af:1);
   0:X0=PTE(x); 1:X0=PTE(x);
   0:X1=x; 1:X1=x;
   pteval_t 0:X2=(oa:PA(x), af:0);
   pteval_t 0:X3=(oa:PA(y), af:1);
  }
   P0                | P1             ;
   LDR X4,[X0]       | L0:            ;
   MOV X5,X4         | LDR X2,[X1]    ;
   CAS X4,X2,[X0]    |                ;
   DSB ISHST         |                ;
   LSR X9,X1,#12     |                ;
   TLBI VAALE1IS,X9  |                ;
   DSB ISH           |                ;
   ISB               |                ;
   CAS X2,X3,[X0]    |                ;
  exists
    0:X5=0:X4 /\ (* First CAS must succeed *)
    (fault(P1:L0) \/ ~(1:X2=2 \/ 1:X2=1))

  (* This test should not contain "Warning-BBM-expected". *)

-- Testing --

I've tested this series with the included selftest, which stresses
the optimization, unoptimizing, and failure cases.

[1] https://lore.kernel.org/linux-arm-kernel/20241107202033.2721681-1-yuzhao@google.com/
[2] https://lore.kernel.org/linux-mm/CADrL8HWNaurYHGnpvC9qwr6bVU74YhhucCuhoVYcvqmSX+R6+Q@mail.gmail.com/

James Houghton (18):
  arm64/pgtable: Clear AF with LDCLR on supported systems
  hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
  hugetlb_vmemmap: Leave pages partially HVOed upon restore failure
  hugetlb_vmemmap: Use vmemmap_update_pte to update in-use PTEs
  hugetlb_vmemmap: Allow architectures to dynamically disallow HVO
  hugetlb: Optimize bootmem folios that were not pre-HVOed
  hugetlb_vmemmap: Allow architectures to make HVO enablement boot-time
    only
  arm64: Add bbm_through_af capability
  arm64: Implement vmemmap_update_pte using the AF trick
  arm64/mm: Align vmemmap to maximal folio size
  arm64: Support hugetlb vmemmap optimization
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PTE updates
  selftests/mm: Add HugeTLB vmemmap optimization stress test
  hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
  arm64: Implement vmemmap_update_pmd using AF trick
  arm64: Drop BBML3 requirement for HVO
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PMD splits
  selftests/mm: Add HVO pmd-split fault injection tests

 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/admin-guide/sysctl/vm.rst       |   3 +
 .../fault-injection/fault-injection.rst       |   8 +
 arch/arm64/Kconfig                            |   2 +
 arch/arm64/include/asm/cpufeature.h           |   5 +
 arch/arm64/include/asm/pgalloc.h              |  61 +++
 arch/arm64/include/asm/pgtable.h              |  74 +++-
 arch/arm64/kernel/cpufeature.c                |  48 ++
 arch/arm64/mm/init.c                          |  18 +-
 arch/arm64/mm/mmu.c                           |   9 +
 arch/arm64/tools/cpucaps                      |   1 +
 fs/Kconfig                                    |   3 +-
 include/linux/pgalloc.h                       |  27 ++
 include/linux/pgtable.h                       |  43 ++
 lib/Kconfig.debug                             |   9 +
 mm/Kconfig                                    |   7 +
 mm/hugetlb.c                                  |   7 +
 mm/hugetlb_vmemmap.c                          | 191 ++++++--
 mm/hugetlb_vmemmap.h                          |   3 +
 tools/testing/selftests/mm/Makefile           |   2 +
 tools/testing/selftests/mm/config             |   4 +
 .../selftests/mm/hugetlb_vmemmap_stress.sh    | 412 ++++++++++++++++++
 .../selftests/mm/ksft_hugetlb_vmemmap.sh      |   4 +
 tools/testing/selftests/mm/run_vmtests.sh     |   4 +
 24 files changed, 906 insertions(+), 41 deletions(-)
 create mode 100755 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
 create mode 100755 tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1.987.g2ec0ab4260-goog


