Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDB84606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhSwalPJ
Received: by kanga.kvack.org (Postfix)
	id EAF736B0658; Wed,  2 Dec 2026 10:49:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E86976B066E; Wed,  2 Dec 2026 10:49:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D754C6B066F; Wed,  2 Dec 2026 10:49:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA4996B0658
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:49:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34C5F1403B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:49:10 +0000 (UTC)
X-FDA: 85499476860.09.3672621
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4A9C918000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:49:08 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lhSwalPJ;
	spf=pass (imf06.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796226548;
	b=NQkRMVPjQIuXXHnZ7b8Rl1ZbcLS+4nGgOhoO3Ee4WxT8/lNioRfv81yWfGISw+UxnvuUre
	++etlKsRW7jexnfO2t3z6/Uz+L7Q/n/ANHhgjRM4PPfCpX2+ZMhofXalm2WG5V4cSbITky
	xj17DhYSK/oN+R0Wq17EMHDpWD41lMY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796226548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lQlv7s7MQZyUZyhC7qochRPM3hW5uEIxO4smyUjfENM=;
	b=A3neIcTTajg9P/zQnXBcPV6IAJqsnOQHeupuJjX5cpsYW/0LC/NMPd/yDs4GvW0AJKF+BM
	/Ar82QveXfnuS4Z4pAHHIxaTR0r9axFsuQWWnNENmiCWbnaGdF9EMQNHFGNu8z+AX3yiKM
	Xs5kAzRgYYcMU1tnXEhrGvuvYSZGYrs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lhSwalPJ;
	spf=pass (imf06.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8453086f8f.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 07:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226547; x=1796831347; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQlv7s7MQZyUZyhC7qochRPM3hW5uEIxO4smyUjfENM=;
        b=lhSwalPJa/TEjzptUAOMAJ+XDAqzBYbsYhCJDT/eZiArwUmmBj3SZKsh85ssGctUmj
         HclkAo322wuwOJ7+C/Ge4d3ipgfitccKeSNT+TH3lZ/qMb33oqyszUtYHdt52lxsb7Qp
         dgG3NS/dbtVG9osLy47HSbfO+kb1KIlh/6nKWgSvhle3D9XOtJqceRFpgJFrM0KkTsqI
         gAcP4S6jJ2LHCj9Mi/A6BUmXyJAVMYcqJh3sF+C5v//X7qCKQkDKkPXJRdDB37SkNoHJ
         UpLE5V1BuILMT8uF0F7mpP2fizM7krtBZ5ZnxWm0cWumuoak6znB9o6KAOavCJmuADZJ
         ikhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226547; x=1796831347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQlv7s7MQZyUZyhC7qochRPM3hW5uEIxO4smyUjfENM=;
        b=SCx1uw/H7Uh/ldGMPgnSWjo3FdemBVhVJYUhn+mpV4usnNI2enstv6Yy/8Z40VL19t
         Ag0vK1bBZSqjDnt5VJ6D+pVsqs5bAOnvf0kYKbW6GGS9Z1I3oC7hd3WVYodOte1vVjlX
         kSwPV7xu+WU5UeLIIIhSv7MrqJJqtGdOapkFMs8lskn3IFp3L+QrMtEQX3RxbIyQYtEU
         bP6i3h18tATGbAPmqkGdcM1/GRlNaM2grG2cUvQEYhbDV+QUKcS0PNn97uw3GQwqUXqg
         YFYsBrJ+9rnzG/QDkRDQmL4ssfv5EM+fVIfY7zga8TDuBTRgRX77MLI2VUt1GPeo1JoP
         dEmg==
X-Forwarded-Encrypted: i=1; AL+hErGbM+6WDBdBF9+2PAKz3SDMyxz4VPpCcRMUswWybAQNv0u/uOQ68SZyiLwqTfWy9WSiXZZ1W1wfmQ==@kvack.org
X-Gm-Message-State: APuU4Z+7vmXU7Fn0xo89AoquPbNe0E/+Z+Wc3JWqZHINbQQ6EJdfRbo0
	RD+VLY+qJi4tr50S6RVqu2BYJJ5CnU0O2ZeH9TurLb92TqKVjBizucjD
X-Gm-Gg: AZFdTZd1boa/JmtGAI+PeDS/xHSHnRvT8tTThrSNfk3eQ15MNWE17H9eIHWmOn3EH5H
	S/EDggXvu9Oh1yssSGxFUlelgTrsOZVwz3MjxSfUdcPCWd4PDxMRJ5/kGGOtTv+3njz44DavUSM
	VDpCQN/EGTkE12ByQUIpUzfd+y0vjQFRxjZUqh5GJHs/atZYFzFQjdfOawGkN1lJYk0FGXeqFfk
	VafWswB3v22bQdXEidXNWCkaeGZ381AcNiP2gUE4LqC9QgMmV14f32JPP0Hr7Q2grKr5ExRAZsL
	eDrE8mVZIVvS3G8ZygULjwm0tgckHI+SlFyR3/jSmf07G5wfizx0cW5wl9qd0zXItqj6Cq+4YD9
	jPxBp8VBBuR4J/0B/K9kb+dIx3oU+2QM0NVAyMTX3qx8A/m+VOlIGOwyS85qKSNocfbAv7njIHe
	LMu1JKxv5U6YPxqHzbb5nKm307UIYDxYbDzeKmqTUexR6WbgAtzN1ZUoehDAJ7RTXVo4FkTkMav
	WDuXLdWsTmuvUMvpxrlEBznAoiaGu1c4duJ7OaQwH/INSEpz10UMzSv8nQhFeIfa6ey54lWSkfZ
	jC08siAuUSqXEoSYFTYFSbdIyVBmECN/CVA8pWGv1FJDLNjPRsG4/2I=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4c0a100dca2mr37205834f8f.43.1796226546591;
        Wed, 02 Dec 2026 07:49:06 -0800 (PST)
Received: from localhost.localdomain ([102.105.99.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm65369373f8f.19.2026.12.02.07.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:49:06 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: willy@infradead.org,
	jack@suse.cz,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH v3 1/1] docs: filesystems: update filesystem type, superblock and inode documentation
Date: Wed,  2 Dec 2026 16:48:40 +0100
Message-ID: <20261202154840.26554-2-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202154840.26554-1-mohamedalibouhaouala@gmail.com>
References: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
 <20261202154840.26554-1-mohamedalibouhaouala@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4A9C918000E
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5hibzsk4xm1t1uhqj953ykgb3o1d34st
X-HE-Tag: 1796226548-821242
X-HE-Meta: U2FsdGVkX195DdMA4r8mXrEwWT+txEXnkbO5m1e7OPVMaBVzBuED5bBBiZ5Me1zymlkHENm1OvYf2kPEPG0dGMFwGuXcmWqborXOUoNi9o5sXOexrsaByfmOr8kboRl7APIGwV2vmkOPchHgN2v2YYKQM2E5SF8i254nYdCWEO8BywFJDBmZCJSQHz4Af5yu3llk4tC4tlx/qXpAeZHmUEt7mpwNv2EF4aeL0QW8t2fET5V6Xym2fa0qxNs6jgLtOlevjeUX5mkambXSiumycLcF4eK6d5r5wh3w1gkEaUCvHhIfB8EyT32lk/YX3srKtdW4Bv3OWE+mLZ0+GlrcIWwBFirF6s5vJcrxi+JW1uZZFJWcSlBICCSGn002Irn0DruaN9bSJnEZmc6w47i3z6kPw7C7VdivY+3V/JxuVxToOkHnL8tng7R7lpzOwiV3v1QOeS9PyqX9k2Ub55K6HtC52rFD2eMrbJrOwpoLR1a39ER6hqiyrYdOMoWOk/jAoaPr5wAItAok+B3Dqk80bFWHbvdKm/FCmBa2I9/OVVDLmTjFTcwCqMahd0zREWUNlAmnulxSLBQYMIL1YuAB2uHg7oFENx4sT5VkWC1IASqhnYQW7extFjGf01pffEIWc8y1TkFXcRWQSHjQBQlIyxdYS23MZmBZkrkwK93BVi83h6iYEQfyyTiRYELSUp2cKYGQ0dmP0+aRb6IJG3sLsEYh+cXcABXBOqFqL2W6ukjLdVPjHeTRr4UJ1a+Gu8CopXK2Wa0xJnqgALqbkehO9tuqDhlGvyOD9UlPQia43qYgz9Wv6X7SH/2Aiio0NP0Sm3KX0E8xKzAkcBuRETd9Uza7e35vGvVulApXs6i7TCEzsW1t37UWVHKqsdjhCn9nSjeuAt2IwHHvWbk7Ln+FK8FISWy3dhX7xZCg+rnzBiBqzadp0kGarOweOUz4cPp/C6UGrSW4jsSatfXZ4fM
 3MDtSUJI
 fYE0s4V3LhN9CfmFd92nMBxXkXuuapyI0Qo3/u+QFK8fhT2roWgWWFb/gA5JCOC9+6V6jo0jyya/msybyKUfpviVSbETrQoVJws0oTFp/iIcB2ea6UVa0dOtG383SC/YrjjpCafVSjvAXw76JENrBT5P+jhb+3zPajpNHJfc3VgwKU9eWKPMXEgcVE62hNPtY6XlbelV3TPGaNpBjcDP4fks2pNAwPWnI3QnO1FALnu2UJ6nouNdHk46f+MpRMOYHMOuLSTqX/PIqQ1O20F5RtxSpgGbltU4kY0O8A4QNgEZcJGZwBiN17ro12ed3KGmquKGvgp+SzN2Tq76IYarWeFOLpMBoONxF0YXAZARBs/x7Vexn+UGuptGYeJtVMNKANTpixEVrxu4O8gx00YHA0UPCQEgWJwMwhBhZfSkrnWnVwC4/tTuGEm2U1R5RsE3PtUYFHmiGFMkF81LkRAe75K7yPzumfVKwn//kC+2GQqLmEROTCeA63qENrBAHMZA01Ovgkfm7jqQkkp2l7d1IdjnTA6IZWGwjF5Phdsa94g6ZQQ1ctAVedQLRtHx5rCrWcVcDq4Hxf+VFej8wICulZ+hDEGYELkYlPvweNxsLtV41g0rbO04HPO6WTBTlpe5Tx8c0BzoI6GoictUg6KvxtN2OpN8heXfwR1Xn+mtLu4g7nFOLcClqVyk0ng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Update the VFS documentation to reflect changes in
file_system_type, super_operations, inode_operations structs.

Refresh the documented structure members and callback signatures
for super_operations and inode_operations, including missing
members from documented structs such as sync_inode_metadata(),
remove_bdev(), shutdown(), report_error(), and fiemap().

Clarify inode allocation and destruction semantics, RCU requirements,
inode eviction behavior, filesystem freezing, and block device
removal handling.

Also fix outdated terminology, callback descriptions, and
documentation references.

Signed-off-by: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
 Documentation/filesystems/vfs.rst | 181 +++++++++++++++++++++---------
 1 file changed, 130 insertions(+), 51 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 1824462a4371..b44fefa2d826 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -129,6 +129,8 @@ members are defined:
 		struct lock_class_key i_mutex_key;
 		struct lock_class_key invalidate_lock_key;
 		struct lock_class_key i_mutex_dir_key;
+
+		struct lock_class_key d_lookup_key;
 	};
 
 ``name``
@@ -156,14 +158,15 @@ members are defined:
 	for internal VFS use: you should initialize this to THIS_MODULE
 	in most cases.
 
-``next``
-	for internal VFS use: you should initialize this to NULL
+``list``
+	for internal VFS use: this should be zero-initialized,
+	with ``next`` and ``pprev`` set to NULL.
 
 ``fs_supers``
 	for internal VFS use: hlist of filesystem instances (superblocks)
 
   s_lock_key, s_umount_key, s_vfs_rename_key, s_writers_key,
-  i_lock_key, i_mutex_key, invalidate_lock_key, i_mutex_dir_key: lockdep-specific
+  i_lock_key, i_mutex_key, invalidate_lock_key, i_mutex_dir_key, d_lookup_key: lockdep-specific
 
 The Superblock Object
 =====================
@@ -186,15 +189,16 @@ filesystem.  The following members are defined:
 
 		void (*dirty_inode) (struct inode *, int flags);
 		int (*write_inode) (struct inode *, struct writeback_control *wbc);
+		int (*sync_inode_metadata)(struct inode *inode, struct writeback_control *wbc);
 		int (*drop_inode) (struct inode *);
 		void (*evict_inode) (struct inode *);
 		void (*put_super) (struct super_block *);
 		int (*sync_fs)(struct super_block *sb, int wait);
-		int (*freeze_super) (struct super_block *sb,
-					enum freeze_holder who);
+		int (*freeze_super)(struct super_block *sb, enum freeze_holder who,
+			    const void *owner);
 		int (*freeze_fs) (struct super_block *);
-		int (*thaw_super) (struct super_block *sb,
-					enum freeze_wholder who);
+		int (*thaw_super)(struct super_block *sb, enum freeze_holder who,
+			const void *owner);
 		int (*unfreeze_fs) (struct super_block *);
 		int (*statfs) (struct dentry *, struct kstatfs *);
 		void (*umount_begin) (struct super_block *);
@@ -206,12 +210,15 @@ filesystem.  The following members are defined:
 
 		ssize_t (*quota_read)(struct super_block *, int, char *, size_t, loff_t);
 		ssize_t (*quota_write)(struct super_block *, int, const char *, size_t, loff_t);
-		struct dquot **(*get_dquots)(struct inode *);
+		struct dquot __rcu **(*get_dquots)(struct inode *);
 
 		long (*nr_cached_objects)(struct super_block *,
 					struct shrink_control *);
 		long (*free_cached_objects)(struct super_block *,
 					struct shrink_control *);
+		int (*remove_bdev)(struct super_block *, struct block_device *);
+		void (*shutdown)(struct super_block *);
+		void (*report_error)(const struct fserror_event *);
 	};
 
 All methods are called without any locks being held, unless otherwise
@@ -219,23 +226,46 @@ noted.  This means that most methods can block safely.  All methods are
 only called from a process context (i.e. not from an interrupt handler
 or bottom half).
 
+Exceptions:
+
+* ``->free_inode`` is called from an RCU callback and must not block.
+* ``->drop_inode`` is called with ``inode->i_lock`` held and must not block.
+
 ``alloc_inode``
 	this method is called by alloc_inode() to allocate memory for
 	struct inode and initialize it.  If this function is not
 	defined, a simple 'struct inode' is allocated.  Normally
 	alloc_inode will be used to allocate a larger structure which
 	contains a 'struct inode' embedded within it.
+	A filesystem that defines ->alloc_inode must also define
+	->free_inode or ->destroy_inode (see below), because the VFS
+	default would free the inode into its own cache.
 
 ``destroy_inode``
-	this method is called by destroy_inode() to release resources
-	allocated for struct inode.  It is only required if
-	->alloc_inode was defined and simply undoes anything done by
-	->alloc_inode.
+   This method is called by :c:func:`destroy_inode` to release resources
+   allocated for ``struct inode``. It is called synchronously, before
+   the inode memory is freed.
+
+   The VFS handles inode memory as follows:
+
+   * If ``->free_inode`` is defined, the VFS frees the inode through an
+     RCU callback that invokes ``->free_inode``. In this case,
+     ``->destroy_inode``, if defined, must release only other resources
+     and must not free the inode itself.
+
+   * If ``->destroy_inode`` is defined without ``->free_inode``, it is
+     responsible for freeing the inode memory, including deferring
+     reclamation until it is safe to do so.
+
+   * If neither is defined, the VFS frees the inode to its own cache.
+     This is only correct when ``->alloc_inode`` is also not defined.
 
 ``free_inode``
-	this method is called from RCU callback. If you use call_rcu()
-	in ->destroy_inode to free 'struct inode' memory, then it's
-	better to release memory in this method.
+	this method is called from RCU callback, after
+	``->destroy_inode`` (if any), and must free the memory of the inode.
+	It must not block.  Prefer it over calling  :c:func:`call_rcu` from
+	``->destroy_inode``: if ``->free_inode`` is defined, the VFS does the
+	:c:func:`call_rcu` for you.
 
 ``dirty_inode``
 	this method is called by the VFS when an inode is marked dirty.
@@ -251,18 +281,30 @@ or bottom half).
 	disc.  The second parameter indicates whether the write should
 	be synchronous or not, not all filesystems check this flag.
 
