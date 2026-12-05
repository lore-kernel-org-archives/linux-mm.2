Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D88D606A33F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjiGm1N/
Received: by kanga.kvack.org (Postfix)
	id 8BFC66B05C6; Fri,  4 Dec 2026 23:02:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8971B6B05C7; Fri,  4 Dec 2026 23:02:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D41C6B05C8; Fri,  4 Dec 2026 23:02:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 024C46B05C6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:40 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8634FA026B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:40 +0000 (UTC)
X-FDA: 85508582880.09.36CA6D8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 02EDAA000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:38 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="LjiGm1N/";
	spf=pass (imf25.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443359;
	b=qW7IpRq7oqpwi9Fhrm31ZNyESGt3zboK8U5X2nUNb5l/3qQT/1Kr6B79LRH9QSCKTTgTM+
	HJbFTpOAuzR+KodJ96D5Z1vjSF78wBAtYyBZDmEyz29mM8IRhhi/qB1sjdsCWchVrVnk38
	Y4T9MiW9pKn3t4/sZLMst1M3OsTbLKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7pwynEt60VLm8w7Qm0kGDcrMMqFTKMqkQIqF4jRdSs0=;
	b=5AVCWfwyXYuNXbIqluJsxw7WWkwU4d4RhqYuYEjDWubp7p+STC3j4idupe9r6MLt4+sgLe
	muhfaRwbYSJttEg6WxdILuTzFyrinC3XZ6dy1I/dAArdHzL25HkyfS6SG0rV9NFC5dztrk
	JhyR4+AA5/SRIhi0ywr82QQUX8OCH0w=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="LjiGm1N/";
	spf=pass (imf25.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8FD2E618B3;
	Sat,  5 Dec 2026 04:02:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06EA1F00A07;
	Sat,  5 Dec 2026 04:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443358;
	bh=7pwynEt60VLm8w7Qm0kGDcrMMqFTKMqkQIqF4jRdSs0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LjiGm1N/ezXS9Pp55CcCHdvFpU1n9i7vcpw4u8iGuC/xYuG4OS/G8Y+zXXoX/525f
	 UJkP1RWnqx1G3mY1jm3u9qagUmSkRaCgLYNDlKLqg2ui6QaNPhrNsEbScweKpQ0jLc
	 TxWI0iIchovsI4BMMlJOIHxGWLu1P/Il+6gIT5zPPOWNiua6HY/9kQaySGvohYIoVh
	 nVhyCLzvpKNWEdGYuyHZPFzWi5mWLhCKpfQrpD/yJZ6FBJQ3RKA1i9wY+P89CNqzJm
	 iJlP+3+2+EMB5mMu76UHH5j9OfE3VkAK6YY5yuecuiTQ5a7XdrJKMvsc0jDkbdiFjR
	 hnHzKmNFW4XAQ==
Content-Type: multipart/mixed; boundary="===============2719597146281391332=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <69c9bd0ba7f8a4012dcfcc553ddc7dca76da11f2cf14fbb1c9d56f5273abb00c@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-21-jarkko@kernel.org>
References: <20261205032633.1702772-21-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 20/28] proc: Implement ->set_run() fs_context operation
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
Date: Sat,  5 Dec 2026 04:02:31 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 02EDAA000A
X-Stat-Signature: 837yx3sopu6uqpk3z4i3f4h3b3bj671j
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443358-374775
X-HE-Meta: U2FsdGVkX1/HEK5EEm4YGXCN7OIoNx8pAcCjqxd9nguNPFFlq1R0gonyjnELnIXDpb++Q3MQdAuvfhqpoxHnrj7y7Av2ruAeJIWPbyqwo1C+AsW6kEZXdm8KHWLZGQbSlCynZJKmUiWnfiphIljxtn1FUz9sIjwpuMQY/CTKRYYWixoZeaOvOiGM6wnk6nA0YtE7S0HUHo+qhJqoZU9RaHIRI2Ht5NkRhWDeczAKWwEova1Q76B1UHAhky4e4Xr23NlBrorzn1T7DKD6rJFapYo/dMgPOJU967BxVEGbtcceHCutjEXp8F92ZJnQI/NfI84uFcY9Bz2eNOGYqx7PQXVj/shWRNzgAPhmfqooQB9l7SpYsJPPi8jMBdWVRCltT4x85y4+CytofxkM4mCpPlIHVGragBqD6EnOxyE6ACIw/nT34iwz+bN7h13kK0munTADLTAqBAiFvDJkmxSQLihjBuqfLyWheGxZ0k6aWvPqbmzIcRIO2OSD37jC1RAJ4GJVDEWOCqKJhyVHxcQK44jbD2ppl7KDEchBBm8zUkVD2m5K3/sajC9bYq7kEsNxyiSmVDYxBe1ykJhcJzCfoDWJeJt0qbebYQvAYx+4LNDGPnvozflMzBSXHOCwrxp511SulMCzi3jzYxQ7jwc9icsnE3pH8asY/ExZt5LwR7TgBqIRQvLLPqpxYyCk+INrXsO2OSZGjnCRA1NsTeNL04E0nf3S1Ikw2NBrIBjvTWksxI63zq/2zjiKMfr8azLLA/morkxeuZZNSdIi4Yj1DSxLavlS16MQfxKLPqA2qZLUoUXSrrzEgSBipR3iaoo9AwdmsmLKif/tdxwAqrQbclSvEbc5El4kZI9Ia95y6J++IEx2hame2sz6/v7iRCuzKX08Uiz+LkEo1DLKKWFUbmGvpLdM6kxpkVbn+jHaO1mzUsH7P1u5HJ5ZLCcl1DW7geN4Z3daGyX/bDGQJMl
 4dqVPDNW
 +kNRtSI1zYPMwldWXhseLtzfM+WmSaWatetr7xEit1kpjFpRRfraZV4YpppDlih1MgtzHu/6TXTtjHY9J3et16bc1Zh8phetrL2RNAp7ED8c6P0JvEDM7nLRdZy3eGY9A7FZT8tZdqAf1XkJSHpD2zczujlk1psGdis1/vDT4ToVl+W/cVP79bM2rmy3vBqHZ+z+4LwQGjlgW8QnUZt3vL69tlOb+/SYlqEWC52CuNoG4y4QPtauOiYGBQWPnOQE+cYm3cUDP13rBaQ9iDLCKdWUHdefiq4Og/tl1sBHJ+k+VMgSi90xxJvc9rNVyf9K9Vh+CF4W1QJi9jjsxMDtPqlmwXWKmgUkjTFJwuBg4nYJr/vd9yR3C68tWOBBp4nm70Zbj7IJB+eo8iOpAzUZ/Yj2hOJql3QhZ0dI2pvEKkw/VeF6YXyciA4wafxsPQ0cOyzyMmHCkf0zAVE8m/xZN26w8E1jIApf1U8oyV+pBp/PiMInzF6NRfyIIEx8+fi3OBxI1aRVzArRsmC7L4zMwlZkJ3kafIWXROnCv3CWxIcWvvkMzjlniq50kgqtOhmgHV2OP7t0+5MYgBUdTgo+UP9LkcOd0jU/+RwfafzHlX0aOaaeOEkbudMUHENL8M6st4zEcaCQU9h31tKKLYB7niNmC1b6w95spvVhIMESpLapZPsj6v0tYuTHfC4a3aMUx3cfyP0tFrd8OmWfwMWdENA2gsSg8soBl2XIC+8dzsrd3Izs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2719597146281391332==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> proc: Implement ->set_run() fs_context operation

TL;DR: The procfs gid= change may be an unintended user-visible behaviour
change: mounts and remounts that worked before (e.g. with pidns= or from an
ancestor userns) may now fail with -EINVAL. Should it be a separate patch?

> diff --git a/fs/proc/root.c b/fs/proc/root.c
> --- a/fs/proc/root.c
> +++ b/fs/proc/root.c

[ ... ]

> @@ -178,7 +180,9 @@ static int proc_parse_param(struct fs_context *fc, struct fs_parameter *param)
>  
>  	switch (opt) {
>  	case Opt_gid:
> -		ctx->gid = result.uint_32;
> +		if (!kgid_has_mapping(fc->user_ns, result.gid))
> +			return invalfc(fc, "Invalid gid");
> +		ctx->gid = result.gid;
>  		break;

[ ... ]

> @@ -234,8 +241,11 @@ static int proc_apply_options(struct proc_fs_info *fs_info,
>  	    ctx->pidonly != fs_info->pidonly)
>  		return invalf(fc, "proc: subset=pid cannot be changed\n");
>  
> -	if (ctx->mask & (1 << Opt_gid))
> -		fs_info->pid_gid = make_kgid(user_ns, ctx->gid);
> +	if (ctx->mask & (1 << Opt_gid)) {
> +		if (!kgid_has_mapping(fc->user_ns, ctx->gid))
> +			return invalfc(fc, "Invalid gid");
> +		fs_info->pid_gid = ctx->gid;
> +	}

Is it intended to change how gid= is handled for every procfs mount and
remount, rather than only run-bound ones?  The changelog only describes
->set_run().

The option used to be a u32 converted with make_kgid(current_user_ns(), ...)
when applied.  It is now converted at parse time by fs_param_is_gid(), and
the resulting kgid must also be mapped in fc->user_ns, both in
proc_parse_param() and in proc_apply_options().

Mounts that worked before can now fail with -EINVAL when the caller's user
namespace is an ancestor of the procfs owner and the group is not mapped
into that owner.  For example, host root runs:

    mount -t proc -o pidns=/proc/<ctr>/ns/pid,gid=<host gid> proc /mnt

against a user-namespaced container.  proc_parse_pidns_param() sets:

    fc->user_ns = get_user_ns(ctx->pid_ns->user_ns);

to the container's user namespace.  If gid= comes after pidns=,
proc_parse_param() rejects it immediately with "Invalid gid".  If gid= comes
first, proc_fill_super() -> proc_apply_options() rejects it.  Before the
patch both orders succeeded and pid_gid was set to the host kgid.

The same happens when host root enters only the container's pid and mount
namespaces (nsenter -p -m, without -U) and mounts or remounts proc with
gid=.  For a remount, fc->user_ns is s_user_ns, which is now kept by the new
FS_CONTEXT_FOR_RECONFIGURE branch in proc_init_fs_context().

Also, gid=4294967295 is now refused by fs_param_is_gid()'s gid_valid()
check, where before it was silently stored as INVALID_GID.

The stricter rule matches tmpfs, devpts and bpffs and may well be intended,
but it is a user-visible restriction on an existing mount option, and
Documentation/filesystems/proc.rst does not mention it.  The s_fs_info move
in proc_fill_super() and the reconfigure branch in proc_init_fs_context()
exist only to support this new check.

Should the gid change be a separate patch, with its own rationale and a note
on the compatibility impact for pidns= and remount users?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============2719597146281391332==--

