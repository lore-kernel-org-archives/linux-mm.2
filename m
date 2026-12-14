Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B80CA606A682
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PT1+G5uz
Received: by kanga.kvack.org (Postfix)
	id A4D5D6B05C6; Mon, 14 Dec 2026 13:39:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FE2C6B05C9; Mon, 14 Dec 2026 13:39:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 915E46B05CA; Mon, 14 Dec 2026 13:39:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5C6286B05C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D54C280B46
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:25 +0000 (UTC)
X-FDA: 85543451490.25.C03CD57
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 00883180016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PT1+G5uz;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273564;
	b=Egbv+ukRE7HFBc+DcwGx2L9DHZa3fFymqtk6MwEQholiUyGSIsZPH2jdI4PjpJ15mzk7OS
	H4AfrZ2mXUjQHS4oLEm2Yt4qSkjVxmCCJO6d11si1vsoznSXIXFSK280u4ZFXkCiBrYLQ6
	L8NPRCvTtnE7VH+UCzENWnCBEoLsW2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g8UdEhP+jDdyAxJwEVABex0gQV2xt6tBpwIcmMIsMUs=;
	b=trfaDUYkXLq1Zw6M13t00DH3QeQb4yEC2P8LySz4llwOaWj2tK3+9sqYi9J9L/wfkVcOxa
	2dijO3X6RJLvuvBGgWcQR8QyICTO6frCpmS2O/q8uCh/d+tCVG6Hv+7if/1yVybIEqo4oT
	QsIB0Bga/72t8/wWn5H5NWpC8/Iwrbw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PT1+G5uz;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4911C4571A;
	Mon, 14 Dec 2026 18:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4E21F01567;
	Mon, 14 Dec 2026 18:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273563;
	bh=g8UdEhP+jDdyAxJwEVABex0gQV2xt6tBpwIcmMIsMUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PT1+G5uz2jshCxBQjem1jWREKnkzbTgu9FFtPmKippQceMAZKr3mUOWDvs+5EjYU5
	 xqc7ZGj/q7VyPZO3sBTOy0mBWCNq++slg052qk7gwBzwQLPFeWlKo5+S3bs94dUJ9E
	 x8/Y5maplyD8FWbbM/28gzf63RXe1LG65f+1lJ4sp46ZdG1/oFzPDBlRP0aI9Y+TI0
	 abJhfDXDtQaH5Ex7dkui2YYdmLGpqmb/vbz+h3bsJS3P1edgK6NS3LvHZNUZPByrlD
	 DsNlkSaAQn643wqff9FEQB63mn9wiuV9GJly81hhXuyzrOHl4QInK9vexZmpkjrHdu
	 JKLfdE6FsgS7w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:19 +0100
Subject: [PATCH RFC 06/10] lockdep: add a wait type for page faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-6-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6859; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zTJw2Ldp8X8opD5AuEieR9BG1yt1n2A5iUg6I/y5nm4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeyGuOMh/ois+da4bGiOtn2HF4zpsDwBicNy
 lgJajmjaIOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3sgAKCRCOsFbVPuyx
 LcNYD/98vdlt2UEKCku7KBb130nxrPunnILK3pDZKkcBPGizNK6CO7+XX58WJI0TRYun8Iab+bH
 Xfv1sCZ4vIyGgsy5bF8mRnks1BnFG9vDi5rFNijoAdiC+M+of7vaVeuoF5R2IhK+z/0o8MEtaso
 +mayKYcx55A1/Isws54tUjuiE0HwNE+WnxQ9nDBOiT7MWSyNzwEak/pSqerij1k+v06mUO84iKb
 w5A09gI/blNTHL51RHTe7LIPNiwKiucmLnxvwGLhk313tWtGA5IgCfSw0BXl/fsVLCVRE9EFp/9
 7fjcwgv+9sMO4mxaM2wdWPjxl7Pho/Wxbj02u4TXTv+zIXJQiriHKOCAsAYxMND5bhKfx8467BD
 eJFWSuKxKYyVv0wMcaSO9oef4BM18z345JYy9xXyO8qdc62qWHZJitqrLf/TRrwR6uWZDHZ29bV
 W/yTOt3wFDtWcPanXhklUe0KcYQJP8LzH7lAaEwlRchbo7K3FWwzebmkMeShHnWStjk8EdZ9aIA
 5kxrpI/A4kuwDUhMM/LlO1qeNfkm7G4jDJa6JHIcKbWVjI2aqxKUtx41gfQJOJY7j7nO6AnMHbJ
 cDN+OV9qZ7YLD1MSNF28k4HRaJkO90DoOGPITj9M7vZeTNF80eexaSaKCynhUrWgvvheJUGtmWh
 R+ExbnMwZITrFdw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 00883180016