+``sync_inode_metadata``
+	called by the writeback code to synchronize inode metadata
+	that was previously written asynchronously.
+	The writeback_control argument describes the writeback mode.
+
+	Optional.
+
 ``drop_inode``
 	called when the last access to the inode is dropped, with the
-	inode->i_lock spinlock held.
+	``inode->i_lock`` spinlock held; it must not block.
 
 	This method should be either NULL (normal UNIX filesystem
-	semantics) or "inode_just_drop" (for filesystems that do
-	not want to cache inodes - causing "delete_inode" to always be
-	called regardless of the value of i_nlink)
+	semantics) or ``inode_just_drop`` (for filesystems that do
+	not want to cache inodes).
+
+	A non-zero return value makes the VFS evict the inode immediately,
+	regardless of the value of i_nlink:
+	``->evict_inode`` is called if the filesystem provides it,
+	otherwise the VFS truncates the page cache and clears the inode
+	itself.
 
-	The "inode_just_drop()" behavior is equivalent to the old
-	practice of using "force_delete" in the put_inode() case, but
-	does not have the races that the "force_delete()" approach had.
+	The :c:func:`inode_just_drop` behavior is equivalent to the old
+	practice of using :c:func:`force_delete` in the :c:func:`put_inode` case, but
+	does not have the races that the :c:func:`force_delete` approach had.
 
 ``evict_inode``
 	called when the VFS wants to evict an inode. Caller does
