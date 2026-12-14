Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8C5A606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFRnPv/d
Received: by kanga.kvack.org (Postfix)
	id 4F5C96B05CA; Mon, 14 Dec 2026 13:39:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A7956B05CC; Mon, 14 Dec 2026 13:39:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3974C6B05CD; Mon, 14 Dec 2026 13:39:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE4C56B05CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4F66580487
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:30 +0000 (UTC)
X-FDA: 85543451700.01.75E1017
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 84133C0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:28 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jFRnPv/d";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273568;
	b=em6IUzhSO6XF7lYt41SldKuaz0deh1k/VyWEW5K3ZJ7qEhiwru5HhzgJKl6gm21q2Fp8J5
	t6s6BnRj4v68yyd3EqKOuX0DCo7I5w2DiB9SE11kYs+/+niV+illsZneQdC9B6ryLddtBG
	EGc8x61/9kDUgep0TEi1wOX3Z1/+bUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0hdxFK586xvNZbow32L3YGxme9RbYzEBIE+FXiLTdcA=;
	b=z/p2LAWxxfGYNgprLaxAt2HYnS1Y2dhvBZWiqB1CA1F/ak5P50d23cwumb1kSAPM2HVaIZ
	7ljRaNHICb1A4azMRcRtg6BVNQrluvccuGSdFiV6QJUpczm1LqB31HscrjscLcLDM4QUFB
	oswG94ZKaGWjKlP0qhcEFXkp0SpA1/A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jFRnPv/d";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2A3344ED6;
	Mon, 14 Dec 2026 18:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20DE1F00936;
	Mon, 14 Dec 2026 18:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273567;
	bh=0hdxFK586xvNZbow32L3YGxme9RbYzEBIE+FXiLTdcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jFRnPv/dCvYdgKlWRpcyv1H0bl5OFWkcDlcMwne4bYpt8B0e1w5Tv9XpKOOqTGBt+
	 JvFKns3qMjjbjlFUc5KX2i081SAfAydAmwBz0Ehxxcex2k/IDNeQOhx0FvdLkflio5
	 zHVig9NL7YiMT4b8DQjZJ5QnceE4THK351R63KePqNWyd+uD741qM9xhjo7tlAgPPP
	 T2uYCdBlFHCk8yyHDEw6EsaQfN5hju819o+18kJUo0lUVJJmjSAIVqsHk/vBklykF5
	 OKuTW6cgrp9iCgAuJFo4TKFQpIglRf+kNncgLdugFLG9dKRMzquMNaLOzdB1bmPN6V
	 sh20R7QICr5iQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:20 +0100
