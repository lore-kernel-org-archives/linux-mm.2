Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFBB9606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfuUFtt
Received: by kanga.kvack.org (Postfix)
	id 1E08E6B05BF; Fri,  4 Dec 2026 23:02:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B82E6B05C1; Fri,  4 Dec 2026 23:02:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F5666B05C2; Fri,  4 Dec 2026 23:02:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E6DC76B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:16 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3FA26802B9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:16 +0000 (UTC)
X-FDA: 85508581872.12.3BCBCAD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9BD3718000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=IIfuUFtt;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443334;
	b=Egba/mb1eOeE/PIWaEqWhaDEJDAp1BuP9pnbJkL6tYwz2hJrElMaNpBzuT5qjm21h4mOJY
	Fv9fZ2OCWGa3DczD8NgRT6oDJ+S/nYvA30rdFWmdJ/GCs+mKUBZqNkvQ8SxtAs5QjVVq+m
	w31wFqGz2VseJZj4myfr9Dyl89FdpZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FqxQxEwgwQILhDgSZPjFMBxYXD5jQqHdp4YmsPTnYfk=;
	b=mRkJaZNXxfiIsvcYTK7D89ScG8PT5HY0pH6pXzzJy91/Sw2A1Fw6JTFnOezqmMAyqUjzCx
	nYgAzHX3f+SBGxRqUzMjPp0ol1Tw29k9HXUMF4tPksY+njMEGiTjql3WXMdGOQPxANyLb3
	PVajrYk/+tWrFfuN5IZDSfagRptlrd0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=IIfuUFtt;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B58A644547;
	Sat,  5 Dec 2026 04:02:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327171F00936;
	Sat,  5 Dec 2026 04:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443333;
	bh=FqxQxEwgwQILhDgSZPjFMBxYXD5jQqHdp4YmsPTnYfk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IIfuUFttOQIF5tGbcgkkVU4DtPCrWE5lcQobcLcwIJNQlrikqNcX9X9xhgQMW7o/E
	 t7StJNlukEbgQt5J3MxPnrr7JBPQKa3uaHX3MvB0sK4JAT0dvPGmPK2NwySL+v7bD2
	 mdTp+6h0/pd/ByO6xsXm7CoQC0cSThGHEp48iHXJtqX+9SuMpTJQYpWOXgkNrTiftg
	 P2ptyDdFwdcJnhoPrilhyQPBzNHHjXIBcghHZkZYTl4gGFVC34HOOKFtblXjC75goY
	 QoT9Eql+dpphCIr5JTMmARz4+FwTGu6Ujhb0WW6DFRLdzdaCkEdvqcuthHkwvIS3Xp
	 tL62hTlclm2OQ==
