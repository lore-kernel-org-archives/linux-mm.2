Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08841606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYq2ROXI
Received: by kanga.kvack.org (Postfix)
	id B7E6A6B05EA; Thu, 17 Dec 2026 13:38:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2E396B05F4; Thu, 17 Dec 2026 13:38:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1E226B05F5; Thu, 17 Dec 2026 13:38:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6DA366B05EA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:38:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0128B140399
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:38:35 +0000 (UTC)
X-FDA: 85554335832.08.2D1D7AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1EB6FA0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:38:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYq2ROXI;
	spf=pass (imf25.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797532714;
	b=Zh1A5ovMQam7BKjQXwrApKczDGRov0txL6JSdNAitoi41EC+4QTjtcskLe/8CCm0JDyECd
	s3WXugy8c4h3trACmOb8RRM+8sdPmCksRjOPgO2BtpT5BOu2bNP1m5fQOiQXqVfgqPpzlt
	GiHEIJJzVLT1zmQlNPKjNfYt/ZyyzjI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797532714;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MUpHmjxfoF8hvNNDubKkF8QZ4NZ5sympuz8WWJlBFTM=;
	b=24JBOSq3e4F9eoj8CmVQNygqudqvcC2JSOQOwCx51Iijh2SQo8Gzddq8wqIUi13V//yZhu
	TguEGS3JiURR36C9VTXDOGItmoe8UCZL6bUQu5KB0rUCg5Nn2ArzTtFDRHMCF3nNp/riSL
	49/S3JuDSAxaPjslJL+5gpSox3ji2CE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYq2ROXI;
	spf=pass (imf25.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4480045083;
	Thu, 17 Dec 2026 18:38:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5C11F000D9;
	Thu, 17 Dec 2026 18:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532713;
	bh=MUpHmjxfoF8hvNNDubKkF8QZ4NZ5sympuz8WWJlBFTM=;
	h=From:Date:Subject:To:Cc;
	b=IYq2ROXIyPCsop4cPPLiYZKluocLFD7cWWERWSqhVsRA8nDtzVU+EH5R8eETZogZ6
	 LS7irMnd2kLCAR0PsK8k/XOCZn0F7WJTFeF6/Hd61qU8csnxwkAbvn8YcAkzPH9EJs
	 PUUZ9P94SrpeU1lR6/xRPB+p7ugipA25i8jInjqNy/6HatxMDYo4DJtsvLOHKclhWO
	 NERPA+QX2ifF5k2xgeA87lRYugjAfeL+4psGAhY6h5VqqdwuPhej2VQ9wbPICqTya9
	 QqklVUi5C6ydn0/92FkJIfpDKRzbHg2gjZPLqFRfntK8k1shT9QJI8Bu+WhzYGL/4S
	 kUVbBkYLNEUIw==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:38:11 -0500
Subject: [PATCH] nfsd: grant timestamp delegations only where writes honor
 FMODE_NOCMTIME
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-delegts-gate-v1-1-3de69649d638@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqAIBAFwKss71shhQq8SvRhutpCVKhEEN09a
 A4wDyoX4QpHDwpfUuXY4cgoQlj9nllLhCPYzg7GmlFH3ji3qrNvrM24DMFG3yXfQxHOwknuv5v
 m9/0Ae6+MJl4AAAA=
X-Change-ID: 20261217-delegts-gate-17b6c2da0fa5
To: Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-mm@kvack.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8036; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=0OyI/DDTsRsM/TNl8te1jTrRCE4+t/alqtUY296WUJk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJCwmXqoy7w0xdPKCzNwmUIJPv5YCPx6eIB9IB
 /qAtHV7KX2JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQsJgAKCRAADmhBGVaC
 Ff6dD/434Qx5HynjY10aRYCItuVYU6YnG296oBzp+THATRlkEHbG53ui95GeCxy5r3+5aTOsuHu
 g6zoPv2odaOeEV2c0vj6dQUFl4jTMJ3lVktaBBokCyF6CQufQAVzvBT0tSttKEFPsIpSQwO5Vvk
 1LOu5XKDg6TyEeG1yyI+h+bimiJKoYDlw8cJWLW51WFyVhFHmm+9Xv39CogQJdoNmHm6UAEjJQT
 PRS/uKaOVly+vS6e6ulSerSV/JKDRnmBey08kdbPQMcsJODyAoIXv2eh/b0WTEz4nudJtcYu16h
 F5dDZTKW9tCWGqXlTlpEWgQga0j2XkX8cofxs0fzhJgm+VM1v+pwKk0lSSlodMatBIrfVn/AkHk
 jeEaLEiGrNKgbPRjjuOs5tQJm1a0YaYj7X1GIkEzojHKuOAT5UTqZWXT4tZQyK77U1R3lwcRNiq
 EjNCi1hpflMRXnMa3Al+DV5xvANdXTHrQNkLsSfiPGJY+ThRcHqHl7DwC7wTqDwUyXMzlY5mdlG
 l9Nqc92v0HqepfPWN7ZXlpJ4LgoGmYOzfj6bAmlgMv4FcLDmEHuKwW0yK+aZu7bgctPP9b/24K7
 WRCGgoEzhtKN+Ks47BX96ulNzH0GdfRKnBcoucJ25OzzSsX4vKQIdO6icR2rEqLIs+YaFXKTQny
 sZp7rBH48Z2W9Kg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1EB6FA0014
X-Rspam-User:
X-Stat-Signature: 5zjtkf5qnfbxjn6pk5qktrab9y39tt1k
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797532713-31042
X-HE-Meta: U2FsdGVkX199tONN33M4YQyJZSc0FQRecFMisBYHmcEq5Ci0YF4MnNHxdgV0BaUVOWppNpd9kz9WtQ6eKuYiHTisqcuh09wXPYDP3aELS5SOwO6wRgQJaPmGMbOhBqRoIiDWoztZyRP9RJcJigWz9zF2kyzY+S+hSUvi0oEpgzUE3MuadvviLyeNCSGhkbtmltawgBWaj8EBoJ5gtyAwNdlUSD6nU2wJwKGawEgIynOdTaI+cFhzoUCN2N73/HuBaDXoeiAbIwZlwlSnv/grKoZb/LDLNrT7/76VJtIcHv7fZP5EHF9r5YgzCZrMCit5sWG+Vdwi3Mf9Ta7j+iRGlnHW2dbtF1taRic0UpL6rz6EXFdZ/8xZPyeHfD4B+0bu4f4UGpEONsR0JS8hzacMeHe2k/I26PAfSft0I/TBiVMq7XlN9ibUvEne+jWMgJY7enAeIuNu8EAIoAEygcgtuCqGQVSJ4nWRVSoWuXg4jvgqdXVg6lhcJ/Hbl3UthMtdfc56bXG8OUWYxXrGnhL7SmTm69fBCQbIqngBe2EXjitS1jHIl4qeIbxyPoaF7lrGX1zlCaGItJrvdF6eBmSotLLJunFVQ6AK35geUblPeVJU6MvNaRac2WkgkUn0ZOKso4sRB6zOTGwg7LJMz7rx2PZn6eqDC5p2PChpW/SPUrHlf/danC26n3d3zs6LZ2CW2ilGJwB5jJ7PFwSsss7Ejfp08yjiH2/byPKzW0lPVXN8IByvX/WC3jEgTKvqrcYHxhrhoAdjBco5Rq6uurhPpF0jqKKJ/EBJDfGGwz/cIXJfC0ckNNkAHsdgXACQheS2PFjyTt5vKq85VKfb4OXe7j/Kndx1QhKTGL0V0FLc9SNnsPzk7dkab4YfgY/f7lXMgepFWNJllNGRGBW/PuqTjzg4bSoxMhpx0J88LLg1vRH+yRjFUl9nTsqhlzcNB0Tv2iTnieV8AsZIxKr7ki/
 cjEF/rFZ
 2+h83XgDu0TNzcRONUAUZu0jsWVN/5/YhgQSgbCNZRLi8fM9bGS/QsEJNbU/qy+WQO3zpWxEnCcbeeGW5OXllfgf/hPxykw/YFAT3weq9AFMoWyBTDQScL+cai3ERHgnqdn7vuT1kKYyB8dkWKtcSlaluxC7AC92QVU9pYUvA7vbwOcwYYVOvHhv3LhrER5dFzNqzmSm2JVl6uIb4+H1y+KiBfBWs/nqkE/T+ghVCb7QqhAmgkGk2GLtrR10UVOp+8xbM2iTEioMcY8mLo8l+aLRdYUiz3YX1nMDE6zt56KyH7v2pMO42KWoaUPN7QqFVXG96gHhbejOfnD2JBF+P31KyssrxYkmTZdd5Abc/1FQP1wn9wpoYATvuz2E6GYQ1CRciMWzwHDQG0UWcHkNrlsBSeijn4dux/fxQTOP8UETwOvRC9fUZsscMmgm39ieMWdyduIpfIoaVgV80vadiGO41FZNl+iHrMPTc8qu8eDDIo+DHbcgSuT1jr95yy11xrSGCYPkl5fA3qQjVDixmyBnxgHTlJ1Zi+32ZWKUMhempe3f3bDBtZAqbfVspsdMoVDEd2HS7U4ZnOzR2AkG43YUEAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While a client holds an OPEN_DELEGATE_WRITE_ATTRS_DELEG delegation, it
sets the file's mtime and ctime, and NFSD sets FMODE_NOCMTIME on the
delegation's file so that the holder's WRITEs don't stamp the server's
time over the client's. The VFS checks that flag only in
file_update_time() and its file_modified() and kiocb_modified()
wrappers, and not every filesystem stamps its writes through them:

- overlayfs writes through the real file, which doesn't have the flag,
  so the upper filesystem stamps the time.
- On a re-exported FUSE or orangefs mount, the server stamps the time.
- btrfs_write_check() checks only the inode's S_NOCMTIME.

On those, the file's mtime moves with each WRITE under the delegation,
and moves back to the holder's time when the delegation is returned.
Over an overlayfs export, a local process saw the mtime go from
.931 to .930.

Add EXPORT_OP_HONOR_NOCMTIME, for a filesystem whose writes through a
file with FMODE_NOCMTIME leave mtime and ctime alone, and grant
timestamp delegations only on those. Elsewhere the client gets a plain
write delegation, as it does when it doesn't ask for timestamps.

Set the flag for ext4, xfs and tmpfs, whose writes stamp the time
through file_update_time(), file_modified() or kiocb_modified(). The
flag is opt-in, so that a filesystem nobody has checked doesn't get
timestamp delegations.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
We should also be able to enable this for btrfs once this patch series
lands:

https://lore.kernel.org/linux-btrfs/20261105-delegts-btrfs-v1-0-a42a2b93cdc2@kernel.org/
---
 Documentation/filesystems/nfs/exporting.rst | 14 ++++++++++++++
 fs/ext4/super.c                             |  1 +
 fs/nfsd/nfs4state.c                         | 14 +++++++++++---
 fs/xfs/xfs_export.c                         |  1 +
 include/linux/exportfs.h                    | 14 ++++++++++++++
 mm/shmem.c                                  |  1 +
 6 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/nfs/exporting.rst b/Documentation/filesystems/nfs/exporting.rst
index 4aa59b0bf253..72798fbe50f6 100644
--- a/Documentation/filesystems/nfs/exporting.rst
+++ b/Documentation/filesystems/nfs/exporting.rst
@@ -207,6 +207,20 @@ following flags are defined:
     way should set EXPORT_OP_FLUSH_ON_CLOSE so that NFSD knows to skip
     waiting for writeback when closing such files.
 
+  EXPORT_OP_HONOR_NOCMTIME - Writes honor FMODE_NOCMTIME
+    NFSD grants an NFSv4 client a delegation of a file's timestamps
+    (RFC 9754) only on filesystems that set this flag. While the client
+    holds it, the client sets the file's mtime and ctime, and NFSD sets
+    FMODE_NOCMTIME on the file it writes through, so that its writes do
+    not stamp the server's time over the client's. A filesystem should
+    set this flag only if writes through such a file leave mtime and
+    ctime alone: if it stamps them itself (as remote filesystems' servers
+    do) or writes through a different file (as stacking filesystems do),
+    a local process sees the file's times jump and then go back when the
+    delegation is returned. Changes to the file's size that the
+    filesystem stamps regardless, such as by truncate(2), are not
+    covered.
+
 Signed Filehandles
 ------------------
 
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..4a5ef30d0a10 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1774,6 +1774,7 @@ static const struct export_operations ext4_export_ops = {
 	.fh_to_parent = ext4_fh_to_parent,
 	.get_parent = ext4_get_parent,
 	.commit_metadata = ext4_nfs_commit_metadata,
+	.flags = EXPORT_OP_HONOR_NOCMTIME,
 };
 
 enum {
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..f3618b2e0c60 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -7067,11 +7067,19 @@ nfsd4_verify_setuid_write(struct nfsd4_open *open, struct nfsd_file *nf)
 /*
  * Timestamp delegation was introduced in RFC7862. Runtime switch for disabling
  * this feature is /sys/kernel/debug/nfsd/delegated_timestamps.
+ *
+ * The holder's times are the file's only if the holder's WRITEs don't stamp
+ * the server's: FMODE_NOCMTIME on the delegation's file keeps them from
+ * doing so, on filesystems that honor it. Elsewhere the client gets a plain
+ * delegation.
  */
-static bool nfsd4_want_deleg_timestamps(const struct nfsd4_open *open)
+static bool nfsd4_want_deleg_timestamps(const struct nfsd4_open *open,
+					const struct nfs4_file *fp)
 {
 	if (!nfsd_delegts_enabled)
 		return false;
+	if (!exportfs_honors_nocmtime(fp->fi_inode->i_sb->s_export_op))
+		return false;
 	return open->op_deleg_want & OPEN4_SHARE_ACCESS_WANT_DELEG_TIMESTAMPS;
 }
 
@@ -7126,7 +7134,7 @@ nfs4_set_delegation(struct nfsd4_open *open,
 		    struct svc_fh *currentfh, u32 *held_type,
 		    u64 *grant_change)
 {
-	bool deleg_ts = nfsd4_want_deleg_timestamps(open);
+	bool deleg_ts = nfsd4_want_deleg_timestamps(open, stp->st_stid.sc_file);
 	struct nfs4_client *clp = stp->st_stid.sc_client;
 	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 	struct nfs4_file *fp = stp->st_stid.sc_file;
@@ -7413,7 +7421,7 @@ nfs4_open_delegation(struct svc_rqst *rqstp, struct nfsd4_open *open,
 {
 	struct nfsd4_compoundres *resp = rqstp->rq_resp;
 	struct nfs4_openowner *oo = openowner(stp->st_stateowner);
-	bool deleg_ts = nfsd4_want_deleg_timestamps(open);
+	bool deleg_ts = nfsd4_want_deleg_timestamps(open, stp->st_stid.sc_file);
 	struct nfs4_client *clp = stp->st_stid.sc_client;
 	struct svc_fh *parent = NULL;
 	struct nfs4_delegation *dp;
diff --git a/fs/xfs/xfs_export.c b/fs/xfs/xfs_export.c
index 9dd6dd8c27c8..127729bb1c21 100644
--- a/fs/xfs/xfs_export.c
+++ b/fs/xfs/xfs_export.c
@@ -243,6 +243,7 @@ const struct export_operations xfs_export_operations = {
 	.fh_to_parent		= xfs_fs_fh_to_parent,
 	.get_parent		= xfs_fs_get_parent,
 	.commit_metadata	= xfs_fs_nfs_commit_metadata,
+	.flags			= EXPORT_OP_HONOR_NOCMTIME,
 #ifdef CONFIG_EXPORTFS_BLOCK_OPS
 	.block_ops		= &xfs_export_block_ops,
 #endif
diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index c835bc64f4fa..f3c74cac2f19 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -294,6 +294,7 @@ struct export_operations {
 						*/
 #define EXPORT_OP_FLUSH_ON_CLOSE	(0x20) /* fs flushes file data on close */
 #define EXPORT_OP_NOLOCKS		(0x40) /* no file locking support */
+#define EXPORT_OP_HONOR_NOCMTIME	(0x80) /* writes honor FMODE_NOCMTIME */
 	unsigned long	flags;
 
 #ifdef CONFIG_EXPORTFS_BLOCK_OPS
@@ -313,6 +314,19 @@ exportfs_cannot_lock(const struct export_operations *export_ops)
 	return export_ops->flags & EXPORT_OP_NOLOCKS;
 }
 
+/**
+ * exportfs_honors_nocmtime() - check if writes honor FMODE_NOCMTIME
+ * @export_ops:	the nfs export operations to check
+ *
+ * Returns true if a write through a file with FMODE_NOCMTIME set leaves
+ * the inode's mtime and ctime alone.
+ */
+static inline bool
+exportfs_honors_nocmtime(const struct export_operations *export_ops)
+{
+	return export_ops->flags & EXPORT_OP_HONOR_NOCMTIME;
+}
+
 extern int exportfs_encode_inode_fh(struct inode *inode, struct fid *fid,
 				    int *max_len, struct inode *parent,
 				    int flags);
diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..021f200b674f 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4718,6 +4718,7 @@ static const struct export_operations shmem_export_ops = {
 	.get_parent     = shmem_get_parent,
 	.encode_fh      = shmem_encode_fh,
 	.fh_to_dentry	= shmem_fh_to_dentry,
+	.flags		= EXPORT_OP_HONOR_NOCMTIME,
 };
 
 enum shmem_param {

---
base-commit: 70b4a5412c602c818fd56003d094a852d819a629
change-id: 20261217-delegts-gate-17b6c2da0fa5

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


