Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 036A1606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwFkbICQ
Received: by kanga.kvack.org (Postfix)
	id 18AD36B00EF; Mon,  7 Dec 2026 02:44:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 114CE6B05B0; Mon,  7 Dec 2026 02:44:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF7276B05B1; Mon,  7 Dec 2026 02:44:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 852C96B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:44:20 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 174D3808F1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:44:20 +0000 (UTC)
X-FDA: 85516399080.16.4F736A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6AB9F40004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:44:18 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwFkbICQ;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796629458;
	b=E0yjjT9o63ZDNrnnBhs+sP6To/6ihEwHEiPOpRrjIRJZ3J9+a54m6r7/gZ3YZNRzIB8408
	KBpfGjICvuM6/kHMmaOru86v5BjwBK6H8Jg6S/+IUEqrpBkrBi1KWyMNF09q1Zp/pIFcQ8
	06z/nlNwH3vuBwwKw/hL4RY6HM9v2mA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796629458;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JYbesI1ovp7i3zgi2VE7iwjUViwALtUpbYmRSX4gObY=;
	b=dXC5q7p2JRBtsQHTssZeehEe9TWS8zZXKlzkWk9ZXKAT+SakN5GBoXuRDEzzW/ggSmsjof
	1bfsRitLUcLPo22aVRN0ZPA/E89nOwB1QUVudKXT2y/IgvDzfh9LU8uPrmzk6PYDxbBEIN
	gNsz5c7fz5wdwa9J6P1VRUn5RVYi5Sg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MwFkbICQ;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6CFE540AD5;
	Mon,  7 Dec 2026 07:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C901F00A12;
	Mon,  7 Dec 2026 07:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629457;
	bh=JYbesI1ovp7i3zgi2VE7iwjUViwALtUpbYmRSX4gObY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MwFkbICQdYnmTW5qzd836G8yKE5j+y5t0vPQvdN8nj0OAZdeF7PD2lEoyObOiQlRN
	 fFlwjMNYZLu5LUb6fXuqniVAnUHQf0JOPP/U0toSugAq48x+mlKBhejmxahGV1FP9b
	 KtyV5V5bStnEJh1q7ZCqlzMrHq895/Dw6SivOxcK5wNRSNsOF1byziKxoG3PKEpkXA
	 WPiJr+th7b53dJiRdjsj4Lv9d51Ovtxn7DF4204Sw30uCthVo6RZpXFMLN/XANjWmv
	 EWVSGVA1KK8TWqWggSv4GokVDl8B5p22jRk2otXJBxR796y72XVTvPaq6Fy2zVj2Zm
	 IWACNKLmSFb1w==