Content-Type: multipart/mixed; boundary="===============4419010850197912708=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <39687f179d8806308073603f9003eabd03b0196be602d60c89b1a58ebca2d6e0@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-23-jarkko@kernel.org>
References: <20261205032633.1702772-23-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 22/28] security: Add run LSM hooks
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
Date: Sat,  5 Dec 2026 04:02:07 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9BD3718000E
X-Rspam-User:
X-Stat-Signature: efjj93qmmo4gtase8ont6rrpkgbdcc91
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443334-741425
X-HE-Meta: U2FsdGVkX19U84HtzqmdMdmFwYsJMzE9DW8zyt3Ml87hj8QSSN199j5yl/+nKpbVbqEgSfwDwNGk3rqiY2LalNmz3fOsUlbsBffIy8r2IVVAmcWwxr7qMquZVM4pI5GYGuaAUdlvpnPpA63agbD93S8cBfOVzuo1IFaeDd9Y9uzDY62pwHM6bPDGGdyjaDQSAjkYcCuX81eVv8FuXeYiahZwBiFmjd31litTxA6RPRQ6rNyo0FsrsR7iIGPaxRThk+QsJIBVA3d8Cq3xp1zU5PyvfKtkl6SDUwujNvrqXNCEhYsHDqTcIpoTHqp/hqA+Zx8TECzpvBfAKN2Rhl1fnlE/yI7yAQ2iG0z1cTJqKKODk++HD8exGnmcZhLHklxWeapD7NTUTbCFl0nkHPhzY6XL8cSv86TJFCtNErhWoRl76yNwo9tOWYPUYFu3bwQt1z/Qa0BO99QgPMy4V6I74Ut2h7dbTJgGPpq+johs+MBlWdtKatDSJo30GUsbu/11T1/twg8CNdKn7SH2VUXf07UydV2qU5C+7yJmrPpmz7QxAdAGne8ey0vOJ/uINdNEcxo4q3xDgz7iNMmE4Aaz91n1Snl4ahKiCGkYdRF2BSa+VFBeIIXT2MGM3gikK/S8cXmomPgf5x/rotbzAfx8Z/loxk0B1HDMUoicw+I0IFhF3yEJ4mb1NJANuoKtWbCV4N/xmtcqWzgU4mjrOjiPx2OuDZ0kzGlf8W1mfW4Xx9CnYvISwHQZNV9ios/4mSuWMGe01w9Ztrht0Ux3DsmaEfxuwFn+qSkdhSP3z2a4XFxd+zShHlLmPJDwAIAdl45IGiocB4V/mh2nWUlzN3ZALJdOGBzKjZLjBbuDOCER4cupYxPsetY0R+T1ivCQbbTTFk9OFvSVScrSYSKHyQ+FuxIK9zu70pcvw/m+8XwhhpyLeU5E+aWQZor8xea+iw00Gen8Z/pYxgjrrfL4e9n
 d51zjj6f
 V7OTaVm14rgqNyr247Ti5l1jGkzWgpmm7ljb3P5zncBHLmtMuPstCEzxrd8LjwLaU2eUZ7DCntGYnT3uNs9qZiLCaBe3oTsFRMN6uO5x6dVhBjWfeMq/E+XEcRklvRR5GVU7Ajfvygu1iI1wPQJE1qsLMHqa/nds6CliDUGGkYe78/d1XOPQElgXLgwVuaU/kPnj03/VIqcCe5WvuTY5W3xoy47gdBhPbcFjBTZ221Ot60a1luHHH+W9oCYtg5lGa+ujmuWxsRmyDawzXRLTugCzT8nwJKYHPJrJmjnWBoEHvD7kdFxg+kFd5ff2nN9nuR6Mltl2b4ybZkkse/Mf3KrTHu5am4ce8Ln2Ro/0tE+M7WWNqClLRZQ3m0r8YKUvoI8BFgWKfxSFkBNeUronwU2M3UR4hGVQn3MNvUY6qjPGuFOgONB1yUO7N1flQWNuKwn2DykF6C3RK4U90X0PKjqe4FizvZzhATzcgywMqkvUSgWpokoISlVkUWNIeYROeWvT+Zb1R7xHVwcrNo7ONkJUlJZB1sYtjcr04Cb8eYRRrifRQ42ij69mehqU03uLbCyQU1SQDG099w2Sews/eVUTsAjo63S/eMgaz/UprmgHYOUBmyDripjUfuKpjUZF9ADbdEHPQWYdtx1IX5SljJVVHpY1VUWuQGpo/19Q73tsais8ampPMyPk/wy9qLKioQHZd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4419010850197912708==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> security: Add run LSM hooks

TL;DR: Design question only: no LSM in the series sets lbs_runfd, so the
per-run security blob handling (alloc/free) looks unused. Could it wait until
a module needs it?

> diff --git a/security/security.c b/security/security.c
> --- a/security/security.c
> +++ b/security/security.c

[ ... ]

> +int security_runfd_alloc(struct run *run, unsigned int flags)
> +{
> +	int rc;
> +
> +	rc = lsm_blob_alloc(&run->security, blob_sizes.lbs_runfd,
> +			    GFP_KERNEL);
> +	if (unlikely(rc))
> +		return rc;
> +

This isn't a bug, but is there an LSM that will set .lbs_runfd?

No LSM in this series sets it (Landlock only registers runfd_share and
runfd_clone, and BPF LSM does not use composite blobs), so
blob_sizes.lbs_runfd stays 0 and run->security stays NULL.

Could the run->security blob handling (lbs_runfd, lsm_blob_alloc() here,
the kfree() in security_runfd_free()) wait until a module needs per-run
state?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============4419010850197912708==--