@@ -281,11 +323,13 @@ or bottom half).
 	should wait until the write out has been completed.  Optional.
 
 ``freeze_super``
-	Called instead of ->freeze_fs callback if provided.
-	Main difference is that ->freeze_super is called without taking
-	down_write(&sb->s_umount). If filesystem implements it and wants
-	->freeze_fs to be called too, then it has to call ->freeze_fs
-	explicitly from this callback. Optional.
+	Called instead of ``->freeze_fs`` callback if provided.
+	Main difference is that ``->freeze_super`` is called without taking
+	down_write(``&sb->s_umount``).  The second parameter identifies the
+	freeze holder, and the third identifies the owner of the freeze.
+	If filesystem implements it and wants ``->freeze_fs`` to be called too,
+	then it has to call ``->freeze_fs`` explicitly from this callback.
+	Optional.
 
 ``freeze_fs``
 	called when VFS is locking a filesystem and forcing it into a
@@ -332,6 +376,7 @@ or bottom half).
 
 ``get_dquots``
 	called by quota to get 'struct dquot' array for a particular inode.
+	Managed under RCU rules. More info in Documentation/RCU/whatisRCU.rst.
 	Optional.
 
 ``nr_cached_objects``
@@ -339,16 +384,17 @@ or bottom half).
 	return the number of freeable cached objects it contains.
 	Optional.
 
