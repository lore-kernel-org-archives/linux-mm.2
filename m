Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABF42606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MM9824Y2
Received: by kanga.kvack.org (Postfix)
	id CF4B26B00EF; Mon,  7 Dec 2026 07:02:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCC686B05BA; Mon,  7 Dec 2026 07:02:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE42B6B05BE; Mon,  7 Dec 2026 07:02:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A13256B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:02:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 32DB0140882
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:02:37 +0000 (UTC)
X-FDA: 85517049954.19.5635EE6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7902B1C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:02:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MM9824Y2;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644955;
	b=S3nxZmSiEe4M5W8U1xFFRBmj3UbOTqgtg6BgjnFBvnBLb5mYUJ6bUPONZVV8YrFGZPzua4
	gD99z+11yerMCIf4oATVT91juyPpqgAYq0ry2BJRoVAWc4tUcDVH740/N8mQWECeznXsuq
	FYlHKXAY2YxzSbMacxI++DFCPTPN3V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644955;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hSop5Gya4DYJSCXj2Z4UMuU6plT23aj5GH+v/YFnOD0=;
	b=lc6uCwxG2pGAPLM5ginUU3lNqEw1n4Gqx+qv+d/54tPHZj3ug3pmJqyGjr4HXO/TMYoQfg
	eQG5aGPBgn/i5GQVAauC8bsh3gbsmxO3+EVEvj+ij+F3jkPld+N4roQcCsIV9rhRJImDnD
	pLzJBWzfy9GB4pcAUazrGLkA3f5KmKU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MM9824Y2;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A3AA4011A;
	Mon,  7 Dec 2026 12:02:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EBAB1F0093B;
	Mon,  7 Dec 2026 12:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644954;
	bh=hSop5Gya4DYJSCXj2Z4UMuU6plT23aj5GH+v/YFnOD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MM9824Y2bhSVYDaxvzvLEgGyATvuEY/8GER/g2D+zUwH2OUpkBsu6FhxFdf3mlQkA
	 Nx1UbXbe81NEIiuinq4QBBvABbYxEc4MgAb3JUO74NXz+H7T6xE6wiVL8vFbQ9Ajh8
	 KkfXYCvDCEk/Bm4Cq8s8LuxgBktFHVNla7+0dZt7D3jG+y/B/6NrN2pY1eYrw9LjZq
	 v8udArHXH2HZhoLGJoUwAm6aiNgrOwfRuqk+FZajlJkL8jCG5ot5rYt2YFJy9SVXC9
	 F89GxX9uNc7U/Y6N9VCWOfu/iMYb5NFl5d6B5bsLzBTnzji67LN+gFIrDtvG1irG7S
	 Gxg2SHxKcuM6w==
