Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 504F8606A336
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJfWq46b
Received: by kanga.kvack.org (Postfix)
	id 734CB6B05B1; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BD906B05B2; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50FEA6B05B3; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 253266B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:42:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9383DA0693
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:27 +0000 (UTC)
X-FDA: 85510799934.26.EF619EA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id EA25D40005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:25 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJfWq46b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496146;
	b=NG7PVw4DrLwINqk0q45cnTitjdWfFHhRgxsgOQc5U6T5ZdWq9f/+aS1LE1PDpWtggLCJ+r
	fyDyoVG5n3toKIobjQ2B6ptXhMWz/N9af1oDqmPNIzk9zEI12dgKUj5Yj31lHijnFFX8bh
	gne6JuIxTJ/SQuR0yAJSX6c22hOnrA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496146;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9gSTPhKP40svrhmcz/1h9F1nxuJb0w2s/rSclLp0Vms=;
	b=rR6FWPHyGmYGv7zXaB3JyRh2w0eLxux48j4QujkR3vhGAm7xyfXkHGpnQskY26wOrwYIhL
	6tQe5i4KumukuBX7CzG6l74gkDOS0Jq3WT24pCukU3TXVgW0bwXE6257U5Qx/rWC71ctGW
	rrg3rFCA1RxbMwyJpjPzfE8fei+cBIw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NJfWq46b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E531611E6;
	Sat,  5 Dec 2026 18:42:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D39A1F0092B;
	Sat,  5 Dec 2026 18:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496145;
	bh=9gSTPhKP40svrhmcz/1h9F1nxuJb0w2s/rSclLp0Vms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJfWq46bY/LA8HDMvp57p1NHc0YEMqfDspiC2GRAg/Bvb36qMXI/3xswVGLzDnIli
	 sBuf1ghxsH2YjFls/ld4+4pVAzU5bKSI7ksJbXJBpYaFYNxG5tQhY8quBRpN/4frRi
	 ffWIJilPDLrMUl06cjCynyIH6FS03MdNB4Bx0nTjBQcuEJ6s9ZR6ygZzj7nrfHkHEz
	 2k1j6aCbdyvGNwZYYkcIC0kx0XnvZZ42HwBXspVBngSNMh/yH5gCLYGvXwtgbtE29t
	 Omj8UV/oYbzTYf0zz1RpHGALLZhFRAHt3lYJtzorXpFhGBBsj/iC4+G4lssQBqQeOR
	 ggHh6GR+crjng==
Message-ID: <sashiko-outbox-251806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/12] selftests/cgroup: test cgroup.kill in and
 below a threaded cgroup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261204184041.1489976-10-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-10-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:42:24 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oe9uiqape7jj88pr4mo9mmi63hfggjto
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA25D40005
X-HE-Tag: 1796496145-222216
X-HE-Meta: U2FsdGVkX19J7pj13QClC57g0T+jiVPA/uaR9xeSBQzFbZtRmxRjnOKZ627/JFr91goXt6fW5pr4LQla9zd33y/nJCuGMezj0p4wf5ENLX8Y8WiBoIDW2/lHbIZZzdIdj3DOdxTxfKbVdVSmbOjrI+5AVAbT245JKMyd/fvzi6lrZo1ibh6KnLm+l/d68+Fz5nL0dwaibSbBdX4MPg3WDjeZC3r4O0Aj+fAwao0roSrrw3UKgzoRLklYhug5PUXvGM9+AjTcGKOK/Lw8rNCyrk/OrTn7MCIpEW6jNdt1MNquoyerllH33N64b3KvH4hu/ZYH3nwSOET3kCl41GU4te+gFdJXMTNotDgqUQws58/vwrcz7FtfvRSh7Me6VepUX1ZuKecewS0FKAvtYOho7uH/6U4G0qoBbLdPsyc4R6hBQNeExPI2/hiCoHqdmcRbwF7pXAEdEW4imp0n3VyG1mo96VZcRgdv6E/ayHnoGwG9hkR3gd/MjARRNIsSMQgK7jELNXnzNJyYyRQ40hdK57tlA3b+nJzQDLmHm1nD9oEQnrqZCXMKWhJEdcn10E7V/e9m0AbW6mRvXfXoSVfnpGCHIRl9WvzQfh0mIf+Lg8qXBurUsToxnZ4D3XSMJW4mVhuslB3lAUjXnfnDJ+sgRRIsNDcGfhwsbs9nfiTFR0hWZDXkVf5jWxt3bsloCZSeqDqudwJPAppTSkej5cg6YkAIILRhew4QQz0/PyDyMM5DpegsFRMbmtP2WfyhHhHKnEB6FXzX5mj2b0zp5OPPjD9ohNbtBsm33kJSbFlMLPKcxtx6UzabojEM0ITKvHMZMbYZqAcUzYguunGZXZ9U9q1o6IungcDVr7CYJ7H2hf0oxOvpw0DDifFP/7c8QhhIdcvXFMaiEF1TxF5cYewnBK0Jk7pMUNq3glwklTsBALeOxKj7e/IJQik3ByaG6FV7bt7qWERlxOo11wAlwQK
 Fy5v+YWc
 hvu22Kw4Pei1CCIheojULg4Gq4b4pV+n+mscMakvaUQP4zYCoQr7+QQQp23qeU7ghl3u0v678gz8PyodjaPusFrfQCoP1oFcu1VWNIBOxfFbiSoFgapPLGyHixWIGR5QIW8IXyvC5Uz9MRhEyzJQWIcXqKS9HbEg1AnFOAsUZdOPUqQFOpoZCWlimItQLIF3toqjtYInBAp0iydBVsD66E7/deOqnEqwDE3FVGAgNccf40c7FmuHtIULB9Rrhm9moq6i21NjBDImyqE+tOmdHQjD84Yl3hw/Y49J4TNIMzd9fAuPrPT7GMxlKSmOZ7gP/zPt41eFoEAfOFHVo6usWudsj65JCp0l2mMn8VX8E5hNfElbSCUeZRcs8K9paoV8SwRzUhxIz9/UGe7CItlBDxa964//iPKZ3J6gdgJAD0huS37CjFx7EusDyuiG2TR2dvdl+VaxmSU4hEEx3Od9NbL5X7PsYWZXP4vaLSmBrX7ckr7POE9m04QB7XODiUzvntnsrIO/4FkIL8vn3vNvrNA6offhVx90UTnLTw6KigLNqLARoH0vXVQDXSuzWtT3YzuGpL4lbVjU2MSsGk7NMwAu9v5bHW8TGQYw49pDdnlsxlyfW2fwiCFqou76KkcodnFj+Fz9h/T35XEkvB1duCxOlNyJSaT7RnK2/MMVtR92wZSZSF0UiWSRq4kmKaD2Qk9LbHEmJSR+GZ6MUmsF97cPWslBhOvX7zEYbooi/CaUqUUFJoe0jv9FcGQ3VICleoD+8J2eCUUbbiyKgTP8wriUXEHxTtw56wbrP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/cgroup: race after cg_run_nowait() in
  test_cgkill_below_threaded()
