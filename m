Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C22D606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5eD4gmw
Received: by kanga.kvack.org (Postfix)
	id 6953A6B05B4; Thu,  3 Dec 2026 07:33:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66C086B05C4; Thu,  3 Dec 2026 07:33:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 582616B05C5; Thu,  3 Dec 2026 07:33:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 327726B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:33:55 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A6E7F160653
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:33:53 +0000 (UTC)
X-FDA: 85502613546.05.81F52DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id EE1D3160008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:33:51 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e5eD4gmw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301232;
	b=4Huw0x87tinmSNMVk+gxCvoRhYi0Ll1A/gN0BMEE1PIiq5pmkNVQ9BiFM76itTu3bq2+yH
	toDz0gIA3LuE1U216bn09KHv+xE4vgR9rDEcUWvz0HYvbXIsGcAreSuikx+xD2QoklMBB2
	94fjTfS+rsjBSYoWnq1ht3xH7HSELrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4EDuP5Ubb8sbjtgu2o8grImwRwWqCJdky5DdYbQrD0U=;
	b=6DEf8P2YTuFaLjY8DUvzBEJQ4lJ0J/d698ELc6uR+dEJoeuZJAGdlyDYAj3NzrJ+TFGWnK
	RhwZiKOR24C+CMCb3Yx61ZEh9Y1XIjaCCFrihrvpJ9MOFn/cPPSFYTVf3h1kkbGnDAeY5M
	8rpYKkJBJt2duEy2iUvWW9yvFfU49TY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e5eD4gmw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6880162010;
	Thu,  3 Dec 2026 12:33:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0E81F00898;
	Thu,  3 Dec 2026 12:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301231;
	bh=4EDuP5Ubb8sbjtgu2o8grImwRwWqCJdky5DdYbQrD0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=e5eD4gmw1qAAxoiFh2oXl7+Rn20/M4fpUIVIXI+x0ze7Tm6aJSfid0OJ2uWNBH75L
	 FsBdh3iV1n0H04QGs34MXb7cGRrZbouJlRy6crrVYOPnJYX7klV6KMNJUblszyWQmA
	 IrweSgivq3bNboi8tmUmVoJSMbiYy/+J2PKP2DtViAzfGN5/96ENS8VeTJCywVIbVA
	 LRACKwK6isuF79d+XMSkCHf141maFqkQz/g2EQc64+R6gL1o9FZj24CoEoKa6tG+so
	 U4w/d7iHHeezdmNo1VHuVsIgzj5BUS5rhyV57KogV6rVT2KnMtL6ED9reBnbK52Xzw
	 /15uRKFA1d6gQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 13:33:24 +0100
