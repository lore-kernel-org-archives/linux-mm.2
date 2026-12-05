Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F03BF606A6A0
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rw/aDh2k
Received: by kanga.kvack.org (Postfix)
	id 05B756B05C9; Fri,  4 Dec 2026 23:02:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00B7E6B05CA; Fri,  4 Dec 2026 23:02:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E63B66B05CB; Fri,  4 Dec 2026 23:02:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 646576B05C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:55 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9C53CA020C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:48 +0000 (UTC)
X-FDA: 85508583216.05.8F25B6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1AD6A180011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:46 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="Rw/aDh2k";
	spf=pass (imf24.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443367;
	b=5JlfBckorEvN8oHhlKj43NbiJNvJnbUBr1HrLdWdcqHxN0LQljqGZlKykEpQ4KmN51N4N7
	Jrpk4p+O4SphVPwZeZ5c7f6NVIvAUwbwyE/aZmUZYPCnZkviXZZGE1KtedLK1u5wndd67u
	yHJw6NbqcSxsRk1/kg2RGYO7ubGQ9Is=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZRJUbPbXIjQ4mqckU9XnnauO1JFEoBDC2+T45v92OU0=;
	b=vhw+moqxIDYLcqoV8xOZ7LtA2CvKj4yzaL3Vf8RzO/943vzuWWoTRZV8M5w7aJfg04INZq
	zIfkAfc32EHP4H98RDCpnqtQKp1vEkwGtcu+4DufFU/jlP/P/bYT6pOCcN4tp2AhsRwclx
	9t5Km0Ee8E6bi4UPUyW1ENvgOe4+jTI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="Rw/aDh2k";
	spf=pass (imf24.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9D0F615E7;
	Sat,  5 Dec 2026 04:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E0B1F00A14;
	Sat,  5 Dec 2026 04:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443366;
	bh=ZRJUbPbXIjQ4mqckU9XnnauO1JFEoBDC2+T45v92OU0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Rw/aDh2kAxM6psv7HFs2yURNDHIKJ9sCDWJfLPRKf30sfcxgJzT73cA1jnvcXwyny
	 BNEnFTzubZo5R1Udyn2IKsT/QAYz4AOgTT4gqjl3AjPpBOFY9vX80zjTShJQRNdokr
	 kszIKWoiCmL+MSEuXAdvnq5iRiUgsjIeQq4h/t5zM8k3z4u9Tk7YJM0+4/VKcUXgiH
	 W+RSKdsNJsEh3fMbOhNfyvFU1inyKOfbr2qLEcjUTy9vrx7wC49zro/EWahrYQqGuw
	 Ikp0GOcCA6BlgaCX2tNxYL97Ujmi1ZCZoN5DznAi3i79+qg9ndufN9Ucfr7bAGb8m1
	 lOnyl4Ua0CeUw==
Content-Type: multipart/mixed; boundary="===============2655639886765532700=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <8ab4f86fb3a9ddb45d72ed52c9fe2338e7ec22fb361b7ed18d0268729d7832b3@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-3-jarkko@kernel.org>
References: <20261205032633.1702772-3-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 02/28] userns: Add NS_SET_IDMAP ioctl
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
Date: Sat,  5 Dec 2026 04:02:39 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1AD6A180011
X-Stat-Signature: pnu48h1f9yempwnig3ep86rsf3p8f8dw
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443366-13394
X-HE-Meta: U2FsdGVkX1+sJ0URLjp8UjTPXoUI647/HeQVAhaJEKg4k82ZPR0P+6ZALsCA6fc0l/tdOIpxjUDm+FCPcRcTXfXu+SpGhvpPzEVYiwJDPr1Kka2/K4JfSeaznad/sc7TBfrTfSu4NNY7FiyyEuAohkd/2l7neTNWe8gBCITDY4tyspy9AMVam5Wn91JjbbNt+/mr+RM11aFm7vYUqPnOPRcyiaSYTQhOZiq6415xk3UhWkoMiZGDUoM/lT1/aVizywg5ddbxvr6RkEbHuBJAXZZrfEVu/ML5XSDQbAg0E9PjPBCU/9WQD2hXtaAYTbREP9GE+5EEkypIiI8Pvpg4188gi2ik5rzzGJ6rNTX4JtZgAQkvbW6NqNlfrz2SPfWzkOHdCE9UkDxpvor7I2H6CMV8AxHI31IWUqd9enNVU5/RGZs9awgNb924bgkiocRAkG4AqPnJ3g4wBoXbka3ApzBnzO588ocOX9eSmZnt4eGNfw4/819EzvI0GNxGpf+Lhr4RAlkMC1MoL9WeL7LV8prIfo5vRnhgeXMe17L2B9S/AgJ/BufvoWnnr+DgBzGVaUpvQqC9O1FTXDgVETu4152Izq0TvLLhyn3nn+aaygXOr4C9yDX5ij+68QQ6z7x3P+pSLR2LjY1SCN5pd4mwoqH5BINOp0KUDEDXZDc/EhvuFLfUeuCcg9CFtAU2th7mrQFypCJnLKXYQuzK/pXk74xwdTFiX6KopYTOvV1ZwqeqFleQD/NgUAJTCH26q+ENTb6knCPxfREXkLFVe7ah8szEb+d9a3wYQE/UBwOmTaTgjP3ZD4LTd/HeXh0IroZtAAXjJsG/kc1bWMnpTLOzgVxDJI/wfr7pP1OsdBC1UelOvfD59XJeikSUQZHGkNMOy1unJga32AK7L06ABh0US0O/BlIIfWuxyDy9roX3TuJYlBFPhWo0YZjdv9eoDx/pSqmGhNyqhMJNkQswKJ4
 NR82uMwz
 r07eUlgBtulu9kKQyhVNEKaZRXMneqm/8eByarvD3Qg8wvSKZU00W0sMf/8Dw+mB6cPTSuHDFvl0+pvkXedIVP8q873J2E8tU+91FVmnPl2go1JdA04ZlCRzoU3DVpuuguDtV0ubwmBlM+JXpsylVVdvzwZOoXmOnkn23cRqVDzoxKuL5xv4uynqzaBfjQvnYstadxQ0rRpZL0oxCi9Y6mHSTkEeUMMKrbRp/23ueJYgnoErisIjObmcOxAwE3r6WBMPiZ9hAgNDiqmD8ohGNV2xyZSAsOiMjQ2zDTO6WqLEgTbDucY+B4CRaBfGM81In0ubx7zEzpZsxhXV6HOQS65Fx/5xWj54lOvdSDY3FCPwag5rOfzhfSmvmAeZ50J8eAOiymuYU0wsz2QjCd1jgh5sGjXeY/rghHlKlNRngBXTXivHvebsLH7xfOHJyGQciNd+KvzOThljC3nxDlbVG9Erc10FCkqqkfMEWgG0WgSNajU23wyUucRFWFGlZbKmKUQNQhZGfHjQyvQgKt+CBA1SN/gVtQczqIaB+6HAkzjlPNhx2wyaQ/33RQZpjf28eN0BICzYuASL9WDt6fYH5n53Gvf8O7z3PTQvS2dq5TmyjdYjSX0h1VuMpctc8VJxKbZtXfx8sH1H8+vcY2IjAh/5QlK+qZncfR2weUifKzGCXCZm20f80IMH7vyKp9EoJimSRRs7sVj1ehRHbpqHOsT+pHXyaJKBxTjbfSyVQKnhd5ZI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2655639886765532700==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> userns: Add NS_SET_IDMAP ioctl

TL;DR: NS_SET_IDMAP in userns_set_idmap() runs both caller and opener
capability checks eagerly, so successful calls may log spurious audited
LSM/SELinux denials; the review suggests a noaudit check first.

> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c

[ ... ]

> +long userns_set_idmap(struct file *filp, struct user_namespace *ns,
> +		      const struct userns_idmap __user *map, size_t size)
> +{

[ ... ]

> +	if (!ns->parent)
> +		return -EPERM;
> +	if (current_user_ns() != ns && current_user_ns() != ns->parent)
> +		return -EPERM;
> +
> +	file_ok = (filp->f_cred->user_ns == ns ||
> +		   filp->f_cred->user_ns == ns->parent) &&
> +		  file_ns_capable(filp, ns, CAP_SYS_ADMIN);
> +	if (!ns_capable(ns, CAP_SYS_ADMIN) && !file_ok)
> +		return -EPERM;

Is it intended that both capability checks always run here?  file_ok is
computed eagerly through file_ns_capable(), and ns_capable() is then
evaluated as well.  Both are audited checks, so every NS_SET_IDMAP call
produces two LSM capability decisions.

In the main use case from the commit message, an unprivileged owner opens
its user namespace and passes the fd to a privileged mapping helper.  The
helper's ns_capable() check is sufficient, but the opener check still runs
and SELinux checks cap_userns { sys_admin } for the opener's domain.  If
policy denies that, an AVC denial is logged for an ioctl that then
succeeds.

The reverse case behaves the same way: a caller without the capability,
whose fd opener had it, gets an audited ns_capable() failure before
file_ok allows the ioctl.

Other code that accepts either of two capability checks uses the noaudit
variant for the first one, for example checkpoint_restore_ns_capable_noaudit()
in include/linux/capability.h and pid_table_root_permissions() in
kernel/pid.c.

Could the caller be checked first with ns_capable_noaudit(ns,
CAP_SYS_ADMIN), consulting the opener through file_ns_capable() only when
that fails?

This does not appear to be addressed later in the series; the capability
check in userns_set_idmap() is unchanged at the end of it.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============2655639886765532700==--