- [Low] selftests/cgroup: test_cgkill_below_threaded() assumes mixable
  root cgroup
--

commit b98e574a8f900b60b1c3717304d803d6c6ea5814
Author: Shakeel Butt <shakeel.butt@linux.dev>

selftests/cgroup: test cgroup.kill in and below a threaded cgroup

This commit adds two tests to test_kill.c verifying that writing cgroup.kill
fails with EOPNOTSUPP and kills nothing both in a threaded cgroup and in an
invalid domain below a threaded cgroup.

> diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/s=
elftests/cgroup/test_kill.c
> index 756bc7193d4b3..e8db5b3356a49 100644
> --- a/tools/testing/selftests/cgroup/test_kill.c
> +++ b/tools/testing/selftests/cgroup/test_kill.c
> @@ -471,6 +471,131 @@ static int test_cgkill_exited_leader_migrated(const=
 char *root)

[ ... ]

> +static int test_cgkill_below_threaded(const char *root)
> +{
> +	char *a =3D NULL, *b =3D NULL, *c =3D NULL;
> +	int ret =3D KSFT_FAIL;
> +	pid_t pid =3D -ESRCH;
> +
> +	a =3D cg_name(root, "cg_test_kill_below_threaded");
> +	b =3D cg_name(root, "cg_test_kill_below_threaded/b");
> +	c =3D cg_name(root, "cg_test_kill_below_threaded/b/c");
> +	if (!a || !b || !c)
> +		goto cleanup;
> +
> +	if (cg_create(a) || cg_create(b) || cg_create(c))
> +		goto cleanup;
> +
> +	if (cg_write(c, "cgroup.type", "threaded") ||
> +	    cg_write(a, "cgroup.type", "threaded"))
> +		goto cleanup;

[Severity: Low]
Will turning a threaded fail when test_kill runs inside a cgroup namespace?

In a cgroup namespace, the cgroup2 mount root has a non-NULL parent, so
cgroup_is_mixable() is false.  When root has a populated domain child or a
domain controller in cgroup.subtree_control, cgroup_enable_threaded() rejec=
ts
a/cgroup.type with -EOPNOTSUPP.

Creating an intermediate parent domain cgroup under root (parent/a/b/c) and
spawning pid in parent, as test_cgkill_threaded() does, avoids relying on a
mixable root.

> +
> +	pid =3D cg_run_nowait(root, child_fn, NULL);
> +	if (pid < 0)
> +		goto cleanup;
> +
> +	if (cg_write_numeric(c, "cgroup.threads", pid))
> +		goto cleanup;

[Severity: Low]
Can cg_write_numeric(c, "cgroup.threads", pid) race with cg_run_nowait()?

When cg_run_nowait() falls back from clone3(CLONE_INTO_CGROUP) to fork(), t=
he
parent returns before the child writes its PID to root/cgroup.procs:

Parent                            Child (fork fallback)
cg_run_nowait(root, ...)
  fork()
cg_write_numeric(c, ...)
                                  cg_write(root, "cgroup.procs", ...)
                                    <-- moves child back out of c
cg_write(b, "cgroup.kill", "1")

If test_kill runs in root, the child's delayed write moves it back out of c
before b/cgroup.kill is tested, leaving c empty so a broken cgroup.kill cou=
ld
pass silently.  If test_kill runs in a non-root cgroup, the child is still =
in
that cgroup and cgroup_attach_permissions() fails setup with -EOPNOTSUPP.

Spawning in a dedicated parent cgroup and waiting with
cg_wait_for_proc_count(parent, 1), as test_cgkill_threaded() does, closes t=
he
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184041.1489=
976-1-shakeel.butt@linux.dev?part=3D9

