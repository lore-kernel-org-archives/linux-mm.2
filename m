Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 873A0606A6A3
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/laQvbK
Received: by kanga.kvack.org (Postfix)
	id 780276B05B7; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 758D26B05B8; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66D9C6B05B9; Wed, 23 Dec 2026 12:14:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E34FD6B05B7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1638B8084B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:21 +0000 (UTC)
X-FDA: 85575896322.24.46183A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5560810001B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/laQvbK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046059;
	b=WCeCTagaRcibarxOk0R36hHeKTd4v2enFKEQu1XFoz//tiVqwr4xAv96h2qh2Pkc/g4qOE
	cwSrOmRr/JjIAKgIyy/3xotuRG5+hKqUIB1S6Ral6XOuLM9sB7p/Dd6oTpHpvBc5q6CuoA
	NqIHh3cSfSpu0vyBvy+4voEYQg7Qm2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TGQ4rD8n+R+kOmGdge5M0BrIJUgoCQSE7fjAmsCp/LU=;
	b=WwrNewtxKsmgpIoBRpmgD79uCGeSKYWxzKlN1nvD2At3qzaIa4n8sH0YUpKenNhkpp59yi
	ARYSvDfh8W6clngmABlhm2thPpUM1gZkjPc5Du67Hl0AOF5z11vMXVeCoadtfnJjbSMUZa
	/P+M0vPBRbxvHCw5I6sbfpYp5Am++us=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/laQvbK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99BEA44763;
	Wed, 23 Dec 2026 17:14:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838F81F000DC;
	Wed, 23 Dec 2026 17:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046058;
	bh=TGQ4rD8n+R+kOmGdge5M0BrIJUgoCQSE7fjAmsCp/LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/laQvbK5yNTqoHx47bBeCQiyucSGjbigw5OMh4Sn30KIK1NH1DSR1Zmlb8iHH2TW
	 aDgzmzs6J2ZwPqwGSe0aCTTXOWGDT569b8DYOOSJZx+ZEqmAXaOIC6yJw7z0gNcxyj
	 tFw/noQ3xT6dF60A6T75KVENaXGsQMernjDKvIP48Aj6OMScSejcc4HUvSJZf39jK3
	 WFm0UMQtYJbZRRXbSr29L3LXNEMhmA631bns+wdql5q24f42+cJjSyad+3P7EOi8fV
	 DQlUPkHmMBJEMpNeqqzhK51h7DoSUzm+wwN1quz81g3f9qwvmDv58DHPMl/trg0cxw
	 1d6ANssS/pLpg==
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
Subject: [PATCH v7 1/6] liveupdate: Move file_set_ser handling to luo_session_serialize()
Date: Wed, 23 Dec 2026 12:13:55 -0500
Message-ID: <20261223171414.2923988-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: u635za9kq6a15shazgcyfiisafpa5yj9
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5560810001B
X-HE-Tag: 1798046059-679518
X-HE-Meta: U2FsdGVkX18xrMDHVQL/PgyOTVP8MJEkyQ8sESDvhX2OuddFguf1lInhimgR2etivjdHeY11OG4ve8TJCZI4t8TLo6/0T0oCrAgr6Tcp800esySy5FhAU15clwRDxH7vIAFm37RzSpaV6fF4gqEnwJmcx2OTgyfo10AAvL9djVAEqVFuW3AEtGb1bwBY279n21ZV/56pQvpIujXsTkUl43/lm668BTV5f/tLgVLvIPJ2m8vyOINHi6NuH7E1RGe6sMHgSlFAwYFNdlC7dkfaLLDqGYUc6euTdI7K8Ti6R+235Yj9coFUJl4rvZUr7MeUTgnafINsjwEzaJzbhTgnQg1S6zUePedcJz2MEubigHA9LR7HPxODZ+d0Qva0jsa79cz4rR7VzLXkTsNK7Bockrdn6YpsCOqVlAHjrCe1cx5bCc+5gjg32V44YFpirBNHhA5OZYXG5UHqLc23dGjdUjiOGlFajnIw1fqtNwkQGDjDZU1XJsR15CSTaVkXOVhpIlQL5WkrLPLV/5zVOu68VPqVe+MKzPCPRJ+FDbvnQYuRu3S+r08ty+vPxnh6I7PKFfgkUVZL1eYln64s1yElkBgBZlE28BRWRCFW/CSkqMJNkBAbdVEN1XPg9kXthf0V8tRUf2kE7QeCd5b8yByL2zeXxGBVu7+5ezvid8OO5+cr7N9t8zTY1SApYsrPP6N7Sk29+2s3IkTWtcxE237TIpTEg7S34Yj17PFXxm5a9X9RX+5O4kE9c5o9m/tWBcHTsb/3LG8SLXfk0hz/qXmS/xyLFaKGdqQVPwVYIS3Awbde65+6BuRs8KCA4U0SQk4MCbt5S475Y+kNJxd4Jr8WFqi/5rre+a4ntgS7hXdojLWs70KHSNSQU1Us1NzsJlNBsNuHpHD23wXAsEcmgDt4xDpzB9Eafi0NRrRX4kwGnwTkDG9+gDvWIfrUoCIsSNC5weheg7w52EqAXcGmj6v
 UVnguO1Z
 EUyeliEdnzOLyjdgyrhoej2InVCAUVGRoTRwBlHdXuEYZ8cpvOYBgHpUBcZojf9pBWFeHRBfZARCP92pW583yUikPPfrNmVcVThPNaEhbxJXq2sO3E3mkRnZ1tUjr5Jprgt1YuuWwGKQ+xQl/WVClBK2+SDCalOOZxuZsYsGaxUfMxgZcuIZYxBnOV54RTrG9HMcjK6GSZiz6Kp6xov2RLX3gt/wGhzEFCQh0qKo5cpbTugUgMqaV1zNEj2Yttbb76QH9B0KeHa0ISPhT7U7MDPuHOrDjX2BUgJJlyHBFEGnOqa6yRFYebK5L0LCc9NLX2O698VFp2iJtncy8o8ZT3ZwPXXvfwke4dMa1fplSNbSUqdHV9+TmIWCZhCG+s9jt4rhOYSPY8LoO4meH3K7rpm5Iqb5B6x9Jii3Eky7pXeLSHcVWbLbrfzCCi11iL9tVIy3EuUcS5Fa/XXPu5g2Hdjpkf6KjThh08pXyIWGH2CZ3LNcp3NE2wgvAPfcdrJv8igJc2V1OVWPTSYvxzyJ+1KlqiK4GNgc/Pwga
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Early freeze must work without a reserved session entry. Move the file
count and block address into luo_session_serialize() and clear the whole
entry on rollback. The file freeze and unfreeze helpers now operate
only on the file set.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/luo_file.c     | 72 +++++++++-----------------------
 kernel/liveupdate/luo_internal.h |  6 +--
 kernel/liveupdate/luo_session.c  | 19 +++++----
 3 files changed, 31 insertions(+), 66 deletions(-)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..7b8eab21e2b8 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -48,10 +48,9 @@
  *    handler, calls its .preserve() operation, and creates an internal &struct
  *    luo_file to track the live state.
  *