X-Rspam-User:
X-Stat-Signature: sfmjx53s6p3qy6itode9e4o7nf8r5pab
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797273563-767989
X-HE-Meta: U2FsdGVkX1/+c5t3+IkmHAOONVB4i6Tz+MdCZ66+M0M3N/rBUGMk0G2bkJNhp6k7UV35pHkxEG/uEjbFGuIVsGSkizAo5eOk1B34NwHoufIoHQdI1vqT4vxYPg9mZpd6cCCmbSZvfY4EjRn5tJpCygvGtMB0857Q2hg7XxMoRfvV7LV2xh9wefruTAHXAM9VtwTLV5C8Mce7PulTACnbl0c/yYMBCHFeJBdFeZ3DoPGGm8llwAsPkUejrh4xVluAn24IcrRXBsXX8e8QodU2ax7oDc9EFcWXTpNZlxG9bu1mj0IX9FJooedmRnBH32KKeqahqn5PaToWKEvG2jo0XfikNunqziHOk4RSxtNcXxM9oDgALYScPTKDYG2m+Mf3O3nU0kl+R8ScSu8mgwMIuBe2n5IYJhjr6EvRaz7u/DHd4zX8EHhQHANPfF7WuTOEGvHP76ZdNtM6lrtQVUv09dTDs8LPq062Cx4MNMufS80V87Mc6aUUkrWfdu8CLM9e6PUxiBLXA0j3xSgby562oa462j1arUuHZrxyKtDgrG8dwuY2MWdSyUNp+iJmigXOvV+yHbvAAGKGc4VqA/aMR3VAdkhFz1HZU4wVtP4/WtwMHydTUq7gdIhjuNgnbQIajiSTDgvOHWAxOo1I9LdUDvwLp90knbUxQUTeTfiXqbBLPP6nmwxifU9ME7XWS7b4MyE1yfV21QDwa7QaJn0xFLmu7y77NXBM/ymVcY9AKOka7wGWzxBLt03CjstR+ssrUM1x1bCvK2ACtuZwYSWR6Zug0x00va6Ju1PM9FyfCAPdp6d9a7vm007w+1ZvxD2f6Z6m09c45Pt55GbVT+zHsVJtZinWWJC7khQhJ4h8TBjuXiNAzKQdZpXPI+D3rs1IJQkYJ8bNiXwtRx1Ob9RLoqCaBlTRTXwRWA20ZjjuHlCIDjZ2GjYtRegIbSt7lRviV4IlBNnSJct6LvQQFpI
 5+IfT1TB
 Gj+rZzaYC4wBLyNNkbWe8EJNh/TvsP+hc3BBAJaVEXpR4M0ivJX9wEjCLsiVj6+uS/Ydqfc8muKEk7kg8PvkvFiIaoLmgSjwh+RLYBAVy1L1fMxI11QTFruVLl7UXPcKtUhkk1jDyq77rKruxdzvxFAUvjNfoELBGJY3pWSbVunNdRB1J9JhYrhSegbct6dS0CZ5HUAGlVbsW+dURvZ2IBB9W7+SscoVKb58WI11JCcA49IiRnU5RHmvNHhVjUw8R5XP7yaF+QHGWzZ4K/yjvr2uFf1Xgb9fm4WA6dIf6/sm6MaKWCX0QlNlib5ZzvR0iCB4zDPzaIuDP/pUQ4TCsjfDofwllofgGTMy56XrC/N0WukOyaoB4J2gTvW0MYsKZDwK9ZRrMxZiiQjJzDwvp5rL4ImkQ3gLq2/lOV6bnE9BKLeYcglKKA66lh0M95fTWHdve2cIGdhGpBNid9Ta+HgFCe6b9RNX/Kqna
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wait types tell lockdep what may be waited for while a lock is
held: nothing, a spinning lock, a lock that sleeps on PREEMPT_RT or a
sleeping lock. A page fault doesn't fit in. It may sleep but it may
also wait for userspace for as long as userspace wants it to, e.g.,
when the memory is backed by a FUSE filesystem or registered with
userfaultfd. A lock that a lot of other tasks need shouldn't be held
for that long.