Subject: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Paul Moore <paul@paul-moore.com>
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
 linux-mm@kvack.org, selinux@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4948; i=david@kernel.org;
 h=from:subject:message-id; bh=Vin2xEev290LaxSpHODCLd4xAB9rrJOiLup722908FI=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsRYZyh8WAU7z1MUb8gwsOY6El3AIlTP31NZux96ZbB/VFAt
 Yh1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsRYZwACgkQx+nLGEVVu3lfIgEAnWrM
 nGhNPEmN74bxDLjZp6oQ/QiEpyikfHYBJ1oolnkA/A4DDOyTeiU2BtixgRRyDFZgyLu8Bs/nL3O
 AiJfIwGgF
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: EE1D3160008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: npdfti14yf5mbzm7uq3nex4op6k6mdht
X-Rspam-User:
X-HE-Tag: 1796301231-28928
X-HE-Meta: U2FsdGVkX1/MSG9HuvfF4J7kDKrSbM/liU8xrXqrXg3Bc1OUKK2yX3mZcecevgGoJDQqlbiY+BGWjb2TjhAPePox7uzFIDMpxRvrwKnrdTBi0MsGzge4NVloGsc+LNmIRTP/OB/ZjHHRRFN0dwYCEvx17AMGpUqdxWruEv3LGMH2C6KyRqSQgL8RMrhOiq7L5isayA4ABlxJc0gc7nGmpyi+kok3Hp8g5G2FZGq2+Vys7ZwTQA1zB/Bf6DmU5fkyHicBGhLP7QzJH3ag5HZYcmrIppEpNULyKdZYbb2bxfwIGkPdtPjmXkiX226syYyjqU1vwliY3kMmLNybF8ov7hlsR5P8DvUzE2jFVxfFWGNOBfWC/Et/nlbfHlQ7vbZa8Kgs5Dn/stUKbh44hzjtbvoAcs6D6ljdARRaOh+Vs402kVU83iVyH5CHHIuTZxGZkmGuJ2+h5P5nR0w9ltPUY2rNuJX9kyZVoNMZZ+VL2Q+9s8rb+MgykFbBvtnefHBGEjHLTIXjuPvNHlhqOfYzSS5Betjh+2XgsuEd6In/W2d+RtyM55DcvhXkUxXyFI0efKTOWLKF0wq52fSl138+Swi9mUIi7+bu8vMLL17H8z9mtG9EL9tiBmxACr9ta2Xikdm3Onhv1mnAlMDgTKq9tU9HjNUEzsG9USxNIWbGIIXSe5WW9nHp9ecMwbtgKaiHVeA3VYKhrCPVcDirhRHWP2vp4cppQwwHindZJRab9jZMxwPf8VrYo9MsKG1OlZcDESJLHXjAyQ3MIYcyfvOTc8h50Z+ddQFUa7Wd51aad8e/ZNDM4ktlVaQwvlpnma4wMt5jOsiy6Pstg5/I6Y5T4QwBCdQ5he215gThhvntsbPAWwP+tDl33afQI0kXWp75tRsUFY2maao9pnfFQvabwG5ScedFE7Q7q0Qiv7ydlcAfsIBheg8NDlW6Sto9x6FQlWXigZsTdzulQrKDJl3
 vb/2mOTp
 DaCEJqHZXGDUpVewV2iQu6cUb9a4sFI9xkox74KmpWTBQX2N4b14BtY0wOyuFh3O4X6M6qUB7//OU91t68OmkbcrlBETtlCTWnzUs+5NIRgzi5b1mxwXVXk5W8UY+Wr+H7STNvRayMnic65q/6Zqi4cLDsHpqOF/NxjBNAWp6rwGoRpdQoZVLvLxDLNtkWd6tw2l9whNc6HsFfT4AUOfNb6ddPpgLkvtxGDYQmEX/RRF0inCF84ALygp+xk+iZ/tscf9NgEcoEEZ73bD6NElK8s+VinCzuILFAjs4EoGmwuAv3c5+hF9uKFJ0P5J+M8pLtOZwPE3V0tuxBaak042yK96AcuBCvZJDNaDiuVuMGJuj2w/2CCZUzpLW/9TOSZ9k8l3WwP2/0pjkcutQ+LOa4ulWpqVD0l0SzjyWRFDXiATSu2MQP+4NSx7Zum2KdGJ7guvsDrBpczT4i3A9LLeNuEjNATOrzN/QwKbDgq8W0q3Bgf54Ts1axd1lphfSsfvFVhbik/qgemb0ndxeWe1tl+x4CrMjXfMjO3nxfqJW6mrUs5N4zOV4W97sFhRjPj3djein
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Uprobe writes breakpoints and updates the reference counters of SDT
markers through GUP, which refuses VM_IO and VM_PFNMAP mappings, and which
cannot access the parts of VM_MIXEDMAP mappings that are not backed by
"struct page".

However, valid_vma() and valid_ref_ctr_vma() never excluded such
mappings. For example, cramfs XIP file mappings use either
remap_pfn_range() or VM_MIXEDMAP mappings. For such file mappings,
enabling a uprobe fails with -EFAULT, and disabling a uprobe that was
enabled before such a mapping appeared fails with -EFAULT as well,
leaking the uprobe.

