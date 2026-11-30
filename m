Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09129606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UmlN60wz
Received: by kanga.kvack.org (Postfix)
	id 34C5C6B05B3; Mon, 30 Nov 2026 12:19:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 323C06B05B9; Mon, 30 Nov 2026 12:19:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23AB86B05BA; Mon, 30 Nov 2026 12:19:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EF48F6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:19:30 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 85FCF140B37
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:30 +0000 (UTC)
X-FDA: 85492446900.08.4FBC915
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 807A72000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=UmlN60wz;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059168;
	b=y8H7b4u9Gppm4EaL9KG2VPgZl9xzitEEYw9LTMuz5+HLZMEEMy11aQiY79beBwjCmcTBFU
	jEaO+ynf4mzD77tXOak/WWMTCtDRBqoHje+SrAxVKxKKFXPDBq4d6GafcANGUlYPXF/Zvx
	fh28MGZGl8drSOJXds9DfD0EdD7ACvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hAcn619OnbpFmkwIrw0ZSfEI2AZvSy/ES/U697gOvb4=;
	b=ZFSrx5VLf9r8wCyfVYbrbnoxUqFPGxdplv1T/7DLASLyZCvSEpEQEbWT05mf5wUHMNfM5L
	rAmTk6w5JQYi8Qlw9fDVNveanVCbZH3A/p1f/VM4y5vuXd0XuCkdX2lCitSqWDAHCJJLZV
	DQx2pYABplMwjNFd2ar3Hwuuzh8MwQw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=UmlN60wz;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 375AC1595;
	Mon, 30 Nov 2026 09:19:24 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5E6EA3F86F;
	Mon, 30 Nov 2026 09:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059166; bh=JJWclb07oK1GgTgBDxIRC+pXGuUzQlHz1ha1uoGjIg0=;
	h=From:Subject:Date:To:Cc:From;
	b=UmlN60wza8XRGg6x+T/n4g2VwE3E7tug1UX6Ng0QTm2i8gT+NynyEiarjR03UK9+4
	 JXlLEWIm3iUlLVod4RhsQGQqXuv4yY3uG+osRRNd3M+4oGT9uF/ayuqPHp1XqlkM3K
	 vH5bfc1Z4RgORH6Bqt8aDVkmQMm264rWFazH0y6A=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
Date: Mon, 30 Nov 2026 17:18:33 +0000
Message-Id: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOmvDWsC/23QTW6DQAwF4KtErEvlseePrHqPqqoGj2lYEBCkK
 FHE3Ttk0bQMS1v63pPevZhkbGUqjod7McrcTm1/Tge9HAo+hfOXlG1Md4GAFhxiGb+77vY5XK4
 DleS0is4zO2iKJIZRmvb6SHv/SPepnS79eHuEz7h+93NmLKGMleg6RFIC4S2M3Sv33Rq6CqVgR
 zjvNdQo7Ih/xdo7098u/19SkjVbqJuAIhS3XeBI5cIHpipq75XhTHjQuXA2VgTgHUiTC7UjhNM
 CBsjEALlAkwtFzrKylSfOO6rtZqsw0TemVo7RbDZTz80q3CygkuSogRvrUaM85bIsPxudtH9EA
 gAA
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>, Sohil Mehta <sohil.mehta@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10004; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=JJWclb07oK1GgTgBDxIRC+pXGuUzQlHz1ha1uoGjIg0=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/103qj0v60tjkWzhBG0ikKXrClC8K6y737Q
 uEDjMQ5GvqJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9QAKCRBt1cPRWsUx
 M503C/49IS2CylsHNkWou3oVS7ES1NCgm1ee71D3gkMO6jNqNa5vEWWifsYd+Y2y6NWW1eVG1KX
 47XTlIxW9p44vmA10gkuFBLQXtzH8g79p89u/Vz3wJXGrgQnZ5+ALffIcvoVbRg2ley2V1R32aP
 w1Rc7dQS7NBGcUOMQ8TjZkKURFRcepqsjFv8oOtfuI+vgS7VJRZYCfoH3vlvrVDu0W5Iq84WmYD
 FwnvhOau0BUZUeppFuL+hS68GfYeD7WQSAPUyVkBKPaeircM6tXvnN5hk1nIadgAPx4yQYzUC/D
 JlG9i8NGBTawvR5xAn+g4zj3pMUogkKbIeXcsuYkbEA4FB0keBndVKj4KIDexFzzXuzP9ZN5FVv
 FK457mQkKlc95adSC112Yj/g4Ahhkb5q59EypAMDGAB5+cTSSLU/fZQsASEbHoCZY42WJHbDXdw
 k8aBOo7YnYpYqAv6UNo59x/WRfI/5U9Yfg+uY6jfmXIo0JMg3Pk5TJOWAWBVLbeq7wkvQ=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Stat-Signature: us6keguzt7wg4y6e9ojhfdn1pdjs85ya
