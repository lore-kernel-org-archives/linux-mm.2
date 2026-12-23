Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87821606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rtcp8Nw3
Received: by kanga.kvack.org (Postfix)
	id CB1506B05B8; Wed, 23 Dec 2026 12:14:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C13456B05B9; Wed, 23 Dec 2026 12:14:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADA726B05BA; Wed, 23 Dec 2026 12:14:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 288D16B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:23 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7F4241C27D9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:22 +0000 (UTC)
X-FDA: 85575896364.23.7B5116F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 84677C0011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rtcp8Nw3;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046060;
	b=oXbWxf6qIlWQelWkSAhCMwMxyRWwviu/wZ64OCe5769o3R17jk6h7y/M7+QGYJnVrcBKru
	u1oUQj65qlkWMwwIICQddKdGujbKKVy+f/gwd8ylr4xMQ8y2SiNq6MQFU3gvP/GfDMlHL8
	LqDomKIcYr5ky8ppjNoD99aFwDOwwDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l+kJ/WvaoOOAZixd0YCydfiMyyrcOAhrNnawukwHaJw=;
	b=vOOUFGrVe6sc2C6vjkkGAW13pxP2RjyLch2YpVEZaBjlAbsNyw9z/Q+CTdeoGYxi3mYequ
	wM+0TG9Y2FPr6zvuT8BhfSSbFma3z0dV/eLxufmsJf0jeqgaABBwapNph7p+05ywVRkAG2
	IYXwtGblADJu12eyG0LhJfPMn1QO3ec=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rtcp8Nw3;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D105844809;
	Wed, 23 Dec 2026 17:14:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38C01F000DA;
	Wed, 23 Dec 2026 17:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046059;
	bh=l+kJ/WvaoOOAZixd0YCydfiMyyrcOAhrNnawukwHaJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rtcp8Nw3bc/yMRTuO9IUv6NnHNqzKPrwBlT3xEPuyjvH6HrODxA/2w6Y2bUW2JQD6
	 gQdAf4dj325gIt4tRTig4Rbc8KT36SR42FFFKTDKslK4LBlNSL0Q+v2dQDR40s0055
	 /rxi0rs/rXfmd6JL6f9+HzWzm396hODAMw1u8n0i4WCepO52jtO1kz/qspS8OQJ5W8
	 vjvl+J3xFt9rinROCexKJhLWfiHTe7WyT+vei1v/fF61Qp7+q7jJp0ypnXrGumIlTA
	 X3vAK7hj/wgV12m+5UU3++g0S4S5fjWqq5xeIL38jnlkmFrLB2J1y3VN95L1ST3Uuz
	 En9/Wnx0kVO6g==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 2/6] liveupdate: luo_session: support incremental session serialization