Add LD_WAIT_FAULT above LD_WAIT_SLEEP. Mutexes, rwsems and rtmutexes
can be taken wherever sleeping is allowed and they allow page faults
while they are held. That's what they do today so nothing changes for
them apart from the wait types that lockdep prints: a mutex is {4:5}
now and was {4:4}.

A sleeping lock whose inner wait type stays at LD_WAIT_SLEEP doesn't
allow page faults while it is held. No lock is set up like that yet
and nothing needs LD_WAIT_FAULT to be taken yet. The only wait type
override with LD_WAIT_SLEEP is tick_freeze_map and that runs with irqs
disabled so it must not fault anyway.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/lockdep_types.h | 1 +
 include/linux/mutex.h         | 3 ++-
 include/linux/rtmutex.h       | 3 ++-
 include/linux/rwsem.h         | 3 ++-
 include/linux/ww_mutex.h      | 5 +++--
 kernel/locking/mutex.c        | 3 ++-
 kernel/locking/rtmutex_api.c  | 6 ++++--
 kernel/locking/rwsem.c        | 6 ++++--
 8 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/include/linux/lockdep_types.h b/include/linux/lockdep_types.h
index 55c4b152fedf..2f4a09a4d8f6 100644
--- a/include/linux/lockdep_types.h
+++ b/include/linux/lockdep_types.h
@@ -26,6 +26,7 @@ enum lockdep_wait_type {
 	LD_WAIT_CONFIG = LD_WAIT_SPIN,
 #endif
 	LD_WAIT_SLEEP,		/* sleeping locks, mutex_t etc.. */
+	LD_WAIT_FAULT,		/* user page faults, mmap_lock */
 
 	LD_WAIT_MAX,		/* must be last */
 };
diff --git a/include/linux/mutex.h b/include/linux/mutex.h
index 734048c02f4f..bb50110cf360 100644
--- a/include/linux/mutex.h
+++ b/include/linux/mutex.h
@@ -28,7 +28,8 @@ struct device;
 # define __DEP_MAP_MUTEX_INITIALIZER(lockname)			\
 		, .dep_map = {					\
 			.name = #lockname,			\
-			.wait_type_inner = LD_WAIT_SLEEP,	\
+			.wait_type_inner = LD_WAIT_FAULT,	\
+			.wait_type_outer = LD_WAIT_SLEEP,	\
 		}
 #else
 # define __DEP_MAP_MUTEX_INITIALIZER(lockname)
