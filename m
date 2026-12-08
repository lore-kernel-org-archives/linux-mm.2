Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A95E606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw3rvuKY
Received: by kanga.kvack.org (Postfix)
	id 4DDDE6B05EF; Tue,  8 Dec 2026 10:13:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B45D6B05F1; Tue,  8 Dec 2026 10:13:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A36B6B05F2; Tue,  8 Dec 2026 10:13:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 182E96B05EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:13:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8436440CCA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:13:02 +0000 (UTC)
X-FDA: 85521158604.18.3BAD9B3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id A3CB14001A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:13:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gw3rvuKY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742780;
	b=4UK93mOMKgYSqeQ7Pz/8sasx5aCdxzG9yV/2FX1HhEPfYUfg+0BHSNYBNYLsLHWlABoFE0
	jIGofZsHM4aRixlO58qHzW4pAfxIwi0/gj6kztSWeHnYQ7Q5ia2612UPWd00QPOIcovyKI
	AdnpbG9+Mz3UbYS7UCPyswxtpjb4rrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742780;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DevD/+XUwOm6mifIzpXb7M9mNBwe8dDEbVQseLk/nWw=;
	b=ZYwTIgz52DiSdfKgdL6T+Xvc90o3IM8Rswo/7ASZz/CVWOJiE2Tjcz6Ib0gmEN52oHCngk
	h1j3/1qpq3Wy32PUJZFuMh0kBf03/UN8hdqBatVtA66puAFODDUMl2Z59e3NB86nNY+qwb
	2VrNTrAf5YWsSCIcyEgI8woloTBO0ns=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gw3rvuKY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19E8C6210C;
	Tue,  8 Dec 2026 15:13:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DFA1F0092B;
	Tue,  8 Dec 2026 15:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742779;
	bh=DevD/+XUwOm6mifIzpXb7M9mNBwe8dDEbVQseLk/nWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gw3rvuKY5zmNS9PBLIsb2TfQDFyoGAXU5qc/1JrZYOVaNoI1Rnebwon2SGbN7eDqY
	 bUV4y3TAY2vnBn9FbEhD5v/7Sg8fBuQPw9EhqaBXVYKeyxIw34GdgUPx5/eHqCQZKN
	 69eDJBPwQ7K1abF7JdPld7sSO/wzOBRfSoIqn9vbopjF5huxabHE0dZ7rPxEdR+dg4
	 hhwDEbFgLPLs0y2BtipyVVVikWjKEHAUSj8SI0PJNkeALZV3qW/UtP8V+S+vNg12N4
	 lwwmJICkF/ZMGc2+dbpaVjLLnwyirwK5rKoj+uv1/+hk2mekotXDZg/YVTWkL80PRj
	 cUXjyp4qzxqZA==
