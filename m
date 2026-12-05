Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CACCA606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+Aru+Jn
Received: by kanga.kvack.org (Postfix)
	id ED8616B05B9; Fri,  4 Dec 2026 23:01:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB1276B05BA; Fri,  4 Dec 2026 23:01:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DED956B05BC; Fri,  4 Dec 2026 23:01:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BDF0D6B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:01:59 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 52A7B1602AD
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:59 +0000 (UTC)
X-FDA: 85508581158.20.3EE15D4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id B8AD14000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=V+Aru+Jn;
	spf=pass (imf01.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443317;
	b=exkmVxdwShEOr/ubhrQqErw4YO617P2GerS0YGMsSFNilHA1u+5mekMVx5L1IyXX6NHXl9
	ZV081zvW4YkUN77jP6rl/COztBW45hCyQcx9EA92XyMtBLeWE5vSJO4HTllYd0fy+zqEnI
	RieHZBIxtltUrh4Xg2PkRPCMVyw34Y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O8xqiF0VVg9uPj3R3wzS/odqshjuGRt3yACyn4BvwHk=;
	b=qHyNL9NXfLv42YRYSFvQmd8M8t+orQj2hLF4xh+bPiEF7SafhD3DE+wo1uhKW86SwbbAhu
	r/6y/GPl/MBVe98/ZJIkAX2BtI1kYTO2A06x6wxKCsUqXNkZiW9zf0cfLArJMqyRyAdpBy
	RXiEyml5BOHPaVjWj+9LTOOdycErde0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=V+Aru+Jn;
	spf=pass (imf01.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A8F1601FE;
	Sat,  5 Dec 2026 04:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4DA1F00936;
	Sat,  5 Dec 2026 04:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443317;
	bh=O8xqiF0VVg9uPj3R3wzS/odqshjuGRt3yACyn4BvwHk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=V+Aru+Jnk8/AFKtCnGR+t7wcfwXehtHpwDCNBRLbA74HIOaw3sAyL+gJZkD5E56LS
	 wXo9MuziwRtQq447vBew9FLyc98ZUBFUu7uZfRnRiTiWnpjdroPy+wYq2UzLYxi2gW
	 TavlHhJFmSrQrLsYpw81MYh3uGkOpX2E+5i0Gb4IGoCMfxgKl7UdkBaV/+nZxxjqx+
	 /0Ov4cLr6bd2yXLh6egjZp4Kj19Md5IdjGUhfthBo5b5hHRJK+tbMZhHM9GZl64co0
	 UzbueQfoA9Nzmx7ZzlDZmMSC/Y5VSF0D5BGoQdWmaMB3ZiVCJR9GUbcFVKgIgmpscC
	 4YGG3zs+u6Kew==
Content-Type: multipart/mixed; boundary="===============6076196915035973662=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e41db4e20e7faee15715275f234dbc0e46444f0531af4cf63f0e56ff1633d68e@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-24-jarkko@kernel.org>
References: <20261205032633.1702772-24-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 23/28] landlock: Enforce namespace use restrictions on run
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
Date: Sat,  5 Dec 2026 04:01:50 +0000 (UTC)
X-Stat-Signature: wupy7beepq7xx51gnri33ph64awc5qny
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B8AD14000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796443317-30577
X-HE-Meta: U2FsdGVkX1+yWD08r4GZh/gh4PEmPiT+MJlzmL54nZRPJm1b0eLLPsQsSj0etX3iXRKCXFayvsWX9A+hHRalNQ7eniUsb2HY4H/1pWVoCRtMHlskYA06lEWlJdXYLFYk99+jRtSo36+nTym0E8ojamuEqAgqBCkkx7eQsXZDMJyGPounL3aCKS1Os3//x1b7FAd4E0IbaFN9Ee2QUSONFz6hv7nIea95cyLJONjitEZ0cKcGeq7X24+354FPgBbxLOJIK/Q8gQkrMZM1gMjOjTQyC6XapRY8AJ0HcC+IWY+0hIu7VzplSQBQ8bSYyfG+tcP89n61ML32+xrI5xovPOATbgah5c2mGenXW86Gi+w8UIfQ4WceARuPduKZa10dIxuDJMwYwAAhYGETdz+ih+ysPUATWPX7C2NpdS8l3XgfN88rE5CUEnOOgo7+3GbmZx8E+F5C58hxuuwZaXgjRyuo3mBmUnJwbreAz2c0pZYrVu9ooAX5pH1Mm1P0ZBKaCGz/S1bBI1WJ6hOOtI+XhxPCJDQGXqJ62vgJfWTZjgc93H4oP667MOv8G9spPJEK7Z2hWks5l4Rpg9Ob/uQQ7pv9Zao6xorp9ppk7MO+cl77nNlWemja9WSggh2CmXJUtnTuyW0Up0YolqsVn6nbbZAwi700udfWP/8CU1hylemxoaNTOZ4waEWK/hE7vVVS+hroxBr5Ra7IRspx6zFqVqY1wPy9IQazc9NmYLoi/tL/0eUt54aOwTJpeavR5OWO/yB1aiO0CFjLCZz2YPNb1r7VZ67GJz0yHejDi63645pBfNL0/ddiAzuM8AeGZU7s0Vd8yAltNPu/OxLiFKG6jy9RHpOCIgvFWhZniTi5jrzC9pN01nAHuUK4xgOmD8Z6a444bwRzqMYXMIg3s7lSxebsssHmKf/7wOjPeAeA5oT9wywZmrQORv0gU+Om32QyZjEdGcgVhGkVjTjPtph
 Tq/lDVp1
 t+VAZJWlU3E66x8aWUr3WKyKoVrBAbH8YwydcYYIIQusCHDNXWpnopxFpRNNcw/60dYkUPuxpAGQyJB72jOHCmvvLTcnGpaKLTDFqM/3r4DmpPIIVkVaK1tKDBVO68AISogfLi8/NfS2LCluvWDPGnjoHP21jeZJsiu9XJg39rWzswsTV1rm6YE+CipFMbvP0DZsdnSDYV4wMGjP3F5iKFmDmps/6l6KeOjNe0Tp8xBdcTXSJBb06oIEjxxL4ZdRSpbS/OjPjf3bQWlMO0Nvhl8BYFsKBy2vLIwE0BvsOUoQdiFEzaU3UH9+dFYoZNHD42UbksV9Gg3Xv1CorHjbLG6BX3kYkWEJ/mC8K8saoRP4B1Lbmz/JdOg84sHvACYTmBhtMLt9HOjH1ndNl9gn5xDBcI1mcaLivABAIq7hH5QITVHpwSJS/9FAFLVhROyidtRlwrCYppOyCTVIpHhGATEpbIueqRjOIecIn7Y/R8XsoCr1qLrEBGrJVP/zudllUT6xAC+aWBMV/nCgqFS31t9IzejZ7Y/NIpynszgr1qgdbkUwCX4R3XGHsH2k+Me1U8ZQ4og0cAVEPk3T4PT/zSE4kw8qBZpke3LA2grOH/dNQCJhPayjWa0FIioqCOuPtwe13Gok6aqoEaDF+QZdsgCFCc7UxYXraxVd3RjfH8973mF1t4/vdYsfjqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6076196915035973662==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> landlock: Enforce namespace use restrictions on run

TL;DR: Nit only: a comment in landlock ns.c refers to a run(2) syscall, but
the series defines runfd(); it probably should say runfd(2).

> diff --git a/security/landlock/ns.c b/security/landlock/ns.c
> --- a/security/landlock/ns.c
> +++ b/security/landlock/ns.c

[ ... ]

> @@ -93,10 +104,10 @@ static const struct access_masks ns_permission = {
>   * @request_type: Namespace operation reported on denial.
>   *
>   * Shared check for namespace_init (creation via clone(2), unshare(2),
> - * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
> - * when the namespace type is not in the domain's allowed set.  At allocation
> - * time @ns->ns_id is already set even though the namespace is not reachable
> - * from user space yet.
> + * open_tree(2), fsmount(2), or run(2)), namespace_install (use via
> + * setns(2)), and runfd_share / runfd_clone: denies when the namespace
> + * type is not in the domain's allowed set.  At allocation time @ns->ns_id is
> + * already set even though the namespace is not reachable from user space yet.
>   *
>   * Return: 0 if allowed, -EPERM if denied.
>   */

This isn't a bug, but there is no run(2) system call in this series.  The
syscall is runfd():

kernel/runfd.c:
    SYSCALL_DEFINE1(runfd, unsigned int, flags)

Should the comment say runfd(2) instead of run(2)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============6076196915035973662==--

