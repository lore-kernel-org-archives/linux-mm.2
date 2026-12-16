Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91463606A327
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KrBRs9F3
Received: by kanga.kvack.org (Postfix)
	id 9DCA36B05B8; Tue, 15 Dec 2026 22:42:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98DC66B05B9; Tue, 15 Dec 2026 22:42:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87D206B05BA; Tue, 15 Dec 2026 22:42:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5A07B6B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:42:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C3AD5408E7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:42:12 +0000 (UTC)
X-FDA: 85548448104.24.B24DA77
Received: from mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3371B40011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:42:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KrBRs9F3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797392531;
	b=Jg1QMms2ZnQ4Y6ur6lElaejqBAsEFXbK6QIy6IG5xNdpSIEbugM16IFlzoroiyrEp+qw4f
	v8w9JPMyTBLR72aOBMO3luau/YGa9ZUQ3Evvmeox55m867PiwTopZcaJGo6c/CweKx6Ji8
	HJLSMvL7ft5WYaDC8cypdu7IQWNpVRA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797392531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H26Zrkv7T0zrIQydIZZCIHaVpG4O6Wnnrz9hy9dVgzs=;
	b=Mzho112hV+TBJnAWFCfiUx5t/YXPPS0RxPymTTUqyVixBB/LKW6UbwWyV167rcasE+6TI+
	BsHskjOj5dpFg/0yPth+gg1pcSHaK7Ai22kMR8VQjzTGtObPoMmU55O1V353DUBVg7+SLe
	aquKJjlUNumg16+fofIbNd+SrUMGuyE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KrBRs9F3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=SKSxT3TLkWHw9iGkN6vA2xqK31nT128MEJtds6UL0q4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392524; v=1; x=1797997324;
 b=KrBRs9F3T5bimr3BzGEcfvEYMnInM8yNSv/AtbKO9mMMJdH0GeJqnTS+206Y+KqP2b5mbTi5
 bOZ5G8/Pb6vRzsoiLOGkVrqu0OZ+OXhel/ayHaBc4xHeTaR55Y8SswTWWUAQUEZGxjPzevq3b1O
 COp4LUDeRoSMSGnY8Z6qFbu0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d6ddd70d25d2c57b;
	Wed, 16 Dec 2026 03:42:04 +0000
