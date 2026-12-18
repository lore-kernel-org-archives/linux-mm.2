Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B050606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqYyvCBu
Received: by kanga.kvack.org (Postfix)
	id 46FA86B072F; Thu, 17 Dec 2026 19:05:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 420206B0731; Thu, 17 Dec 2026 19:05:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35DB96B0732; Thu, 17 Dec 2026 19:05:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ED8626B072F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 739381A04F7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:50 +0000 (UTC)
X-FDA: 85555160460.13.7A19414
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id E041C20017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqYyvCBu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552349;
	b=3xm5vfks5WZtHzYhxshgjGHBGxCijPXXnb9Jy76fugtPud49ckNX2H7BEk2HG3n3nF0gDV
	+y9UgMJkISnOhuE5+C4Rpq5+RveDeKJuUBefD2WuZGLoZxk3KlnXg5aCDnSe/ASJPJbQLB
	eSJFbouTLXhaIDh4v5+NrMBYJj0BerI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552349;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xBA1CJnVhFBNtzLKrknX5c/U52doqGfVqkpmu3p9Hks=;
	b=xXGZhUu0ZvJkqy6FfYKgO/1g9n/2Oa48rLQH5QUpVeHJSjca7CLgtI+Sy5lrQaCejjORj2
	dWL4SX6J7UNzi/QVTPLgiuz1t5g6pNDTTz1S1lQdtHNv06DrQLjkjALci85lyhvROTpyRC
	fWDcZBxzqSxL/CZWw+m+43GwwRWvSYY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqYyvCBu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 741BA61909;
	Fri, 18 Dec 2026 00:05:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05B51F000DA;
	Fri, 18 Dec 2026 00:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552348;
	bh=xBA1CJnVhFBNtzLKrknX5c/U52doqGfVqkpmu3p9Hks=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=QqYyvCBuvei7gp5dHHU4SVgjCZVS2s/TFLb0v5v5KA6MfgO2ihsZyywB0lr1g23hE
	 nxX/9xWCQkeEullEO32pWyOqmZZj6aarzOWseN/oG0uaexmwdyBhqBn1i7umw2Gb/+
	 scLYf+rK9oje3pwMkfMiqnla52VVxb0yts2Bq4U9Jod6I8dCCz59CoCMMIAGj8QAt9
	 kk14R8tGyG8Q/o3BP4T6WL+4uHKI+xamH7R9wBDsLz0BsTyv8JCpgbQ2zRcr3AAwSS
	 sry93RQA/3NAOjmqf9RqO9JJ+FFog9fj8ogp4PuPJrWWAce84JcIDHDdjIukfUlT/h
	 hAZogKp4h5t4g==
