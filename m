Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2DFF606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gti6E/ge
Received: by kanga.kvack.org (Postfix)
	id BA6456B05B4; Mon,  7 Dec 2026 00:28:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7DC56B05B8; Mon,  7 Dec 2026 00:28:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABB716B05B9; Mon,  7 Dec 2026 00:28:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 812CB6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:28:46 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 03A7E4091D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:28:45 +0000 (UTC)
X-FDA: 85516057452.24.592A151
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 651D140008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:28:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="gti6E/ge";
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796621324;
	b=bDXjEIpPTo0CB6w+dXFN51/XLPfGzqiCgbLGLwPCFgSgg8OTduvCwI25+H130g60p7JDY2
	bfwPZGChYiMetqVYhpsGrvjiFgeTYOik3fJ6efBzIocnVi4y33Ft7NAqS0gUomgyNm8P29
	RBOW0ni9HHVCfREM3Sp3B4dEJe6cheA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796621324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PBvZWE7MSOpIFH61kGdAmiRLPd2g6sQjw7aP6O5p7EM=;
	b=0ngEpzh90+TtLsyhRyhG3xxgvRUX/er/pSXf91qDUTps+6C3425D6kteGqlHDWi58hjtVV
	zSKf+EJXcv7zxgULvkVTku0wJSzjX+DyTpxUHsdpKUddDUtAr/kOo4+8L+6MbIKcJYE8eK
	yKiMCHwAZCWi2iIJGB/cQZOPXdShKaY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="gti6E/ge";
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 444EC4034B;
	Mon,  7 Dec 2026 05:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9731F0093B;
	Mon,  7 Dec 2026 05:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621323;
	bh=PBvZWE7MSOpIFH61kGdAmiRLPd2g6sQjw7aP6O5p7EM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gti6E/ge2X1yAfhpbNe+2mA0vUJ5J6chgt03YPUN5eEY5q+4mY91M/KPefEWx7xQC
	 ZiP+PNQU1V1KB7/q+30onLgisOhlrzeuBGwt7bcRuV3iHbB0H/VjZofNK22cv9tTaf
	 6nMwprX5J4WpvNvZihW0ABp0v+1jFipb4nlLURiAbdY7vNLAiqZ+eZuSsRqCKDukZ3
	 DqQtbxU2dMuHzFN6+se5ylX4ufrB6TSyQRq6eU0GMhanR8eXB17dbc5F1p0czhHn/u
	 EPZDIdhqLafqqSzVy7/4NYM58bXZLgeVFCoMOWnZMVm+fbFRPpxFe+GxeHHuAnlQwh
	 j6suSeLeXMIzQ==
