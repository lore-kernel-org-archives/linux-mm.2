Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEB2F606A337
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 12:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS8t0ssE
Received: by kanga.kvack.org (Postfix)
	id CE0C96B05B1; Mon,  7 Dec 2026 07:29:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C91656B05B2; Mon,  7 Dec 2026 07:29:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B80D76B05B3; Mon,  7 Dec 2026 07:29:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8F8036B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:29:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1E814409BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
X-FDA: 85517118204.25.368B607
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 71FA88000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:29:40 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bS8t0ssE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796646580;
	b=mTsedisV+aO6frFtnMvXMg2OS2ri/n/joZMt2nKNFbGugGVJdMD8FwGMpX8WOS4Zb+N1Fg
	216GgxAPR+zhkn/CP4AC5jeoJrpda8GPGLCHidb0hRCe+mt/QRl1P/zcZ0vo0tnEjSdYts
	QSQAsLrSwjHIS4aXCfwFLMyrW2ciWPk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796646580;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3XbdkZN6GXDSxszx5uf8rSohtVn8+q5AGcsmjh9tnhY=;
	b=mrTCNPdYfsI/965fRw3J23BNAAa2W6wzxpMOEceve7xb7ntKTaN7QizZm0ZcmyzZsX1osy
	GZ1GfdPLj+TN0EjTkj881CB5jV57O6k8uP1IuBaEyXhfCcA/FmG+pg14cSv8ez5CjMe8MD
	XdvYjKaq1Km5sVoHR+Qzu7Ex8zImbhI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bS8t0ssE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01A9061418;
	Mon,  7 Dec 2026 12:29:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71171F0093B;
	Mon,  7 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646579;
	bh=3XbdkZN6GXDSxszx5uf8rSohtVn8+q5AGcsmjh9tnhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bS8t0ssE520aQO1bartwtPofv6cR+tJKHcyKNkocz77zUFmLpyMiRFjwGPK1Lu9pm
	 Vi7HtpcNEBRELPh3RFYyeLf4BebwAp2/+LqhSXwD0UHZzhfCGVRxPtfMwANydCZual
	 La4qp+uob9FfYP35ClGf6Tw97+1uEUsQFUXtN/M85VGBuP/7ISfIhPBNe+I3AWuQer
	 N+/j1cKigmz+qNHJ2UDOvmgvc23l4paDOCAh7+Ynf5T9aLdIxGDms6NA+UQtEk4O05
	 1+hQ7uNFpvs864Rfe/7ONhRCG5ilSK6dksJrTu3QRlu+zYH2cfCnVYS3JQeApT7YeN
	 gRbvAU4YtjEhw==