Subject: [PATCH RFC 07/10] lockdep: add lockdep_set_nofault()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5119; i=brauner@kernel.org;
 h=from:subject:message-id; bh=S800kD6L08/dWcrcO1ZaZD6bsAziHpedhNxTeBlDW0I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe0GEumfSBGfkco1BLzkH4VzoJrTXvKiNMo1
 hcNQfnAac+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3tAAKCRCOsFbVPuyx
 LShJD/0bZKs+XaMr5EyWMrBqFjA1H8wE+gjZ4EKE6oLUX69Zr6kSshZh0QOVlKq9LX24UN1kk+V
 VXbGRmxenc5q47DWwS+yjzmIkw+f5gMErnORswrn89DY3IOQz8QRqvb/4Psh8JfG5TcnMB9HkL7
 Wc+yBG+NkF4SptOvPh/U9hfHPC6vwh/ulXAJ6X28bqmCNlSthFoaWIcrdDfNjO6Bo9Km7RTsfbd
 xafIGT7AJnmZcitWd6IUu0IJZeMwDF0o5kT8URD2wEVOvbc8ictygSGDD8qAmUpiEa1/Q7aN3zN
 FHpJ26trGFDRzvJqbmCc4pnnCynKFxJ2qNfHxws/KdlLr47uGHNQF0vwVOwrYpbttO04o2PDEpM
 oRpMilEq5gok7XWs7OS9zsrtlonXWyYDWMIQprSxXnaSJ5jjQn3ac3xtwmdsKQJ937Kd8QXwSP6
 B07mwTcbCINgdsWu85ZXR7BOhjbw3TvWTvVyrP8TbWvzSudvQ8vaQKyi14ws5exIqHNc60cmkW+
 7a4hEWH5wzZWKnxswjOivRH+aDRxbD2jpS7Oz/0vIeQ0YxhQagyRZBFpK5MGzMU5qBLC7cstrXp
 1zbGdIHrSDyeo5mQfjypd2kpsQYURF0BjVsh2aOXfQQvnr9LNHC/J66x7p54mI8VRo56XP8eV6O
 YeJaS06vKxgKFuQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: kaa51n4i5ncxuwhkg7njshccfho59tqw
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 84133C0002
X-HE-Tag: 1797273568-335585
X-HE-Meta: U2FsdGVkX18no+upTv1uBYuvpIBa7f95IbvWIpez5Ky07FTj7AOGmhrqaZTjf3VbGUzmPc1+ekpN4At8TxFrqw0dKIIe+kvGTWXMnxO+jKqvuVGnIJv4ihmsrwfhq0dOG8W9C9hxDvheU2q906SpZd1TIHoLs/A0xaaffuwT5n9o+pqAVB8oB1el/kSOs/kk/vgSPopiCM2GRRBblR14oGY46LS4Z8Jnf5c4Z86XxOQel4OwRVvZwS9SmB5GnpeFpwA7nDwTwtZmgiDLc1eKxJunBEYSu4sAwlyvsdv5V6JhAn7UCZ9/wXJ6eEnPh8/XaTXaVTsNl3CMhxwfgowdCzVOfNXKqee2AOSgzIAWTkwO9flVVu3xEGFCs9uyrzF0TOygtToksYH1wJGI/lm0zASvxnBtHdGKnah4RfaExQgh07F/ogd4LfiUeyxyeuLjNq6aWmYX5H1nrxT5XWKAXp6lgVPPX7gGaCST1vNSOUyguL/rJUN0LPw1mwjxp4amQDN8aIQQk838uLF90CndOJPc12qBWpWW+per2INI/BeSY9hgBIMu9vusabF2sScSsZf1S9g3i8y/hscJlp7vTbo7wc9Ok3iLw6boP5bGwzbGd1M1uIxqJAwe4gsdjf9dRvkgQ40hK47VwrVpJIl9BO9rtYFPixlMD/l00T2x48JtJBTZPuxYLDfVevhublA+NfVwGBCimnoIIB6BVv5SU0uTvxBNt3QWAF8iS321/OV/GGYP/GTLYOh3wlbBJReMMxAO9P6cYi/sc6fIakYoQzlYkocyIsowBijWjGdAISksXKH7zZ4WyYHDQLgbL7bvOyGvJ5sNQuLnCJLqRgykonvy08Rsd4OESgPTVYYnCDOk2/e4v2yI384IzfEd3sOK0dtYo9PLvlZ++IYP0mJwdCikDb/7+D3FyKdlVKzC0BwWTvxZeSF1gBjJMYuDvqvBJtTALbyHL7gzfaI3HrV
 1wLeucqz
 1nWHRkvC/xhRf6cxtwxs4DKzUWp4PlgNaael0L/H8b26GMxEmnsIPjwL1ITJ5oKN2Pu/r0DbCFbHQjSs26OACpS301GZOMPbDTphuJSWFqnWSlyuI/6wA5Rx7fgasw/h8zt+cADrwZNRg0yXefWei/X2geNAIBQiPMBwRq14kP8xZwnzksI5b2P61NDPUu+KIkEgTWfy+J7qh6goUbUnprCjqs26jOItJErqh+wU60opRyZcZ5sY24cbVNQ+wJPJMt2C8uUKd0idrT5oOBfTtfs1KDczOZqATuYGmISboCsmXwYna9NBaw6/A2r6dWNhZ4dT8HGB0lYMMz6VyA7GtKSsmMs3/WLXEE+cdJdZgt1tcEi1VqUwMDi8qMkOMTx4hBTW56G4O8dDrYrwCU+/Xkc8wEQ/BOmTbazL8WZxyvuOODFml6bf0ySQAPhfngBdf2bZP4Qeu7j+cHFRiWTk1kiSABhVnnx/DGfXVOp81C/EeFSz1ytD0uuvifnUozl9i0fPzxHb7PmiT3M0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add lockdep_set_wait_type() to change the wait type of a lock before
it is used and lockdep_set_nofault() on top of it. A lock that is
marked with lockdep_set_nofault() is a sleeping lock that doesn't
allow page faults while it is held:

	mutex_init(&foo->lock);
	lockdep_set_nofault(&foo->lock);

Other sleeping locks can still be taken under it. A lock that needs
LD_WAIT_FAULT can't and lockdep reports an invalid wait context.

The lock class copies the wait types when it is registered. So
lockdep_set_wait_type() has to be called before the first lock of the
class is taken, just like lockdep_set_class(). lockdep_set_nofault()
also updates the classes that are registered already so that it
doesn't matter whether a lock of the class was taken or passed to
lock_set_cmp_fn() before.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/lockdep.h  | 33 +++++++++++++++++++++++++++++++++
 kernel/locking/lockdep.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/include/linux/lockdep.h b/include/linux/lockdep.h