Content-Type: multipart/mixed; boundary="===============2141725060935679485=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c1d63fa94ef4dce1fd56e8d0dacd860b023aded5c04292b4c98556d77e4ca515@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-6-jarkko@kernel.org>
References: <20261207044042.3902629-6-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 05/29] mount: Support MOVE_MOUNT_T_MNTNS in move_mount()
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
Date: Mon,  7 Dec 2026 05:28:36 +0000 (UTC)
X-Stat-Signature: gig5zyspeaidm5ix5njf7rrmmasxpb55
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 651D140008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796621324-211403
X-HE-Meta: U2FsdGVkX1/K7eU2owH7BPCT1AakdWihoHB9Bwzl9NQJWDvVO59liRPac4i/SF9nARCJf7VWk2NdPfwE+pabJhHRTkatXwal6cqG/qvG1UfsIMuVqc1kWiqYzyt8Us7BBNZJulVHvQ4DB9fSVHCnUTeV/SJiaTRB//TE2c+O2SlXQud/I3tYhadJ8csQFRoLI99T2+xydmLTcU7o4Wy92jUhFatjP0b57naCfC/KMoRyWN7ukTKa+YRpCXWZkj0xTLEIZkF4H5BGLTVKOGFf2N0SOKP90Vkv9hufuRrtSIDCd37aeszDtcxeztxHOm17DiXPVVxHFTfLmvHab8nOQ3pZVn81vOLxePllpPzQUpCKtsYkysTsG1s9meGI+X2Sy5a7xf5sacYJ+64Nbfy/HkdvKIT96B4bIcb/klj8dNGhWIskxxyMRTjtn1C5C8li33c52oS40CW7RzW4pJqS5/v7fO2MxLrO6fwhhGTcGNjh9jKcn9Wy7csaRu8AywEYmhKRBZI0KD4CyRYqBEp3FM5MHMpVYttj96g7SyFmsWveRUCY2JVNwdRHH5IXypqyE5fQtMgeMRpJ1gB0plcpabddd11ujnAbkxtXIoQuntcqnETcerdFEhptwEE7Q9o07UjkXoA6qmwDSBarHWqBVbTAKrxksN5FQoEpGKrdypBibIGy0yKrse6DvkwlrFP+WxP5kzv+TGnkjCIgap8RTUsKlT5TwfYHEpT+5o8N29ppE9rREboGzMZOGISwqHkJ8RwEMsAbfpGO9m24+lC21SWkY2Yyi4cgFdo6MMOHsFxrz38NqClq7zdUex0qVSuVWxZBUp2jsGD5zdA0AnONIoIBvZgynP1Kwh5ck+NOEIXKchplyD3jKM0LIKIPO7rW6TV/wA+oaOXs/8Xp0Eg1y7Q0UQbM8Q+cBfWBJLobWdEZzbpOxjUlqgRpLK/xHGBV20qbcZVrlSfmbn2jnVT
 zaQqBnaV
 Myn5Q0AIDWXO/es2QQmNAueupMGY8besDWDK4jmlcQafkFySdZkLBlB4lcgfiuKK3JR6kUka0dwyVOzsZrACpIjWKSzOrq6B33VrbQ/qHhwaqA0zrH6HcLIKX1brmwrGrIzdQ8omp7voQxqxef37auuctpmUU2v5ilJPtgWyRNPuV7+NFDwDLYatlgw4co2GSv/lWjUNaaQ3vs8xEYWq1tdwwBWGjL+Y+pyyogHHqIbA8lTJzVU7ZbSdWc5gqTBGVnsQf75LrTk1+fGhdjC6JIkqly6V7DBi09xmJEh/olF5sWMtWrPOlVX+3YU3l/2z3sZGH8Ime3IgUVNVS0gZ+S9nUN963Gv/SGzRWAboDQOmdnCieh717Q/VEkwV/QPwUqoh66MEHr9gd5X4iwr+kmGRF2EeHI43u85Yz64Oan3dcdbQ85jsfX01fiyPbfr6GShGJozbsAgcKOkYbrEbrUFdD7pLMFMgqxu8x+P+Rp/2bVrbSSVxlrFQcHb7wU9E1R9xw36oibWVebMMWLeFtEG+N/7RlywVluZMM7Jx6jlRTmCw0k2RyUUzUQ/Z36oEJWG4cujyLqSdX+JHzapRJfEJk64SEQvvs9BoVn1vNreNHJLbmSmcIx+Kl9RALSktIPX2QZ6uNoGyDw6ryykoy3t7lg91QDzCdpgLf5ac3AlZtjgxr+11hQa8d+p7iVEOjGLgPgKhv36uwCrr/ehr9oyLb2tsj0VJ5+YJH9eBRcRnZW5Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2141725060935679485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

TL;DR: The "root can be installed only once" claim for MOVE_MOUNT_T_MNTNS "/"
may not hold: a task in the namespace can umount the root with MNT_DETACH,
letting a second root be installed. Fix the docs or add real one-shot state?

> diff --git a/fs/namespace.c b/fs/namespace.c
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> +/**
> + * move_mount_mntns - move a mount tree into a target mount namespace
[ ... ]
> + * Attach a detached anonymous mount tree to the mount namespace referred to
> + * by @to_dfd. If @to_pathname is "/", the tree becomes the initial root mount
> + * on top of the nullfs root of an empty mount namespace, which can happen only
> + * once. Otherwise @to_pathname must be relative and is resolved beneath the
> + * live root of the target mount namespace.

The kernel-doc says installing "/" "can happen only once", and the commit
message says the root is attached "at most once".  Is that enforced?

The only check is in do_move_mount():

>  		if (flags & MNT_TREE_MNTNS_INIT) {
>  			if (mp.parent != target_mnt_ns->root)
>  				return -EBUSY;

This only tests whether the nullfs root is covered right now.  Nothing
records that a root was installed before, and nothing prevents the installed
root from being removed.

Consider this sequence.  A manager installs tree R on an empty namespace T
with move_mount(..., T_fd, "/", MOVE_MOUNT_T_MNTNS).  When the source user
namespace is inside T's owning user namespace, attach_recursive_mnt() leaves
R unlocked, since child_user_ns == user_ns and cross_child_src is false.

A task in T with CAP_SYS_ADMIN over T->user_ns can then call
umount2("/", MNT_DETACH).  can_umount() and do_umount() accept this:
check_mnt() passes, MNT_LOCKED is not set, mnt_has_parent(R) is true because
the parent is nullfs, and MNT_DETACH skips the do_umount_root() special case.

The nullfs root of T is now uncovered, so a second MOVE_MOUNT_T_MNTNS "/"
call passes the mp.parent == target_mnt_ns->root test and installs another
root.

Should the comment and the commit message say that the root can be installed
only while nothing covers the nullfs root?  Otherwise, does the code need
real one-shot state?  The follow-up commit 1042982e4602 ("mount: Support
MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS") keeps the same wording, so the
series does not address this.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============2141725060935679485==--

