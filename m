Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5DB8606A69B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GckPcJto
Received: by kanga.kvack.org (Postfix)
	id D305C6B05D0; Fri,  4 Dec 2026 23:04:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D07E66B05D1; Fri,  4 Dec 2026 23:04:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C45316B05D2; Fri,  4 Dec 2026 23:04:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D4CD6B05D0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:04:25 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 65AA0402AE
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:04:24 +0000 (UTC)
X-FDA: 85508587248.09.D862298
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C7CA1C000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:04:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GckPcJto;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443462;
	b=GGyD8WRU0IX55ehkn6cG9ZI7ooXX+76DEiganlkBduoGI1jDbTDi2KsSvLjz/dUBLVlOdG
	X7R0f7CH8SrsC7RLahQQ4qx60TWZBVoHfIJgsvVX2F1uIN0yT6rpPa1pvOA3+9CJrKFY3z
	VFG+tlwNuzu4thA/C0HnSTGcZIFrDYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443462;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DrQb9akC8Dgt2VtJYV6YPinvL8HJjxtHOxEFGnP7DEw=;
	b=GRMLZAS4eDZbE4NZvJTKi5wr1R/pXcQL6E0t0rWGUkSk0zeZ2dqbrmSucccTfCn9cSkI88
	ZpOWBtBA3oTZmP4n45+iDh5uOu+ndOLRGU0+nzHybiHlESP9ZwzEFHGUxDCXgxNBHKmTX/
	tezT4dIrOaE7IXZ+qJOB6aqt1p3KGYk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GckPcJto;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B56861883;
	Sat,  5 Dec 2026 04:04:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7641F0092B;
	Sat,  5 Dec 2026 04:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443461;
	bh=DrQb9akC8Dgt2VtJYV6YPinvL8HJjxtHOxEFGnP7DEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GckPcJtoGeesPpCPnNetTrMu8KZ0dhnks+HiW7959DCRTOvMjKNP+FSWc9sZw1rV4
	 koUiapk0BXo00wX9CmqemoKmBzSt0D4GImXEfnRZF7C6J78uENPiXvX1b1qp9vHglL
	 ol0o+L5h3Nvsv8Wq3+q+xKig2zDYU1UHO7giJHddCP2IwXP8+zPLHYDrvMq5tSFZCz
	 ciSzJ2Y2sgdyLZvSQ7I427SJEVEHyP97Ajr9Tztck5IZwGyE0vFom3XFRa/Igo6qVe
	 J1vdB2jHi+hYVMEtAHI8PQ7MCGghuOHfukbA0Kso5LOuUyKC4P2ksw9a+NwwQ+26wS
	 LrtlqJORLXwrQ==
