Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCB99606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzvAgMyL
Received: by kanga.kvack.org (Postfix)
	id 008596B05B3; Mon,  7 Dec 2026 03:04:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFADE6B05B4; Mon,  7 Dec 2026 03:04:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E11B16B05B5; Mon,  7 Dec 2026 03:04:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BE15B6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:04:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 60C424094A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:04:08 +0000 (UTC)
X-FDA: 85516448976.26.FCDA74D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id B47EC180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:04:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dzvAgMyL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796630646;
	b=H3CDXOEcxlPeUYHEHFXkVl0xNfqd8aefsexEb0b2InkN2kJaPKn0L39v27uUlnjE6q/vir
	CTdjewv7EK8TaDcJZ1hocxUcK17kYUjNrMPc1HbgmkO97AWhy6MqkPX1mLlp3SdAIzdwm7
	jG6Ford07kVVyOY0bTfphSLS5mX55SI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796630646;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NDNHTP5MQjpZTS0rLEwfp8uYNKp2WCAhqjZ5m4Z2KPA=;
	b=6RG3Hr8x4NtcjTEhIcjtWGviYkrE9tYHBh5V4N9nSpGNeo5y+hYFhwG8Kp238Hxh3ANLdA
	ZC8DKrXLKfQgeBRGhjB0Y9qGaMIx0arKvZC7/v+pYSTVFIBVOgCBM07Xsx7OukCB6OxPbK
	klypvcMvMZfpIxPSAMwcS14FeSc0Y9o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dzvAgMyL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 671AB61DAA;
	Mon,  7 Dec 2026 08:04:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9A51F00A07;
	Mon,  7 Dec 2026 08:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630645;
	bh=NDNHTP5MQjpZTS0rLEwfp8uYNKp2WCAhqjZ5m4Z2KPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzvAgMyL/nzhtSBDEYUXPnNHzXNACnqa4GxSc+bZ1V/4CLT0TKTogTMKg/i9W2tvA
	 5fdFVqZuA4Rnlu8dxZKrZGZGNtGTxZt4/yTcYDO84L8GNJicQhEem88KvXOFI8dfQc
	 LB1PB2LXBRdBr8VnL/fT4Us9VhVWpHaT/8Gg/Skt/TEhuSAlPzgSnoxOi+vZWsJNoM
	 nuP9eRwgLRxABWofJLF7fneEmF1QHAcPOqz6C9B4FiJqA32ZCzqQCwGAKPdnR9Gczw
	 SmHsZDGX17ypT3R6jWLiKt9/VOEv6HozO0KUmaIu/qrwhSjReY8qs6m7fQgxsG75+F
	 XuHBl8PAqQlug==
