Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 438E1606A33E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoXOf8qC
Received: by kanga.kvack.org (Postfix)
	id D63156B05BE; Mon,  7 Dec 2026 00:18:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3AA96B05BF; Mon,  7 Dec 2026 00:18:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C50476B05C0; Mon,  7 Dec 2026 00:18:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 98EC86B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:18:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2EB271608B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:21 +0000 (UTC)
X-FDA: 85516031202.22.32C04C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id A01EF4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=LoXOf8qC;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620699;
	b=XTgt5PYglmI9m7l7gh4mdOqzZ+uC8IPi6o9g1VUIm9aGoW3msTZBPKDoMOVaL3Dd1Q5zeL
	A6mnEbug8AHWydKQ+IY24Os5qzIcof9HtehjQ5wov1o1uU6LWUb1apLQeDsPRe7doMmg0p
	ydFDU+FcptyC24w9w3vNgRtkvizGZXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=86Uf17xh+ctEVc5/TOdB6o6EHem3O6ADMaiZ0C/Im0Y=;
	b=7T1YPf5wGE+JviBOZeqSh9CDbHklA6qBE5wZBhwJlZhQXItkx9Qhl1SkWyCA4MGxbXjGQy
	K3E9wmxz3izalWCs4yBYZtgNhl2iJ8w7YonJ+hz9OJZR5RvyrUubqroXIPmj1hjkwAr3cI
	DD7xvgKBgY0V3TNz7PYgs0vs9Z46g78=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=LoXOf8qC;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C31461CC9;
	Mon,  7 Dec 2026 05:18:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE9B1F00936;
	Mon,  7 Dec 2026 05:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620699;
	bh=86Uf17xh+ctEVc5/TOdB6o6EHem3O6ADMaiZ0C/Im0Y=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LoXOf8qC7knGRs6Sf464khOIZHGQOKzePP41Tmqgz0yh+yaLbrkyc6EyfY4z1JxvU
	 U5cNOuxICGtFPC57KSuUHm0Zqwyv31Fgcro98FMQQvt1fn6sT5/JGM6kyiiQdSRqKO
	 drQeJlWyQ5nCLSsUVFJO+YLh87HjYcYhNig7ps6WoAl1iqE44VRzHzMQMXIxy5/Ian
	 +ajQgGi56vrGs8lga/FSvQGdJHFGDauKLx62Q07KswcwR8NHf75x+ORL6L6EXDYzEw
	 2NK3FHi+v5VWYCub5sG9LYcAn5PUwco12abumL+yX0OkWgrPJkDuwf1te2PDMBqfy0
	 jeKePSoClUuFA==
