Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10D23606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QInqOjvN
Received: by kanga.kvack.org (Postfix)
	id 7F59C6B05BD; Wed, 23 Dec 2026 12:14:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CD716B05BE; Wed, 23 Dec 2026 12:14:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BC746B05BF; Wed, 23 Dec 2026 12:14:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 47B2A6B05BD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 58A35160722
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
X-FDA: 85575896406.29.C17E4A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id AB2C9100013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QInqOjvN;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046061;
	b=YO9iUFOzyq0EGpIfoI9LTd9gqTjyg3zkG2vRB/1ubPMQ6INKIBwBEQPGwrZ01Rtp6IYofl
	bffy1DEdykYko4NdbA8DJcBP0ESeS9MowdoaK+NvhXb3uu56IFvkdWUtjjzFnM2HaDjUhy
	IZQ1u5gkyp0NO37NlcUxEtgx7jeUvTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lxr/ivOz9EsHFvqTn3gHdl5ENf2527QxgE/31GpQ31Q=;
	b=ELL7KyCP2pycHg5HmpvjwRrbYS0zTq928LtVouT1+lpff/uPuZXdYxQQjsNAGVKTz9mojP
	j9zJSe9gGxibonX4+dNw8dq0A5InMFlDtTds7lxD2lBCV7olj0Bqcr4+iVX2xUTsYRJ+ID
	v53HOHpsbiEWNzv+2KyYALlhHNEj898=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QInqOjvN;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CC4B44E97;
	Wed, 23 Dec 2026 17:14:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE07D1F000D9;
	Wed, 23 Dec 2026 17:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046060;
	bh=Lxr/ivOz9EsHFvqTn3gHdl5ENf2527QxgE/31GpQ31Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QInqOjvNgvyM8/71iF4BwCIKykZigjvqcHh/9bRX3CQQzryUG1J4a1D64sqmdu1N9
	 sA56bT7AvaaAYV8BLWQEGGAhZrn1E2V54YUcg+eD4+dyk7Q43j4B4AZ+83DOiaRt/C
	 EVuq/rBjb9fn66OLh2/ZEURK4D+TQpq8gsA/K/aoKEyGFYYuAtrflVfFlTg/O22H1s
	 Oz/18hy2iQiNV8Gx6/wUd0angV/Sp0ZBZoAN7+6IE5mJfHqnKGtUOJX0JjrMxlO3hb
	 dvyiW1dpLpKpcTcyPJk7WmNVHG+klLq0Ue91pViXEgpqF8jIt5zIjUsGtmqwmuVLy3
	 YigI5FXmR7Uqw==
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
Subject: [PATCH v7 3/6] liveupdate: luo_flb: serialize outgoing FLBs incrementally
Date: Wed, 23 Dec 2026 12:13:57 -0500
Message-ID: <20261223171414.2923988-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AB2C9100013
X-Rspam-User:
X-Stat-Signature: 7b39cy77981ar3pz3w31s844373iif5k
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798046061-104512
X-HE-Meta: U2FsdGVkX1/dAR2trWXkwPvaOZrVS4uwuhR9pbSa+dS4w5hBFJLgVc15B/i/JfOdNS4WrdVEQRRCrlSnKTMAeIgmRFlvADz7ZRX17svTT39U8js5zU65Wf4f1klEq4OWAYdJIwm8pT652SlErFFOLJepUehVdQE3B0k9DiBtcepSOG27GJm0TQ/XaJM7na2rIVNhjsYfGUuP3VFyhmxhB0SmuuUcZQFKGTLnUZIoGzkxq1NSiTs6QejK2LI8YIlhfi0j1J7MWYBe53tUVanDwB8dpDzZa2JAqlMDu+56bAjLEtQsOoIAU6O5fSpoDGzbAelSpZQVmfDT2TDsVk9eQXREPcIkGT2yMHDm7LGa0gppgxdFlZttq0gv6DNwumrPMlrJpniclE5FDpxkL/K3o2YOTG+tmT+0k/ljS9U9Vj6KhcJHU/dPqnN4dLCNoh8FwuSETwEcACp9OQp66OBcsl5G/MFV7B1XeyZ4IxJMU82C45uqHxE2gvWcY+teuDBozToPNADo/f6HQyTA4vzIDgYPBWS1XIL9RIsefMwlEz5i1HBSeVUtDtjaHWd/vHyr+rEjKBr2Ps3bNTrD/POcJ2wkAtJTGQ9LLEXcMuWqGi1iV0EaudxwPoA7YQyp4HB3rVV0eLw/9yqOrABPmwVjpwJvmHxDCA9SAw+29rPQ4eKXCrooOqyclpIhej6mWWLMPbeZtMWipA1bEnJV4C4Wn+V3uUL23w/z6EAHIgTqR/OPEbmqDeNlPfBHW8DY8fz1ADGwHycRtwBQ/LAexs66o4FvU14/9CWKV8+0ttAROFagWpyQzHjYxZu0N6YPEIzHkFHhFRJ5yyFB7M/uaaKK3+FsJNux9gNBaG/CUxDn/ujajhRWKI2HyS+g6V2Fs/YQGTgtubgNy1jemA7mcjW1vAePRJCFXzZGlv272cKNz5EiD+ShyeinacRuFTtNaiVPVqzAJf6Dr053nJ3NceX
 2TSgnuBn
 QbaN9udqzFPXOImaus7aeZq6A3LpCltkJxewT8oCPMmZeIX9dZboDytYmBEUKpGMfS2ZX8AzismPiaGj6oucfgMdhxB/V0oVY7Wjv36pFTDOB01avLowkCXh0T7MqXKlfEJUS5X25nE2UJUeiMZHemPF+fhr6lhycraBuyl32VLBs78vlEE6olOgCz9tQxO3OJwphJcq0RkOq9+Jb/fLX0Uw82lnEfz6V9gxw1fEbqJP0793XhDRiN2SNQYpAKpmsyPldDmzHlcKOUdkCmjglpLReTZG5z1AZbLlNQsNinLu7kkVee7ar+WDAKeNxysnZB+AKb+2WEzZmNlrb5LXBtAr7Cvo94ZHH84Fhz+Oe6Pg68QyQwMAv4K5W5BpoadZn79gsNaTSqtvgN4JmcJ7RBpbP6hfQi09/E9UQNiaIo40Ai8lOt0KQoNWS8ErG/waGcht7H+ceSaMnm+z6dARmf6vnFLXvpCSYeSTqLglOAdosRwVNcM+8rEJ2SIblrI5O+Y7C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, outgoing FLB metadata is written in a single pass by