-``free_cache_objects``
+``free_cached_objects``
 	called by the sb cache shrinking function for the filesystem to
 	scan the number of objects indicated to try to free them.
 	Optional, but any filesystem implementing this method needs to
-	also implement ->nr_cached_objects for it to be called
+	also implement ``->nr_cached_objects`` for it to be called
 	correctly.
 
-	We can't do anything with any errors that the filesystem might
-	encountered, hence the void return type.  This will never be
-	called if the VM is trying to reclaim under GFP_NOFS conditions,
+	The VFS cannot do anything with errors the filesystem might
+	encounter, so no error code is returned: the return value is the
+	number of objects freed.  This will never be called if the VM
+	is trying to reclaim under GFP_NOFS conditions,
 	hence this method does not need to handle that situation itself.
 
 	Implementations must include conditional reschedule calls inside
@@ -357,8 +403,32 @@ or bottom half).
 	about whether implementations will cause holdoff problems due to
 	large scan batch sizes.
 
-Whoever sets up the inode is responsible for filling in the "i_op"
-field.  This is a pointer to a "struct inode_operations" which describes
+``remove_bdev``
+	Called when a block device backing the filesystem is being
+	removed. Filesystems that support graceful removal of a
+	device and can continue read-write operations should
+	implement this callback.
+
+	Return 0 if the filesystem can continue read-write
+	operations. A non-zero return value, or the absence of
+	this callback, causes the filesystem to be shut down as usual.
+
+	Optional.
+
+``shutdown``
+	Called when the filesystem needs to be shut down following
+	block device removal.
+
+	Optional.
+
+``report_error``
+	Called to report a filesystem error. The callback receives
+	a pointer to an error event describing the error.
+
+	Optional.
+
+Whoever sets up the inode is responsible for filling in the ``i_op``
+field.  This is a pointer to a ``struct inode_operations`` which describes
 the methods that can be performed on individual inodes.
 
 
