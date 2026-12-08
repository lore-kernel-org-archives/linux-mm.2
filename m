Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49A7D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avJKELbe
Received: by kanga.kvack.org (Postfix)
	id 136366B05BA; Tue,  8 Dec 2026 10:14:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C0646B05BC; Tue,  8 Dec 2026 10:14:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E54446B05BD; Tue,  8 Dec 2026 10:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A869E6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:14:20 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CF9D740D0A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:14:19 +0000 (UTC)
X-FDA: 85521161838.14.C5F7B8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2606C10000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:14:18 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=avJKELbe;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742858;
	b=IhmiyfCiIDqfQiCaRTE7BHISd+AjIuNmvqp/uhIggePG6EwYM1NLrH5/vlNHVcYqHe1BCd
	UzPJXqcU5B68oYcnL2q0ic41er8RenJeKF25diJLH8EirTP6SMgBawnCOdW/gJ0Bcatrtg
	rHg0IKnFEryuzHJUwvQjBQfOEXUQNCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742858;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yT5AcKbZO96MV/UVi/F5JVdTMaymv/VgWVPBSvxld/c=;
	b=ECD6mlHWJK3iCxirqM4auXVsmP/JMEddPRPEPgpcZWTKqHWyWFnMEa0vE1HJsWMgw9IeAN
	YrjHHeJF3P5qxo+mraD50SkHcbKwzcmfOFQU118ZBZ0uznNqKvfwjd92/4D7TLMmW9Z/mY
	vdngvTfIldpg9OcUA27+SZon6w+Gzu0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=avJKELbe;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 838BF62603;
	Tue,  8 Dec 2026 15:14:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290B71F0092B;
	Tue,  8 Dec 2026 15:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742857;
	bh=yT5AcKbZO96MV/UVi/F5JVdTMaymv/VgWVPBSvxld/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avJKELbeL0JSGuibouGEO90RhB3kvxnoIJS2ui6q5lZrJ/ZpkmpcxurI9RTO1DMbC
	 ErKpWi2QGoVC4QeBtJ/w5wmeCk8nYw9Gt5yYc/FHYFZrCnH3tM957wB0Ussw8GA+g2
	 sTIZHNve7o/oow4CYx7GzMa8w+wemj9kGEnbOrhy8CoisPvCeIrmsrOUU0AVMQ7sk/
	 hkWr91/ScaITivjlN4BdJSCM7JOZF97qQkYA0A1myiaX/Q2gZrp1vKwGIYAT+cWyxt
	 rggHHP1ZMf417BlbmVOX4sAOUqjClI4dbJ9WfOsaloiEZ4PpSG0Lsh5jzAsEx8g9Ib
	 P4zIMYdEX+sLw==