Date: Wed, 23 Dec 2026 12:13:56 -0500
Message-ID: <20261223171414.2923988-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 84677C0011
X-Stat-Signature: absq68nurs5tz4bwn511r6ro5g6ppdgc
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798046060-106984
X-HE-Meta: U2FsdGVkX1880qo5jycdj4m4mPzgj3Cza0Pc+tj+FzsqEobCob2XvyCjCMPV6hDBfxBe4KDDKZ7zJTKKpOUSlvxTqayDlkU+dvYzU233XTzfE6KBv0ur9k+vBRyWAiLKUoEMksS9u5lRBpcFlnUYMn2ePofhcxxWSYf2vwiYjThkO347blqf5YFTpDwCr8IJCVzord9p4TRVtd+HV0I2kBjU96T+DJKZC9GIIiGSJA9qZm3Hzd5+IVo/7ci1lt1DWjbqpzKv1Wd2AkgDQyMP7+04UIpOEttjAYNJuJsb5fRyTDM49f+Ny/yE9fzgBWp3Lpi3dICqP3EO6ymhL7NtaLMzj/c4Lnlnr/j0RCdU31W3kQDcfaRazdQFtOl4J+WqsuA/f1O6+8tt4bboJH2xTbNduXSy7ZpSWK7j+fFfC8fRIMUy3kDoPUrBmf3yOgAaP+PCv0BNlpFJFXhYsLdQLzNH6U7lWwY0Es1XrRYD4/AFfhWEctKIOqMoY/zi+L32Laax5IHc3UhA7qAFf4pU0d1CW0KahDulMG/YMigEmbnZDOgQgTVF2r70AsFmGjEdxaNVnzIY+kyV9R2gJKdrratwGZkMDK7RkfczbJEcpOdkYKHTBKLxuqkQeivVtbMcjWCyVe4kGobrD5PN3yh/qiv1yVGN646CTtZym7HJdlvylLQ+GLlGT1RVl2jhT4Mba6v3zL5lqYW8T24IH4pFpos8uLl2ghGDUrUAQv3Q92WAxPeHEfKKvSBh04pyj+mrQLoL0DbN7dmlpMRMuigDU2aVNAQwP+oK4dV8lGchMmzTG5DmKuDQuhuQbBILiwVy4omXo4hYRHVC/O144XGYTUMTpaQPBlL7FKs2Sgu2eAUEsK5K8TzjWHhhmb6LnNy0U3WLsg7CTUipRVMtr+ZBOnImhT4w3ezhrggBxTnEHgkupuUEFcJJPMi2TcIy2aQby4M7nv0orFvXyUD9KjS
 GJUuRhJn
 MCh9Kh+baTMHzP7aKG4hvs53neyTzRW/xLgmz858EzJbxdt9J8rUsvLsXHQXV+NRDQ6C0rBlpwraUwUPWjXdqTfNAbJQ9of6Elae+oAL6pgMOwV60u9qX1CKMWt7IobGVwG+gl/dOU38z8sq5UeT7u9UsZpiXM8NjOvMMny8FRVIMd1DRGzPw3dtioGudsyf8g84ber0k1vHZ3rTFA3KLxH5bkKOUChke0Fuu96K2zoyBvaKNeut5NRp7XBC+L7rcrz5aHFg90nXJWfOD58qYtEJYNv0KFvSgHLKa8UyeO/AjXeQqS1R0+Q4ImHl4Mm9i0kGXSSuosajWC6OiTXQ+sHBu3LPJ/t3nGugBDDM1g1ZnnDQFoHtqVA4suhKKXFcMdnjfeEHe3iJ7vFu5iB1Sz5DEbyKUAVXGwBgj99OUjA69sOR4TbWF++cmwCVCxK4dsO7EoybEtHP7JTXdh4x0M/JNqIJi2Y5ZW28yeqT1rmLS1tiDvyu90wWYbUxMBQLG2tfT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To allow sessions to be committed before reboot, keep the append
iterator in the outgoing session header and skip sessions that have
already been serialized.

At kexec, reserve a slot for each remaining session, freeze its files
and fill in the slot. Mark the sessions serialized in a second pass,
only after all reservations and freeze callbacks have succeeded.
Otherwise, a failure in a later session would leave earlier sessions
frozen and cause a retry to reuse their stale state.

Save the iterator before the first pass. A reservation also updates
the entry count in the block header, so restoring the iterator alone
is not enough. Replace kho_block_set_it_prev() with
kho_block_set_it_truncate() to restore the block counts on failure
and undo only the freezes performed during this attempt.

Reset the iterator when the last outgoing session is removed so it
cannot retain a pointer to a freed block after a failed kexec.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/linux/kho/block.h        |   2 +-
 kernel/liveupdate/kho_block.c    |  27 +++-----
 kernel/liveupdate/luo_internal.h |   3 +
 kernel/liveupdate/luo_session.c  | 106 +++++++++++++++++++++----------
 4 files changed, 88 insertions(+), 50 deletions(-)

diff --git a/include/linux/kho/block.h b/include/linux/kho/block.h
index 93a7cc2be5f5..ce160392abec 100644
--- a/include/linux/kho/block.h
+++ b/include/linux/kho/block.h
@@ -101,6 +101,6 @@ static inline bool kho_block_set_is_empty(struct kho_block_set *bs)
 void kho_block_set_it_init(struct kho_block_set_it *it, struct kho_block_set *bs);
 void *kho_block_set_it_reserve_entry(struct kho_block_set_it *it);
 void *kho_block_set_it_read_entry(struct kho_block_set_it *it);
-void *kho_block_set_it_prev(struct kho_block_set_it *it);
+void kho_block_set_it_truncate(const struct kho_block_set_it *it);
 
 #endif /* _LINUX_KHO_BLOCK_H */
diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
index 6cedcd36bfd2..962042ebf312 100644
--- a/kernel/liveupdate/kho_block.c
+++ b/kernel/liveupdate/kho_block.c
@@ -391,26 +391,19 @@ void *kho_block_set_it_read_entry(struct kho_block_set_it *it)
 }
 
 /**
- * kho_block_set_it_prev - Return the previous entry slot in the block set.
- * @it: The block iterator.
- *
- * If the current index is at the start of a block, it automatically moves to
- * the end of the previous block.
+ * kho_block_set_it_truncate - Discard entries appended since a saved position.
+ * @it: Iterator saved before appending to the block set.
  *
- * Return: A pointer to the previous entry slot, or NULL if at the very
- * beginning of the block set.
+ * Restore the block counts without freeing storage or clearing the slots.
  */
-void *kho_block_set_it_prev(struct kho_block_set_it *it)
+void kho_block_set_it_truncate(const struct kho_block_set_it *it)
 {
-	if (!it->block)
-		return NULL;
+	struct kho_block *block = it->block;
 
-	if (it->i == 0) {
-		if (list_is_first(&it->block->list, &it->bs->blocks))
-			return NULL;
-		it->block = list_prev_entry(it->block, list);
-		it->i = it->bs->count_per_block;
-	}
+	if (!block)
+		return;
 
-	return kho_block_entry(it, --it->i);
+	block->ser->count = it->i;
+	list_for_each_entry_continue(block, &it->bs->blocks, list)
+		block->ser->count = 0;
 }
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 4d67d94db2bb..afca10c473d4 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -64,6 +64,8 @@ struct luo_file_set {
  *              previous kernel) sessions.
  * @retrieved:  A boolean flag indicating whether this session has been
  *              retrieved by a consumer in the new kernel.
+ * @serialized: A boolean flag indicating whether this outgoing session has
+ *              been serialized into KHO.
  * @file_set:   A set of files that belong to this session.
  * @mutex:      protects fields in the luo_session.
  */
@@ -71,6 +73,7 @@ struct luo_session {
 	char name[LIVEUPDATE_SESSION_NAME_LENGTH];
 	struct list_head list;
 	bool retrieved;
+	bool serialized;
 	struct luo_file_set file_set;
 	struct mutex mutex;
 };
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 5f51022bf05e..24f5cfa2cd6f 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -94,6 +94,7 @@
 #include <linux/kho/abi/luo.h>
 #include <linux/list.h>
 #include <linux/liveupdate.h>
+#include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
@@ -108,6 +109,8 @@ static DECLARE_RWSEM(luo_session_serialize_rwsem);
  * @rwsem:       A read-write semaphore providing synchronized access to the
  *               session list and other fields in this structure.
  * @block_set:   The set of serialization blocks.
+ * @it:          Iterator tracking the next slot in @block_set for outgoing
+ *               session serialization.
  * @sessions_pa: Points to the location of sessions_pa within struct luo_ser.
  * @active:      Set to true when first initialized. If previous kernel did not
  *               send session data, active stays false for incoming.
@@ -117,6 +120,7 @@ struct luo_session_header {
 	struct list_head list;
 	struct rw_semaphore rwsem;
 	struct kho_block_set block_set;
+	struct kho_block_set_it it;
 	u64 *sessions_pa;
 	bool active;
 };
@@ -203,14 +207,59 @@ static int luo_session_insert(struct luo_session_header *sh,
 	return 0;
 }
 