luo_flb_serialize() during liveupdate_reboot(). When sessions are
serialized ahead of reboot, any FLBs their files depend on must also
be serialized at that time so the outgoing KHO state stays consistent.

Serialize each file's FLB dependencies in luo_session_commit_one()
and drop the separate pass from liveupdate_reboot(). This keeps FLB
counts unchanged if session preparation fails. Hold the registration
rwsem for read once per nonempty session.

Serialized files stay preserved until reboot, so their FLB handles
remain valid. Cache each FLB's slot in the outgoing KHO array on first
use. For subsequent files, increment the slot's count under the outgoing
session header write lock without scanning the array or taking the FLB
mutex again.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/linux/liveupdate.h       |  2 +
 kernel/liveupdate/luo_core.c     | 21 +++-----
 kernel/liveupdate/luo_file.c     | 19 +++++++
 kernel/liveupdate/luo_flb.c      | 91 +++++++++++++++++++-------------
 kernel/liveupdate/luo_internal.h |  9 +++-
 kernel/liveupdate/luo_session.c  |  8 +++
 6 files changed, 97 insertions(+), 53 deletions(-)

diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
index f01e9ab68d99..3837739d2d72 100644
--- a/include/linux/liveupdate.h
+++ b/include/linux/liveupdate.h
@@ -198,6 +198,7 @@ struct luo_flb_private_state {
  *               (preserve/unpreserve) lifecycle.
  * @incoming:    The runtime state for the post-reboot (retrieve/finish)
  *               lifecycle.
+ * @outgoing_ser: Cached KHO slot protected by the outgoing session header rwsem.
  * @users:       With how many File-Handlers this FLB is registered.
  * @initialized: true when private fields have been initialized.
  */
@@ -205,6 +206,7 @@ struct luo_flb_private {
 	struct list_head list;
 	struct luo_flb_private_state outgoing;
 	struct luo_flb_private_state incoming;
+	struct luo_flb_ser *outgoing_ser;
 	int users;
 	bool initialized;
 };
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..d386bde87028 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -208,29 +208,20 @@ late_initcall(luo_late_startup);
 /* Public Functions */
 
 /**
- * liveupdate_reboot() - Kernel reboot notifier for live update final
- * serialization.
+ * liveupdate_reboot() - Prepare live update sessions for kexec.
  *
- * This function is invoked directly from the reboot() syscall pathway
- * if kexec is in progress.
+ * On failure, LUO undoes only the freezes performed during this reboot
+ * attempt. Previously committed sessions are unaffected.
  *
- * If any callback fails, this function aborts KHO, undoes the freeze()
- * callbacks, and returns an error.
+ * Return: 0 on success or if live update is disabled, or a negative errno
+ * to abort kexec.
  */
 int liveupdate_reboot(void)
 {
-	int err;
-
 	if (!liveupdate_enabled())
 		return 0;
 
-	err = luo_session_serialize();
-	if (err)
-		return err;
-
-	luo_flb_serialize();
-
-	return 0;
+	return luo_session_serialize();
 }
 
 /**
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 7b8eab21e2b8..3efa0222e5ff 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -381,6 +381,25 @@ void luo_file_unpreserve_files(struct luo_file_set *file_set)
 	kho_block_set_destroy(&file_set->block_set);
 }
 
+/**
+ * luo_file_serialize_flbs - Serialize FLBs for all preserved files in a file_set.
+ * @file_set: The file_set being serialized.
+ *
+ * Context: Caller holds the outgoing session header rwsem for write and
+ *          the owning session's mutex.
+ */
+void luo_file_serialize_flbs(struct luo_file_set *file_set)
+{
+	struct luo_file *luo_file;
+
+	if (!file_set->count)
+		return;
+
+	guard(rwsem_read)(&luo_register_rwlock);
+	list_for_each_entry(luo_file, &file_set->files_list, list)
+		luo_flb_file_serialize(luo_file->fh);
+}
+
 static int luo_file_freeze_one(struct luo_file_set *file_set,
 			       struct luo_file *luo_file)
 {
diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..01d8ceb65394 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -34,6 +34,10 @@
  * This reference-counted approach ensures that shared state is saved exactly
  * once and restored exactly once, regardless of how many files depend on it,
  * and that its lifecycle is correctly managed across the kexec transition.
+ *
+ * LUO stores each FLB's handle in KHO once and counts the serialized files
+ * that depend on it. These files stay preserved until reboot, so the handle
+ * remains valid. Handlers may still update shared state under their own locks.
  */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
@@ -296,6 +300,56 @@ void luo_flb_file_unpreserve(struct liveupdate_file_handler *fh)
 		liveupdate_flb_put_outgoing(iter->flb);
 }
 
+/**
+ * luo_flb_file_serialize - Serialize FLB metadata for a preserved file's handler.
+ * @fh: The file handler of the preserved file being serialized.
+ *
+ * Adds each FLB associated with @fh to the outgoing KHO FLB array on first
+ * use, or increments its serialized file reference count by one.
+ *
+ * Lock hierarchy:
+ *   luo_session_serialize_rwsem -> outgoing sh->rwsem -> session->mutex ->
+ *   luo_register_rwlock -> private->outgoing.lock
+ *
+ * Context: Caller holds the outgoing session header rwsem for write and
+ *          luo_register_rwlock for read. The write lock serializes updates
+ *          to outgoing.header_ser, outgoing.ser[] and the cached slots.
+ */
+void luo_flb_file_serialize(struct liveupdate_file_handler *fh)
+{
+	struct luo_flb_header *out = &luo_flb_global.outgoing;
+	struct list_head *flb_list = &ACCESS_PRIVATE(fh, flb_list);
+	struct luo_flb_link *iter;
+
+	luo_session_assert_outgoing_write_locked();
+	lockdep_assert_held_read(&luo_register_rwlock);
+	list_for_each_entry(iter, flb_list, list) {
+		struct luo_flb_private *private = luo_flb_get_private(iter->flb);
+		struct luo_flb_ser *ser = private->outgoing_ser;
+		u64 nr;
+
+		if (ser) {
+			ser->count++;
+			continue;
+		}
+
+		guard(mutex)(&private->outgoing.lock);
+		if (WARN_ON_ONCE(!refcount_read(&private->outgoing.count)))
+			continue;
+
+		nr = out->header_ser->count;
+		if (WARN_ON_ONCE(nr >= LUO_FLB_MAX))
+			continue;
+
+		ser = &out->ser[nr];
+		strscpy(ser->name, iter->flb->compatible, sizeof(ser->name));
+		ser->data = private->outgoing.data;
+		ser->count = 1;
+		out->header_ser->count = nr + 1;
+		private->outgoing_ser = ser;
+	}
+}
+
 /**
  * luo_flb_file_finish - Notifies FLBs that a dependent file has been finished.
  * @fh: The file handler for the finished file.
@@ -587,40 +641,3 @@ void __init luo_flb_setup_incoming(u64 flbs_pa)
 	luo_flb_global.incoming.ser = (void *)(header_ser + 1);
 	luo_flb_global.incoming.active = true;
 }
-
-/**
- * luo_flb_serialize - Serializes all active FLB objects for KHO.
- *
- * This function is called from the reboot path. It iterates through all
- * registered File-Lifecycle-Bound (FLB) objects. For each FLB that has been
- * preserved (i.e., its reference count is greater than zero), it writes its
- * metadata into the memory region designated for Kexec Handover.
- *
- * The serialized data includes the FLB's compatibility string, its opaque
- * data handle, and the final reference count. This allows the new kernel to
- * find the appropriate handler and reconstruct the FLB's state.
- *
- * Context: Called from liveupdate_reboot() just before kho_finalize().
- */
-void luo_flb_serialize(void)
-{
-	struct luo_flb_header *fh = &luo_flb_global.outgoing;
-	struct liveupdate_flb *gflb;
-	int i = 0;
-
-	guard(rwsem_read)(&luo_register_rwlock);
-	list_private_for_each_entry(gflb, &luo_flb_global.list, private.list) {
-		struct luo_flb_private *private = luo_flb_get_private(gflb);
-		long count = refcount_read(&private->outgoing.count);
-
-		if (count > 0) {
-			strscpy(fh->ser[i].name, gflb->compatible,
-				sizeof(fh->ser[i].name));
-			fh->ser[i].data = private->outgoing.data;
-			fh->ser[i].count = count;
-			i++;
-		}
-	}
-
-	fh->header_ser->count = i;
-}
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index afca10c473d4..9acc428d63e8 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -104,8 +104,15 @@ int __init luo_session_setup_incoming(u64 sessions_pa);
 int luo_session_serialize(void);
 int luo_session_deserialize(void);
 
+#ifdef CONFIG_LOCKDEP
+void luo_session_assert_outgoing_write_locked(void);
+#else
+static inline void luo_session_assert_outgoing_write_locked(void) { }
+#endif
+
 int luo_preserve_file(struct luo_file_set *file_set, u64 token, int fd);
 void luo_file_unpreserve_files(struct luo_file_set *file_set);
+void luo_file_serialize_flbs(struct luo_file_set *file_set);
 int luo_file_freeze(struct luo_file_set *file_set);
 void luo_file_unfreeze(struct luo_file_set *file_set);
 int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
@@ -118,11 +125,11 @@ void luo_file_set_destroy(struct luo_file_set *file_set);
 
 int luo_flb_file_preserve(struct liveupdate_file_handler *fh);
 void luo_flb_file_unpreserve(struct liveupdate_file_handler *fh);
+void luo_flb_file_serialize(struct liveupdate_file_handler *fh);
 void luo_flb_file_finish(struct liveupdate_file_handler *fh);
 void luo_flb_unregister_all(struct liveupdate_file_handler *fh);
 int __init luo_flb_setup_outgoing(u64 *flbs_pa);
 void __init luo_flb_setup_incoming(u64 flbs_pa);
-void luo_flb_serialize(void);
 
 #ifdef CONFIG_LIVEUPDATE_TEST
 void liveupdate_test_register(struct liveupdate_file_handler *fh);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 24f5cfa2cd6f..0ad4d218d48f 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -207,6 +207,13 @@ static int luo_session_insert(struct luo_session_header *sh,
 	return 0;
 }
 
+#ifdef CONFIG_LOCKDEP
+void luo_session_assert_outgoing_write_locked(void)
+{
+	lockdep_assert_held_write(&luo_session_global.outgoing.rwsem);
+}
+#endif
+
 /*
  * If freezing fails, the slot remains reserved. The caller must restore
  * sh->it and truncate the block set to the saved position.
@@ -244,6 +251,7 @@ static void luo_session_commit_one(struct luo_session *session)
 	lockdep_assert_held_write(&sh->rwsem);
 	lockdep_assert_held(&session->mutex);
 
+	luo_file_serialize_flbs(&session->file_set);
 	if (!*sh->sessions_pa)
 		*sh->sessions_pa = kho_block_set_head_pa(&sh->block_set);
 	session->serialized = true;
-- 
2.98.0.rc2.307.g244b56dba8-goog