Message-ID: <sashiko-outbox-253502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 11/29] security: Add namespace_use hook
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
In-Reply-To: <20261207044042.3902629-12-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-12-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:44:14 +0000
X-Stat-Signature: ynm7aqifk4tnqyt7w1abfb5qban1e768
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6AB9F40004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796629458-831551
X-HE-Meta: U2FsdGVkX1/gWEKnc8+NImysQ6iJHt+Ehqwo/pYnert6rmuHzihZZ9/vPECXVWMpf7F/yd37EhYyaJ+sGi+LGZ9ek2T1ebRlwb7/+mRnbQlpcLzrMayRWudFePBw5I+px4ifMRf/0Cogq62x5mmKGESeYTVVRAS9GXOUim837Fn54ZXn9swi5E+b67KqcJSeurXKzRRJ0MbJqniml+Dc4UgXXlI8WSOPJ0Y8zI7ZU8kTA+Ji02dJZz+SO0LpILsn+2tic5dCso8gbwuRtCvNc+Su5HaXH/Nkqm1Xl1rQBfPC2yaz76jR/pKf1QF0C3kPja6MgBGgfW0evO51REgDRUzFo0KPIbGNRtBPKiWn+nyIXUbTaMM7ZA2EOhQiEIME833nBqrpK2UWbjNHPhGTgcGODGYKU1xemBtFNYN234HCz/WGkP0zEoSI2xNeqO1wgOm5ObyL0LM+kEnac2qSHdQRZwvvuVJl8gIzBqy2zmNOcgjDJxNxjKXVCjqchlaXrvyOjIys0i33zwZzKhAQNJjc5QE6VeZ5BlnR4s4uVlF7y+nQOZlrnG2oyafRrH1sI1q5XEm/zWX39k66tydmvOqAjbaC4QUk/UoVR8KinCX5za6/NEORhTFQyJ1AzLgfaOPJ+JN7YZDkYTDreojWaJh3q6pidaZtLRNPR6dI4eDiSgmBJNCDV17XZbFvB+8pPOWTBCUo/hB7+5ABPOh/qbNxYyKHwbfEn29MFCbg8ZBauDz7Ial/MpxDidztzgLWQhdLCc9zNlBUCxSehai5DMOBNtiRJ2pM0HIOvdm2MrxlkrdY+aPehA/Iy5S1K0sQv46gqVJZPZO20TSw0Beoqj+7aZrPgi2oPihJbzRGtKOizYjha86oSKqkd1TL+wKuCctZXth70PTATZkMkSuaRa12d1JcKHzhzJ0NiGenLGr/TQDj7AG7ochNztl28cCQ4+kfwwLmInvWdfy8Xj3
 VwN6kQSF
 YSPDgNnJdt3HBiIem0TUr3EedakzPKXTlMcjpcBF/SAUusWxA3pLD6mTbjR/v7hYCXOCZVyG7DGQW5zGcQnheMv68Nqm/H+tkwCfP+9iLCMvfYXdt0mc9LRVAa6jD8PZ1fC3QY0cEkDJstchSOAw7eT+LAhJoVIcuBszp2Bd7pyon0MQHDqFXHt8rtlwLd3XC2xV80lImwL+iRnO8qWjAKvgu4ljcqrrILsF0HROGMFgAM5MIOEUFUm3AoTRGHciLMolezEl+poGL8RZocvaxFyDoBZepk7R2b/X/w8vrAuPnAlT2kAEeHQldI5vqUD7uIfIWi3R9YGofiVv5VQQO0tm6LXelS9ssnC1DQIhVHb8+0KjX+TwJoWLV7zmAdyajJm2RlUn62yCaR67jVhmO7uWWu5wHe4OMXzOQgkvpbNr2iisTKHdnNN53UD/QWVonARbwRsI1nCpyKwRKCk6beOHDiL9WkNbKQ2x+JIcCufreeHhLk8LlLhqE7rNTCbdB0mYG0lA1j0gYK8QHwz4XsOk95jN3+3S3Z+xH9Z3NGNiSCRpyH25GtUvGce50X9R0XYMot1QvJ1sDnzMbXzbdZfBBigTwiz6HjMsk6fH3p6Q7aisfK+KGnH0dZO9j3UQq3NT6Ibi8rD4D6h4fBstwpmDRmEk9GT4xOnmiad5h9WtUpZQUrVESwOyGW0R47Im3vxMiJg109+XgJjf5a8zeD7SVYeAgIZOhPCF9eAQRwMGgjTaUUrM79rAjoUJ87Twgk5/ysxWMnnpkJnkgsQAlCRVdTdNuWmoXXNpPNi58IfjhizJuf/1VLPf8f5FuwinBPtTespGbWwVuxa3XaINeXL+iNk8PtdP3GWLKN8vlb0nh861O1jeLdmEAp29irrHawaQeqzWniHu2ZV0FPYJG9SUIGU0qBnwOAgHEmC+mpereiIot2TlhExFzBQ==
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
- [Medium] security: move_mount_mntns() bypasses new
  security_namespace_use() hook
--

commit 5d1cea08fcc17ad2afc9b1bfa3308e8e5a8f4bf1
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Add namespace_use hook

This commit introduces the namespace_use LSM hook taking only struct
ns_common, calls it from security_namespace_install(), and marks it
sleepable for BPF LSM programs.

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
Should move_mount_mntns() also call security_namespace_use()?

In fs/namespace.c, move_mount_mntns() checks CAP_SYS_ADMIN in
target_mnt_ns->user_ns, then resolves paths under the foreign mount namespa=
ce
and calls vfs_move_mount() without invoking security_namespace_use(ns).

security_move_mount() does not cover this: it runs only after path lookup in
target_mnt_ns, does not trigger bpf_lsm_namespace_use, and Landlock's
hook_move_mount() returns 0 when no filesystem access rights are handled.

As a result, a process restricted by a BPF LSM namespace_use policy or a
Landlock ruleset denying CLONE_NEWNS can still mutate a foreign mount
namespace via move_mount(MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE).

Calling security_namespace_use(ns) in move_mount_mntns() after the
CAP_SYS_ADMIN check would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D11

