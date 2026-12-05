Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6D59606A337
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tfoq59mh
Received: by kanga.kvack.org (Postfix)
	id C16676B05C0; Fri,  4 Dec 2026 23:18:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC6946B05C1; Fri,  4 Dec 2026 23:18:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB6956B05C2; Fri,  4 Dec 2026 23:18:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6F7A56B05C0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:18:03 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E40E816020C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:18:02 +0000 (UTC)
X-FDA: 85508621604.16.15E12DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4D9B220005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:18:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=Tfoq59mh;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444281;
	b=W1LNuF93D5guQs6Eklnn3W6fLsFqGixC9tthKeAdZ2IM5ebYMB11YAA4qJ+o72LviKlBae
	DEV2IjkHrnJyET2Ome5qasQF2eLxB9uO46QzPJXemINM0idZ2GCRruk10QNNq316rLiIKW
	6ywKQvaFphQPGUnvnFGNetdDi92v74Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBR7cmpSZe+4C8WanB3ylFhIK70LcJSS9Bp9S6CrBgs=;
	b=IF3ifknBwWz4R8zx6c+DD5QCue3yxmVKxMiCWdo/oFeznhmPWitclWqXI3o7nwHHSKxKD1
	Tt5mqyb3ENpcEQPeYl5S7dCOcGC5ZoWOCyi8yCm4VPx8xZs7gjuEn/TEAgBt9we9OGrcQ4
	Bm5kuUTG1SIK3iXiocu71cIXNzb3PHc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=Tfoq59mh;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EBDC46192;
	Sat,  5 Dec 2026 04:18:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41261F0092B;
	Sat,  5 Dec 2026 04:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444280;
	bh=CBR7cmpSZe+4C8WanB3ylFhIK70LcJSS9Bp9S6CrBgs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Tfoq59mhgX1FqPdXb3qAcLJLzHFlfioGSYl/Mn9qwXiMW8JUcnO8LNe1UJK4Ygb5H
	 XU4J1IBm7mEOdgXmp1uwnKKM7kJLVPPY481/tk9t4d2MmlAGgrbgld5ngOBRivbYCP
	 Bzd5ag4vhWoNs1BXiU3zHdX9Rm2Nl9Tgl6lKcq1aJ+F2D8Myr64MmSim2eWSp6Z+wG
	 arlstnEQ+fpxg9tALqFtz+4rrpMeSUXmm4e87Bu89vcXF43K69NRS4akRUwPlOlaKA
	 /rJFlmb2oq/2CX0CfOeDZ+iJa/HQ98EZEBT5MmcZb60fleY4gryhrNna70i66gaujq
	 /z4BaX6kv0rVA==