index a6451ecbbe9a..82efceabf36b 100644
--- a/include/linux/lockdep.h
+++ b/include/linux/lockdep.h
@@ -127,6 +127,7 @@ extern void lockdep_unregister_key(struct lock_class_key *key);
 
 extern void lockdep_init_map_type(struct lockdep_map *lock, const char *name,
 	struct lock_class_key *key, int subclass, u8 inner, u8 outer, u8 lock_type);
+extern void lockdep_set_lock_nofault(struct lockdep_map *lock);
 
 static inline void
 lockdep_init_map_waits(struct lockdep_map *lock, const char *name,
@@ -148,6 +149,12 @@ static inline void lockdep_init_map(struct lockdep_map *lock, const char *name,
 	lockdep_init_map_wait(lock, name, key, subclass, LD_WAIT_INV);
 }
 
+static inline void lockdep_set_lock_wait_type(struct lockdep_map *lock, u8 type)
+{
+	lock->wait_type_inner = type;
+	lock->wait_type_outer = type;
+}
+
 /*
  * Reinitialize a lock key - for cases where there is special locking or
  * special initialization of locks so that the validator gets the scope
@@ -199,6 +206,30 @@ static inline void lockdep_init_map(struct lockdep_map *lock, const char *name,
 #define lockdep_set_notrack_class(lock) \
 	lockdep_set_class_and_name(lock, &__lockdep_no_track__, #lock)
 
+/**
+ * lockdep_set_wait_type: change the wait type of a given lock
+ * @lock: Lock to mark
+ * @type: Wait type the lock needs to be taken and has while it is held
+ *
+ * The lock class copies the wait type when the first lock of the class is
+ * taken. Like lockdep_set_class() this has to happen before that.
+ */
+#define lockdep_set_wait_type(lock, type) \
+	lockdep_set_lock_wait_type(&(lock)->dep_map, type)
+
+/**
+ * lockdep_set_nofault: disallow page faults while a given lock is held
+ * @lock: Lock to mark
+ *
+ * A page fault can sleep for as long as userspace wants it to. Mark sleeping
+ * locks that must not be held for that long. Lockdep will complain when
+ * mmap_lock is taken or might_fault() is called while the lock is held. Other
+ * sleeping locks can still be taken under it. Lock classes that are
+ * registered already are updated too.
+ */
+#define lockdep_set_nofault(lock) \
+	lockdep_set_lock_nofault(&(lock)->dep_map)
+
 /*
  * Compare locking classes
  */
@@ -360,6 +391,8 @@ static inline void lockdep_set_selftest_task(struct task_struct *task)
 
 #define lockdep_set_novalidate_class(lock) do { } while (0)
 #define lockdep_set_notrack_class(lock) do { } while (0)
+#define lockdep_set_wait_type(lock, type) do { } while (0)
+#define lockdep_set_nofault(lock) do { } while (0)
 
 /*
  * We don't define lockdep_match_class() and lockdep_match_key() for !LOCKDEP
diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
index c3dc84a7cef2..f86768f33666 100644
--- a/kernel/locking/lockdep.c
+++ b/kernel/locking/lockdep.c
@@ -5040,6 +5040,38 @@ void lockdep_init_map_type(struct lockdep_map *lock, const char *name,
 }
 EXPORT_SYMBOL_GPL(lockdep_init_map_type);
 
+/**
+ * lockdep_set_lock_nofault - disallow page faults while a lock is held
+ * @lock: lock to mark
+ *
+ * A lock class copies the wait types of the first lock that is taken. Update
+ * the classes that are registered already so that it doesn't matter whether
+ * a lock of the class has been used before.
+ */
+void lockdep_set_lock_nofault(struct lockdep_map *lock)
+{
+	unsigned long flags;
+
+	lockdep_set_lock_wait_type(lock, LD_WAIT_SLEEP);
+
+	if (unlikely(!debug_locks))
+		return;
+
+	raw_local_irq_save(flags);
+	lockdep_recursion_inc();
+	for (int i = 0; i < MAX_LOCKDEP_SUBCLASSES; i++) {
+		struct lock_class *class = look_up_lock_class(lock, i);
+
+		if (class) {
+			class->wait_type_inner = LD_WAIT_SLEEP;
+			class->wait_type_outer = LD_WAIT_SLEEP;
+		}
+	}
+	lockdep_recursion_finish();
+	raw_local_irq_restore(flags);
+}
+EXPORT_SYMBOL_GPL(lockdep_set_lock_nofault);
+
 struct lock_class_key __lockdep_no_validate__;
 EXPORT_SYMBOL_GPL(__lockdep_no_validate__);
 

-- 
2.53.0


