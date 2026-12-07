Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CCE6606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhDqWIvs
Received: by kanga.kvack.org (Postfix)
	id 6369E6B05BB; Mon,  7 Dec 2026 00:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60E386B05BD; Mon,  7 Dec 2026 00:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524AA6B05BE; Mon,  7 Dec 2026 00:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F0C0C6B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:18:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6560B1407ED
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:13 +0000 (UTC)
X-FDA: 85516030866.17.8FBD1FF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id CAB9010000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=GhDqWIvs;
	spf=pass (imf05.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620692;
	b=u0KuSb11wUKniKl6Mt7BSwlj2O2AmhGcycIPiknEwSsOddmKiYmwDlkNK/cb9wCNDyjAzG
	jRwfc4nx/KWiOm3yjbnv3AJfDkAq0vDJuwADNorJqmBI+pKC6VoukJc6RBp5zl6NWGzPtV
	YNzYNxoqppN3H7j3pbDZCyM6YDihOSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uEVfAcrIiWSDzFxGKaOUd6OaCy+SoW0Y/AD+F3z/pdA=;
	b=e31cp3JvP+ZyuPkcXydlv9vtqx1MeAMaWXNhypatslOd90H2sG9aDP0bCt5Fh1C+WEf201
	6kh3aonc8o/CGZiIMZpFaYcv2oFB91iZuF+qMov9IaFMcsM9Cl4VphS6JYqMbDmKt3xLBb
	4OqzqaLzw7WXdAZjkbZJNq20W70Ccno=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=GhDqWIvs;
	spf=pass (imf05.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EEC4A439D8;
	Mon,  7 Dec 2026 05:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F6B1F0093B;
	Mon,  7 Dec 2026 05:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620690;
	bh=uEVfAcrIiWSDzFxGKaOUd6OaCy+SoW0Y/AD+F3z/pdA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GhDqWIvsOM6c8ukxqW/eVEFbm/nAfLx2SdVn8NTYmi9MXHVxTYSYHJddQYgu9MAzE
	 YITA88AirFrOUoKQmGqcuFVTaxC2Oh30BWfLNWuNQKzs4imZPh7vB0phveWhid5S7/
	 pgFMLfAxiupcUmVFpstiAEWX22HwkP/rpCkAvDJWX/khkMBBDauzglyHX2wlDqRVUh
	 LdXxo4Ip+hxvDK8V54t/zNX00VDKnzEU7NlU0/SbVDirPSfcuOl2II9rBRCHFPhrU2
	 SJQMeg7Fm5HTYFvB4hPz+ArcxMYJbfZKEKswjop/1CqLcjCTNanj35yoYiy15vWTEb
	 q5xggTD4vPKTQ==
Content-Type: multipart/mixed; boundary="===============5323952123942527360=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <d0a936c095bfae61335f8c33b97f1f704e981f31b5a7942cab21da8e1f6857aa@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>
References: <20261207044042.3902629-29-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the userspace API manual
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
Date: Mon,  7 Dec 2026 05:18:04 +0000 (UTC)
X-Stat-Signature: 3tz7oyni86f6qatozz4ou4rqw5yjc5jd
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CAB9010000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796620691-377199
X-HE-Meta: U2FsdGVkX187+o4rthb8wxB2uRYm1ohM+IIRQWNfTJDacEo07OVSAVno0Nx1m3DPi9909ILYaZD1aQuAusnq8xaLsqDwsHeYGii+sSWeUHmGJiypeqv15q5fz+m8rpb3ZMcESViW+0+HU286EZwNcIWM57A+k94HVlF1SgYqfN9VrunW3peTBqGoUkLbEWhcHUQ637Hc4Uj3DJ3FeP4nYQslqcMJkrE3+s7XtF2WEtY/U3xYIQryOBSWgzdlIIBA1cAOJbDJahTZ6Arxi3XhPIiGG23Dz0rHNQNdOj18JwEmGhoKLGjQkC5aygp6mdmG3EipL6nDhfOFuliEaVN+fNlXTHHzg2FQclB2aB9JCaaPv5O49o+WidYxTvdWM7D0z06IJFH3+Iin8gUZPEDMNVo5Guyg9c9wQEgydGj86dZrLNe6LlE+Tk4iXCHN/rK8dwUbQnqRBabiIjTRNlUdg47mB1WlUCsfrq8+r/tkKzI9DICmXoP0mVhWrWZtdwGbMIx2a+BoInD9QlgYgOT+eXwi9Bwg9Q5DfJHW7Uljhj8bIcp7l25z+htzEFT+9xTAP61cb+ItpSgvVwwJwUq3gAaDf5r5tFWO44406HbU6ihlwCwQdVS/aynwkgbR+ZZGXbyKb+0LlKFv0uZAA8fF4KGiPlstjPMzcvTM3uLNZoMewLRbnM6nMmKEbvK17fELa/WvZRpK7LD9TmhpXPwnE0mSPDdCWhcfe1J1sFahbqqvKW1vyXO0HGXQJSJA6MIQyHIXIvbUHyvE+EPXaNULZUJoNlsBwW9S0GPN2U9hoztA2ZQqjeWd5KvaFe6uP5wDIb2DgcGG4lhbp3SO3/4zfhHVxlWGM2FATV7JoLo0qK6+aako3rvsx3naDizitVlKC1nDtcuKl/BGn8rB8TWBsaQLJMkjenH2QkhEdDJcuLqMvapka+70Xyq1aIDQxxVD+yUpH0rMmlLtq2gdu+6
 XJR4sctv
 85TUtLusC/G7qz56rfskhAZaVK7mI5mYyjTGROVPzsLKyjt3h67fvkN/k5qK6JRYibASlMElhGZSP7t0srBqqycUN5mjgs7vON9nHKeXPc2LnyEQWH3j8cw8n3wfJ9jLPDA0CwNcMb29UZkiqi5fvlvhi44zHqSvEoyxxuvcprM0KJTIwi7XLekV6AHTK7uRVEsQDOPBfenlXI05pZfwAX6aKznJx5f2P7dYr37T3FTUJvm0h8m3fWJaL0iM8hfwDZ16fBjEgmVFrAKwWF91QmFrjzPGZB3PbycpPpmlkFCjGtoMqZ+0BCXWIQ1ULj0PR671cBV2LvePr8b24lSyknE4x9Yk1Z3Kr22pdA873+hmULVLDWruex089VYmiy3Kbw2hRABY2/zMzdocQBJWhLURvnGDR1KtGojv8cEihfurLkiO6tURfzdJc4usjOOkxoPdrz4RXItfGtFLK5UEQEp89nciWtUQJKMj/9JGHI64BfT+pszQ70pus58Jfv4bbXZ1BeDFM4aRrCb+1oRfRDla2B9YDuvcqEBl1lTwrdye/MkB2dUIuV+S/BdfCmJHdUV0zrp+CCf2B79F/Ehxb+Fkwtgsf0NMXMD+ooZ8uoTqR/qpnsC2qo7wlh79TJW0ETTnbL6LeQQ6J0Fb2Hed9MDFrt2NZ7tPWVKBj+fwUZK21kz735qkZVn4/jks0/U+WUvH0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5323952123942527360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> docs: Include runfd kernel-doc in the userspace API manual

TL;DR: Documentation nit: the runfd page's devpts note, "Never reserves ptys
for the host", reads as the opposite of the actual behaviour, where run-bound
devpts cannot use the host-reserved ptys.

> diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
> new file mode 100644
> --- /dev/null
> +++ b/Documentation/userspace-api/runfd.rst

[ ... ]

> +==========  ==========================================================
> +Filesystem  Notes
> +==========  ==========================================================
> +tmpfs
> +ramfs
> +devpts      Never reserves ptys for the host. ``ptmx`` is owned by root
> +            of the run, if mapped. ``uid=`` and ``gid=`` must be mapped
> +            in the run.

Is "Never reserves ptys for the host" the intended meaning?

devpts_init_fs_context() never sets mount_opts.reserve for a run-bound
instance:

    if (fc->purpose == FS_CONTEXT_FOR_MOUNT &&
        !fc->run_bound &&
        fc->user_ns == &init_user_ns &&
        current->nsproxy->mnt_ns == init_task.nsproxy->mnt_ns)
            fsi->mount_opts.reserve = true;

and devpts_new_index() then limits such an instance to
pty_limit - pty_reserve:

    if (atomic_inc_return(&pty_count) >= (pty_limit -
                      (fsi->mount_opts.reserve ? 0 : pty_reserve)))
            goto out;

So a run-bound devpts always leaves kernel.pty.reserve ptys available to
instances mounted from the initial mount namespace.  Read literally, the
note says the run's devpts does not keep any ptys reserved for the host.

Would wording such as "Cannot use the ptys reserved for the host
(kernel.pty.reserve)" describe the behaviour more accurately?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============5323952123942527360==--