Content-Type: multipart/mixed; boundary="===============4470185223046592373=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <409d00cec4a381e756a288c072ade69099b5dc5163569ff98ba5c597e13a2578@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-20-jarkko@kernel.org>
References: <20261205032633.1702772-20-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 19/28] fs: Support FSCONFIG_SET_RUN in fsconfig()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:17:53 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4D9B220005
X-Rspam-User:
X-Stat-Signature: pjcyziadggfqfw8o1nxbwa8hnt186b6y
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796444281-110164
X-HE-Meta: U2FsdGVkX1+HUgYyJYG/Xz7q0paAsWGTm7kC7odQ9iTN6JIHdDrqm2WXtwVMXntGKRIi+s+LSKYWVT9puvOEBvoWPUlYju9zKREAA7qRS0sv6jNtD6ufCBfQ5+/YsSyQuyh9vNx3oTTqP7KLdtfnMIHqklxDdEA1ZOcDyKATvmnYO3BtlKu/lqTyeHbQE2QvCeTjns4sPz9NTxWM0is9gj/uUbEhFbL7ogy5NlbQUObXpuhXmMMYKcgB8XSpvUaTZhrs9A6eivKkfWTcCIcw2q21bwDp5U3//Sd2XxbQGutliK6MG82ME4NOaxbDi2sZGrt1mcbbB0M3HVFBHZj5Z//QCQP2ZrqFFBqe3f2ulNEfHZijuPBmSLmiSI5XV9Ld0lUWSvJCJLRIo/UDw7xAntbM4G9mGPsoIoaolq0SU2rHJLJPgGkpZ34feFDyImr+gewXDh9ifPpHfeHl0khhz9aezNcgWN1I0RiyPMNJqUrAV7Z3hpS6QI4ku8Ga3LHZ0pVMN/5jEveHTsw5bQyvkmG9YiiSU9VwkoSld27EuRNelrR4ebDNlt84FgBypcjlkMdxlH4aMR2daY96A4ygIJKxGXYCrviikimTV6CmXGdMDewkerFRybu7y6Tj5erpttulLw9ZSKqIFKoeauSN4NOYEQacCtzMxuhL4qqnhJVFV+SB9RjWkzmNCLvrED7kMjcSKEvYtZaoIvy6ro1oeg6V5tpshW8Mz9VAS4/3VTxYu/hsWhZq+dlouAIQiGrbu0/BKay9HpLQ6Hqgu41PoJHql2CGqIRiWHJW8e7KASvPRZm9B95hAXOT+0LlB9hZO+g8pVhKxyfJIpwD5GE4cY13n987QFlSpgK/loaWo/7hDFwDKqIewG7vDWeyVqx5bBUB1zMvvQn5Lr/ShQ6NTRnvA5/j5yKgfRS/2oaOT5KaihIIWZ04CEQgF1wdFK+EjPeSli4yrfNVExTyDyZ
 G7w3InxF
 P8DiTy/MgyaBaI8yV05u4Uq+NzA+XxNY9VIkvQcgik4xUd23AlZJ9kLz3Mi8Ky76BUly3bXWLQ5G3KA63NmwAHcDCiulX5nsaxvog2bVPpuGkZ5k+KRoVGBDb/Uxbs0CQt9pho5bYdD5IYlwJbYCBvd1EiroL5acvd8F5zpmN03kXrjSDwO/FNA4DGJ8Iv/oJjYom7o3DLzjr0191iNO0/Qf5sRVDdsTaEi6iFD0adHth+2nvYFWM8CYvbcJsgf3HrOXuJpi1PiSbg5WgGDgotuETbL+OQ6i80MGTD48gEiiedF66q5V27yE2qwH8KukEaggNOGvq7qxDimkEXIwCOhE4e5x1FJhblQc7KgK+2wuswJw2B1igT3qYLyi6txugwGoX6VYATzrcweFaAiHBrgyLJemaS+DHjqMQg9VW76FiIheH0wPNSPTbKhiB3qMCPwPWvnIpSzkmFUOnO90t/2GOCCA/osLKv0cglaivYS9JfneWb9CBa5MeF4glRo3XGlu4TTVJ/lXZG4alpHWENpc+UHq3BW0AhDBk7+i1/81woF4ZMP+w+wHjLNaDURa66vtkAy5wTRZBl4pdPOBGrm/CMBIG5yCQ5W+DG5Xl9loqvX9IUfoaWKJApEPT2BLr7oBcLekWrNT5xFnPt5VJcYeBRTNE/ZbyqTUGAJzzPg6a5dZ/pOFVlRsd2EQ+dtn+hOep99K0rb/2vyMUOXhS1yPzPkbZXuV7uAFehYSFc4a114Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4470185223046592373==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fs: Support FSCONFIG_SET_RUN in fsconfig()

TL;DR:
- devpts ptmx may be owned by an unmapped host uid for run-bound mounts,
  possibly making /dev/pts/ptmx unusable in the run
- FS_RUN_MOUNT comment omits that it allows fsopen() by callers failing
  may_mount()

> diff --git a/fs/devpts/inode.c b/fs/devpts/inode.c
> index bd1e8eb26edb..814eed794da7 100644
> --- a/fs/devpts/inode.c
> +++ b/fs/devpts/inode.c

[ ... ]

> @@ -457,7 +463,7 @@ static struct file_system_type devpts_fs_type = {
>  	.init_fs_context = devpts_init_fs_context,
>  	.parameters	= devpts_param_specs,
>  	.kill_sb	= devpts_kill_sb,
> -	.fs_flags	= FS_USERNS_MOUNT,
> +	.fs_flags	= FS_USERNS_MOUNT | FS_RUN_MOUNT,
>  };

