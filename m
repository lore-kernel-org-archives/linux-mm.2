Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3553606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrvCldz1
Received: by kanga.kvack.org (Postfix)
	id E56F56B05E1; Mon,  7 Dec 2026 10:14:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE1126B05E2; Mon,  7 Dec 2026 10:14:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C33996B05E3; Mon,  7 Dec 2026 10:14:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8C4766B05E1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:14:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1C5031C4489
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:14:17 +0000 (UTC)
X-FDA: 85517532954.04.FDD9902
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id 33A9F160018
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:14:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MrvCldz1;
	spf=pass (imf08.hostedemail.com: domain of jiangshanlai@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656455;
	b=eklswr3r3KHJeFULJCuDIgbaYU/jIe8PJbmRLLacZkdIJ5/m2La0zjjAeeIAVmpmyf/Y4z
	oqyf86Q2g3LTYf5CXaQINho98ukmRiUgsNS7II7r0nhg1DAW+6aKSnvJWk6SXgRHd1yq/7
	rmD/qrr3VF0LlPaaUSD0Dl0Sy8FdDEQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
	b=PkALG6SqursK4STDprjzVshciq0eRojAJ9PFonqR4m0v2jKErXLPgsLaFWLKy/f6CJTLdO
	83uG2pey2+0j66w5wLXNhqqS6SyA/k3PmpRKM0f4tRDbaP5FAtSEjm2GmtY3I6AjYYEhbq
	vABrKWgpTZZODHa2VVebpcLSnhFREFo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MrvCldz1;
	spf=pass (imf08.hostedemail.com: domain of jiangshanlai@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=jiangshanlai@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so3658365eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656454; x=1797261254; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
        b=MrvCldz1oyommTnJKz6sacZzSE44CLk6advryayfuE3qaa5p1HhCnYY2GxRt1Xp1QJ
         KoIA19J17l1oMGklCfBMdWRIiX+kmBZumDZKq9KwQGfRs0pQoJcgB5b3A/Ww6Z+QvqHT
         5B7abCfde4iynKNSB+nzPnEXaiK1M5sMjvwQCm+ynMmmzf0LLUgYbjLUyPGnY5gJPxc2
         EjOvAYQR6lIBaSTeVxTmye8S87T7THUCRErkWkqe/8kLs2RAKAVEnSIiCjs8B1tjen0n
         5t+VehnlBmHJXjXdU4UsDqq8AMfR9U/sYKZgihT5AeFVJ+CU8DkTSIiSr23S9j8xtfT7
         oRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656454; x=1797261254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
        b=ylBeBiND7XECUGT4IPD16m/kBEw+Y5Fg0h3L2pSyqImAGVGzTtWEbt0q6Hf9JTGsxA
         nkDrjoIOdB6JnlTKbTWWrVw2jCAGZ/3JyrPDTIxMyxS1pibdsIUpefgXFLcumvviwkxV
         7Z905idoSNqV66mLCYrcKDag20A7LDzC6iHuYLjjdsR4H7Y+/4i5398lO9+r71bl4VeE
         y7klS25mtauk5dUydZK7RgrUFhSbKzAgLQTKItFG6ZQVyjKriT60oyOL5+4tm8uLnme9
         RTduJJzVjBhqdekUDIYAG/rGZeYJPg7d9HTPbrfiaqxSTC/j0IjXXmIzG6KqLoZu2+ie
         T7eA==
X-Forwarded-Encrypted: i=1; AL+hErFYD5HnqGdsVU8gnZLBjmOW9bx6bLyfKQ/wAqJkG/N8FhcOKd2JMJuMIu8MOIis7Dm4jzE+wxoTqQ==@kvack.org
X-Gm-Message-State: APuU4Z+9bDcg08ndT61WNn7eGxj1gMBXCsqQUU4CLFcx95OxEduXb1bI
	q9G9VTwqF+ZXdjY1FWjRsDFVTnI7QA2eY/zORM7IzUs64malpGDteBML
X-Gm-Gg: AZFdTZcM8oZ+DVhrx0DJu60VlohJ3bPb1/yxyeFwsHKa+PpDjveBV6y1IHse293rDpo
	IwZXhHFc8cIwUi3buCD9+65EbLYvYrwK6GYmxBRHJ+KZBo6s8QAUew8VmiBlMd5FOc5xkp6bTpo
	kVeDVXXCajbdU9WdenIPnspgGScQIfDC2UnJEsZMgWUS6P47JiFb/lMR8n4ISS7IHGPsR1mWnl7
	3XhkfeJrMiJIX6e1AEAO5Fywm5F+BZEGBBHyL87T7sYI0bQffs+PrYoJ4znJZbw3FSV8Jr9zGm3
	mSOv+4YtqmXOKAKvtXy9NYsrtDVsLYzI9ay9iUPnQAf4QKJqu5Gu0OykKoD/oQBDyyd91iMb+xx
	J+HwOUy0BD8ubSgBNKNkd8R32blxAX2csznwm910RIdrrKTg2Yi4//SIKWO7jBey5OM50ucj8uy
	AQvlFbqip8C67oKxuGmDhLS5lNohidx2kAPQ9WplGzRVm20DIuQjnBugLlgNkE6HsVS0mv9sf/0
	EaL2CzJ6U5b54OjK0+jrz8/t+kcE1jXYuY+3JdsOr3VFN1tv9g6FsKbX34y9dpjae4Xa7KRdhcf
	RsZuV8nuLokW+Fvu26WxxUOfEg0r+6bvZRLu2XNFbY70COMwi3YhBVoVjts2lkoyUMzFsZzrX2u
	YQZ31icliEdON
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr10941550eec.25.1796656453491;
        Mon, 07 Dec 2026 07:14:13 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm47785692eec.19.2026.12.07.07.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:14:13 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
Date: Mon,  7 Dec 2026 23:14:00 +0800
Message-Id: <20261207151400.91251-3-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207151400.91251-1-jiangshanlai@gmail.com>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 33A9F160018
X-Stat-Signature: e18cxb9zeszxwyxz9w5dqkmq9jze56oz
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796656455-103885
X-HE-Meta: U2FsdGVkX19Vd/n9xtId44APnvYNvvGslsdFLPbZUvInxS3hMKEEZCPEaOnoEhi1RJ9zqeUhC+X+pa7v2i//pHbajnMVsOR544tZ+sbJ/3Tp/Ihy0PdZRjvV5XbCHiCBS6V/t9mZumEQCctQrNjVteEyOskyLKyZ6eHqX4FuR71Da+N1aa+uRHMCCsh2ji+lc/lQw7+6K0p3alYi0O6AMf+bd5QnkC4L16aHpK37cDVoZ6k+AfFOtk6m2K/53aPbzcDV3qzBIfBVC263CT/6H6t8139AYUr95KaaehHhosJ8nqI24KLcCCnHGpGNWFDj5yzEYO/eu1W6rsPbW6ZdTo5CeziwcIYXqgzqYdG0/FiGCZ/0cPjOlqYcZK741poOz7hyUivqvDydA7aD8vDhcGVxswn6ADoLUIgZAglBb1GZCoh+ZAU6ww16oUQtnyO+V09/kaoyiV+1bHRYO6yLxHQxUT+hreREqh11FahS+b8hO27pEfNvHL6eCNs1JLnTSSSJrZsy4gxeNDvLTw72Fbt/0vBFtbL26g3m5rjYgUhQd5EQQtPLmivRn0x3gyuTgSSSDz5JfBu9jAWcGUX6327qhV95DFniV+FBpaQrKd6IQbfFDsm98iLmXPT1ppv9Oh7GcX32XS11G/czlKf4wLFE+VdLwdaWmT7UwIkTCXjj4biUA5xSNwBMOPgFMa4cGbSKkkF9uvFoE20uMVnn6IHCrwtcIMB18zCmnQw6jJ1sU4UitILKkncp6uTYX72UY7WXQGqtLmcAMp3o7stMoLeftxu44ndhxTAKGzPgUSVl9ar6B4AkBL9hCJZhkOptbtuxFcVW9uK5YuXunp5LvGiqi8DPxZCA1lUmQx5SYqwtdB2X962VOA6rL/3H4nuSZkBy+Rbk2OZNeofloZkbi2XKlj/PzWMaRR03vPlucxmi2sNI++8phkge00GENATFLvbYbbqCKQjJkSznDvr
 AGYXguW5
 ymXt4aRag7AG1qfptWMnCziv7+4U7xtjs2SyGCl4unVILAR0tkLkDUci3S5L60Q8ibQ0M9x6gd8Da2Z80zjEnsCsblo4XTErCzwrhvgh4n+lA1Dc9bJnqyLcRnjyn1fxGxKLKT0WOnxnj4175hUL8IX3yIw9qmNeESyjEoE2RxkHK+IZh4nFkFbToyWxIBGAviyqgtYAgN10hu0fmW51fHcGU/hoWz/PQ9nFFjrxK0GCKROcvUS9heZB4qHvup3rGAKaYW+untbvSH2ZRkAh1ipxhAKFEor7D+1gfCFrDpn8U9g43DH9XRwj0pDpHR7W3jKzCf3HaROEgUIEtOMlcF33RccrzuJvqYAGoUEFaxo+iy8qOB4KfFBhfRKThAYJ/ICSbzR7HEpJNbetrMiauT1pJ4mRx7WuKe6xrJpje69yqHBDRK90iqZBcHpKqVkB8vOWR0IAxVh4xD1+IqJ1dEFIEhUFoaC4nS7zpZTWM4F6V+K2GkVWDIyNfAqeFjbD1ShB9LUvBE4CG2pbywn0S9yj8/GoJNdgN+q1QoCyE8SE+WrVcc8zh6NhzMxBe8wU5qNspeFW2szlzrR3Urc/HRvWRvyk26Q84QIHw/g5wN4vB4rcN+v8lkRp+eepmJHL94clP7eNQ/yd2fWnA6Pbzod9DNXWCtC4G1eUqKca8VoSHYLd5VuM3BSMgVaCGJLifjv8FvxrXkrFQgdRHaQznfiBIMdxe3qMEch7MKcUwts71tHHXwGvgoQNPsGlY4zavX3rFxwBDhRouxK+A62Exd8KVi6u6TwOI/k1D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Reading a fault moves its wait entry between two queues. A concurrent
waker can see both queues empty during that move, so it needs a
sequence counter to retry the lockless check.

Keep each fault on one wait queue until it is woken or withdrawn. Give
the stack waiter a second list entry for unread faults, protected by
the same lock. Insert faults at the head of the unread list and read
from its tail to preserve FIFO delivery. A read now removes only the
unread entry, so range wakeups can check a single queue and refile_seq
can go away.

Unlink the unread entry before publishing removal of the wait entry
with list_del_init_careful(). The faulting task can then use
list_empty_careful() to tell when it can release its stack waiter.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 Documentation/admin-guide/mm/userfaultfd.rst |   2 +-
 include/linux/userfaultfd_k.h                |  14 +-
 mm/userfaultfd.c                             | 243 ++++---------------
 3 files changed, 52 insertions(+), 207 deletions(-)

diff --git a/Documentation/admin-guide/mm/userfaultfd.rst b/Documentation/admin-guide/mm/userfaultfd.rst
index 783d969f0e28..a3bf14f1b2ec 100644
--- a/Documentation/admin-guide/mm/userfaultfd.rst
+++ b/Documentation/admin-guide/mm/userfaultfd.rst
@@ -532,7 +532,7 @@ never traps on its own ::
                       off, len);
             /*
              * Wake any vCPU blocked on the RWP fault for this range:
-             * fallocate() does not iterate ctx->fault_pending_wqh.
+             * fallocate() does not wake userfaultfd waiters.
              */
             ioctl(uffd, UFFDIO_WAKE, &(struct uffdio_range){
                 .start = (uintptr_t)guest_mem + off, .len = len });
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 5768a3902c7c..5ecb3dc981d2 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -36,13 +36,9 @@
 #define UFFD_SHARED_FCNTL_FLAGS (O_CLOEXEC | O_NONBLOCK)
 
 /*
- * Start with fault_pending_wqh and fault_wqh so they're more likely
- * to be in the same cacheline.
- *
  * Locking order:
  *	fd_wqh.lock
- *		fault_pending_wqh.lock
- *			fault_wqh.lock
+ *		fault_wqh.lock
  *		event_wqh.lock
  *
  * To avoid deadlocks, IRQs must be disabled when taking any of the above locks,
@@ -50,16 +46,14 @@
  * also taken in IRQ context.
  */
 struct userfaultfd_ctx {
-	/* waitqueue head for the pending (i.e. not read) userfaults */
-	wait_queue_head_t fault_pending_wqh;
-	/* waitqueue head for the userfaults */
+	/* All waiting faults, including those already read by userspace. */
 	wait_queue_head_t fault_wqh;
+	/* Unread faults, newest first, protected by fault_wqh.lock. */
+	struct list_head pending;
 	/* waitqueue head for the pseudo fd to wakeup poll/read */
 	wait_queue_head_t fd_wqh;
 	/* waitqueue head for events */
 	wait_queue_head_t event_wqh;
-	/* a refile sequence protected by fault_pending_wqh lock */
-	seqcount_spinlock_t refile_seq;
 	/* pseudo fd refcounting */
 	refcount_t refcount;
 	/* userfaultfd syscall flags */
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 086eb9f75481..e0466f94c1b7 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2434,6 +2434,7 @@ struct userfaultfd_unmap_ctx {
 struct userfaultfd_wait_queue {
 	struct uffd_msg msg;
 	wait_queue_entry_t wq;
+	struct list_head pending;
 	struct userfaultfd_ctx *ctx;
 };
 
@@ -2485,6 +2486,15 @@ bool userfaultfd_wp_unpopulated(struct vm_area_struct *vma)
 	return userfaultfd_features(ctx) & UFFD_FEATURE_WP_UNPOPULATED;
 }
 
+static void userfaultfd_remove_fault(struct userfaultfd_wait_queue *uwq)
+{
+	lockdep_assert_held(&uwq->ctx->fault_wqh.lock);
+	/* read() may already have removed the pending entry. */
+	list_del_init(&uwq->pending);
+	/* Publish removal of both entries before the faulting task returns. */
+	list_del_init_careful(&uwq->wq.entry);
+}
+
 static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 				     int wake_flags, void *key)
 {
@@ -2502,20 +2512,8 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 		    start + len <= uwq->msg.arg.pagefault.address))
 		goto out;
 	ret = wake_up_state(wq->private, mode);
