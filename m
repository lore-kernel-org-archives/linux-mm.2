Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65BF7606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFRCxtRs
Received: by kanga.kvack.org (Postfix)
	id 738DF6B05E1; Mon, 30 Nov 2026 22:26:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 710966B05E3; Mon, 30 Nov 2026 22:26:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 626C66B05E4; Mon, 30 Nov 2026 22:26:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DD4D16B05E1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:26:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 64E751C45E7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:26:12 +0000 (UTC)
X-FDA: 85493975784.21.2E3728A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C0C741C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:26:10 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFRCxtRs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796095570;
	b=E7HTwue4E/JHgKYHMW6sVBuELvZi8RoQYApsI8wsR83HOcBQzMFBNB1N5cpMXRpeftFi8J
	TUU1w177I+kRuuBlKWqpOeaJWnnhSLWGbDMNScj+0GIvBzRU/v0wJTZY5ztvkTwf7E3kpB
	mPRqa1cMiI7Wma5gKbRZcGmAj3TO1B8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796095570;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WBRrOj+k/47+8//7HQPCE19NKxTc++zLrbarSjmCeWc=;
	b=ZoLxKHtkQ5FDkGHfhsOsb2aviJodJT5n8dCHiWqBUOyPDp3UkwFtUBeNZ26ob2aqGEjohB
	AptG8bbY9Hh7r1C3n4eVO37CbeDHWtd0e4HYCcM+3RBLavVkK4dxtGGLzOTqrD33Z5NIgQ
	WUr1H/3a9S5Z3RW1Ey1ZgYEWJBi3VUU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFRCxtRs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E744C44752;
	Tue,  1 Dec 2026 03:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6BD31F000C1;
	Tue,  1 Dec 2026 03:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095569;
	bh=WBRrOj+k/47+8//7HQPCE19NKxTc++zLrbarSjmCeWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFRCxtRsB8Sk7q45eXioBLfpGdm50wC6EGF9zkngaU+JKjoQ4IjW0z6f1F0z6wo/L
	 9QqyWtLNdT/B6on7xEcDH2xtr8EoT6Ookk/T5LQmAUy/7lkx2e4MWFw//Kl99mIHop
	 gE8asi+4bqO7Bxtts09aSijdeloQGTGlywoP9dgQp4Y8nUwLd+cBxna6b+IS3ygf5l
	 7YtfkskB4PIWlk0ENozhqpHIQpY4Y9aruhZsZfubAAcwzjs39BF0RM3Tv+KZ0O+9zt
	 n+zAPJ2JnAYOLPRpd8b+SeJEvD9mcTApZ+szAEwikjkFzqygM/VKCaL3OJ5LCWPNWn
	 /LaFjTjrT/V4Q==