With FS_RUN_MOUNT set here, a manager outside the run's user namespace can
now reach devpts_fill_super() and mknod_ptmx() for a run-bound context:

fsconfig(FSCONFIG_SET_RUN)
fsconfig(FSCONFIG_CMD_CREATE)
  vfs_get_tree()
    devpts_get_tree()
      get_tree_nodev()
        devpts_fill_super()
          mknod_ptmx()

In mknod_ptmx() the owner of the ptmx inode comes from the current task:

	kuid_t ptmx_uid = current_fsuid();
	kgid_t ptmx_gid = current_fsgid();
	...
	inode->i_uid = ptmx_uid;
	inode->i_gid = ptmx_gid;

Here current is the manager, not a task inside fc->user_ns.  If the manager
is host root (kuid 0) and the run maps 0..65535 to 100000..165535, the ptmx
node of a superblock with s_user_ns set to the run's user namespace ends up
owned by kuid 0 / kgid 0, which is not mapped in s_user_ns.

With the default DEVPTS_DEFAULT_PTMX_MODE (0000), can any task in the run
still open /dev/pts/ptmx?  generic_permission() denies by mode, and
capable_wrt_inode_uidgid(CAP_DAC_OVERRIDE) should fail because
privileged_wrt_inode_uidgid() requires the inode uid/gid to be mapped in the
caller's namespace.  chmod looks like it fails the same way, since
inode_owner_or_capable() needs the mapping for CAP_FOWNER.  Only a remount
with ptmxmode= appears to recover it.

This also seems inconsistent with the kuid_has_mapping(fc->user_ns, ...) and
kgid_has_mapping(fc->user_ns, ...) checks this patch adds to
devpts_parse_param(), which keep explicit uid=/gid= options from giving the
instance an owner that is unmapped in fc->user_ns.  The implicit owner taken
from current is neither checked nor remapped.

The commit message says fc->cred is refreshed for the run binding, but
mknod_ptmx() does not use fc->cred.

Should the owner be derived from fc->user_ns when fc->run_bound is set, for
example make_kuid(fc->user_ns, 0) and make_kgid(fc->user_ns, 0), or should
an unmapped owner be rejected?

[ ... ]

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 5b3a100aba77..91479495b49e 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -2306,6 +2306,7 @@ struct file_system_type {
>  #define FS_USERNS_MOUNT_RESTRICTED 512	/* Restrict mount in userns if not already visible */
>  #define FS_USERNS_DELEGATABLE	1024	/* Can be mounted inside userns from outside */
>  #define FS_DISALLOW_NOTIFY	2048	/* No fsnotify marks on its objects */
> +#define FS_RUN_MOUNT	4096	/* Supports FSCONFIG_SET_RUN */
>  #define FS_RENAME_DOES_D_MOVE	32768	/* FS will handle d_move() during rename() internally. */

Does this comment describe the whole effect of the flag?  In sys_fsopen() it
is what lets a caller that fails may_mount() open the filesystem at all:

	priv = may_mount();
	if (!priv && !IS_ENABLED(CONFIG_RUNFD))
		return -EPERM;
	...
	if (!priv && !(fs_type->fs_flags & FS_RUN_MOUNT)) {
		put_filesystem(fs_type);
		return -EPERM;
	}

The flag is also not required for FSCONFIG_SET_RUN itself, since
fsconfig_set_run() accepts either flag:

	if (!(fc->fs_type->fs_flags &
	      (FS_RUN_MOUNT | FS_USERNS_DELEGATABLE)))
		return -EOPNOTSUPP;

A filesystem with only FS_USERNS_DELEGATABLE (bpf, nfs, nfs4) therefore
supports FSCONFIG_SET_RUN without FS_RUN_MOUNT, while a filesystem that sets
FS_RUN_MOUNT because it "supports FSCONFIG_SET_RUN" also lets any user
fsopen() it when CONFIG_RUNFD=y.

Could the comment (and the new mount_api.rst text) say that FS_RUN_MOUNT
permits fsopen() by callers that fail may_mount()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============4470185223046592373==--