X-Mizu-Trace-ID: d6ddd70d25d2c57b
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 3/4] uprobes: Replace dup_mmap_sem with per-file synchronization
Date: Tue, 15 Dec 2026 19:41:25 -0800
Message-ID: <20261216034126.786115-4-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3371B40011
X-Stat-Signature: eumpc3e9w7p6nzmjh6on5bxpgjuerhxr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797392528-417755
X-HE-Meta: U2FsdGVkX18ECGkdrF5IlquwKB3Uba43bwhQ+/+WkS/Rn5IFsL8n+ksc2nLxGv2ucl2glaKxAI+tWb4uyiF1RbRTQGGxcUDktSgyjt4LjNcFvISZpBh9kmJT0Px3cYCG8bzFIZF7fZW0lBXKC+aV8YeRgoB42pgMqVWzdgyh8SrQHZen8HvVj7bfcsn2YZ53UqnhdYdg2LIXGLEZCzYEnqqDHrB5Wc8zt2XLnETmzaEWQSOodj7m2JhRWKHrSN84+sWwjsg+THnduWYMMBotkLqs0mO4aAtC4OEhLA7psZS+3A4D0Sr+WejDiZkTJZy8y3zU5dnsC3oHcjT5yXlsVT0AppqK22AzHrEgSSAdCzEd4YEGyPxoPYypW05JazV32f37GZnc6VqD5UkqilOzL2SXBk8ejGzvfAve1+4aCCZ2z2hw0SXP/rRTTkU2nGDFsz6/oZ6Fbyq9mSV/xQralC90RgMrQYjQVEO5VN967JrF4jmS7MZIN6oj0GXYpcSlNMEcVBWTdBVOLP3U9wBpBwmrD10xBBnjV9UnF8RWbXyWB9p7q594XQvjTlHlkihceUlHysd6tWIVq/OaI3VXQBS//mTbFGS/+JfL42eYKxqUKCZv8Wlwgtlu4PkCt2wCp9MeBaRdiF8kihmC8bzsQzkxIRt7OgO4iw8Hylabehu7vUmbRnVp+FuWpFh2paJHAkDzRxsFAJub+LLF/lPqz7IcEcpSl9Z6FWD1IuwZRfz48VSdLi1xC2RrHbZYiO3gofxz3Xi79M4KaLvS1zKfVNxR9NqjCGhjuaPAIx7AtyUCP6wxBpLs7+dQMzcbIUj4jR1ww3bc+y6NxZDgkg4X4U6pUbIf0tdpMp86tN1WifWVRhYLkRyNcCbbJrUyt4jOqfeB7F5CMspLPxQXEJGFwg9UtBR0KGFJPZUJeEiRD5r4V9I2tEVgnO67Rh/VObJogVewQO7ia2Gh1G0560O
 TleWL/zo
 B/HmsksKE2ec3XrPZoKg2JLJpcH14N8agNHBonsCaskSfIp9tbF+c1u0WZHIbACgDZYKztw+91BerjBKK+CBqkyNhW8YS3XrB6Srdw2Ci0/0ICRcDnI5igb3iWLbnQcl5PrX0oY2eLThPXgf8Q00c5LIGcswqPHS/xwmbaagPJotkrUsRUllAHTPAEUVlFJP9N4GowKMs/WMLsSEgEKgOmMcdM0xNbL4HIG3yr75Y+zaimcDPnO7djIT1gEHo67cOIo72vW/BPTQD5RpRTdjSZ96ttsQp6xmg/TlZ5wXDC1SuJmkJWTHhdyNWR7ACrDui3FKgdUVmEYzLNjNFjhx5mNCvZGT6JekaeckkgRJoBbahYgL0Zdw0jISule0RxSK3cIxDoNl19vLJh1p5QSiK8WyEqbxqOHTMSIiqhWWoQIDtIsrropiiAc7kxkUmBVCTjzYlLMYzXZsPyOW1/KpoybjeOUe+QmIWjZ9XFuZ1LMH/owryDB4fLMiO8p9EQ9eIJUnuWgqM+4N1799ZgloRwuaBWC4vncjXhBxrOIZGOfew2hyp/lL2Mzoo2p1qS39Ne5NFbJ6xvNfsU6kDe6Chw76mtRMMx/tLxbO6mh3v+rzqeic=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

register_for_each_vma() walks every mapping of the probed file while
holding dup_mmap_sem for writing. As it visits each mapping it may sleep on
the mmap_lock of the owning process. Meanwhile fork() takes dup_mmap_sem
for reading. The semaphore keeps fork() from adding a child mapping after
register_for_each_vma() has collected them. But one process with a busy
mmap_lock can stall every fork() in the system.

Remove the semaphore and let the two sides detect each other instead.
register_for_each_vma() raises a per-file counter before it collects the
mappings. dup_mmap() checks this counter under i_mmap_lock after inserting
each child VMA, in case that VMA was added too late to be collected. On the
fork side, a new flag "in_fork" is set on the child mm's uprobes_state.
register_for_each_vma() checks the flag to identify when it has reached the
child too early. In both cases the breakpoint installation/removal is
queued on the child mm's uprobes_state for deferred fixup after the new mm
has been fully set up and assigned to the child's task->mm.

Deferred fixups for the child mm are run under its mmap_lock immediately
after copy_mm(), and then the in_fork flag is cleared before unlocking.
Fixups whose address no longer maps the probed instruction are skipped. For
the remainder, filter_chain() determines if the breakpoint needs to be
installed or removed.

A fixup that fails to install or remove a breakpoint does not cause failure
of fork(). A failed install is ignored, as in uprobe_mmap(). If removal
fails, the uprobe is kept (with a warning) so that the breakpoint left in
the child can still be handled. What can cause fork() to fail is allocating
the fixup in dup_mmap(), similar to how -ENOMEM from dup_userfaultfd() is
handled.

The counters are stored in a static hash table of 256 entries, keyed by
address_space pointer. This is a tradeoff to avoid adding extra fields to
the address_space struct. A collision can queue an unneeded fixup, but
during flush there will be nothing to install or remove.