Message-ID: <sashiko-outbox-242432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v9 02/29] userns: Add userns_set_idmap() system call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261201031002.593830-3-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-3-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:26:06 +0000
X-Stat-Signature: qyztqzew43pq6n4ogfz1jokatb39xg1q
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: C0C741C0003
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796095570-352559
X-HE-Meta: U2FsdGVkX18+wfHFGsS/R///aLVbYSRylrDghifRBb+GFc7JCBLUg3GqFQKD16XTjQLYIC6TxAAFZwXimXakqy6reqqyVj8Nz/Uh4Jc20HVxE9SJKYgLuz1h/NQokNuZrmD6CE2xjJkazzI42nuNHfaoUSZrLQXjdP0wTZZa6rGS3XX6DdeAx8SSDtxCyU2jxFr0QgeanpE1N6E53cPor2Rmrtj69gC9HbB1XGOI66k6wBT52f1J/PqFIsaPjNf7vFPZFpbcJhLruZlQls4qUQfCI/YtAlVB7/ZjF0wGdjaRq59JrworaWAUxeO5tC0DZ5gghdQZSC09KGl4McZ+7/sIXDdT9QcyVZQP2imfdSxFMgfYbZPpPpe0U0mp4V0M/fIjETpONtcncGhsp57gtZ1Y2Ro6Hn7rI8pc/mRp13A9S0WpsJ8rYAkY+qSGoNh0Fq2eVhKIKSQkLd3s6CYlissHuxPuFT3W959d4dzFdA9cl0ru2D/tslSG+Bql8kpnNwiZQUXTicla20s0Qm+nSaExruYTzzsl48XB8PIzrIDuvWlzCpYr9loI0zkMqVEUcKAJPJb0X8DceBBf440Azv4iuK9fsBlJadbUPFT+5MEPEbCYqBjAytrbDo24ALqf46btWIbWo6JKRt/fqaD9Efhf638bG8GQChr7C17N7Zq8/Kz9zx9tzhRokA/4M+Nv9C6Yh3acTFHZVVVn4A6H0T/8IhojOdf/D2bse30bNoH36guu3Qg87HirIfuNfFXpXS3sUD0r4IqchAUFNOXMCjqZKYKlhTZfhW0y8rbOG+xC9hZb8mM3bBvYm5vSu5Sj7y++3dowWu9OZbNdDEkR0/aRYgH7dCtQr/BpZenClcpnKzfs2kUQ3tbeYCnLNUY/PyztGtSDAkPMe+w6KLNfuUZJluw9IxD8bsceJELWu/h2KyOt7GPflOnk43aV0HgQ/z0ncee7dbb/faMMa2S
 EiitN4a5
 g8pbn21c25IZ+V/hJ71Yw/evyWjh8PXR/P+vsWmm9jYjei1IutGiZ0lW8sK3TbRnKe1dfAf1/nBZ8af1Q7Z9L7qzKvl10tcFTajgsWQtE3Cv5Dk3XCXdkCwAtio95rtbrb0XXeTwwO0KSQ3rcLztthoYWIJnhsOkKD2IjHF+Xqcu9coynkPkzYGjuUn52sKkNdwqx/uesF+sHZZ5yyjtRhTVUkFuTlERXevgZZI/4TMhsvjZH4JhfKQB9kEFWmLOv3OuvEM1CPT7pZsg6XvYZaCqLDOS1Qn3JUChUld4qAOCqh20C0dKMFE8DIUcU6M5XEjqrNqtDGzcEreXMdYu2Cy+cvsrB89OpyxOXmXQC2JrxU9wyy+iePe+2nlpqAYgYmHt8BnmMm+nwoes5cciZ1q0voRm/rqI5ppwYCK1k0SBeIvExer1qxYecIwbI9Dgnremn7wUneoA36NJgrUuRTsizs5YuQkDquKAst5B5S5EDTW5xYCd69UnNcbs1/ABwTtsblaXUr7Un0wlvQ9gxFOUnxfuyMJLlM1u2LcrUbjEgUQhdfvbJjLMcw4FnyHD4RuhYbFvUdrd2kA/xvv+FnRlZrxcl/y0nCESGezgFqCRAWHD69JsSwChbSYaoMO8JrfTW0waxgmTDQ0p7GCUpMP3nznJwhmcg2aqlep1B9htt230w99chObpju31Qo9tAAd+DfyKD99aR7uPC+wlDIKbmOUbxtPwGDkq5dQ+6c7e9pfjF/9wBydNfsDflLXm9D9i3L3ui2rPhcsB0bC5qUhyKGQp1s11Sk2pRJ9T4rhMjlQxUmphghnmG5qEuAkew011iDP46nAvn2ixW7hTYhreQRNmogobE4KURnmlYW2yxnZz+2gWq3Ghs1f7Km/A0yguRYsTxmbchgIeKAGLye+kvK932VMe7IMWOwFI31ujlLLhFt70Z4Pl6uw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] userns: caller_idmap_permitted() rejects delegated projid_map
  without CAP_SETUID
--

commit 58bf5f681d11a23cb6edc84d8207c82688e2ecbb
Author: Jarkko Sakkinen <jarkko@kernel.org>

userns: Add userns_set_idmap() system call

This commit adds the userns_set_idmap() system call to atomically configure
UID, GID, and project ID mappings as well as the setgroups policy on a
user namespace file descriptor.

> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index caba2ac33077e..e5054e273e939 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c

[ ... ]

> @@ -1176,6 +1180,228 @@ static ssize_t map_write(struct file *file, const=
 char __user *buf,
>  	return ret;
>  }
> =20
> +static bool caller_idmap_permitted(struct user_namespace *ns, int cap_se=
tid,
> +				   unsigned long ns_flags,
> +				   const struct uid_gid_map *new_map)
> +{
> +	const struct cred *cred =3D current_cred();
> +
> +	if (cap_setid =3D=3D CAP_SETUID && idmap_maps_root(new_map)) {
> +		if (cred->user_ns =3D=3D ns) {
> +			if (!ns->parent_could_setfcap)
> +				return false;
> +		} else {
> +			if (!ns_capable(ns->parent, CAP_SETFCAP))
> +				return false;
> +		}
> +	}
> +
> +	if (unpriv_idmap_permitted(ns, cred, cap_setid, ns_flags, new_map))
> +		return true;
> +
> +	if (!cap_valid(cap_setid))
> +		return ns_capable(ns, CAP_SYS_ADMIN) ||
> +		       ns_capable(ns->parent, CAP_SETUID);

[Severity: Medium]
Should !cap_valid(cap_setid) return true here, matching new_idmap_permitted=
()
for project ID mappings?

sys_userns_set_idmap() already verifies that either the caller or the file
opener holds CAP_SYS_ADMIN in ns, and project ID mappings do not require any
parent namespace capability.  Requiring the caller itself to hold
CAP_SYS_ADMIN in ns or CAP_SETUID in ns->parent causes configuring
projid_extents via a delegated userns fd to fail with -EPERM when the caller
does not have CAP_SETUID (for example, an unprivileged process or a helper
holding only CAP_SETGID).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201031002.5938=
30-1-jarkko@kernel.org?part=3D2