X-Rspamd-Queue-Id: 807A72000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796059168-4786
X-HE-Meta: U2FsdGVkX19waqJ34rOlnLXsnclnTT8cyiHNZXmDANwx1ns26+PBKyCbILRByxkNPLKLpU6sCAnytbXI+qLjHcW1Am1UCmvaUo5QBWGfqJWOPdkc7Dei/p47lvj0gGVcWUI1WN8XVG23ekyTCJqbOg71l8jNQdjzR3plFbppH7Yw6129+YBqDcsBXg2Y0hly7O7EROIpJNFR8WfcQwhvq0WrepsYue0C4QAeagLkvTk4wngO4xAkdEseko87U5ctPp4hKdlkdJm+trjHRXuCO4nLX/LQTjhoPFC4ArA3a2+ddsgnMfa9mktaOBq++eJoE6siT+MtMutak+HjuRCHH7I4lrQi08/r34ivRQ3imsO7N+fxmT++cie35ej4UTDFKEfhPsJFl51l0jbunzKBKF6M54ZfhUPlQwmd1lyacfHKQjkUko4Y1cieh3LUV1pMIAle+NF9uaPy9RWp0C06bhn6qrIAUs3BpwOx9bGdk2uf1FBeHUOUstbD+3PMddb61c1FGxkn5z0ytWIaAVI8hrb7nGA/3b33jMPRutQcpg2qjhgRg7G25tjm/v/81xQyYXq6d0ma7OCdqPpsmld2GhdcsLRf3SMcCf4GkDWEKU55HlcXhFMMF03eP87pIEzkugMU+XrPAi1hQAlz2yQbVMuSwO56IPkWAWUJWd/BY0TBMSNR9JJZg3NxJDukuLG3fJ+G0V/u6i9mOaBjYk6eQ8wm2CQl9zGIsJrAkXTLHxXGIj3egLUvda3bZZ/U6ay3xGpdEwFU7bYiI4UEnE8bJPCPXFkLTK5MULHKIUJQqwLpWh2D62bxWsOxA0cH4zj/SbwH0NG7vauEncgh191PFl6C1DwNUBPHrQ+J8DrswwoLz3UR6CyTDPAHY68W8peBmoO9dWI7y7AGrZBb1jjI+X9PK4q1TeLfNSEX7KG48j+qcZL3LQgKAtVD+9cZk+2JGUuiaqt2tBRDwKAUoFo
 d7nxi7nO
 Lz6Rmt5srcGvFUpVBaUWW88Di738GSnLILztYVxWK1GUnUF9cdxmwe199wklhFfluC4TJTZgF1xfaq3tbuMlwTDn6gTipMDHgZ90WdxL6gfWsNmMYPHzvhBtTldRgJ7Q5vOYvLqx1pruOSfNxRwiI+wkib4vagYQFj/3lI7hyrIE+begb3beVXT89fPK1B0KAhFTu5jtzOKSeNXDZBsxG9lZ4Zgq9PjBw4zS8iOIV4nuJ3C7i6ckcwTar2l67V52s23Yy0lfkIDf7H0zKtH3Po8uTUeGFYdE+dEwDt7cuoC/X1nzSFea/bI0ziYGnCMDEKGQrJ0A8WnYOLxhcOLjoIB/FY0eF4BeEDKIUogxv8u47g0yJF3dy2FL/O1IUXhWhCEtVzQBIYqcszu5wUb2MpfuUaiv0hjCdHPlfRq3STkGz4DF0zIp2L0seCW74trrk/2gwQT5Rh5MEwardjZoxM3C4ObK3DMQPTL6PLTrotIvvUudHj4jI48PyloEaSbaaR6fhlyRZ4yym6oCxQ5vb9RjZSvPypgElClQYn8Hq75SOQlMxgopkEEZruA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Using ptep_get() and its counterparts in common code is suboptimal on
kernel configurations with generic compile-time folded page tables.
By default, ptep_get() and its friends expands to READ_ONCE(),
forcing the compiler to emit a load even when the value is not used afterwards.