Message-ID: <sashiko-outbox-256858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 05/30] mount: Support MOVE_MOUNT_T_MNTNS in
 move_mount()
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
In-Reply-To: <20261208144501.1176622-6-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-6-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:14:13 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2606C10000C
X-Rspam-User:
X-Stat-Signature: 7uu8amzqh8f7mtw3w94jqq6bjt3pig38
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796742858-608753
X-HE-Meta: U2FsdGVkX18Wt50Z0fozMERogAlmUHZEq+iwPda4tzIVElIFNhcgWzlqzkYHX35fqglRgofsZRfHJMa6cOHhiyuxwhQUbERg08tP50oE04HIVLPIiZBDBrf1BnUbkgA25GF27luOmhhpIDMh1PxatJvpqnaRC8JE/YPLPjYFWGNWQs2F4L/Z810kmwy8G4EFCqpqjXrOTjpee/+SuUTf7WyHPgAsrEV99R3aO5e6750PJFfsIIZSrjSH7UCJkL2739YP7hgwehSfox6+Q7f9RgwdjNXpLA/TOmgpfScERFNrBgyx2Axg62K7z15BAjL/N3nVA+SR7kyMamjhlXHlVwJzlCtVjakCBG2lrYvou+tkBMBdIk5CVs/flpV77jpLTxROXUBophRqmpmJcKiFtSAz9uYR5MZ4xcHN7XfVVrWSwTEn7vyMo7sI5U/em9gjLmONqMjH8GI/lMJElHGbsCA7OntATOWizm9MwD/xR4MHFVWH+TjehkZsv+iuTuvuMnrlsAqknlIHzfpLiIYE5Pn7efE82EjPMPSTNFLl2q5EZvARiawqeRkH0uT6pPzlsDWhUq1DVhTADdGzCSquoqXeG+EN80nYxg6YrnzsPkvcavwme5qmYbNe9PQIvWN3qK79+Ylx9g9smjppEuYFnpoD5xTCF4yEmC4jSEldKmotmWjS3vu5mF49oIatSrJfU7O1+ke5UEZk4hiIWgjcoUdi6Zoozxo3f/MC3sDDwjbekfzPJNrqG1pqNCL29c867XSWOTk8o1kN0U4x9QT3hc47syXbwFTbbUSft0FdUCA26Y4Uxq6vTEEtluReOCBoFyXvnKPlRK7S2z1zLtJ8pE7DCxDIKuY/9cZW/End8y6cdMGAL5QCj7fpB0F5G0FCsKoiYTeuYIDuJrI39eSg1dAgTeSJG2o+yhBIXB7YafJCbFTIBS9yB7BgvoxoQ76/bL2Syf2DN3Ljd2ywrJw
 ivN1bJ8O
 JzI2xxVN3g+/XEirc9/Kn0xjXBb895Oakt06DtKjyj2jTVK+MJQ+sQdM4ultNXOzhYsPSX8piQQWpZ30gqwIFuudgpW8faWt19C+3IEbPzQlD3CVr46JRK6XjjNn6r1CRPyIZQ/sA30nhcCKLItcrDkDyTogd99/scvQtkzdgCBysVFD2oIFymFXvXIjnyY0IP3q7X0Mdmjmyc/VgNydhnwlpGiiyqGoeIhcdF1j5/IK7voWTdGTj7IaCCeXVcihCWrNZYT4YkNQAxn0xeR57EScF3Ab4OnlNuSvg3TjN5WUQSK4DTQQ09BSFiIJASg8dbGrE7RMXd0D4mxZjAW/EGZ9veQ9UxS3tQifV4RhHiQ8En/TfCUFj03OQKiRCpJ4oiEafK6U7UOAKzzMT9Y78bNODWQ//sbvpTWl84DlIafyNZ961bLfcou6P0vZq3tns/bYv5rVYXtF+i8ZVCn4BqIn8OjmpUXhtwWmUqWiDKBQ52xLq/2C+whNNi9FABgGzBpDt+0ZIr+CnvYwM9hx2eaniWGg9LOLtsOlJEEsxlz4rPA5MwGkqpoPX4Jl2DQ8GbbwS0l3Z9X2YdJ7kiQGPGAdMid9/Rp9JZxeZSzo4RFeWpNM/odmxCgOG1r4ZmPQ6cIpmZVqObK4ePeOXSDTDKjAvPEu0TgTONjCL3FwzCPldLYqL6tp1K7hJYmcITQMqdZBL0szpXObcsHjesONroduHOxFeiaHGOGD/kzyOhOca8USQTLw/Is+gTuXJ6d1XfU45tffvzQTdhnN7lGDmR7XaA4q6HNxZzVd5Ux+2GduguB73mIZHNXoxb2yeXUqMcPx7RopNxVIWxn/4J1d0vGJcrAdkNVncWZdn6GR2MWtvyPLE4C5uBJEVujra2D6fBGjqg4dXvEX6EOQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs: attach_recursive_mnt() leaves propagated cross-userns
  copies unlocked
--

commit b3ed05cffd720eccf9d2dd99516370a34ef8c563
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

This commit adds the MOVE_MOUNT_T_MNTNS flag to move_mount() so detached
anonymous mount trees can be attached into a target mount namespace via its
nsfs file descriptor, locking moved mount trees in attach_recursive_mnt()
when crossing user namespace boundaries.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 394feef98260f..e2f5bfa8a7fc1 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -2756,11 +2773,23 @@ static int attach_recursive_mnt(struct mount *sou=
rce_mnt,
>  	hlist_add_head(&source_mnt->mnt_hash, &tree_list);
> =20
>  	hlist_for_each_entry_safe(child, n, &tree_list, mnt_hash) {
> +		struct user_namespace *child_user_ns =3D
> +			child->mnt_parent->mnt_ns->user_ns;
> +		bool cross_child_src =3D src_user_ns &&
> +				       !in_userns(child_user_ns, src_user_ns);
>  		struct mount *q;
> +
>  		hlist_del_init(&child->mnt_hash);
> -		/* Notice when we are propagating across user namespaces */
> -		if (child->mnt_parent->mnt_ns->user_ns !=3D user_ns)
> +		/*
> +		 * Notice when we are propagating or attaching a foreign
> +		 * source tree across user namespaces.
> +		 */
> +		if (child_user_ns !=3D user_ns || cross_child_src) {
>  			lock_mnt_tree(child);
> +			if (child =3D=3D source_mnt && cross_child_src &&
> +			    list_empty(&child->mnt_expire))
> +				child->mnt.mnt_flags |=3D MNT_LOCKED;
> +		}
>  		q =3D __lookup_mnt(&child->mnt_parent->mnt,
>  				 child->mnt_mountpoint);
>  		commit_tree(child);

[Severity: High]
Does restricting MNT_LOCKED to child =3D=3D source_mnt leave propagated cop=
ies
unlocked at their root when crossing user namespaces?

lock_mnt_tree() skips MNT_LOCKED on the root of the passed subtree
(p !=3D mnt).  When a privileged manager attaches a foreign mount tree with
MOVE_MOUNT_T_MNTNS onto a shared mount that has a peer in an unprivileged
user namespace, the propagated peer copy is committed without MNT_LOCKED.

An unprivileged container admin can then unmount that peer copy, which runs
umount_tree() -> propagate_mount_unlock() to clear MNT_LOCKED on source_mnt
and unmount source_mnt via propagate_umount().  With MOVE_MOUNT_BENEATH,
this also invalidates unlocking q and lets the container uncover what q hid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D5

