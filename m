Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7757606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdI+iPRC
Received: by kanga.kvack.org (Postfix)
	id 86B6E6B05B5; Wed,  2 Dec 2026 19:29:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 842DC6B05B6; Wed,  2 Dec 2026 19:29:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 780086B05B7; Wed,  2 Dec 2026 19:29:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5ADF36B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:29:28 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C8353120544
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:27 +0000 (UTC)
X-FDA: 85500787974.05.19C903C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 22A1714000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:29:26 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdI+iPRC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796257766;
	b=A0yfB1haoPrvrB9Xm2hdUQuDPRFWemuX0PZzDl18KzxxhcUhyoCMLgCat366W0mEqBZhEb
	pqh9NcDo8Ddb+N6zcJA4bk6Lwgd5N+RhTWNJ8U902TDJhSuCzswv75Xz1kmYS52Kdy3nyZ
	JD1MXyZFElTrjdnRt6kAruz/doJ/Bkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796257766;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d3O4IbNcCoVizaqP+KtBOUWwSzGMHyxhTaugyAMrbAs=;
	b=2nXSeUUKYogxe+3sxE2WxG3CmBQoYjoEKjxYjfPGkJCVcGGt95xGhPD8gMasVOHVyeYFKM
	xIcK93dDEx5ILRZz8enLBCyMINV5mkdzEwC4DW6KETrNCARNMJKy1aRqSkoElfUpFxD1WX
	htNr0yAXyhMDij0IyqoAQZoTP5hSAP4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdI+iPRC;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6457C605D0;
	Thu,  3 Dec 2026 00:29:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D78D1F000C1;
	Thu,  3 Dec 2026 00:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257765;
	bh=d3O4IbNcCoVizaqP+KtBOUWwSzGMHyxhTaugyAMrbAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GdI+iPRCFUeGHffG7wOQuQJeysT3dhCV60Ieai0e69uMVf8qJYY7gnV9b5z4UXAPY
	 RQ6G2vcpknF4CvSUkKaeBXfitkjm7p1ilJNn5jA9Eu+kpPx7jzDNI/VJ5C8DZY2oGU
	 mBpTfZ5vnECVVVLcl/YcTdXUwkR4sY7CEFW3qYj/MjpgkhX5k70B8aI+T9Mkw5PASH
	 R9VMCTUssX5WInSEDMynTNOIm8MnRmzBSfCRHpDdUf8imnVpYyfC/oTlFE41gdUEuf
	 RTXWeabXLWQ4TmMK/goC0M9tKzjOM1QY1usArYjFvYPpVnBLhF9icPEC+j6sTeHQyb
	 5IEsrCqdiQONQ==
Message-ID: <sashiko-outbox-246861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/13] selftests/rseq: Test the concurrency IDs with
 an io_uring SQPOLL thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, tglx@kernel.org, peterz@infradead.org