Message-ID: <sashiko-outbox-253966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 24/29] ipc/mqueue: Implement ->set_ns()
 fs_context operation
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
In-Reply-To: <20261207044042.3902629-25-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-25-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:02:29 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7902B1C0008
X-Rspam-User:
X-Stat-Signature: 3xs9gp1d1j1csatstn3m5xbgccwx4tz7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796644955-628983
X-HE-Meta: U2FsdGVkX18SdJsp5/uiSIDhvX/Kda3FvvjQ3mLM2CRJM9vJJy6gVFuyWwgrNZHrFExULcmLYbK+YXs0nHJ6z8AMZEKohSYLGSdNewnONcao8jxeGcB9k2d9kDLH3ikrLOp1c5cpAhtW11qhF4LzjCVj+J4ynuCvl/HculPc7PCIuPpK5qZ+DRuTlGiKmSCFMRi/SvdOqREz78nN90bbNV29M2nu+qwtje+WFlx8UPCAz80ugqGiKAg8kxhHB4kbNoNXwPjP5MjA/z5f6I0EqeIJICAJO0vKVR3SYdpTdPchU/R0I4HYshafztmE5lLCaIlTGJi6U//3zuNAIkU4aJ0G7K2mmfyCvY4L37kE7atadykWUnZnXgrs4jZZwNsDLaQbZcAu61LV4rFvFgCvpE3NqWF1SiH7ia0dLNgYsAsGrAjyJEmNgRKU6GlHYTBFhto3ek8OhsaGwMpVDVBr7ErOiDul0BJVpJOpWfs7PICBnPDZwgv/QM2iPlvIC8EOkHdT26OYF69WHaQd2NW/GXi8vVbrYJnZ6e+F/tfcnZ2eLsr6wq9P6ZkgMQj96yOZzRPxtQArhu2Sq8C2a/OD0bf/y27+Tpbb1o0VLVEhHm8P50b6XLqLNaHv+C+0lArEdniwQnhh7DtjtF1XP9rVVjv+YH19s6W20aDJE21FKWtH5UAVELgM45i0vdvDLi5gHxmKezInL0pUNGg3SYjIShtSNa+gAFGCxbKez2bVYvwKaVArYD9MyQOfJybKGqLfwbUjvZBQY3vSgU6KKJJywaSr1Ap9r3quSn3VEtfrkKNA3ya2vDRSsfikpp574LTvu7FxpiTZLMRHoYe4I/JQam+FtIKYq7t8ZhGDLhjw/nXBoXUHRovQmKrOIcpG+X39EARo6YpUrELsCM+ogschwHrGoyL5ZcaH/r/YdU9nVqO1VNNxFs3FlSIRZbNUy9vpZip4Mmz6hhrdUFoQGAG
 Aw0Tt99A
 S0atQjObUZX+vJ7vHL4AHdB5oj5mozkv6ciwIw28vOcXTcZY75RqZDcg2hXlNjcgRsf6rNEJRD1YdLUAT5lN8fmnVEbI//pR9iYvcUie0gdPo+Y0sA1pGOfv+opTxLliDR8UmQ8CplXJyY2qP5j61dxFEO2QVvcwUU9ByY3Wf0JAm14QLwUkp6CxPEDGGpmzav66sTHhzrThpIkw6gx/2Ri+2tukRQGh8CWk5S59H9pPuTUAu3vK4TxiTC9o7yM54bEsHOkD1helNdI7nW8ftut36jH8BmKo5Hzu8E7Vr0EXY+F2v8Mq7NlXWv1xZTD/RFG85cbaNKzmdXkB0wasKLl11CgbMgh8sROwpLK5Uy7m9XoCqkHYnTgnzuNQywu7XmqKKDpsBdFe0IK2swYV/SdHHXXnEJy8H30FnA2nSBZdy7lllIzedK/WM7d5rMU9rpBE8wtbM+8y9bu8VfcaKB2NY0gXQrZOE3S9X5l5SHqVgAAgZ0gYd7nIZU1+HinI3NLUJoX2rEmPfiNaXU4K/kAjZvvaVpZciRLaW/a9mU157SPlgZoC5S48Fv97uwzZCux7X8+Bnz2bRK3yFjT89B5AwkS3ft5n+uGlZCDetK2jjXhtf3BFZWj5qVxo0HoIebZSAi7DQE/wp4bnlCxZFoSQzP5GZ7eFYceqqhatU0a8Bh6+waAaacb9LD5MYih6BwSjK47e1BTt7FVvHsNg3dh7J1NnJGeKF0UG85MMcPuRCl2VgOxPc4s5GFdHJ023MdyiONb+QJxti3VhDRqQRdVXO7pDKpLYidGsyN+f7N7rIE/etD54X+Hwj2YyP6Np99HqYu5Y1BzXS2DWJqRfXiUGsFrJECBhFlvVEJt2IoKGIupJQTSNGBguvtND3D913CBvWrow+umJAp+xdoxjOMxuOvjsI+8gkjNABvzoLAlfnWSW4RpN4gNMaUg==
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
- [High] ipc/mqueue: mqueue_set_ns() omits security_namespace_use()
  check
--

commit 4ff0d9eba6f2039643026917b7f92669193c4c3d
Author: Jarkko Sakkinen <jarkko@kernel.org>

ipc/mqueue: Implement ->set_ns() fs_context operation

This commit implements mqueue_set_ns() to switch ctx->ipc_ns and
fc->user_ns to a target run's IPC namespace, skips capturing the caller's
IPC namespace during reconfiguration, and marks mqueue with
FS_RUNFD_MOUNT.

> diff --git a/ipc/mqueue.c b/ipc/mqueue.c
> index 322c3dd98c447..b9856d7c80f6b 100644
> --- a/ipc/mqueue.c
> +++ b/ipc/mqueue.c
> @@ -400,6 +400,17 @@ static struct inode *mqueue_get_inode(struct super_b=
lock *sb,
>  	return ERR_PTR(ret);
>  }
> =20
> +static int mqueue_set_ns(struct fs_context *fc, struct nsproxy *ns)
> +{
> +	struct mqueue_fs_context *ctx =3D fc->fs_private;
> +
> +	put_ipc_ns(ctx->ipc_ns);
> +	ctx->ipc_ns =3D get_ipc_ns(ns->ipc_ns);
> +	put_user_ns(fc->user_ns);
> +	fc->user_ns =3D get_user_ns(ctx->ipc_ns->user_ns);
> +	return 0;
> +}

[Severity: High]
Should mqueue_set_ns() call security_namespace_use(to_ns_common(ns->ipc_ns))
when ns->ipc_ns differs from current->nsproxy->ipc_ns?

fsconfig_set_run() only checks ns_capable(fc->user_ns, CAP_SYS_ADMIN) and
does not invoke security_namespace_use() on the target IPC namespace.

A confined process holding a run_fd for a foreign IPC namespace can mount
its mqueue superblock via fsopen("mqueue", 0), fsconfig(FSCONFIG_SET_RUNFD),
fsconfig(FSCONFIG_CMD_CREATE), and fsmount().

Operating on the returned mount fd with openat() and unlinkat() gives full
POSIX message queue access in that namespace, bypassing Landlock
LANDLOCK_PERMISSION_NAMESPACE_USE and BPF LSM namespace_use policies that
deny CLONE_NEWIPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D24