Further, since commit 83e3dc9a5d4d ("uprobes: simplify
find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
the VMA flags, assuming that a trap instruction in a VMA implies that we
installed a breakpoint there. But we never install breakpoints into
some VMAs, such as MAP_SHARED mappings. If the file itself contains a
trap instruction at the offset of a uprobe, executing it in such a VMA
will find the uprobe, and instead of delivering SIGTRAP, we let the task
loop on that trap instruction forever.

Let's fix it by only considering VMAs managed by core mm, using
vma_is_mm_managed().

Move the existing VMA flag checks in valid_vma() into a new helper
valid_vma_flags(), and call vma_is_mm_managed() from there.

Then, check valid_vma() also in find_active_uprobe_rcu(), and
valid_vma_flags() in find_active_uprobe_speculative(), essentially
reverting 83e3dc9a5d4d.

In valid_ref_ctr_vma(), only call vma_is_mm_managed(): using
valid_vma_flags() would be wrong as we don't need exec permissions.

vma_is_mm_managed() refuses VM_PFNMAP and VM_MIXEDMAP mappings, which
covers VM_IO mappings as well for anything we would probe. For example,
remap_pfn_range() sets VM_IO together with VM_PFNMAP.

This has low urgency and is likely not stable-worthy.

Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
Fixes: 83e3dc9a5d4d ("uprobes: simplify find_active_uprobe_rcu() VMA checks")
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 kernel/events/uprobes.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c6..a6c178f99ea11 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -124,6 +124,22 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
 	pr_warn("uprobe: %s:%d failed to %s\n", t->comm, t->pid, msg);
 }
 
+static bool valid_vma_flags(struct vm_area_struct *vma, bool is_register)
+{
+	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
+					     VMA_MAYSHARE_BIT);
+
+	/* We can only write breakpoints to mappings managed by core mm. */
+	if (!vma_is_mm_managed(vma))
+		return false;
+
+	if (is_register)
+		vma_flags_set(&forbidden, VMA_WRITE_BIT);
+
+	return vma_test(vma, VMA_MAYEXEC_BIT) &&
+	       !vma_test_any_mask(vma, forbidden);
+}
+
 /*
  * valid_vma: Verify if the specified vma is an executable vma
  * Relax restrictions while unregistering: vm_flags might have
@@ -134,14 +150,7 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
  */
 static bool valid_vma(struct vm_area_struct *vma, bool is_register)
 {
-	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
-					     VMA_MAYSHARE_BIT);
-
-	if (is_register)
-		vma_flags_set(&forbidden, VMA_WRITE_BIT);
-
-	return vma->vm_file && vma_test(vma, VMA_MAYEXEC_BIT) &&
-		!vma_test_any_mask(vma, forbidden);
+	return vma->vm_file && valid_vma_flags(vma, is_register);
 }
 
 static unsigned long offset_to_vaddr(struct vm_area_struct *vma, loff_t offset)
@@ -287,6 +296,7 @@ static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 
 	return uprobe->ref_ctr_offset &&
 		vma->vm_file &&
+		vma_is_mm_managed(vma) &&
 		file_inode(vma->vm_file) == uprobe->inode &&
 		vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
 		vma->vm_start <= vaddr &&
@@ -2449,7 +2459,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	 * that whatever we speculatively found is correct
 	 */
 	vm_file = READ_ONCE(vma->vm_file);
-	if (!vm_file)
+	if (!vm_file || !valid_vma_flags(vma, false))
 		return NULL;
 
 	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
@@ -2479,7 +2489,7 @@ static struct uprobe *find_active_uprobe_rcu(unsigned long bp_vaddr, int *is_swb
 	mmap_read_lock(mm);
 	vma = vma_lookup(mm, bp_vaddr);
 	if (vma) {
-		if (vma->vm_file) {
+		if (valid_vma(vma, false)) {
 			struct inode *inode = file_inode(vma->vm_file);
 			loff_t offset = vaddr_to_offset(vma, bp_vaddr);
 

-- 
2.56.1