Message-ID: <sashiko-outbox-251046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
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
In-Reply-To: <20261205032633.1702772-28-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:04:17 +0000
X-Stat-Signature: ga9e9yuj3fgwgjzzosiaxmryphsstss9
X-Rspam-User:
X-Rspamd-Queue-Id: C7CA1C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796443462-791269
X-HE-Meta: U2FsdGVkX19B2wwMDgpwu+i7Bczz89M800omeOrSj6EooGqkEdoOnC9cs3pLvU6egHgSMOOoxA2wZ/rwpFcGWIf6/Ke7TKoo10vSFpJtIirw9F+ixRv1InyWyAsM5JT39w+AfLETVs4+oZn7kpQNa3XPFARjiDVPW4qngaAcYzgivFmYyxfx/QVb6N/vSVeolZHYm7e8+M9LxK2DTIN1cSGoCpt2lp/EFeQsAtEMFN1btC5kyHMxi7+g68MT+1bD9IT9CTedMsGuE/UYuE0sY1SQa29AblS1OmqSBqizvL0OHrPacBz9f0qxZ4QNxEueizEGHlfr8sMJRui8GCJfAzkuVp6Bjhu8Wau2DQlsFMfKWhtn7IpyTelncrPNLrZEvqrlS4DQWicuFJWgxlnc0wN7JXz5UzdsrL38Fmj68nosZuC/FGDttmgvb0sFIo8M53KCHIXd4Hu2JtuDLk0+HEKZ9feVkCOJepl4/Q4Ra8Y9sEh4VwiHKX2UZs3F/dAiJ4i/mleOt5m2s3wbqMYQmeK1hFb0V0CPlmyr9Kh5R6mvAaLKn2u3JpoCRSYKhM/lUNNeVwjd5p5uik1dVK6tvFuFTlnzrwmXbvvuwVNGvzqqJzDB8D/d+pvdZYs9mv+poIK1FnegQ5Y9SfbbtFYTIwVjMf5mCN6CoOI/c7b9w8kjFsQzBuzikV13riQzYo0bqCufQy7Gd3onuvMlOHRZWnAQ/Vk25dZz2TqT3RBAKtKI1xO2SrIih0ekhtN7Iob2mmS0MwgDCiY60n80mNg+8VCQfXG5y00ftsRJwh/f8WP5r7eU3WETbqJxlTsk+P1r/4+rR1lPhMPh5OjCSlcfdbqoeSjOTYfVeRxY+74RIEsy08HyCuM1OuHymbwKaEtZYPJzAV/59wDJi5yeaVKaBF0rl2nezMGyuEWWqzydo8rIJtkmRqieejt26a2afkurow5J9Jpk+eUok27P7ig
 SWgk7HHI
 4paToSJxaY1xaDIaRbasmGaaBK88x7iRRZ9YMfau6f4ODa2z0WBMld9ShHs/F4urnR3++A0x0s7N3R/vG4EjZnFHh9n2L6Zw0qV4FHrMn6opVfjp7qvRYgR3BcQ6ukXR65X7WeB/jtkjFwHv9m0VxzKnCM6BeHHfnzg6sbjV5Gu5ViMzEouFfi8drc1rE0duvzND5pGq0hjQwOojySTVULkZt6Zpe7FKHMmDLCkoIqnvkEzbiFB9CcqGUCQdQ2NOywITSrmR5wKIfVvqzyiRE3r++qc3AR3qMI8KR1cHlFLCVcQNjYiGruqNn4lHDJd8XVTF+DrysXTpis8MEL2kTvhgd1q73qVYknfQIhd3z5SFPfiD8WqWy8bAFn1uc9F/r8BVDgp+SbwrAvJPNroxpYmueWarC8lX0m/zd8bI8upIK3GJlzCAAf7MENOHwUrsDyjQWNdSXBA1fruiFK5Q2+vKEK2N4ayt/yESmIzhbgoBNxGKEsGczdV1kBZyln4qd0kKxJlDL+16HqLXnrkDlAoClw1iJF7v82Oz3k+LP7ADD/wszwBKlT4UqJysgUuWHFJAIec+uQxzlGU2GXFAJwVTBAz0nGP7BE0u4JDlQQ9H5jGiFDzdMsQdSfo1gDLh70Z4UK04Jx4tYcli0upVf5+SGCtdJnj9giRs5aJ2iaA6leK75rLD9UiqTEyejmQABFnq5mAiXJeesBIYqwQKTeWRMotdK9r+t2VhgPFU9xA8ouAztTvd59euUO5nXfeDoxybBP+j97fT8byGinoG5dimbi3U/iyIizeOu2oOQEGPx/jO2NO5HtQ5Ps7s+cekMmip/0PTsCgIY6cIBARvlOklhL2STg0No58Bc43Fzx0pFsnXHQhC/bdTJSOWa1rg3+P72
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
- [Low] docs: runfd uAPI manual exposes kernel-internal enum and
  userns_set_idmap()
--

commit 2da8b7eab3705fe03d967fc86b270313e166df1d
Author: Jarkko Sakkinen <jarkko@kernel.org>

docs: Include runfd kernel-doc in the userspace API manual

This commit adds Documentation/userspace-api/runfd.rst to pull in
runfd kernel-doc comments and links it from the userspace API index.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/usersp=
ace-api/runfd.rst
> new file mode 100644
> index 0000000000000..db6f2631d97af
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst
> @@ -0,0 +1,77 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +runfd uAPI
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[ ... ]

> +Lifecycle
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +.. kernel-doc:: include/linux/runfd.h
> +   :identifiers: runfd_state

[ ... ]

> +User namespace ID mapping
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> +
> +.. kernel-doc:: include/uapi/linux/nsfs.h
> +   :identifiers: userns_idmap_extent userns_flags userns_idmap
> +
> +.. kernel-doc:: kernel/user_namespace.c
> +   :identifiers: userns_set_idmap

[Severity: Low]
Should this uAPI manual pull in kernel-internal enum runfd_state and
userns_set_idmap()?

enum runfd_state is defined in include/linux/runfd.h rather than
include/uapi/, so rendering it as a C declaration in the uAPI reference
can mislead userspace developers into treating internal symbols as
exported uAPI.

userns_set_idmap() is a kernel-internal helper taking struct file and
struct user_namespace pointers.  Embedding it exposes an internal
prototype while leaving the ioctl(userns_fd, NS_SET_IDMAP, &map)
interface without a userspace-facing description.

Documenting the lifecycle and NS_SET_IDMAP ioctl via userspace-facing
kernel-doc sections instead would keep the page focused on the exported
uAPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D27