Message-ID: <sashiko-outbox-254017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 25/29] security: Mediate run creation and entry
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
In-Reply-To: <20261207044042.3902629-26-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-26-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:29:36 +0000
X-Rspamd-Queue-Id: 71FA88000C
X-Stat-Signature: rqqrywr54taftneeobf7kz1mutsh89ee
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796646580-498600
X-HE-Meta: U2FsdGVkX19mIaktDXAuBIzN5ji9uEdZLH/hgjhSeagliYYKIgbJs6LVok3osyJRw14Sx4rVxEqCpygfauVJWUuHb4p2rPwF9wB8zu49//uqns2pMUy23KWuCHJiFW1uB2s/V884kaTnPlX+UnSqp9UWJcCPjxQlkTKr1airJ21GVvUiCiFbVmOCggWJNRtvEyJDuemWS4bPJF9bEmNRc5A47JC3nHFFTmOnC7omxuRe5qgy+gDlnNY0cWueLM4ot7lrVkp/1xTonWaG1CUc2iWtN/KAdfPJQzFatZ99vMzVkKhOpB8gMyZF9u06eolr/wv64rHKtg9henTWK+LncNxCJkQSk4FZ/49KuhUYAndxW9xR9OmIjS/iELsdvV/xjVrGlVOe/6Cgvaj9b9jmor1VyQ1kNdsL8ZXdP30RAQm4nkzxZ7wRxz1antISO81uUELUCRiza+0lKCUeC0+3evcsdYHVmhKpG8vESIHKt9KRu4i7eZ5Dz/gZb2pgPiC7tizbdBGOeHdssYgGW33z056+igngU8OPDGz518Z7N/L800IjjSkFo1Rkr0cuklYDPlDeps7AKt30xMNqEVUU3GJSiyIZuR0EEaCIb2/ICt+tvk5MdM7ncq4LqoIbhvzOvuudRpdXO58Gr48VE3rTTt4frPF4IbuuWPf8eF7yZBHIsvBn1/PXP2Da7r+BTZgoKtDerlIK+unOHzXQS+FSwGHaAy/PXrOxFkmGrXVBS+5mEbbJZe7x4hb6LnMdit6ZQSNqIvpBRKOdazSxc3k1/MXhvaYwP8MB+18f3WMNblgCZ6jG7jifaVNg1/gMdzAKHT3w/WMuca/hXtKRlzlSkUJITKN86NSCtqNI+EhG3IfYP+65tG/2/+DX8QhdhajLaHrsitQdsBC1vFUiAxvqqLaIa4C9v2JdBqL8+uwoy4VUQT3PqrCcq9pnP9RmFqp2R4E1WASOUNrVLyIiL6G
 PvemCOSA
 GgXDKsEPfOWHLOnzTEw+QfbO1/6mPEuowN0+DwLCrRS5jgZ/HYvCeg1V7f4lWkWdHV3dL2ADEUg1X0S6f2SE0gdkPaVVeTq4SSSIwbMFVizK9Pi4weU+Q7j+aeD+KVI9eg1AQxH6UroE/DrIrFWL+reMdf7U+JFQVca1qHHi17i0+DnGYoYHyxmC5E34TPo4b26t6KKIkpbAU0GdZeGRAiZt++WB0TUaWwJDUdw+v887tWzxrgiAQWmBE2Ste0qMpNcLgqRVlFtcpRDrYvXe7mvYq+LyTvcs4102Q0NSPO//Xla6ShzmkV2/Zz/gF4rA69iKECOkyifL5TUVnHrTOREIrGDVD2RTPLxA2KTezHzMExviVgzjtsu9oKBxZ5S5Sx9lXkOU61qaDcqabCfXUo0RDnZfezP71HcxVIuYxGKMrPEkGamV1Xn9pq1B/hlqnHEDvvAR1d+O59rC5EykiFMUQri/EenGAL/BHnUvYXyKqkWhNzYg4yzsFQFQ7pLw4z0J82Qh+jM38BhPUjPGjRB+rVrWJT1803xVew5t7AvnV6JNiFEHNK956GSFwmrQq73OQwaVaJWYfNJ4+gm5ey12oHQKr3kGh/6blJBC2dTkKQuSFI6GotzmJdqYC5vKjika/aGqSMkry45PiE/QYMN1I6eQG/oTTXmvkv3q5ux1Y4xEt+8Radk007ktivSLWPn2vYu4FbDKWIQQEO2Ow/QlFYjSawCXRoL35CtNPJ6hunftHGykHbZBHIe53L8h0sfpHoNfB3G/gJ1fvaimz+ZH64j88g4zg6x22yPHcGo9k97hkFdoTxGtt62MFM3sfZyglwoUg+cc7stpvD8VC1ggEuI7ylR3UNhaVgjAtEAVnBC6XtyLREWBg9ijXQsQei7ne
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] security: struct run is private to kernel/runfd.c and opaque
  to LSMs
- [Medium] security: missing runfd_free LSM teardown hook paired with
  runfd_alloc
- [Medium] security: missing LSM mediation in runfd_get_nsfd() and
  fsconfig_set_run()
- [Low] runfd: redundant runfd_free() split from runfd_put() in
  runfd_create()
--

commit 81c81d6eb738c8f0930f04b877c7202650dfc5ac
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Mediate run creation and entry

This commit adds the runfd_alloc and runfd_clone LSM hooks to mediate
run creation in runfd_create() and process spawning into a run in
runfd_prepare_fork(), and registers them for BPF LSM programs.

> diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
> index 8ab37fead9063..7382031c59960 100644
> --- a/include/linux/lsm_hook_defs.h
> +++ b/include/linux/lsm_hook_defs.h
> @@ -481,3 +481,8 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_de=
vice *bdev)
>  LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bd=
ev)
>  LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
>  	 enum lsm_integrity_type type, const void *value, size_t size)
> +
> +#ifdef CONFIG_RUNFD
> +LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
> +LSM_HOOK(int, 0, runfd_clone, struct run *run)
> +#endif /* CONFIG_RUNFD */

[Severity: Medium]
Should struct run or read-only accessors for it be exposed in a public
header such as include/linux/runfd.h?

struct run is currently private to kernel/runfd.c with no LSM security
blob, and include/linux/security.h only forward-declares it.  In-kernel
LSMs therefore receive an opaque pointer and cannot inspect the run's
namespaces, flags, or state, limiting these hooks to BPF LSM programs.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 6758bf7ce2804..fa36995687be1 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -98,11 +98,8 @@ struct run {
>  	enum runfd_state	state;
>  };
> =20
> -static void runfd_put(struct run *c)
> +static void runfd_free(struct run *c)
>  {
> -	if (!c || !refcount_dec_and_test(&c->usage))
> -		return;
> -
>  	if (c->ns)
>  		put_nsproxy(c->ns);
>  	if (c->init_pid)
> @@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
>  	kfree(c);
>  }
> =20
> +static void runfd_put(struct run *c)
> +{
> +	if (!c || !refcount_dec_and_test(&c->usage))
> +		return;
> +
> +	runfd_free(c);
> +}

[Severity: Medium]
Is a paired runfd_free LSM hook needed here when a run is torn down?

Because struct run has no security blob or BPF local storage, a BPF LSM
policy that tracks per-run state in a map from runfd_alloc to enforce
decisions in runfd_clone gets no notification when runfd_put() frees the
run (including if anon_inode_getfd() fails in sys_runfd()).

That leaks map entries and causes stale policy aliasing when the slab
reuses the freed struct run address, similar to the gap addressed for
namespaces in commit "security: Call namespace_free hook without a
security blob".

[ ... ]

> @@ -625,10 +630,14 @@ static struct run *runfd_create(unsigned int flags)
>  	c->ns =3D ns;
>  	nsproxy_ns_active_get(ns);
> =20
> +	ret =3D security_runfd_alloc(c, flags);
> +	if (ret < 0)
> +		goto err_free;
> +
>  	return c;
> =20
> -err_put:
> -	runfd_put(c);
> +err_free:
> +	runfd_free(c);
>  	return ERR_PTR(ret);
>  }

[Severity: Low]
Why is runfd_free() split out of runfd_put() for runfd_create()'s error
paths?

runfd_create() sets c->usage to 1 before any error path, and runfd_put()
only decrements it to zero and calls runfd_free().  Without a
security_runfd_free() call in runfd_put() to skip on failure, the split
has no behavioral effect and is not mentioned in the commit message.

[ ... ]

> @@ -820,6 +829,10 @@ int runfd_prepare_fork(struct kernel_clone_args *arg=
s)
>  	if (ret)
>  		goto err_forking;
> =20
> +	ret =3D security_runfd_clone(run);
> +	if (ret)
> +		goto err_forking;
> +
>  	args->run_file =3D no_free_ptr(file);
>  	args->nsproxy =3D run->ns;
>  	args->user_ns =3D run->user_ns;

[Severity: Medium]
Can a caller denied by security_runfd_clone() bypass it via
ioctl(RUNFD_GET_NSFD) and setns()?

runfd_get_nsfd() returns nsfs descriptors for the run's namespaces via
open_namespace() without calling any runfd hook or
security_namespace_use().  A caller with CAP_SYS_ADMIN in run->user_ns
can extract them and enter the run via setns() or alter ID maps.

Similarly, fsconfig_set_run() binds an fs_context to the run's
namespaces (and via fc->ops->set_ns() to proc's pid_ns or mqueue's
ipc_ns) without calling security_namespace_use() or a runfd hook.

move_mount_mntns() also attaches or clones mounts into a foreign mount
namespace without calling security_namespace_use(), bypassing Landlock
LANDLOCK_PERMISSION_NAMESPACE_USE policies that do not handle
filesystem access rights.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D25