Content-Type: multipart/mixed; boundary="===============6950890839461152247=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <aa11836090d926be25861354bca3dbad76ad7e5052b30aebf33670d699c728a9@mail.kernel.org>
In-Reply-To: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
References: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:43 +0000 (UTC)
X-Stat-Signature: 9jqbyx13eeeybmhsxdfcfjz9cudk1uta
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E041C20017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797552348-281233
X-HE-Meta: U2FsdGVkX18oyBPTWYS/Esp90uoP85rXyyRjtPw+8M27IwzHcQYfly4hXjBCgzU4j6284wDcwwtZr3WnuNQn8mthQfDQtLGfE3Xgn8vrUoHqV2yzkkv0HKdiER/tSiPpUdC0rQkzN6mZwCf/Rm8d8V1uB+yfKo4X/4Rb+TNxKXWJVzYXzJ0/5e1ID6zisGvwccGNOfB8v/bvFYynRDQTmLrsH1hLAL6h4k/rBik7ZoDb6HuCOB7eLPT5v5oV79xAJl1v00xEI3At37IwLGXNFxS9g5AmhcYIVvlnhTzvgOFsF9BcgGRRN4xQYCcD9JmuteIJZ10kjYoow3rT3foKVpVXtG0MTUqEztufkhsAG/KCO7TnmatnoSCGvrtIgHO22qygbcsw6I0KQ5OGqbvVM7i6dtHBPjHHgtNKljhhx2FsxlNi4CMGZ8rNKSJziqSwmigF2rxoXN3rFUJS5UiZFx2QP7K9ZZGGwUYEuXKSN53IriR8XMLrYXZjCno7EsH9i7Umq7mNPWPNy5zRouWZcbXhpUvJQWdctJDQDPvfx5xkKgwCtTTWEYt8tOdtx4G6n4s3lXeIYafyxJVm6eoaFJgm6m8Y64zPHdF1PZvFAMy4uKRTrUau9YSwl6BUNSf7wH96ZxigPKrDcsz6Vox3gb7XkkZ3XOI1a413kIOBf55eqkzOsH1rSOTONvB2B7e/+1dkas+QFOm57MEB++kbgNfZm7dzJYX1Q6VuB+QWXAYLj46MDt08y6T/8jJt2MXHa44n1qzuZB61IGUW3ZESPqShl1ywvX14805+OuuAUcTkJ8bnb4COJ40LXBOeQpE0+dEnBzGCjVT12V03HKSX5oRgeZL3wJtYJMykWoTtup8Y/4bScWTE0UAUbIrvoDFo3Krf6rGBs0/Vin68CJ6p7xXJg7CljyXD6uoYOxKvy7WasdKTG0ZK1B10rHiqcFcSdUKiD5rPhd9tiaw41A4
 xvPlAkgS
 0EbshxtMqnnDf4rB5VtklJ9HKEc58ObUnuOT3qdMS7lqf1+MdOR8j1GG1R2JzvvGSKFfrVD7y7I4ufNi+T56MKjuXaSJGHyIXBgfrMHHZODnpO7ZRvz8lAG3HP163hqJ4G0KR2CwnbrA980+FxgSXhMcNSFhYGe4RGvoH0emJW1WyzEI7HFLSHX7OFV+xSLR7vowdNw+oiNwWEYgeOmgYwlstxrGOlFtQdx0A7jIU36mZ1l+b5BUvh+DZ+nF+0qP1h6I95DPXt9uIu6ga5VFzGCxmI6Y30MKVkuwWVyVdxz+WJC6Lg05TW+xTIP+FbRvqGiJxgGzBfm78z6x/yNBTrbCLZLIDAk3XImsV5ckDGd1EloSK16BMZlLTETB2XbPuZu86Wyrgjuh9yzZpNIqmN1t83RwAqGjzCwIKJtxRhDkGPAkgxECcObFXnNW4kJi9DzduKvK6JPIELf509TaSFypz6Ze3OfkxQ6aZRvGFjXl5S66wFYg/VBmGBvLmyN8hU154AnR/ApbrTWqVgx2rR935KDPZIBf9qgMygJIrSs4SWecHnJaa3dombX4ZaOE+SmvuPdifl6EV6c+4hTwyPCWrrtQ5Hqv1G6V0AfvZ/Oo1PaZfazz7i5B4sNEBFnArUhMgaQaK8mRLUZptmMlRa2kfn2HxuHBFZNqoE7aHTWnC/JQ1vdeV+C2pQxZ944qXqyGFg1BP+9BdS41NRvgxt5lstmEP235eBJpePPqp6mW7/3xVEQKxrbSTde3mCXRoX9BRsWTQ2fPOu5A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6950890839461152247==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader

TL;DR: Nits only, in the new selftest: param_enabled() duplicates a differing
copy in test_oomd_reactive.c, and the cgroup setup in
test_builtin_oomd_threshold() copies part of ctx_setup(). Asks to share both
helpers.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> @@ -800,6 +802,134 @@ static void test_clean_file_cache_credited(void)
>  	ctx_cleanup(&ctx);
>  }
>  
> +static bool param_enabled(const char *path)
> +{
> +	char c = 0;
> +	int fd = open(path, O_RDONLY);
> +
> +	if (fd < 0)
> +		return false;
> +	if (read(fd, &c, 1) != 1)
> +		c = 0;
> +	close(fd);
> +	return c == 'Y';
> +}

This isn't a bug, but param_enabled() looks like a second copy of the
static helper of the same name in prog_tests/test_oomd_reactive.c, and the
two already differ: that one accepts 'Y' or '1', this one only 'Y'.

Could param_enabled() live in a header both tests already include, such as
memory_holder.h, instead of being duplicated?

> +
> +static void test_builtin_oomd_threshold(void)
> +{

[ ... ]

> +	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
> +		goto out;
> +
> +	test_base_fd = create_and_get_cgroup(TEST_BASE_CG);
> +	if (!ASSERT_GE(test_base_fd, 0, "create_base"))
> +		goto out;
> +	snprintf(limit_buf, sizeof(limit_buf), "%lu", TEST_BASE_LIMIT);
> +	if (!ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "memory.max", limit_buf),
> +		       "set_base_max") ||
> +	    !ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "cgroup.subtree_control",
> +					 "+memory"), "enable_memory"))
> +		goto out;
> +	write_cgroup_file(TEST_BASE_CG, "memory.swap.max", "0");
> +	test_base_id = get_cgroup_id(TEST_BASE_CG);
> +	if (!ASSERT_GT(test_base_id, 0, "test_base_id"))
> +		goto out;

This isn't a bug, but this block looks like a near copy of the first half
of ctx_setup() in the same file (setup_cgroup_environment(),
create_and_get_cgroup(TEST_BASE_CG), the memory.max, cgroup.subtree_control
and memory.swap.max writes, then get_cgroup_id()).

ctx_setup() also loads and attaches private skeletons, which this test must
avoid, so some split is needed.

Could the TEST_BASE_CG setup be pulled into a small helper that both
ctx_setup() and test_builtin_oomd_threshold() use?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============6950890839461152247==--