@@ -410,7 +480,7 @@ struct inode_operations
 -----------------------
 
 This describes how the VFS can manipulate an inode in your filesystem.
-As of kernel 2.6.22, the following members are defined:
+The following members are defined:
 
 .. code-block:: c
 
@@ -433,8 +503,9 @@ As of kernel 2.6.22, the following members are defined:
 		int (*setattr) (const struct mnt_idmap *, struct dentry *, struct iattr *);
 		int (*getattr) (const struct mnt_idmap *, const struct path *, struct kstat *, u32, unsigned int);
 		ssize_t (*listxattr) (struct dentry *, char *, size_t);
-		void (*update_time)(struct inode *inode, enum fs_update_time type,
-				    int flags);
+		int (*fiemap)(struct inode *, struct fiemap_extent_info *, u64 start, u64 len);
+		int (*update_time)(struct inode *inode, enum fs_update_time type,
+			unsigned int flags);
 		void (*sync_lazytime)(struct inode *inode);
 		int (*atomic_open)(struct inode *, struct dentry *, struct file *,
 				   unsigned open_flag, umode_t create_mode);
@@ -460,16 +531,18 @@ otherwise noted.
 ``lookup``
 	called when the VFS needs to look up an inode in a parent
 	directory.  The name to look for is found in the dentry.  This