On a VM with 8 CPUs, a uprobe was toggled 30 times on a file mapped by two
processes. One kept its mmap_lock busy through repeated madvise()
POPULATE_READ and DONTNEED calls on an 8GB mapping. The other called fork()
and waitpid() in a loop and timed each fork() call. The data below shows
the median of the slowest fork() during each toggle.

uprobe action  unpatched  patched
enabling       204 ms     0.24 ms
disabling      256 ms     0.29 ms

With no uprobes, fork() latency stays within about 1% of the unpatched
kernel.

Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 include/linux/uprobes.h |  32 +++++++--
 kernel/events/uprobes.c | 154 ++++++++++++++++++++++++++++++++++++----
 kernel/fork.c           |  12 ++--
 mm/mmap.c               |  12 ++++
 4 files changed, 183 insertions(+), 27 deletions(-)

diff --git a/include/linux/uprobes.h b/include/linux/uprobes.h
index 43b250bff162..e59c98df80e3 100644
--- a/include/linux/uprobes.h
+++ b/include/linux/uprobes.h
@@ -11,7 +11,9 @@
  * Copyright (C) 2011-2012 Red Hat, Inc., Peter Zijlstra
  */
 
+#include <linux/atomic.h>
 #include <linux/errno.h>
+#include <linux/hash.h>
 #include <linux/rbtree.h>
 #include <linux/types.h>
 #include <linux/wait.h>
@@ -20,6 +22,7 @@
 #include <linux/mutex.h>
 
 struct uprobe;
+struct address_space;
 struct vm_area_struct;
 struct mm_struct;
 struct inode;
@@ -187,8 +190,20 @@ struct xol_area;
 
 struct uprobes_state {
 	struct xol_area		*xol_area;
+	struct list_head	pending_fixups;
+	bool			in_fork;	/* protected by mmap_lock */
 };
 
+#define UPROBES_FORK_DEFERRED_BITS	8
+extern atomic_t uprobes_fork_deferred[1 << UPROBES_FORK_DEFERRED_BITS];
+
+static inline bool uprobes_fork_deferred_check(struct address_space *mapping)
+{
+	u32 idx = hash_ptr(mapping, UPROBES_FORK_DEFERRED_BITS);
+
+	return atomic_read(&uprobes_fork_deferred[idx]);
+}
+
 typedef int (*uprobe_write_verify_t)(struct page *page, unsigned long vaddr,
 				     uprobe_opcode_t *insn, int nbytes, void *data);
 