-	if (ret) {
-		/*
-		 * Wake only once, autoremove behavior.
-		 *
-		 * After the effect of list_del_init is visible to the other
-		 * CPUs, the waitqueue may disappear from under us, see the
-		 * !list_empty_careful() in handle_userfault().
-		 *
-		 * try_to_wake_up() has an implicit smp_mb(), and the
-		 * wq->private is read before calling the extern function
-		 * "wake_up_state" (which in turns calls try_to_wake_up).
-		 */
-		list_del_init(&wq->entry);
-	}
+	if (ret)
+		userfaultfd_remove_fault(uwq);
 out:
 	return ret;
 }
@@ -2541,10 +2539,9 @@ static void userfaultfd_ctx_get(struct userfaultfd_ctx *ctx)
 static void userfaultfd_ctx_put(struct userfaultfd_ctx *ctx)
 {
 	if (refcount_dec_and_test(&ctx->refcount)) {
-		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_pending_wqh.lock));
-		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_pending_wqh));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_wqh.lock));
 		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_wqh));
+		VM_WARN_ON_ONCE(!list_empty(&ctx->pending));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->event_wqh.lock));
 		VM_WARN_ON_ONCE(waitqueue_active(&ctx->event_wqh));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fd_wqh.lock));
@@ -2668,7 +2665,7 @@ static inline bool userfaultfd_huge_must_wait(struct userfaultfd_ctx *ctx,
 
 /*
  * Verify the pagetables are still not ok after having registered into
- * the fault_pending_wqh to avoid userland having to UFFDIO_WAKE any
+ * the fault_wqh to avoid userland having to UFFDIO_WAKE any
  * userfault that has already been resolved, if userfaultfd_read_iter and
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
@@ -2910,19 +2907,16 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	if (vma_is_hugetlb(vma))
 		hugetlb_vma_lock_read(vma);
 
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
+	spin_lock_irq(&ctx->fault_wqh.lock);
+	__add_wait_queue(&ctx->fault_wqh, &uwq.wq);
+	list_add(&uwq.pending, &ctx->pending);
 	/*
-	 * After the __add_wait_queue the uwq is visible to userland
-	 * through poll/read().
-	 */
-	__add_wait_queue(&ctx->fault_pending_wqh, &uwq.wq);
-	/*
-	 * The smp_mb() after __set_current_state prevents the reads
-	 * following the spin_unlock to happen before the list_add in
-	 * __add_wait_queue.
+	 * Order queue insertion before rechecking the page tables.
+	 * In wake_userfault(), wq_has_sleeper() orders the page table update
+	 * before the queue check.
 	 */
 	set_current_state(blocking_state);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	spin_unlock_irq(&ctx->fault_wqh.lock);
 
 	if (vma_is_hugetlb(vma)) {
 		must_wait = userfaultfd_huge_must_wait(ctx, vmf, reason);
@@ -2941,26 +2935,13 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	__set_current_state(TASK_RUNNING);
 
 	/*
-	 * Here we race with the list_del; list_add in
-	 * userfaultfd_ctx_read(), however because we don't ever run
-	 * list_del_init() to refile across the two lists, the prev
-	 * and next pointers will never point to self. list_add also
-	 * would never let any of the two pointers to point to
-	 * self. So list_empty_careful won't risk to see both pointers
-	 * pointing to self at any time during the list refile. The
-	 * only case where list_del_init() is called is the full
-	 * removal in the wake function and there we don't re-list_add
-	 * and it's fine not to block on the spinlock. The uwq on this
-	 * kernel stack can be released after the list_del_init.
+	 * Pairs with list_del_init_careful() in userfaultfd_remove_fault().
+	 * An empty entry means the waker is done accessing our stack waiter.
 	 */
 	if (!list_empty_careful(&uwq.wq.entry)) {
-		spin_lock_irq(&ctx->fault_pending_wqh.lock);
-		/*
-		 * No need of list_del_init(), the uwq on the stack
-		 * will be freed shortly anyway.
-		 */
-		list_del(&uwq.wq.entry);
-		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+		spin_lock_irq(&ctx->fault_wqh.lock);
+		userfaultfd_remove_fault(&uwq);
+		spin_unlock_irq(&ctx->fault_wqh.lock);
 	}
 
 	/*
@@ -3323,15 +3304,8 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
 
 	userfaultfd_release_all(mm, ctx);
 
-	/*
-	 * After no new page faults can wait on this fault_*wqh, flush
-	 * the last page faults that may have been already waiting on
-	 * the fault_*wqh.
-	 */
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL, &range);
-	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	/* Wake any remaining faults after detaching the VMAs. */
+	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
 
 	/* Flush pending events that may still wait on event_wqh */
 	wake_up_all(&ctx->event_wqh);
@@ -3341,37 +3315,6 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
-/* fault_pending_wqh.lock must be hold by the caller */
-static inline struct userfaultfd_wait_queue *find_userfault_in(
-		wait_queue_head_t *wqh)
-{
-	wait_queue_entry_t *wq;
-	struct userfaultfd_wait_queue *uwq;
-
-	lockdep_assert_held(&wqh->lock);
-
-	uwq = NULL;
-	if (!waitqueue_active(wqh))
-		goto out;
-	/* walk in reverse to provide FIFO behavior to read userfaults */
-	wq = list_last_entry(&wqh->head, typeof(*wq), entry);
-	uwq = container_of(wq, struct userfaultfd_wait_queue, wq);
-out:
-	return uwq;
-}
-
-static inline struct userfaultfd_wait_queue *find_userfault(
-		struct userfaultfd_ctx *ctx)
-{
-	return find_userfault_in(&ctx->fault_pending_wqh);
-}
-
-static inline struct userfaultfd_wait_queue *find_userfault_evt(
-		struct userfaultfd_ctx *ctx)
-{
-	return find_userfault_in(&ctx->event_wqh);
-}
-
 static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
 {
 	struct userfaultfd_ctx *ctx = file->private_data;
@@ -3388,19 +3331,9 @@ static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
 	 */
 	if (unlikely(!(file->f_flags & O_NONBLOCK)))
 		return EPOLLERR;
-	/*
-	 * lockless access to see if there are pending faults
-	 * __pollwait last action is the add_wait_queue but
-	 * the spin_unlock would allow the waitqueue_active to
-	 * pass above the actual list_add inside
-	 * add_wait_queue critical section. So use a full
-	 * memory barrier to serialize the list_add write of
-	 * add_wait_queue() with the waitqueue_active read
-	 * below.
-	 */
 	ret = 0;
-	smp_mb();
-	if (waitqueue_active(&ctx->fault_pending_wqh))
+	/* poll_wait() orders registration before these lockless checks. */
+	if (!list_empty(&ctx->pending))
 		ret = EPOLLIN;
 	else if (waitqueue_active(&ctx->event_wqh))
 		ret = EPOLLIN;
@@ -3442,59 +3375,25 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
 	LIST_HEAD(fork_event);
 	struct userfaultfd_ctx *fork_nctx = NULL;
 
-	/* always take the fd_wqh lock before the fault_pending_wqh lock */
+	/* Always take the fd_wqh lock before the fault_wqh lock. */
 	spin_lock_irq(&ctx->fd_wqh.lock);
 	__add_wait_queue(&ctx->fd_wqh, &wait);
 	for (;;) {
 		set_current_state(TASK_INTERRUPTIBLE);
-		spin_lock(&ctx->fault_pending_wqh.lock);
-		uwq = find_userfault(ctx);
+		spin_lock(&ctx->fault_wqh.lock);
+		uwq = list_last_entry_or_null(&ctx->pending, typeof(*uwq), pending);
 		if (uwq) {
-			/*
-			 * Use a seqcount to repeat the lockless check
-			 * in wake_userfault() to avoid missing
-			 * wakeups because during the refile both
-			 * waitqueue could become empty if this is the
-			 * only userfault.
-			 */
-			write_seqcount_begin(&ctx->refile_seq);
-
-			/*
-			 * The fault_pending_wqh.lock prevents the uwq
-			 * to disappear from under us.
-			 *
-			 * Refile this userfault from
-			 * fault_pending_wqh to fault_wqh, it's not
-			 * pending anymore after we read it.
-			 *
-			 * Use list_del() by hand (as
-			 * userfaultfd_wake_function also uses
-			 * list_del_init() by hand) to be sure nobody
-			 * changes __remove_wait_queue() to use
-			 * list_del_init() in turn breaking the
-			 * !list_empty_careful() check in
-			 * handle_userfault(). The uwq->wq.head list
-			 * must never be empty at any time during the
-			 * refile, or the waitqueue could disappear
-			 * from under us. The "wait_queue_head_t"
-			 * parameter of __remove_wait_queue() is unused
-			 * anyway.
-			 */
-			list_del(&uwq->wq.entry);
-			add_wait_queue(&ctx->fault_wqh, &uwq->wq);
-
-			write_seqcount_end(&ctx->refile_seq);
-
-			/* careful to always initialize msg if ret == 0 */
+			list_del_init(&uwq->pending);
 			*msg = uwq->msg;
-			spin_unlock(&ctx->fault_pending_wqh.lock);
+			spin_unlock(&ctx->fault_wqh.lock);
 			ret = 0;
 			break;
 		}
-		spin_unlock(&ctx->fault_pending_wqh.lock);
+		spin_unlock(&ctx->fault_wqh.lock);
 
 		spin_lock(&ctx->event_wqh.lock);
-		uwq = find_userfault_evt(ctx);
+		uwq = list_last_entry_or_null(&ctx->event_wqh.head,
+					      typeof(*uwq), wq.entry);
 		if (uwq) {
 			*msg = uwq->msg;
 
@@ -3622,48 +3521,11 @@ static ssize_t userfaultfd_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	}
 }
 
-static void __wake_userfault(struct userfaultfd_ctx *ctx,
-			     struct userfaultfd_wake_range *range)
-{
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	/* wake all in the range and autoremove */
-	if (waitqueue_active(&ctx->fault_pending_wqh))
-		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
-				     range);
-	if (waitqueue_active(&ctx->fault_wqh))
-		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, range);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
-}
-
 static __always_inline void wake_userfault(struct userfaultfd_ctx *ctx,
 					   struct userfaultfd_wake_range *range)
 {
-	unsigned seq;
-	bool need_wakeup;
-
-	/*
-	 * To be sure waitqueue_active() is not reordered by the CPU
-	 * before the pagetable update, use an explicit SMP memory
-	 * barrier here. PT lock release or mmap_read_unlock(mm) still
-	 * have release semantics that can allow the
-	 * waitqueue_active() to be reordered before the pte update.
-	 */
-	smp_mb();
-
-	/*
-	 * Use waitqueue_active because it's very frequent to
-	 * change the address space atomically even if there are no
-	 * userfaults yet. So we take the spinlock only when we're
-	 * sure we've userfaults to wake.
-	 */
-	do {
-		seq = read_seqcount_begin(&ctx->refile_seq);
-		need_wakeup = waitqueue_active(&ctx->fault_pending_wqh) ||
-			waitqueue_active(&ctx->fault_wqh);
-		cond_resched();
-	} while (read_seqcount_retry(&ctx->refile_seq, seq));
-	if (need_wakeup)
-		__wake_userfault(ctx, range);
+	if (wq_has_sleeper(&ctx->fault_wqh))
+		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, range);
 }
 
 static void wake_userfault_range(struct userfaultfd_ctx *ctx,
@@ -4396,11 +4258,7 @@ static int userfaultfd_set_mode(struct userfaultfd_ctx *ctx,
 	if (mode.enable & UFFD_FEATURE_RWP_ASYNC) {
 		struct userfaultfd_wake_range range = { .len = 0 };
 
-		spin_lock_irq(&ctx->fault_pending_wqh.lock);
-		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
-				     &range);
-		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
-		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
 	}
 
 	mmput(mm);
@@ -4726,18 +4584,12 @@ static long userfaultfd_ioctl(struct file *file, unsigned cmd,
 static void userfaultfd_show_fdinfo(struct seq_file *m, struct file *f)
 {
 	struct userfaultfd_ctx *ctx = f->private_data;
-	wait_queue_entry_t *wq;
-	unsigned long pending = 0, total = 0;
+	unsigned long pending, total;
 
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	list_for_each_entry(wq, &ctx->fault_pending_wqh.head, entry) {
-		pending++;
-		total++;
-	}
-	list_for_each_entry(wq, &ctx->fault_wqh.head, entry) {
-		total++;
-	}
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	spin_lock_irq(&ctx->fault_wqh.lock);
+	pending = list_count_nodes(&ctx->pending);
+	total = list_count_nodes(&ctx->fault_wqh.head);
+	spin_unlock_irq(&ctx->fault_wqh.lock);
 
 	/*
 	 * If more protocols will be added, there will be all shown
@@ -4766,11 +4618,10 @@ static void init_once_userfaultfd_ctx(void *mem)
 {
 	struct userfaultfd_ctx *ctx = (struct userfaultfd_ctx *) mem;
 
-	init_waitqueue_head(&ctx->fault_pending_wqh);
 	init_waitqueue_head(&ctx->fault_wqh);
+	INIT_LIST_HEAD(&ctx->pending);
 	init_waitqueue_head(&ctx->event_wqh);
 	init_waitqueue_head(&ctx->fd_wqh);
-	seqcount_spinlock_init(&ctx->refile_seq, &ctx->fault_pending_wqh.lock);
 }
 
 static int new_userfaultfd(int flags)
-- 
2.39.5 (Apple Git-154)