This issue was recently reported by Christophe Leroy [1] for ppc32
preventing futher code conversion to ptep_get()/pmdp_get()/... helper
and the same behavior can also be observed on arm64 when built with
2- or 3-level page tables

e.g) perf_get_page_size() in arm64 with CONFIG_PGTABLE_LEVEL=3:

00000000000052a0 <perf_get_page_size>:
    ...
    52dc: d53b4234     	mrs	x20, DAIF
    52e0: d50343df     	msr	DAIFSet, #0x3
    ...
    52fc: d35e9a69     	ubfx	x9, x19, #30, #9        /* pud_offset_lockless() */
    5300: f9403508     	ldr	x8, [x8, #0x68]
    5304: f869790a     	ldr	x10, [x8, x9, lsl #3]   /* pudp_get() */
    5308: f90007ea     	str	x10, [sp, #0x8]
    530c: f8697908     	ldr	x8, [x8, x9, lsl #3]    /* pudp_get() */
    ...
    5360: 90000009     	adrp	x9, 0x5000 <perf_prepare_sample+0x548>
    5364: 92746908     	and	x8, x8, #0x7ffffff000
    5368: d3557675     	ubfx	x21, x19, #21, #9       /* pmd_offset_lockless() */
    ...
    5394: f8757ac8     	ldr	x8, [x22, x21, lsl #3]  /* pmdp_get() */

Though PGTABLE_LEVEL=3, since the pudp_get() still remain with
READ_ONCE(), there's redundant load for the pud which is folded.

To prevent generating suboptimal code, make pXdp_get() return a dummy
entry for compile-time folded page tables, make the helpers such as
pXd_offset()/pXd_offset_lockless(), set_pXd() validate dummy entries
at compile time to catch the wrong usage and prohibit calls to
pXd_page() in pgtable-nopXd.h.

This series does not change the behaviour of existing code that directly
manipulates folded page-table levels using set_pgd(), pgd_page_vaddr(), and
related helpers. Those helpers continue to behave as before.

The new restrictions only apply to code that adopts the pXdp_get()-based
access model for compile-time folded page tables.

As the pXdp_get() can return *dummy* entry, some of code using
the stack value where saves the pXdp_get() could be a problematic:

  1. Passing address of stack value where saves the pXdp_get() result
     to pXd_offset() for example:

       pud_t *pudp, pud;
       pmd_t *pmdp;

       pud = pudp_get(pudp, address);
       pmdp = pmd_offset(&pud, pud, address);

     (e.g. host_pfn_mapping_level() in loongarch).

  2. Using the pXdp_get() result to use as argument of pXd_val() and
     to check prot without checking pgtable is folded.
     for example, x86's effective_prot().

  3. Using set_pXd() with pXdp_get() will set problematic dummy entry
     in folded page table like:

       set_pXd(pxdp, pXdp_get(pxdp_k));

  4. Using pgd_page_vaddr() to get the first-level pgtable.
     passing dummy pxdp_get() for pgd_page_vaddr() will return wrong
     address. Therefore, make pgd_page_vaddr() and pXd_pgtable() to
     trigger the error for improper usage with folded dummy entry in the
     generic compile-time folded pgtable.

Thanksfully, above cases are rare since (1) most of usage using
pXd_offset() with result of upper pXd_offset(), (2) it's extreamely
rare to use pXd_val() for non-leaf entry in the kernel,
(3) is to handle the vmalloc_fault or set the first level of page table
and (4) to setup early page table and etc.

Therefore, properly handle this uncommon and problematic pattern, and
document the current design of compile-time folded page tables.

This patch is based on mm-unstable.

Future work
===========
 - print_bad_page_map() and show_pte() still prints dummy values
   instead of printing the same content for all generic compile-time
   folded page tables. We might want to skip printing dummy values later.

 - We currently catch abuse of dummy values on the stack at compile-time by
   relying on constant propagation by the compiler. Usama's work [3] on using
   distinct types for sw vs. hw PTEs could help here as well."

 - Clean up vmalloc fault handling by synchronizing the vmalloc entry on
   32-bit architectures. This code is almost identical across architectures.

 - Unfortunately, the current design of compile-time folded page tables appears
   to be internally consistent but confusing. For example,
   when CONFIG_PGTABLE_LEVELS is 2, p4d, pud, and pmd are expected to
   be folded into pgd. However, the architecture code uses set_pmd()
   to update the top-level page-table entry, even though it includes pgtable-nopmd.h.

   In the future, it would be good to eliminate this source of confusion,
   possibly by treating all folded upper levels consistently as dummy wrappers
   around the highest real page-table level:

         NOPGD
   --> +------+           P4D
       | ptr0 |-------> +------+           PUD
       +------+         | ptr0 |-------> +-----+
                        | ptr1 |-        | ptr | -------> ...
                        | ptr2 | \       | ptr |
                        | ptr3 |  \        ...
                          ...      \
                                    \        PUD
                                     +----> +-----+
                                            | ptr | -------> ...
                                            | ptr |
                                              ...

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Link: [2] https://lore.kernel.org/all/20251113014656.2605447-1-samuel.holland@sifive.com/
Link: [3] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com

Patch History
=============
from v2 to v3:
  - rebased on the latest mm-core/for-next
  - add fixes tags.
  - https://lore.kernel.org/all/20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com/

from v1 to v2:
  - fix docutils warning.
  - Link to v1: https://lore.kernel.org/r/20260921-dummy_ptxp3-v1-0-cd40cf68242e@arm.com

from RFC v3 to v1:
  - Drop and rebase for CONFIG_X86_DIRECT_GBPAGES and use the Dave's
    patch (https://lore.kernel.org/all/20260902194718.E1FF3041@davehans-spike.ostc.intel.com/)
  - Link to RFC v3: https://lore.kernel.org/r/20260902-dummy_ptxp3-v3-0-5d8f5b17c25c@arm.com

from RFC v2 to RFC v3:
  - repasre commit message
  - move ptdump_pgtable_first_level() into pgalloc.h
  - skip the huge pud operation when CONFIG_X86_DIRECT_GBPAGES is disabled
  - docuemtns compile-time folded page table
  - drop the applied patch.
  - Link to RFC v2: https://lore.kernel.org/all/20260722-dummy_ptxp3-v2-0-d9e4bad31e0a@arm.com/

from RFC v1 to RFC v2:
  - Restore slient fallback to next pXd in set_pXd() and pXd_pgtable()
    and add check whether they're called with dummy entry.
  - Add some comment for returning first entry of pgd in arm with
    2 pgtable-level
  - Link to RFC v1: https://lore.kernel.org/all/20260713135614.1618183-1-yeoreum.yun@arm.com/

---
Dave Hansen (1):
      x86/mm: Introduce helper for checking direct map 1G page support

David Hildenbrand (Arm) (13):
      mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
      ARM: mm: make nommu pgd_t a scalar
      ARM: mm: make 2-level pgd_t a scalar
      ARM: mm: remove custom pgdp_get()
      LoongArch: mm: define pud_leaf() only when PUD exists
      MIPS: mm: define pud_leaf() only when PUD exists
      mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
      openrisc/pgtable: drop __pmd_offset()
      mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
      mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
      mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
      mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
      Documentation: mm: clarify behaviour of compile-time folded page tables

Yeoreum Yun (6):
      loongarch: kvm: remove stack copy address of pXd in pXd_offset()
      riscv: kvm: remove stack copy address of pXd in pXd_offset()
      riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
      mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
      x86: mm: use pgtable_level enum in effective_prot_pXd()
      x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()

 Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
 arch/arm/include/asm/page-nommu.h           |  4 +-
 arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
 arch/arm/include/asm/pgtable.h              |  2 -
 arch/arm64/include/asm/pgtable.h            | 23 --------
 arch/loongarch/include/asm/pgtable.h        |  2 +
 arch/loongarch/kvm/mmu.c                    | 20 ++++---
 arch/mips/include/asm/pgtable.h             |  2 +
 arch/openrisc/include/asm/pgtable.h         |  3 --
 arch/riscv/kvm/mmu.c                        | 20 ++++---
 arch/riscv/mm/fault.c                       | 52 +++++++++++-------
 arch/x86/include/asm/pgtable.h              | 14 +++++
 arch/x86/kernel/cpu/common.c                |  2 +-
 arch/x86/kernel/machine_kexec_64.c          |  2 +-
 arch/x86/mm/dump_pagetables.c               | 18 ++++---
 arch/x86/mm/init.c                          |  2 +-
 arch/x86/mm/pat/set_memory.c                |  6 +--
 include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
 include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
 include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
 include/linux/pgtable.h                     | 69 +++++++++++++++++-------
 21 files changed, 369 insertions(+), 140 deletions(-)
---
base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
change-id: 20260722-dummy_ptxp3-3741d78cc70f

Best regards,
-- 
Sincerely,
Yeoreum Yun