-	method must call d_add() to insert the found inode into the
-	dentry.  The "i_count" field in the inode structure should be
+	method returns ``d_splice_alias(inode, dentry)``;
+	(or :c:func:`d_add` plus return NULL for non-directories,
+	and for negative dentries).
+	The ``i_count`` field in the inode structure should be
 	incremented.  If the named inode does not exist a NULL inode
 	should be inserted into the dentry (this is called a negative
 	dentry).  Returning an error code from this routine must only be
 	done on a real error, otherwise creating inodes with system
-	calls like create(2), mknod(2), mkdir(2) and so on will fail.
+	calls like ``create(2)``, ``mknod(2)``, ``mkdir(2)`` and so on will fail.
 	If you wish to overload the dentry methods then you should
-	initialise the "d_dop" field in the dentry; this is a pointer to
-	a struct "dentry_operations".  This method is called with the
+	initialise the ``d_dop`` field in the dentry; this is a pointer to
+	a struct ``dentry_operations``.  This method is called with the
 	directory inode semaphore held
 
 ``link``
@@ -487,28 +560,29 @@ otherwise noted.
 	d_instantiate() just as you would in the create() method
 
 ``mkdir``
-	called by the mkdir(2) system call.  Only required if you want
+	called by the ``mkdir(2)`` system call.  Only required if you want
 	to support creating subdirectories.  You will probably need to
-	call d_instantiate_new() just as you would in the create() method.
+	call :c:func:`d_instantiate` just as you would in the :c:func:`create` method
+	but preferably :c:func:`d_instantiate_new`.
 
-	If d_instantiate_new() is not used and if the fh_to_dentry()
+	If :c:func:`d_instantiate_new` is not used and if the :c:func:`fh_to_dentry`
 	export operation is provided, or if the storage might be
 	accessible by another path (e.g. with a network filesystem)
-	then more care may be needed.  Importantly d_instantate()
-	should not be used with an inode that is no longer I_NEW if there
+	then more care may be needed.  Importantly :c:func:`d_instantiate`
+	should not be used with an inode that is no longer ``I_NEW`` if there
 	any chance that the inode could already be attached to a dentry.
 	This is because of a hard rule in the VFS that a directory must
 	only ever have one dentry.
 
 	For example, if an NFS filesystem is mounted twice the new directory
 	could be visible on the other mount before it is on the original
-	mount, and a pair of name_to_handle_at(), open_by_handle_at()
-	calls could instantiate the directory inode with an IS_ROOT()
+	mount, and a pair of :c:func:`name_to_handle_at`, :c:func:`open_by_handle_at`
+	calls could instantiate the directory inode with an :c:func:`IS_ROOT`
 	dentry before the first mkdir returns.
 
 	If there is any chance this could happen, then the new inode
-	should be attached with d_splice_alias().  The returned
-	dentry (if any) should be returned by ->mkdir().
+	should be attached with :c:func:`d_splice_alias`.  The returned
+	dentry (if any) should be returned by ``->mkdir()``.
 
 ``rmdir``
 	called by the rmdir(2) system call.  Only required if you want
@@ -587,6 +661,11 @@ otherwise noted.
 	called by the VFS to list all extended attributes for a given
 	file.  This method is called by the listxattr(2) system call.
 
+``fiemap``
+	called by the VFS to report the extent layout of a file
+	via the FIEMAP ioctl.
+	More info in Documentation/filesystems/fiemap.rst.
+
 ``update_time``
 	called by the VFS to update a specific time or the i_version of
 	an inode.  If this is not defined the VFS will update the inode
-- 
2.43.0