+/*
+ * If freezing fails, the slot remains reserved. The caller must restore
+ * sh->it and truncate the block set to the saved position.
+ */
+static int luo_session_prepare_one(struct luo_session *session)
+{
+	struct luo_session_header *sh = &luo_session_global.outgoing;
+	struct luo_session_ser *ser;
+	int err;
+
+	lockdep_assert_held_write(&sh->rwsem);
+	lockdep_assert_held(&session->mutex);
+
+	/* Reserve the preallocated slot before freezing this session. */
+	ser = kho_block_set_it_reserve_entry(&sh->it);
+	if (WARN_ON_ONCE(!ser))
+		return -ENOSPC;
+
+	err = luo_file_freeze(&session->file_set);
+	if (err)
+		return err;
+
+	strscpy_pad(ser->name, session->name, sizeof(ser->name));
+	ser->file_set_ser.count = session->file_set.count;
+	ser->file_set_ser.files =
+		kho_block_set_head_pa(&session->file_set.block_set);
+
+	return 0;
+}
+
+static void luo_session_commit_one(struct luo_session *session)
+{
+	struct luo_session_header *sh = &luo_session_global.outgoing;
+
+	lockdep_assert_held_write(&sh->rwsem);
+	lockdep_assert_held(&session->mutex);
+
+	if (!*sh->sessions_pa)
+		*sh->sessions_pa = kho_block_set_head_pa(&sh->block_set);
+	session->serialized = true;
+}
+
 static void luo_session_remove(struct luo_session_header *sh,
 			       struct luo_session *session)
 {
 	guard(rwsem_write)(&sh->rwsem);
 	list_del(&session->list);
 	sh->count--;
-	if (sh == &luo_session_global.outgoing)
+	if (sh == &luo_session_global.outgoing) {
 		kho_block_set_shrink(&sh->block_set, sh->count);
+		if (!sh->count)
+			kho_block_set_it_init(&sh->it, &sh->block_set);
+	}
 }
 
 static int luo_session_finish_one(struct luo_session *session)
@@ -225,12 +274,6 @@ static void luo_session_unfreeze_one(struct luo_session *session)
 	luo_file_unfreeze(&session->file_set);
 }
 
-static int luo_session_freeze_one(struct luo_session *session)
-{
-	guard(mutex)(&session->mutex);
-	return luo_file_freeze(&session->file_set);
-}
-
 static int luo_session_release(struct inode *inodep, struct file *filep)
 {
 	struct luo_session *session = filep->private_data;
@@ -634,49 +677,48 @@ int luo_session_deserialize(void)
 int luo_session_serialize(void)
 {
 	struct luo_session_header *sh = &luo_session_global.outgoing;
+	struct kho_block_set_it saved;
 	struct luo_session *session;
-	struct kho_block_set_it it;
 	int err;
 
 	down_write(&luo_session_serialize_rwsem);
 	down_write(&sh->rwsem);
-	*sh->sessions_pa = 0;
 
-	kho_block_set_it_init(&it, &sh->block_set);
+	if (!*sh->sessions_pa)
+		kho_block_set_it_init(&sh->it, &sh->block_set);
+	saved = sh->it;
 
 	list_for_each_entry(session, &sh->list, list) {
-		struct luo_session_ser *ser = kho_block_set_it_reserve_entry(&it);
+		if (session->serialized)
+			continue;
 
-		/* This should not fail normally as blocks were pre-allocated */
-		if (WARN_ON_ONCE(!ser)) {
-			err = -ENOSPC;
-			goto err_undo;
-		}
+		mutex_lock(&session->mutex);
+		err = luo_session_prepare_one(session);
+		mutex_unlock(&session->mutex);
+		if (err)
+			goto err_unfreeze;
+	}
 
-		err = luo_session_freeze_one(session);
-		if (err) {
-			kho_block_set_it_prev(&it);
-			goto err_undo;
-		}
+	/* Commit only after all reservations and freeze callbacks succeed. */
+	list_for_each_entry(session, &sh->list, list) {
+		if (session->serialized)
+			continue;
 
-		strscpy(ser->name, session->name, sizeof(ser->name));
-		ser->file_set_ser.count = session->file_set.count;
-		ser->file_set_ser.files =
-			kho_block_set_head_pa(&session->file_set.block_set);
+		mutex_lock(&session->mutex);
+		luo_session_commit_one(session);
+		mutex_unlock(&session->mutex);
 	}
 
-	if (sh->count > 0)
-		*sh->sessions_pa = kho_block_set_head_pa(&sh->block_set);
 	up_write(&sh->rwsem);
 
 	return 0;
 
-err_undo:
+err_unfreeze:
+	sh->it = saved;
+	kho_block_set_it_truncate(&sh->it);
 	list_for_each_entry_continue_reverse(session, &sh->list, list) {
-		struct luo_session_ser *ser = kho_block_set_it_prev(&it);
-
-		luo_session_unfreeze_one(session);
-		memset(ser, 0, sizeof(*ser));
+		if (!session->serialized)
+			luo_session_unfreeze_one(session);
 	}
 	up_write(&sh->rwsem);
 	up_write(&luo_session_serialize_rwsem);
-- 
2.98.0.rc2.307.g244b56dba8-goog