Cc: mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org, kmehltretter@gmail.com
In-Reply-To: <32e29cac5aef20170afe774074529c30a973c94d.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
 <32e29cac5aef20170afe774074529c30a973c94d.1796169827.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:29:23 +0000
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ak9nwbnyxthzsxyanjuticnrdix4df3y
X-Rspamd-Queue-Id: 22A1714000B
X-HE-Tag: 1796257766-891849
X-HE-Meta: U2FsdGVkX1/MADKeZBlzmi6vD2kPAXL/5lyFL3aTe7WoDPOcxyj7gUASSMvS8MfzALVIlcDsxAXiead4Mk4CpJ6HlOw68/u+V8cRYdT983Ai4Xd+eRMGAph/jTwq4JeLfPaGZUsmshm7zn+p5cvVLrE4LGJg29EB9a22uhkzrITFQtFUV5s4723P4i/GyIk3XomdFSohvo2qBbexTvkXzZk/zsCdstkimA4pmy3cMLr5odylOQqDtVzP0Cl2HanPmJfWOEcviWQbcV3i6HC/4j47E5mT8bOQjS/gPevuz8jtWRONq2M1wIr6Rn1lwnsip44mi2oBuJ4kh4JqHnZcSsYXFDVtOn1+G29auLAV7QtPdGT1kxp3Wv/+UigZnA68s7PJNKj5pzeMYnqGm505LwAI18wiQYpGwhiZZX0+hZ0XpIeVm6JJ7x7PFYH0TJkz3ISAH6ppyTD4+8i/8ZNfIjIUpaun2WMOKiooxJ+S+bDUJfz6Tbfegcw/8CEdBkRZEr+7NSHZ93I5gpHS1exSRfm6a5MM5VnR7wMa62o9jd7LYNNxq5AjVM/laBMpBF4lCJIi/+VTleY9sOPsiHcDvFPmdXr+ORKeghocHjq9k/4x76ornHMnvSm0WbNPEkjTQaqtgLSUJM5+sGvooYkMnaTmhH0tyCLK2qf6abzs/qnXy0ZmTXFaEpQGf08Tja+llCgCjC0Nn+RtIx/9Nig780Z7vgN3eS/DytjLDaU5992AAYlVOy86XbNWWG9M3SKlZrl+yI20ARovQk4YpFvGqVdYyaIYmSPRqcP8+Z6O68SK0Aho9PzGgOjshsPG94DMvseZNX7lGsCDAMmovDIJ2uZHGcCsiatywBDfhlIt4rVVzfoxKe0Qer6EIFxAMAQm8zV2mz/dW8msFcJ6wfhzs9gyDvIIgi/WyPK28uEpCOO9HJ2hGKyeqJhY56nHw+1TseBtUkyFU41SX5Y0V88
 sMCSqtnh
 CweN+yStrZw1zTOllztX2Yqnh7er/FzQybg1A+d6U4nyplYs13/bsFtrlXxOpJVBVg2QW6HmmCU2oEQJx1aiHjBxXeK5KOoKwGgrx3gPvcIIgz0Iaqe7oW6oiV2CI8wdQ7VR2h4VuibvmYpCMyLmWY0mg+PL763JQ15gW87P4EStSvh3U6pEgG4ETiZI6LCEj+WLtN4vhW23AVh23VcZ7IzyHJSst6nt3IPzQ9jG9ef78TBg6QIFqjNk3bFKabIPbRBflZ4j6PGuixt1ohXDxF3HSUTl9oSNkNoS8XXKTuLeULfnZ88dhPFb/Qz8uQdJBVz2NvX8zMiRXAfWiKhD703BBs3br4VcDwFAEeyrD69rz51JlwtUuluL+LoktLvp/U8zE35ETO/rhm9BYPaTyqYaRFKzGLroeCvlTQLfDCWcZLWvwyOPneFQAdkm1UkRmzYanSl85CyeRdoV/cq4jmQPos5Fd24M6xd2bQcfOL4XWzG47Z40lkoF8Y5LlCxPE1YxipiNBZhTqraBjPZFEMkVanZB4ifSOZaEwtYyH5OhzhaU/PjLqVQPji05i9rlkv6nz9IFB13z9xtdr9ae3Xo5ngfHP+RLrgwxzTF4Bx3y3/NBKJ5cHmUomcZkQ88BxGIu66mEvFb4r86uv8hAlJa4GSI5aX7CdWiNcV+kleCYSX3CHQwXRVA8wqWXdsP05SXmzafFlZ9YGCPyVSyp28nPYFE6hjsSYTZgNT1IAR4k/JrnB2kKWii1r9xurwyfT1cZueGYzSc2TrQHj7G5ZiJgb/9Rc4k2lxax3M3lg5M4qb105GtTqfQ+0DGK7TX87pZDH7LLBb5D79t+ZZseeGv2lkUHF0YDhQbhvL4erF598CQlVnYLYGYmncQIfwLLTR8yONpFax95/q6E=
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
- [Low] selftests/rseq: make_cpuset() leaves errno unset when cpuset is
  absent
--

commit 7a51e225defb2839cf22c783f313236ef694db36
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/rseq: Test the concurrency IDs with an io_uring SQPOLL thread

This commit adds a test case to mm_cid_bound_test verifying that an
io_uring SQPOLL worker thread inside a 2-CPU cpuset does not widen the
mm's allowed CPUs and concurrency IDs.

> diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/tes=
ting/selftests/rseq/mm_cid_bound_test.c
> index 9795cc030e7fe..e39f0aafad319 100644
> --- a/tools/testing/selftests/rseq/mm_cid_bound_test.c
> +++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c

[ ... ]

> @@ -413,13 +499,172 @@ static void test_widen(const cpu_set_t *all)

[ ... ]

> +static int make_cpuset(const char *root, char *cg, size_t size,
> +		       const cpu_set_t *all, bool *added)
> +{
> +	char buf[256], cpus[32];
> +	cpu_set_t two;
> +	int cpu, n =3D 0;
> +
> +	*added =3D false;
> +	if (read_file(root, "cgroup.controllers", buf, sizeof(buf)) ||
> +	    !strstr(buf, "cpuset"))
> +		return -1;

[ ... ]

> +static void test_uring(const cpu_set_t *all)
> +{

[ ... ]

> +	if (make_cpuset(root, cg, sizeof(cg), all, &added)) {
> +		ksft_print_msg("cpuset of 2 CPUs: %s\n", strerror(errno));

[Severity: Low]
Does make_cpuset() leave errno unset when cgroup.controllers is read
successfully but does not list "cpuset"?  In that case test_uring() prints
a stale errno (or "Success") via strerror(errno) before skipping the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796169827.gi=
t.mathieu.desnoyers@efficios.com?part=3D12

