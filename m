Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 423D0606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MimNQcV0
Received: by kanga.kvack.org (Postfix)
	id 3335B6B05B1; Sat, 28 Nov 2026 17:15:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E30C6B05B2; Sat, 28 Nov 2026 17:15:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AB5F6B05B3; Sat, 28 Nov 2026 17:15:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C91046B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:15:38 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2C7291C410C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:38 +0000 (UTC)
X-FDA: 85485935556.21.E194770
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3777F18000A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:15:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MimNQcV0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795904136;
	b=Z5aJPwAVSqadjDerv53FlCFB6nX99lqgD5giLhVIJbi4pjIHARw2VrxnsGBR+UkSBSCu0j
	GB0vk4jjjo8+il0AWyp7fpDFatfUHF+kJfNuNqpti/+dnws+BaOmO9MdQ3zH7A4eE4p7hg
	wCBde6qs072kpr0nvfsbEPbLfxyGGLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795904136;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6TZ+PVllAiC56wXSrFuDPPciE0sCOJCKNpOMpINZUcI=;
	b=i8uuPDIr6Up+Zc9BGiinb8Gnk0M5nWNXjby7fSz4uSZZz3CtJHW1wligzyCjzHEQjShTtY
	n3fCe+Npy0dRySPqHwAYRP7vlQ7HeICyUuMXRRCuLwHqq7aYEJVrM/S6IlixfnEy0i9Wua
	2hZOScdMK5VjEsu0HzmC7E2Tb06y59s=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MimNQcV0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7153E44694;
	Sat, 28 Nov 2026 22:15:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346761F00893;
	Sat, 28 Nov 2026 22:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904135;
	bh=6TZ+PVllAiC56wXSrFuDPPciE0sCOJCKNpOMpINZUcI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MimNQcV0zZgExA4MrE8DHQCCwx/64n7mUT7kpuR1HLt8qgHdOU7w3aHVCOwsGRI+O
	 rruk1I5HggHx7KNfyjMu+zKDfnynVdcFvtBAftncC179YUHju87n58tgmPmH/a4pan
	 5QJKq6nBX473BzYtG7wwP47gF7RIOsokUDILUt4YS1fvOWV7A4He8JkTBeqJDSaZvN
	 QhNo8igyjKKnblypfCWbIsjkEEqGxyGWhAcLOhGSCv7MaSyHyH+namM5u6qQloY/or
	 F/2VacFTMj8lllJ7Tf/FouFk11wfEzuwQ+kxOtINe/iM6eaCzIOxD1OqeToATweH4x
	 kmySr/UHKQm7w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sat, 28 Nov 2026 23:15:10 +0100
Subject: [PATCH 1/2] uprobes: skip mappings not managed by core mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4889; i=david@kernel.org;
 h=from:subject:message-id; bh=I/5G/aRhNUjlJsNLzT+o+h9Pj9AW5Oc6of3jX+j7eMY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5g8q9NhRv/nv8XdHvhbrHlrtxXHtk+TSXJ3Kjgljju
 duf5pRM7ChlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiXcqMDLcPvRU7GH45an5U
 afrmDnXTyi7HN9fP/p3PZzBFWWSrmS3D/+g7iou2L58vs/xIHY/hhDhNm7xfR+dJZh9QXzVp29n
 bkWwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 3777F18000A
X-Stat-Signature: 3j9ygm4ufdwy4iwaq3mkmkt71xhbrpp8
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795904136-844683
X-HE-Meta: U2FsdGVkX18zENXuaYnhHCRLSlcTVi62Oxlt1jDyl8blHUCoSKngIVrPSZc0K6mZQcfY2w3iwVyzgr2Nj7QZmk2HiDPlXnWagWuWmUepnv/HrDxy5q88NhS78hBT8OlOADHLq0HOp75vYwmSu5k9r4zyv3NS7mQ1QJ7NUZVQ1dYCSwNayQ82LtK9QAHlJpfGr22MW8KV5K6m7NUYhE1as5IENwONU8M5UWQEuh/Bc//ViHAK7sBiDaCYQ2kEz1kVOWvxibceraU71mxpzRT3LRjz+NaZSADCOozUGpREuTQEKo9mDykSFDzxEeyYGO8+ej4NwxeDlBBco5qaavxXQwmcZuQdNFxcqdBXVGJAyjAwJK4mIGAhcKuBRUx5odg/xnnxK1mqxFZzaWUhe8fjkjlQ86j99vFnMBPaA39+mwBrTSMVHc4/vWmDyxzeTb1ainWCDpY9ebrlpncNk73cLG6BdsF9NFg1gwf1c1sNntFo4XtRd6Tgdti7mwjiOqBMZNRLusvQVyMajwAU/ZPlMW+OraCoJKJyrjc2BaiGb8cqorSVC4p3lb/VQkvQM3q4zI2bmMTIrWorySy8ZiiFsw50UXzYbV/Gpn7MVZ7HcPkyu+vrDSXcsZnEhzYTY2IuBRBQOuD8cFFsegBWb124wo1mmTGGrodkpxt2ErETrS78YKiRiADazV84u9XuMD8y3PDiKlV080qlXSS6z/AqAZHrnDUzamT1PCSy4Fuvx97SEzkWwyLP4Kknoj4YNg4Smd25sSR33uoxZF09stlwvJH9RZcCAXvvVcIxgpe5Be7AJDdhe6tiK2vSE+mJfrZLHzCQRo8SGiJSKql598eNa7RV2vcRYT7XPrjdX+7SEUWWSXrxNji4eLeXLTVqrdfWCU+jhIcwqwjsmRBSi83MpNwTlU0KWnarYF5/i85YjYdpP6cQyC1G6MVRQmVtwzAGrRJZYkpP1QA61UWJ6f4
 SLNnqavF
 VdQvghjyGxAVVGKDlmhPkYQCP577TPBNPAJSD8sZXVQCXc/smZw3Y4qJUxisvMJfhGsdO0lCbQKgplH3xw3TD/hi0aPUJnkXBqPu9M7l52r/uLDD2LSavLvTw3w//JlOicUt99isZ277Hg8mpaOaBl27ei/jvoF7mmr7J602BCgLFPiiQrJUFV1BreudMSn67GahZAJ5GLSMh+VpZ3ZdN6O+3CaL7bq3W7EAP2gj+qopoMQ3RXqt88+hTN12RIqj1jyK0ePZr4u/1rIcqftir23ZaJBAtjGBXBdDItiKOcGN2J9y0DlDTWrtuwaqcxYHjvHv4PoFfHqQQ7B5erRGYGQiGDnq7cPXUDoNtrAt1SNbNSKRSHAkevTucV9b8emK3H2BYwFrshyyns2kuoKo0gfHd7zk/hSB8VvRUVIchhPePU3yxMX9DqHZJVql9Xtt2uEOAQJyQ4VnOpuwUc/ewI56d9c4eoo+nvZMPmkjfWFz/RQP5PbKSXeiB++AzmUgeEdfbSwaYjKn5eDOcIFTNb/ZUfJi6SldDWktJfQBkxjMv4V6jn9FjhlHWQz97BbEP+cS9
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