Content-Type: multipart/mixed; boundary="===============0459904714036010888=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <714c82d75771305167df71ec145d04c0aa7b6e6cbbe2b76f30882e9325bfb04a@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-23-jarkko@kernel.org>
References: <20261207044042.3902629-23-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 22/29] fs: Support FSCONFIG_SET_RUNFD in fsconfig()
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
Date: Mon,  7 Dec 2026 05:18:12 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A01EF4000E
X-Stat-Signature: 1oprbkjchmeezix8arktq8e1eiq7egq8
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796620699-390357
X-HE-Meta: U2FsdGVkX19ptkorKm1GD2Ing75QLJwqXp+uJ1M29zqC2DbdD+VCvIS/YilneqZlYkOJtCAKFMBFvoeINLe5Ak/Yux4LMAjgaIKKIpbwRUJ0bOL6f8T36YQVE/c6yRCsYO/SccSHgm9I9lQBLN2yAPEKv/fZ6qL52AGny5rUs/hah4EWprHpqqraFN6n6xSNsYhwVfefoL9X+VNga/YioiH4iNGyEOSA4jJggQ/5tBrhQyXpruLospxMvylT3sqARNPrNB/GHqBtbjT2Qt05xA4NrKZjWO/ISoekry3edGv+Xy3HJUAcWvs0ZFcgWurXBl8sJDgQHtBIJLgrl6j+R+rX+ZeeljuUfRwf1hvHdNku2Tdznd2Ls6s2wQEYfnxPP7yB3QgTGE3V2CzKK74CipTXoc23D9o/i1yWYB5OoQZ1YMFDF6amoYkN6Rm7/EQFL58E076A559lbb9XQgjoBmCJ/hB191awP4HgGhdXJcBm6eL1O4VfkJpU9U2OM251oTLMdj+nPlpIc2dcn2ayE6pWKlfMUb76h+G/6scryS/bcQpkblrlDIAkC9/1r8bmg/OH3pkCsaK3zottDy+fneUvb7sIsiX/11qiQbT2hWnLW3hrndqdzsAmylk5vz4tOECvkG1081VfCZvZDzIJUsBs25CX335DbgC5IE5MfAx9cTGbEJi17Btme/U6lQJnwr8zaD6WHSqhmZYYKZJevpFZE3prPYdOVXkQTNALXTnPrw7Kvo0mNynvQ+WpbEEqP5sxkV2Nl3DXzTORQt7gla56DTr+RBv69TXTeOIpudgNkFLbsswQWk3yaGOZMuK4c+UW6omDl8S4yiHCmzQE8+VhCqlCIFVbJTD3U5L4aqjIStdXJ5rIyPHr/AUKlVt51qgUq0HkPdTMfTvS+namXE8ZSHzPR8Oi9W+awK0ejlG01AEYVvycVOXdJW+KqDEIAUY5px0E2idd59ROaFw
 Ah+JppfF
 Z5n7kbel5U5JSscCsDwJnbnEQW091hBmalw+Ur5ABq+LogcqSu17OI18s0/o/UPO22hP4GNHuKa8bJkSbDZLwrCRzgKcEeueq9inu4wFHrCnQJ7DZYHp3Bdtx6YBGDHvZj32sUWe4QH1zO3lDekEpkSJ3xzg/tay/BURkR7XkCMPJNJvzdBXXvKHcfTkn4Wz7s1jr7QsS0pfw9fcXH7p1skxBQEV61WJV5tvpOBfEOeCICn6IKgRZCma7lkN/cBaEzWeR6esqZrafD1xcJ3I0WBzqBacrfAh5vh+T5zytwez8KMf73g00iOr1vV1nzqWU3aWsqtACIu8c+m7b3OOV2AtYavG9dlwIvZHSJYW/Fr2UMQdMC16JeJu1UBQDnDjWc8rsKuqDj/UuQ6cnOy9cNI5fsSkIZJG8IWUC0ieaE9KIByPeYbpReRDdhnAI+5vIpcx8ic9IHwdSRFBn4vTtyQkXWiLcJM0b9VgZCK8naTwcf8upBqZ2Ga9GRJp4lGDNAQztFJ1pK6shUZFwD1euaQKJKviu+QSrzjsTX75EBK7j2UK9nRgm+cpmrsI4k4tDC82ou4xhQA4WxJQ2qwxpXoIYK3R4KTBi9BYTvC8opcWd6zd9Ylf8/ZHWwHlFzLijzigiFEdc3o670eaybA4klVtAsqJzlqWT8VZAqudPko8ppG/sNBc6CDGYBfIRT1YlWe5dGEIg+fxdRuLANEB8U+lmt+5VxZxEZulG4y4wyYyZ9nk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0459904714036010888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fs: Support FSCONFIG_SET_RUNFD in fsconfig()

TL;DR:
- Possible wrong behaviour: run-bound ramfs/tmpfs root may be owned by an
  unmapped id, so root of the run can't use it
- devpts uid/gid mapping check affects all contexts, undocumented

> diff --git a/fs/devpts/inode.c b/fs/devpts/inode.c
> --- a/fs/devpts/inode.c
> +++ b/fs/devpts/inode.c

[ ... ]