Message-ID: <sashiko-outbox-256852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 11/30] security: Add namespace_use hook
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
In-Reply-To: <20261208144501.1176622-12-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-12-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:12:56 +0000
X-Rspamd-Queue-Id: A3CB14001A
X-Stat-Signature: o8zfpgxkaqgbqc6yakxwhfr66todejks
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796742780-136245
X-HE-Meta: U2FsdGVkX18ytjkmqKmGqOemgTTDatcygz7hoQpjVethQgl/09MHoLw047PnjE5FC6Aqmw7WHGr3pjy4CHDAQ4/cF8Nrm33U9C81W23aLhbeyAqA39MO80w48VRPW5eOCbTImbLrscpmZ5KhNZFMPYYyYR1IN2iVGKtiUOlq8qsAt+VP1Ps39O4Ds/xg7sbFUyMYHN7dRzDwbbzo8iE7kC9egmz1P/0jmgANT2DhWnGYiVtzxKIIIBIiG+W8dfk0XyYDEiQ2fYVkfv8asn0tQf0tl3jioT5yvz7z5yTU4p3IXepecxXD4MJCYOzprVuaF06nukAZUP4jn4e2jDc2MRVcLsuTR71QYFhFP2PgsgV+kJM92dOCJZiNMnuMv6LRfk4DSI5FhdlOIzLR8VQsZPO9RQHQu6BB6yq5zMn+JWB9yU8gphVAP7YF6x7SHpaJGS486ZDJVeCqakRS+ZflXG+07ROiyYJxjK5/MsDNsGZFt4tgcejBS6CLkd69wJikxFEdm4WTyOat/EFg5iLy2ZN0Lv39aEn7JdwD1HYz/vZCAXhzk9Eb7XyJfnZC0Kq7rmLiwwBkNdUs81f6Zx3fEBy+fC3p8hZ4ww2C5YO/0606Y/nU7L2MTyLburxkrYCGUEzJ0Dyy+vc2CEHq89HffnP+/OpmW+jxv44zVYuF+XqJurUMVzmJ2PZq20vOkGLLFCUFM5NSxlZVZiicNn+LS1iWRPiC8VJQaoqhQWuVFuYVQw9qpYC9wjCU+spQsV6EiI9y1LLIqfOdSf9bdaXhI5mPdj+ZdnnxX9FkNg1pPCX6KsYTExapVOn8d5IwgidgXx224rZLFj1PlnnTg3D3JHwe9mpgcj2gq7QZVfiQXtuigJiWnmMZ1fsshfT/5f6w22hOY/6+2ilwGCj6xYNGhCIsDwl0m1oL4PG6xExyIej3yr9pWqD6nm5kWWviW8IezwaQ+WjDffXoF6nFCP+
 85eRUqrd
 HdD/wJDkOfUiJIMq8qnpcOT1AGxyGNRLIi2QgP1DOSra1wZdl9J5/5akNkWTUQ9NTrweMvybtwebtkMcwqihH8BzH0kt7AmIgotjBeUkSeDv72Cg2BUXmR5B/de68FwI/Z7O72FBu/LcT55t55fmd6rMj51OQrSRhN/DEUkv4crzs93qo7gkfb805+WAZ8q+uEKIEVt4djA4myO4abU/KW+71wfX5SC/+3Nf7BIiorwqKey4j58+N9ci9idHry2JctvtcbB69FYO0nDuuvMQyx4jB+36/+50JH1eA28TwniMApmc1Z2ySnkfmn4Xqt9w0PVgNqQ379KnfxoO/8XZ3qMwON4Njp/zsxMthUzNgTMAprYWPXfc6wSde9wW+vG3i79lF0k3aVg8nF8ebNS3dzbfOetuctRJSVtBFoDgBCd9zfmfnx0PNuEexv7Fz55pSvlPvxAJQCLOHtn1AromzcmJzrY2stJDhF41q+8Fdrm2Ic8WjX5uRhTzlsdJ2PPonvTy7weYHSdLUMXNxuOdwOnGhZKz+RO/tJEXN4+EBdLzT7KFiuPPZWB5sm64KqI106ngV2VKx2q27YXBIDvFJMHKr/UJ1tXNHDNnzW//mjNHg7zGH0Zm9I1qUQ9JFm73YOay7KfGwlWQcxyXjgyC6x9R+7WYASpqxGTeZOCOnrUNpQLl81v7279pHmC9T8XTpt/Q+ENsgllkb5ksYlND2J5H8TIy6UBSUdokFQWc55J1GB6ar5o6D4UtvVHwfrSPOZmvEuRpTHHd1DQYqb9x5L1BeaqhzFhCAEdEKocGJEfkPr6GXfdDjKNAIiN3oQg/6MgEonF8fLkYhJtbj5xCqgaXpO9RW91TL+XpwaofbPaqc8x1kecz1w3E3EqWGDGQxaAh5Zuq/5RKP0HE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] security: namespace_use omits proc_parse_pidns_param() and
  userns_set_idmap()
- [Low] security: commit message omits move_mount_mntns() hook call
--

commit 89dbd7d7f29e35958236d801da869002cee0a199
Author: Jarkko Sakkinen <jarkko@kernel.org>

> security: Add namespace_use hook
>
> namespace_install is called only from setns() and receives the nsset
> being configured, so policies cannot use it to mediate other ways of
> using an existing namespace that do not go through setns().
>
> Add a namespace_use hook that takes only the namespace, call it from
> security_namespace_install() before namespace_install, and mark it
> sleepable for BPF LSM programs.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message mention the new security_namespace_use() call
in move_mount_mntns()?  The diff adds this check in fs/namespace.c when
target_mnt_ns !=3D current->nsproxy->mnt_ns, introducing a new denial
point and a same-namespace exemption that are omitted from the log.

[ ... ]

> diff --git a/security/security.c b/security/security.c
> index c93c94103d2e5..edef3bb3b9399 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -3431,6 +3431,20 @@ void security_namespace_free(struct ns_common *ns)
>  	ns->ns_security =3D NULL;
>  }
> =20
> +/**
> + * security_namespace_use() - Check permission to use an existing namesp=
ace
> + * @ns: the namespace being used
> + *
> + * Check permission before allowing an existing namespace to be used, su=
ch as
> + * by installing it via setns(2).
> + *
> + * Return: Returns 0 if permission is granted, otherwise < 0 error code.
> + */
> +int security_namespace_use(struct ns_common *ns)
> +{
> +	return call_int_hook(namespace_use, ns);
> +}

[Severity: Medium]
Should security_namespace_use() also be called in
proc_parse_pidns_param() and userns_set_idmap()?

In fs/proc/root.c, proc_parse_pidns_param() handles pidns=3D as shorthand
for pidns_install(), binding ctx->pid_ns and fc->user_ns to a foreign
PID namespace and its user namespace.  A caller blocked from setns() by
a namespace_use policy can still mount procfs for that foreign pidns.

In kernel/user_namespace.c, userns_set_idmap() handles NS_SET_IDMAP on
a userns nsfs fd.  When current_user_ns() =3D=3D ns->parent, a caller can
mutate that foreign child user namespace's ID mappings and setgroups
policy without triggering security_namespace_use(&ns->ns).

Both paths run in sleepable process context, so adding
security_namespace_use() checks when the target namespace differs from
the caller's current namespace would close these policy bypasses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D11