Message-ID: <sashiko-outbox-253533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 12/29] landlock: Use the common namespace use
 hook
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
In-Reply-To: <20261207044042.3902629-13-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-13-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:04:02 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jdrzrqausjdf3ts5pxudji4q4q8kpgcn
X-Rspamd-Queue-Id: B47EC180005
X-HE-Tag: 1796630646-633582
X-HE-Meta: U2FsdGVkX1+xtI2s3nwqnE5WGCNXwM2URQoWVo0fSGh/40FpOY+lvXY32NJMctoSbXv0s67lC7SzIBJN5vb1fm5uCdKg6/G/yz+3/I2C4QgeVny8ZNQ1Crj9mcaZd+7nvPbJIMtsRchka2kNHI1scmIFWx/GNiOn+f2fqqXXA0vkMZgxcUugh1yoPu90LXFyhHSivFfhaVY1iI/3s3zJ3Gu7Mf5Df6EORQCXSgRrCoX7L6tawvKf2tGzBwr2Jv8Y26rHUezIa/YJn9P6T75eUaZEEzomtDzdwx0t1kMQc3Y63hK5l36qvLKHOI0KmvxJQKsvEtVd+pC7YfsyEf+yEtihEw4nnJ5O7PauI6UfzydZLCfN+/SBD4W+ueLb/WI6X3Z0cAQNryYe54dTtcK+xJIgY9OlsqSUOFUcIynR49Xnt0lklJqMnNUhpZpNRRqrqZy/vU+Q4FJbC2OPA1d927JFOxXo3JkBMjhVqYCqRt33Pz2UQeKhKRChaIPHCIuad9FW/vKTQW+pgkvyJ976HFV2yxOZAZBR0Xsvp75kY4ZzDj73yuHNnyOgFl7xmUDbk+ftnaTgGDT93tEdjNi9b6rbdd8bh9Lb4lvEsnOTaRRLah9uxHZU1t6roMUbTuFU3nBTxJCQo3zNlLEfeK5oQL/PwUcfWB7cEpqbibzXIT6IYaJqHBpJSyP//E0Gjc+4+ssZNeecydzAVjQkygjrzfG8m3hrElr+Khrr6/ZrXjYfNgEaJnrse6V0G4mOCK4AqnqOqyXnbMpWZmD1yOAtvDX3pemtGLhvVlTXWL/w48gHUSPjlp4pUrqJ461SDzYDxhhEs/ENF8vhsOoCeRaGWh0UEx2GrAuGdrdI32zvXEfKN5KlevwqgFKGXzG4pJ2iGJuucUNfKr1HCRRU8H1YKoJS3FwogEpOvsIS7HnX1lOe4YjqEqh3gV7+dsyylINzk2FhcAU87qs7Sll43gA
 unhYcDE2
 LQYpX202jri4/IlVko2YDoyGpVGtAJy1jffmaTKj4VblDBkfUHVhYrGLeZI3rvjHoT8aQ4JqsR2lyQOSkn1O7YBMUOgGNkQr0xq5zYriLOZRWkxRfZoJ0MKDHrUzTWVloTtvZh/AzsRAKD/YEn8tAD742QqigpUG97NuSQmbrlW8VqBAl8zoGgs2fo9S68RDncTRnCByCvDtwwWUXr2/Y5HUURwaEBrtO+RguwlzBeIclzb5tZ4BL7oPLDi8TPmZ8t8sv+B1jIE7mEpyjwnMKrOwEPL3AE6GbdEhhvTmfK/HzwnscSmXv1ngRtwaPY4ZF87bJzFFvfiPNARr09Etlel2JYyf+uSAEQO6tA14IJxDDTrN+dxiKLPkH3I1cO1tgqx8h3YWUPjvd5wNx1ZWhB/iTNMjGGjg/jXGWlBtoQep14nG8SWf1ovqdGWuIXSxLUY50lLEVvLbqwmNSauJV8sbk4yqzXEIZR781zhpMOwj6iB21y2sWAVPvgEDd3rgUA8WVmbQv0M0Qg1RuFEgA/F9LcxXCUwN5RYfxLsPfnueqtq+7Rg4X6/31iPP+/54itmIRyxHdDlXJQ+75PdfIHg/7y7EjDo4hgOXElbfO8S8HUxyFQ6395cIiA6SN/94/G6FuzSTKm9htyRP1mjtdnQsh+x3DHjptqqAqt3wx+jjXLriWty5+Chi2xfh3SeLEoQ++zfnE5bE61/h92zB3H1vEc5NxVINKGZoFE5QfqyxKYSfF7Fy0dXH4wZItUssi1ZuP2brgmis8tTIkIfBt5anTllsKs3ifkyAvKo5UUod6PIfCE+cQo1v3KmhTOKa519txP9PqnGhiqmmtwxZYvuyMYQ8H03A+isbLIMUlGYWo7K5gJHJYQ/B//PLtloRfVu4F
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
- [High] landlock: move_mount_mntns() misses security_namespace_use()
  check
- [High] landlock: fsconfig_set_run() bypasses namespace_use hook
- [Low] landlock: hook_namespace_use() reports enter for non-entry paths
- [Low] landlock: stale hook_namespace_install() comments after rename
--

commit 4c91d6e5a3399b9a4de33863202791356039b863
Author: Jarkko Sakkinen <jarkko@kernel.org>

landlock: Use the common namespace use hook