> @@ -231,10 +231,14 @@ static int devpts_parse_param(struct fs_context *fc, struct fs_parameter *param)
>  
>  	switch (opt) {
>  	case Opt_uid:
> +		if (!kuid_has_mapping(fc->user_ns, result.uid))
> +			return invalf(fc, "Invalid uid");
>  		opts->uid = result.uid;
>  		opts->setuid = 1;
>  		break;
>  	case Opt_gid:
> +		if (!kgid_has_mapping(fc->user_ns, result.gid))
> +			return invalf(fc, "Invalid gid");
>  		opts->gid = result.gid;
>  		opts->setgid = 1;
>  		break;

This isn't a bug, but this mapping check applies to every devpts context,
not only run-bound ones, and the commit message only mentions the
run-specific devpts changes (pty_reserve and ptmx ownership).

fs_param_is_uid() maps the value through the parsing task's namespace:

    uid = make_kuid(current_user_ns(), result->uint_32);

while the new check tests that kuid against fc->user_ns.  These differ
when the configuring task is not in the context's user namespace, for
example a remount through mount(2) from an ancestor namespace:

    do_remount()
      fs_context_for_reconfigure()      /* fc->user_ns = sb->s_user_ns */
      parse_monolithic_mount_data()
        ... devpts_parse_param()        /* kuid from current_user_ns() */

If host root remounts a container's devpts (s_user_ns maps 0 -> 100000)
with "gid=5", this used to succeed through devpts_reconfigure() and now
fails with -EINVAL "Invalid gid".

shmem_parse_one() already does the same check, so this may be intended.
Should the changelog mention it, or should it go in a separate patch?

[ ... ]

> diff --git a/fs/ramfs/inode.c b/fs/ramfs/inode.c
> --- a/fs/ramfs/inode.c
> +++ b/fs/ramfs/inode.c
> @@ -319,7 +319,7 @@ static struct file_system_type ramfs_fs_type = {
>  	.init_fs_context = ramfs_init_fs_context,
>  	.parameters	= ramfs_fs_parameters,
>  	.kill_sb	= ramfs_kill_sb,
> -	.fs_flags	= FS_USERNS_MOUNT,
> +	.fs_flags	= FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
>  };

Can the root directory of a run-bound ramfs end up owned by an id that is
unmapped in the run?

ramfs_fill_super() calls ramfs_get_inode(sb, NULL, S_IFDIR | mode, 0), which
uses inode_init_owner(&nop_mnt_idmap, ...), so i_uid/i_gid come from
current_fsuid()/current_fsgid() of whoever runs FSCONFIG_CMD_CREATE, i.e.
the external manager.  The default mode is RAMFS_DEFAULT_MODE (0755), and
ramfs_parse_param() accepts only mode=, so uid=/gid= cannot change it.

The commit message says the manager's fsuid may be unmapped in the run, and
mknod_ptmx() handles that for devpts by switching to make_kuid(sb->s_user_ns, 0)
when fc->run_bound is set.  For ramfs there is no equivalent.  If the manager
is host root with a 0->100000 mapping in the run, or an unprivileged manager
whose subuid map omits its own uid, the root directory appears in the run as
overflowuid:overflowgid with mode 0755.

Root of the run then cannot create entries in it, since generic_permission()
falls back to capable_wrt_inode_uidgid(CAP_DAC_OVERRIDE) and
privileged_wrt_inode_uidgid() fails for an unmapped inode uid/gid.  It also
cannot chown() or chmod() the directory.

With CONFIG_SHMEM tmpfs the same thing happens, since shmem_init_fs_context()
sets ctx->uid = current_fsuid() and fsconfig_set_run() re-runs it as the
manager, although the 1777 default mode and the uid=/gid= options make it
less severe there.

Should the run-bound case for ramfs/tmpfs also default the root owner to
root of the run when it is mapped, as devpts now does for ptmx?  If not,
should the limitation be documented?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============0459904714036010888==--