- * 2. Freeze (Pre-Reboot): Just before the kexec, luo_file_freeze() is called.
- *    It iterates through all preserved files, calls their respective .freeze()
- *    operation, and serializes their final metadata (compatible string, token,
- *    and data handle) into a contiguous memory block for KHO.
+ * 2. Freeze: luo_file_freeze() calls each file's optional .freeze() callback
+ *    and saves the compatible string, token and data handle in preallocated
+ *    KHO blocks.
  *
  * 3. Deserialize: After kexec, luo_file_deserialize() runs when session gets
  *    deserialized (which is when /dev/liveupdate is first opened). It reads the
@@ -442,39 +441,18 @@ static void __luo_file_unfreeze(struct luo_file_set *file_set,
 
 /**
  * luo_file_freeze - Freezes all preserved files and serializes their metadata.
- * @file_set:     The file_set whose files are to be frozen.
- * @file_set_ser: Where to put the serialized file_set.
- *
- * This function is called from the reboot() syscall path, just before the
- * kernel transitions to the new image via kexec. Its purpose is to perform the
- * final preparation and serialization of all preserved files in the file_set.
- *
- * It iterates through each preserved file in FIFO order (the order of
- * preservation) and performs two main actions:
- *
- * 1. Freezes the File: It calls the handler's .freeze() callback for each
- *    file. This gives the handler a final opportunity to quiesce the device or
- *    prepare its state for the upcoming reboot. The handler may update its
- *    private data handle during this step.
- *
- * 2. Serializes Metadata: After a successful freeze, it copies the final file
- *    metadata—the handler's compatible string, the user token, and the final
- *    private data handle—into the pre-allocated contiguous memory buffer
- *    (file_set->files) that will be handed over to the next kernel via KHO.
- *
- * Error Handling (Rollback):
- * This function is atomic. If any handler's .freeze() operation fails, the
- * entire live update is aborted. The __luo_file_unfreeze() helper is
- * immediately called to invoke the .unfreeze() op on all files that were
- * successfully frozen before the point of failure, rolling them back to a
- * running state. The function then returns an error, causing the reboot()
- * syscall to fail.
- *
- * Context: Called only from the liveupdate_reboot() path.
+ * @file_set: The file_set whose files are to be frozen.
+ *
+ * Visit files in preservation order. Call each handler's optional .freeze()
+ * callback before saving its compatible string, token and final data handle
+ * in @file_set->block_set. Handlers must not assume the file is quiescent.
+ *
+ * On failure, undo successful freezes in this file set and clear its blocks.
+ *
+ * Context: Caller holds the session mutex.
  * Return: 0 on success, or a negative errno on failure.
  */
-int luo_file_freeze(struct luo_file_set *file_set,
-		    struct luo_file_set_ser *file_set_ser)
+int luo_file_freeze(struct luo_file_set *file_set)
 {
 	struct luo_file *luo_file;
 	struct kho_block_set_it it;
@@ -508,9 +486,6 @@ int luo_file_freeze(struct luo_file_set *file_set,
 		file_ser->token = luo_file->token;
 	}
 
-	file_set_ser->count = file_set->count;
-	file_set_ser->files = kho_block_set_head_pa(&file_set->block_set);
-
 	return 0;
 
 err_unfreeze:
@@ -520,29 +495,20 @@ int luo_file_freeze(struct luo_file_set *file_set,
 }
 
 /**
- * luo_file_unfreeze - Unfreezes all files in a file_set and clear serialization
- * @file_set:     The file_set whose files are to be unfrozen.
- * @file_set_ser: Serialized file_set.
- *
- * This function rolls back the state of all files in a file_set after the
- * freeze phase has begun but must be aborted. It is the counterpart to
- * luo_file_freeze().
+ * luo_file_unfreeze - Undo a successful luo_file_freeze().
+ * @file_set: The file set to unfreeze.
  *
- * It invokes the __luo_file_unfreeze() helper with a NULL argument, which
- * signals the helper to iterate through all files in the file_set and call
- * their respective .unfreeze() handler callbacks.
+ * Call each handler's optional .unfreeze() callback and clear the serialized
+ * entries.
  *
- * Context: This is called when the live update is aborted during
- *          the reboot() syscall, after luo_file_freeze() has been called.
+ * Context: Caller holds the session mutex.
  */
-void luo_file_unfreeze(struct luo_file_set *file_set,
-		       struct luo_file_set_ser *file_set_ser)
+void luo_file_unfreeze(struct luo_file_set *file_set)
 {
 	if (!file_set->count)
 		return;
 
 	__luo_file_unfreeze(file_set, NULL);
-	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..4d67d94db2bb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -103,10 +103,8 @@ int luo_session_deserialize(void);
 
 int luo_preserve_file(struct luo_file_set *file_set, u64 token, int fd);
 void luo_file_unpreserve_files(struct luo_file_set *file_set);
-int luo_file_freeze(struct luo_file_set *file_set,
-		    struct luo_file_set_ser *file_set_ser);
-void luo_file_unfreeze(struct luo_file_set *file_set,
-		       struct luo_file_set_ser *file_set_ser);
+int luo_file_freeze(struct luo_file_set *file_set);
+void luo_file_unfreeze(struct luo_file_set *file_set);
 int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 		      struct file **filep);
 int luo_file_finish(struct luo_file_set *file_set);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..5f51022bf05e 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -219,18 +219,16 @@ static int luo_session_finish_one(struct luo_session *session)
 	return luo_file_finish(&session->file_set);
 }
 
-static void luo_session_unfreeze_one(struct luo_session *session,
-				     struct luo_session_ser *ser)
+static void luo_session_unfreeze_one(struct luo_session *session)
 {
 	guard(mutex)(&session->mutex);
-	luo_file_unfreeze(&session->file_set, &ser->file_set_ser);
+	luo_file_unfreeze(&session->file_set);
 }
 
-static int luo_session_freeze_one(struct luo_session *session,
-				  struct luo_session_ser *ser)
+static int luo_session_freeze_one(struct luo_session *session)
 {
 	guard(mutex)(&session->mutex);
-	return luo_file_freeze(&session->file_set, &ser->file_set_ser);
+	return luo_file_freeze(&session->file_set);
 }
 
 static int luo_session_release(struct inode *inodep, struct file *filep)
@@ -655,13 +653,16 @@ int luo_session_serialize(void)
 			goto err_undo;
 		}
 
-		err = luo_session_freeze_one(session, ser);
+		err = luo_session_freeze_one(session);
 		if (err) {
 			kho_block_set_it_prev(&it);
 			goto err_undo;
 		}
 
 		strscpy(ser->name, session->name, sizeof(ser->name));
+		ser->file_set_ser.count = session->file_set.count;
+		ser->file_set_ser.files =
+			kho_block_set_head_pa(&session->file_set.block_set);
 	}
 
 	if (sh->count > 0)
@@ -674,8 +675,8 @@ int luo_session_serialize(void)
 	list_for_each_entry_continue_reverse(session, &sh->list, list) {
 		struct luo_session_ser *ser = kho_block_set_it_prev(&it);
 
-		luo_session_unfreeze_one(session, ser);
-		memset(ser->name, 0, sizeof(ser->name));
+		luo_session_unfreeze_one(session);
+		memset(ser, 0, sizeof(*ser));
 	}
 	up_write(&sh->rwsem);
 	up_write(&luo_session_serialize_rwsem);
-- 
2.98.0.rc2.307.g244b56dba8-goog