This commit moves Landlock's namespace enforcement from the
namespace_install LSM hook to the common namespace_use hook and updates
the related comments.

> diff --git a/security/landlock/ns.c b/security/landlock/ns.c
> index 3d443599b16f4..44999f21e1637 100644
> --- a/security/landlock/ns.c
> +++ b/security/landlock/ns.c

[ ... ]

> @@ -135,15 +132,14 @@ static int hook_namespace_init(struct ns_common *co=
nst ns)
>  	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_CREATE);
>  }
> =20
> -static int hook_namespace_install(const struct nsset *const nsset,
> -				  struct ns_common *const ns)
> +static int hook_namespace_use(struct ns_common *const ns)
>  {
>  	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
>  }

[Severity: Low]
Should hook_namespace_use() still report LANDLOCK_REQUEST_NAMESPACE_ENTER
for non-entry callers?

landlock_audit_denial() and trace_landlock_deny_permission_namespace()
both emit namespace_op=3Denter for LANDLOCK_REQUEST_NAMESPACE_ENTER, even
when a denial comes from a non-setns() path such as RUNFD_SHARE_NSFD.

Documentation/admin-guide/LSM/landlock.rst and
Documentation/trace/events-landlock.rst still define namespace_op=3Denter as
specific to setns(2).  Either the docs should be updated to cover all
namespace_use denials, or non-entry paths should report a distinct op.

> =20
>  static struct security_hook_list landlock_hooks[] __ro_after_init =3D {
>  	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
> -	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
> +	LSM_HOOK_INIT(namespace_use, hook_namespace_use),
>  };

[Severity: High]
Does move_mount_mntns() bypass hook_namespace_use() when operating on an
existing mount namespace fd?

In fs/namespace.c, move_mount_mntns() checks ns_capable() on the target
mount namespace without calling security_namespace_use(ns).  A confined
process denying CLONE_NEWNS can attach mounts into that namespace via
MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE when handled_access_fs is unset.

Even with handled_access_fs set, move_mount_mntns() runs mnt_ns_get_root()
and filename_lookup() inside the forbidden namespace before
security_move_mount() runs.  Calling security_namespace_use(ns) before
mnt_ns_get_root() would close this bypass.

[Severity: High]
Can fsconfig(FSCONFIG_SET_RUNFD) also bypass hook_namespace_use()?

In fs/fsopen.c, fsconfig_set_run() checks only ns_capable() before
rebinding fc->net_ns and fc->user_ns and calling fc->ops->set_ns(), where
proc_set_ns() and mqueue_set_ns() rebind PID, IPC, and user namespaces.
None of those paths invoke security_namespace_use().

An unprivileged confined task with a run fd can call fsopen("mqueue", 0),
fsconfig(FSCONFIG_SET_RUNFD), and fsconfig(FSCONFIG_CMD_CREATE) to attach
to a superblock in denied namespaces, and mount it via fsmount() when
CLONE_NEWNS is allowed.

Calling security_namespace_use() for each foreign namespace bound in
fsconfig_set_run() and the ->set_ns() callbacks would prevent this bypass.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/s=
elftests/landlock/ns_test.c
> index 52206ad94ecad..8baced1cd794b 100644
> --- a/tools/testing/selftests/landlock/ns_test.c
> +++ b/tools/testing/selftests/landlock/ns_test.c
> @@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
>  }
> =20
>  /*
> - * setns exercises the namespace install path: validate_ns() ->
> - * security_namespace_install() -> hook_namespace_install().  This is a
> - * different LSM hook than creation, so it must be tested separately for=
 each
> - * type.
> + * setns exercises the common namespace use hook via
> + * security_namespace_install().  This is a different LSM hook than crea=
tion,
> + * so it must be tested separately for each type.

[Severity: Low]
There is a second comment in tools/testing/selftests/landlock/ns_test.c
above TEST_F(setns_cross_process, setns) that still refers to the removed
hook_namespace_install().  In security/landlock/ns.c, the @ns kernel-doc
line for check_ns_type() also still says "allocated or installed".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D12