@@ -210,9 +225,9 @@ extern void uprobe_unregister_nosync(struct uprobe *uprobe, struct uprobe_consum
 extern void uprobe_unregister_sync(void);
 extern int uprobe_mmap(struct vm_area_struct *vma);
 extern void uprobe_munmap(struct vm_area_struct *vma, unsigned long start, unsigned long end);
-extern void uprobe_start_dup_mmap(void);
-extern void uprobe_end_dup_mmap(void);
 extern void uprobe_dup_mmap(struct mm_struct *oldmm, struct mm_struct *newmm);
+extern int uprobe_queue_fixup(struct vm_area_struct *vma);
+extern void uprobe_flush_pending_mm(struct mm_struct *mm);
 extern void uprobe_free_utask(struct task_struct *t);
 extern void uprobe_copy_process(struct task_struct *t, u64 flags);
 extern int uprobe_post_sstep_notifier(struct pt_regs *regs);
@@ -275,16 +290,21 @@ static inline void
 uprobe_munmap(struct vm_area_struct *vma, unsigned long start, unsigned long end)
 {
 }
-static inline void uprobe_start_dup_mmap(void)
+static inline void
+uprobe_dup_mmap(struct mm_struct *oldmm, struct mm_struct *newmm)
 {
 }
-static inline void uprobe_end_dup_mmap(void)
+static inline int uprobe_queue_fixup(struct vm_area_struct *vma)
 {
+	return 0;
 }
-static inline void
-uprobe_dup_mmap(struct mm_struct *oldmm, struct mm_struct *newmm)
+static inline void uprobe_flush_pending_mm(struct mm_struct *mm)
 {
 }
+static inline bool uprobes_fork_deferred_check(struct address_space *mapping)
+{
+	return false;
+}
 static inline void uprobe_notify_resume(struct pt_regs *regs)
 {
 }
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index c47b1ee266d5..0cfc65242e1a 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -21,7 +21,6 @@
 #include <linux/swap.h>		/* folio_free_swap */
 #include <linux/ptrace.h>	/* user_enable_single_step */
 #include <linux/kdebug.h>	/* notifier mechanism */
-#include <linux/percpu-rwsem.h>
 #include <linux/task_work.h>
 #include <linux/shmem_fs.h>
 #include <linux/khugepaged.h>
@@ -51,7 +50,21 @@ static seqcount_rwlock_t uprobes_seqcount = SEQCNT_RWLOCK_ZERO(uprobes_seqcount,
 static struct mutex uprobes_mmap_mutex[UPROBES_HASH_SZ];
 #define uprobes_mmap_hash(v)	(&uprobes_mmap_mutex[((unsigned long)(v)) % UPROBES_HASH_SZ])
 
-DEFINE_STATIC_PERCPU_RWSEM(dup_mmap_sem);
+atomic_t uprobes_fork_deferred[1 << UPROBES_FORK_DEFERRED_BITS] __read_mostly;
+
+static void uprobes_fork_deferred_inc(struct address_space *mapping)
+{
+	u32 idx = hash_ptr(mapping, UPROBES_FORK_DEFERRED_BITS);
+
+	atomic_inc(&uprobes_fork_deferred[idx]);
+}
+
+static void uprobes_fork_deferred_dec(struct address_space *mapping)
+{
+	u32 idx = hash_ptr(mapping, UPROBES_FORK_DEFERRED_BITS);
+
+	atomic_dec(&uprobes_fork_deferred[idx]);
+}
 
 /* Covers return_instance's uprobe lifetime. */
 DEFINE_STATIC_SRCU_FAST_UPDOWN(uretprobes_srcu);
@@ -119,6 +132,13 @@ struct xol_area {
 	unsigned long			vaddr;		/* Page(s) of instruction slots */
 };
 
+struct uprobe_fixup {
+	struct list_head list;
+	struct uprobe *uprobe;
+	struct file *file;
+	unsigned long vaddr;
+};
+
 static void uprobe_warn(struct task_struct *t, const char *msg)
 {
 	pr_warn("uprobe: %s:%d failed to %s\n", t->comm, t->pid, msg);
@@ -1271,14 +1291,45 @@ build_map_info(struct address_space *mapping, loff_t offset, bool is_register)
 	return curr;
 }
 
+static void free_uprobe_fixup(struct uprobe_fixup *fixup)
+{
+	list_del(&fixup->list);
+	put_uprobe(fixup->uprobe);
+	fput(fixup->file);
+	kfree(fixup);
+}
+
+/* Queue the fixup in the associated mm-specific uprobes_state. */
+static int __queue_uprobe_fixup(struct uprobe *uprobe,
+		struct vm_area_struct *vma, unsigned long vaddr)
+{
+	struct uprobe_fixup *fixup;
+
+	mmap_assert_write_locked(vma->vm_mm);
+
+	fixup = kmalloc_obj(*fixup);
+	if (!fixup)
+		return -ENOMEM;
+
+	fixup->uprobe = get_uprobe(uprobe);
+	fixup->file = get_file(vma->vm_file);
+	fixup->vaddr = vaddr;
+	list_add_tail(&fixup->list,
+		&vma->vm_mm->uprobes_state.pending_fixups);
+
+	return 0;
+}
+
 static int
 register_for_each_vma(struct uprobe *uprobe, struct uprobe_consumer *new)
 {
+	struct inode *inode = uprobe->inode;
 	bool is_register = !!new;
 	struct map_info *info;
 	int err = 0;
 
-	percpu_down_write(&dup_mmap_sem);
+	uprobes_fork_deferred_inc(inode->i_mapping);
+
 	info = build_map_info(uprobe->inode->i_mapping,
 					uprobe->offset, is_register);
 	if (IS_ERR(info)) {
@@ -1312,7 +1363,9 @@ register_for_each_vma(struct uprobe *uprobe, struct uprobe_consumer *new)
 		    vaddr_to_offset(vma, info->vaddr) != uprobe->offset)
 			goto unlock;
 
-		if (is_register) {
+		if (mm->uprobes_state.in_fork) {
+			err |= __queue_uprobe_fixup(uprobe, vma, info->vaddr);
+		} else if (is_register) {
 			/* consult only the "caller", new consumer. */
 			if (consumer_filter(new, mm))
 				err = install_breakpoint(uprobe, vma, info->vaddr);
@@ -1328,7 +1381,7 @@ register_for_each_vma(struct uprobe *uprobe, struct uprobe_consumer *new)
 		info = free_map_info(info);
 	}
  out:
-	percpu_up_write(&dup_mmap_sem);
+	uprobes_fork_deferred_dec(inode->i_mapping);
 	return err;
 }
 
@@ -1562,6 +1615,81 @@ static void build_probe_list(struct inode *inode,
 	read_unlock(&uprobes_treelock);
 }
 
+/*
+ * Use to defer breakpoint installation/removal for given VMA
+ * when fork is in progress.
+ */
+int uprobe_queue_fixup(struct vm_area_struct *vma)
+{
+	struct list_head candidate_uprobes;
+	struct uprobe *uprobe, *u;
+	struct inode *inode;
+	int ret = 0;
+
+	if (!valid_vma(vma, false))
+		return 0;
+
+	inode = file_inode(vma->vm_file);
+	if (!inode)
+		return 0;
+
+	mutex_lock(uprobes_mmap_hash(inode));
+	build_probe_list(inode, vma, vma->vm_start, vma->vm_end, &candidate_uprobes);
+	list_for_each_entry_safe(uprobe, u, &candidate_uprobes, pending_list) {
+		unsigned long vaddr = offset_to_vaddr(vma, uprobe->offset);
+
+		list_del_init(&uprobe->pending_list);
+
+		if (ret)
+			goto loop_put;
+
+		ret = __queue_uprobe_fixup(uprobe, vma, vaddr);
+
+loop_put:
+		put_uprobe(uprobe);
+	}
+	mutex_unlock(uprobes_mmap_hash(inode));
+
+	return ret;
+}
+
+/* Use after fork to drain pending fixups for given mm. */
+void uprobe_flush_pending_mm(struct mm_struct *mm)
+{
+	struct uprobes_state *state = &mm->uprobes_state;
+	struct list_head *fixup_list = &state->pending_fixups;
+	struct uprobe_fixup *fixup, *f;
+
+	mmap_write_lock(mm);
+
+	list_for_each_entry_safe(fixup, f, fixup_list, list) {
+		struct vm_area_struct *vma;
+
+		vma = find_vma(mm, fixup->vaddr);
+		if (!vma || (fixup->vaddr < vma->vm_start) || !valid_vma(vma, false))
+			goto loop_discard;
+		if (file_inode(vma->vm_file) != fixup->uprobe->inode)
+			goto loop_discard;
+		if (vaddr_to_offset(vma, fixup->vaddr) != fixup->uprobe->offset)
+			goto loop_discard;
+
+		if (filter_chain(fixup->uprobe, mm)) {
+			if (valid_vma(vma, true))
+				install_breakpoint(fixup->uprobe, vma, fixup->vaddr);
+		} else if (remove_breakpoint(fixup->uprobe, vma, fixup->vaddr) &&
+				!fatal_signal_pending(current)) {
+			uprobe_warn(current, "remove after fork, leaking uprobe");
+			get_uprobe(fixup->uprobe);
+		}
+
+loop_discard:
+		free_uprobe_fixup(fixup);
+	}
+
+	state->in_fork = false;
+	mmap_write_unlock(mm);
+}
+
 /* @vma contains reference counter, not the probed instruction. */
 static int delayed_ref_ctr_inc(struct vm_area_struct *vma)
 {
@@ -1815,6 +1943,10 @@ static struct xol_area *get_xol_area(void)
 void uprobe_clear_state(struct mm_struct *mm)
 {
 	struct xol_area *area = mm->uprobes_state.xol_area;
+	struct uprobe_fixup *fixup, *f;
+
+	list_for_each_entry_safe(fixup, f, &mm->uprobes_state.pending_fixups, list)
+		free_uprobe_fixup(fixup);
 
 	mutex_lock(&delayed_uprobe_lock);
 	delayed_uprobe_remove(NULL, mm);
@@ -1828,18 +1960,10 @@ void uprobe_clear_state(struct mm_struct *mm)
 	kfree(area);
 }
 
-void uprobe_start_dup_mmap(void)
-{
-	percpu_down_read(&dup_mmap_sem);
-}
-
-void uprobe_end_dup_mmap(void)
-{
-	percpu_up_read(&dup_mmap_sem);
-}
-
 void uprobe_dup_mmap(struct mm_struct *oldmm, struct mm_struct *newmm)
 {
+	newmm->uprobes_state.in_fork = true;
+
 	if (mm_flags_test(MMF_HAS_UPROBES, oldmm)) {
 		mm_flags_set(MMF_HAS_UPROBES, newmm);
 		/* unconditionally, dup_mmap() skips VM_DONTCOPY vmas */
diff --git a/kernel/fork.c b/kernel/fork.c
index 120a56756abc..de8f997e7f74 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1077,6 +1077,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
 {
 #ifdef CONFIG_UPROBES
 	mm->uprobes_state.xol_area = NULL;
+	INIT_LIST_HEAD(&mm->uprobes_state.pending_fixups);
+	mm->uprobes_state.in_fork = false;
 #endif
 }
 
@@ -1533,23 +1535,21 @@ static struct mm_struct *dup_mm(struct task_struct *tsk,
 	if (!mm)
 		goto fail_nomem;
 
-	uprobe_start_dup_mmap();
 	if (mmap_write_lock_killable(oldmm)) {
 		free_mm(mm);
-		goto fail_uprobe;
+		goto fail_nomem;
 	}
 
 	memcpy(mm, oldmm, sizeof(*mm));
 
 	if (!mm_init(mm, tsk)) {
 		mmap_write_unlock(oldmm);
-		goto fail_uprobe;
+		goto fail_nomem;
 	}
 
 	err = dup_mmap(mm, oldmm);
 	if (err)
 		goto free_pt;
-	uprobe_end_dup_mmap();
 
 	mm->hiwater_rss = get_mm_rss(mm);
 	mm->hiwater_vm = mm->total_vm;
@@ -1566,8 +1566,6 @@ static struct mm_struct *dup_mm(struct task_struct *tsk,
 	mmput(mm);
 	if (!err)
 		return NULL;
-fail_uprobe:
-	uprobe_end_dup_mmap();
 fail_nomem:
 	return NULL;
 }
@@ -2328,6 +2326,8 @@ __latent_entropy struct task_struct *copy_process(
 	retval = copy_mm(clone_flags, p);
 	if (retval)
 		goto bad_fork_cleanup_signal;
+	if (p->mm && !(clone_flags & CLONE_VM))
+		uprobe_flush_pending_mm(p->mm);
 	retval = user_events_fork(p, clone_flags);
 	if (retval)
 		goto bad_fork_cleanup_mm;
diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..a2a4ba5cf66d 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1712,6 +1712,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 	unsigned long charge = 0;
 	LIST_HEAD(uf);
 	VMA_ITERATOR(vmi, mm, 0);
+	bool needs_uprobes_fixup;
 
 	mmap_assert_write_locked(oldmm);
 	flush_cache_dup_mm(oldmm);
@@ -1733,6 +1734,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 	for_each_vma(vmi, mpnt) {
 		struct file *file;
 
+		needs_uprobes_fixup = false;
 		retval = vma_start_write_killable(mpnt);
 		if (retval < 0)
 			goto loop_out;
@@ -1806,6 +1808,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			/* insert tmp into the share list, just after mpnt */
 			mapping_rmap_tree_insert_after(tmp, mpnt, mapping);
 			flush_dcache_mmap_unlock(mapping);
+			if (unlikely(uprobes_fork_deferred_check(mapping)))
+				needs_uprobes_fixup = true;
 			i_mmap_unlock_write(mapping);
 		}
 
@@ -1816,6 +1820,14 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			mpnt = vma_next(&vmi);
 			goto loop_out;
 		}
+
+		if (unlikely(needs_uprobes_fixup)) {
+			retval = uprobe_queue_fixup(tmp);
+			if (retval) {
+				mpnt = vma_next(&vmi);
+				goto loop_out;
+			}
+		}
 	}
 	/* a new mm has just been created */
 	retval = arch_dup_mmap(oldmm, mm);
-- 
2.56.1