diff --git a/include/linux/rtmutex.h b/include/linux/rtmutex.h
index 9e1f012f89db..2e918789c190 100644
--- a/include/linux/rtmutex.h
+++ b/include/linux/rtmutex.h
@@ -92,7 +92,8 @@ do { \
 #define __DEP_MAP_RT_MUTEX_INITIALIZER(mutexname)	\
 	.dep_map = {					\
 		.name = #mutexname,			\
-		.wait_type_inner = LD_WAIT_SLEEP,	\
+		.wait_type_inner = LD_WAIT_FAULT,	\
+		.wait_type_outer = LD_WAIT_SLEEP,	\
 	}
 #else
 #define __DEP_MAP_RT_MUTEX_INITIALIZER(mutexname)
diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f81..7fd73590034b 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -21,7 +21,8 @@
 # define __RWSEM_DEP_MAP_INIT(lockname)			\
 	.dep_map = {					\
 		.name = #lockname,			\
-		.wait_type_inner = LD_WAIT_SLEEP,	\
+		.wait_type_inner = LD_WAIT_FAULT,	\
+		.wait_type_outer = LD_WAIT_SLEEP,	\
 	},
 #else
 # define __RWSEM_DEP_MAP_INIT(lockname)
diff --git a/include/linux/ww_mutex.h b/include/linux/ww_mutex.h
index 0c95ead5a297..f28d1d9cdd52 100644
--- a/include/linux/ww_mutex.h
+++ b/include/linux/ww_mutex.h
@@ -158,8 +158,9 @@ static inline void ww_acquire_init(struct ww_acquire_ctx *ctx,
 	debug_check_no_locks_freed((void *)ctx, sizeof(*ctx));
 	lockdep_init_map(&ctx->dep_map, ww_class->acquire_name,
 			 &ww_class->acquire_key, 0);
-	lockdep_init_map_wait(&ctx->first_lock_dep_map, ww_class->mutex_name,
-			      &ww_class->mutex_key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&ctx->first_lock_dep_map, ww_class->mutex_name,
+			       &ww_class->mutex_key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 	mutex_acquire(&ctx->dep_map, 0, 0, _RET_IP_);
 	mutex_acquire_nest(&ctx->first_lock_dep_map, 0, 0, &ctx->dep_map, _RET_IP_);
 #endif
diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..767d31a3a8c0 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -182,7 +182,8 @@ void mutex_init_lockdep(struct mutex *lock, const char *name, struct lock_class_
 	 * Make sure we are not reinitializing a held lock:
 	 */
 	debug_check_no_locks_freed((void *)lock, sizeof(*lock));
-	lockdep_init_map_wait(&lock->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&lock->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL(mutex_init_lockdep);
 #endif /* !CONFIG_DEBUG_LOCK_ALLOC */
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..a78f1d990d72 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -257,7 +257,8 @@ void __sched __rt_mutex_init(struct rt_mutex *lock, const char *name,
 {
 	debug_check_no_locks_freed((void *)lock, sizeof(*lock));
 	__rt_mutex_base_init(&lock->rtmutex);
-	lockdep_init_map_wait(&lock->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&lock->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL_GPL(__rt_mutex_init);
 
@@ -571,7 +572,8 @@ static __always_inline int __mutex_lock_common(struct mutex *lock,
 void mutex_rt_init_lockdep(struct mutex *mutex, const char *name, struct lock_class_key *key)
 {
 	__mutex_rt_init_generic(mutex);
-	lockdep_init_map_wait(&mutex->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&mutex->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 }
 EXPORT_SYMBOL(mutex_rt_init_lockdep);
 
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..3fcd8fedf144 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -314,7 +314,8 @@ void __init_rwsem(struct rw_semaphore *sem, const char *name,
 	 * Make sure we are not reinitializing a held semaphore:
 	 */
 	debug_check_no_locks_freed((void *)sem, sizeof(*sem));
-	lockdep_init_map_wait(&sem->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&sem->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 #endif
 #ifdef CONFIG_DEBUG_RWSEMS
 	sem->magic = sem;
@@ -1492,7 +1493,8 @@ void __init_rwsem(struct rw_semaphore *sem, const char *name,
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 	debug_check_no_locks_freed((void *)sem, sizeof(*sem));
-	lockdep_init_map_wait(&sem->dep_map, name, key, 0, LD_WAIT_SLEEP);
+	lockdep_init_map_waits(&sem->dep_map, name, key, 0, LD_WAIT_FAULT,
+			       LD_WAIT_SLEEP);
 #endif
 }
 EXPORT_SYMBOL(__init_rwsem);

-- 
2.53.0


