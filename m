Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA983606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDf04pyZ
Received: by kanga.kvack.org (Postfix)
	id CFE306B0740; Thu, 17 Dec 2026 19:24:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAE6B6B0742; Thu, 17 Dec 2026 19:24:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B76DB6B0743; Thu, 17 Dec 2026 19:24:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5EA456B0740
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DE631140482
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:22 +0000 (UTC)
X-FDA: 85555207164.24.E92FC1F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 473AE8000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDf04pyZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553461;
	b=H4B/9HfieJm9ZZQ6wI/V6CWT3CFUeX6QoAZwi8QBP7qHe/CGZZLcT2sAxYC8UZsKnujQwu
	ihyFjpT3oxQ7GSleoBa9SaJM7Gkzkhf4Zt+zRO9k5q7S8ANGCJymooqAztM7tDJEtl5GaO
	hfmFkH5fsgzK3WlES8fT3RA3xDZCaBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GC0zQwfJ8Lchnsw+370v/61C2trnZgLvWr9nrGUfbSw=;
	b=eKYKitnEJWzRq/MwMC6tgnZrQAq+5qNB/hsgpUJJbZhHOy/UyuFDmN6M2eWDw70WZt2eI8
	bqsxhy4r4UAQnEi8HRLN4d6fAk4bN5SeG01mQh/yvomzMhgKBWPhiKi9TtPPTEGfiqWD+D
	7VU+Tq9zYNDcA0p09yP+1/gBl/19+64=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDf04pyZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D27A407D3;
	Fri, 18 Dec 2026 00:24:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A541F000DA;
	Fri, 18 Dec 2026 00:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553460;
	bh=GC0zQwfJ8Lchnsw+370v/61C2trnZgLvWr9nrGUfbSw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gDf04pyZtBFkubIKCXqjjYnuTSSFvlPI8PSNqVCsfj1Iti6hjcGix7dl5y6ETPAXj
	 YybWt4PK823kluNhnKs/UcuvyKxphCBF3oB2yH0uXcBHDIrOpxZrGtA+UeBOaeMcv5
	 /F8xTS5UVDqAOTWug4elpAqm/Jrqtk1Fm8IT2F8OpUGNIBJiwC+Q/cxUYuUYB/Ciri
	 XYffxaAZXPArWkkqec1YZ4gkc7XYfHXf2VMuIClYs1MstoCO3dGlmeuCdZhvlmxixK
	 rL3ExpA1QGE6zypco9vX1p32PA7SuEFdM9rIchMCYmPxqoXtTjpfB0PC3heGzrhWGT
	 Y42lx3qrGks+w==
Content-Type: multipart/mixed; boundary="===============7149108623541491154=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <b7e8ab9023ec6541c8c2df9b71b049a8a6d31dcab9ea4658a76f1b3c58ce80a9@mail.kernel.org>
In-Reply-To: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
References: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 11/36] selftests/bpf: Add BPF OOMd reactive policy xattr tests
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:16 +0000 (UTC)
X-Stat-Signature: 1h4ibgscd3prdbit4k9m9m9hpadehbgu
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 473AE8000C
X-HE-Tag: 1797553461-450391
X-HE-Meta: U2FsdGVkX1+exlcpMpnrFjCEIpBA7jS8MT3FeXgpBFcSD4oIcjJX3GD4tvkwMCKmKxd3T0medDSj4GGXCP6/+hif6EmzK8KiL70xJcvSweV9/lYGv/BhvZ6cdn5ty9TLYlHk5Cm2K9a9pxFzvE8TRJxjhubxWV5PzcBZrp12ykGde8injjEQ8r5W9ef7R6aE9qW7iks6gox885AuYltsZ1pOcTrOW808uNbZuqzCFrjweN+JxedG+Jy48oBVodOx4bFiiINjNaLV6tdORRUyxxWiLGzg7OkCiVKe1Cuw3jZCXCBvjDE7z+CSVXcSRxDtnLeWxcWW+52uUB+VpDWdHT3WzbX3OK7NflmZamimxCAlh32V/RAeH0Jguq6n11/WLbuS/X/t668CuFcI4XiVxzbidYsRvGPTTRsI0NGoepc+f8amzGHRY+2Pp0bz5V1e+BnGHsdgxghrzjS8lmIhCrhv5M8rKUHQT+wWJ0RS9UrZ9CjnjZRyDfWOIX5SG6trJERzfQclcEBmBuyZn6LfHdWl4t37OQZc7EYet8XBOkSLxEuLXcMf7LmotTEzTRF9TwR7SRyrEPW9RkMr6tgUmFRnSS+Gs8dL86zJ8ODGyl+DcVAJ9M0zQ/YK8vkY53SRaeREEC6GNSCCTwBmyMW2aY3kPoaEb3fuUvQQ/gAYMAvJNoDMOG3IaLLnaBovFlaxFdw8uO8Nc6erPIxw8B7vh+GXtEbdPh4PN99PlZPZuF58i7OfFIr10y5c2xONxkJooQ4D6iNaa2WyhD7OnE46X8TRc+Dp+Ik9FjT+0I5LHm/vaTT3LJ+d0TXDLnBBeqdskeoZT9eqZjAJCpOhBJbnrl+yEYdDR0QzehFNrHJCYKXa8iNFSdMHnYpx2cRQsqRBm62fIWNvgUQPTemgPJkbtLvlY7bczUAdKokT+euwOQsA3+p6wBuJ/he+yIHukxTiSjIdl+nDzLfFsTSAHZe
 4bWZ9dsB
 T0zV2zU8w0RlTnwL19X/B4XUM5brNxSkzS4XqpakYCS9mvgT8ZdGbUMzu5Nw+XgQDp4ta1SGE3jdm2e6B6rotL2l/4253SUcLsmVIzj+4huY1XepbZubP3LezAWApP3aqJuW59Z3yYGFIkyeMK1TkOxDmFx8P/AyAmPkfiaQ6ZIHDLZIHxatoFbpXkpI8yqcVUVh0PsgYF3lWqwHfPEReKWBjFf79YEn1BC5CqhngbNwL/F6CMrUMEBh5e10smyzW4+q9PcBqtFuQLtq48Zo7z7/ZJBFy+hGZ979ApqblLQZYgAPL4L3OvRQGCuIEk0PsPFpcaNpqZc84QIkge+GQEezQyBajUWa5+qW+imcbl3kMGPe8jabfV7FLb4nnzbK64nhISasAyfchD+uv3hHJagMoxEuZcf8Hw23Q/+rb5zNOUZFDieu2x1r4rMTfMSUmht/J0j5ngZQBTu6mxsJkVfr+G2O49ztSyeksmh9SU98rHq1TbcqNINYXzjr5xACzF1K2dIBng3RW45O1sdCqcyUWgXq3Qdj5t0Zp0sR69pKXY02QDU4E5G27+5203V3z5lDxJZeG3cK/Zs15QrLH1OhGEcEmxMKZaeEuD5hkep6AUjtCTEB/q4xyHGwl76HWimZMPJoAz2PDzYGa/GbZDa/LNqzgaCSAELASxo3KSQH09Ty5hiuFG5zQ/u26yz9wBlvMxzG57H9xn5gybtMC8MvKgZ8vwmowjroS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7149108623541491154==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add BPF OOMd reactive policy xattr tests

TL;DR: Test-only nits: the new cgroup setup/teardown helpers duplicate those
in test_oom.c, and the second root-cgroup attach in
run_user_oomd_xattrs_test() looks redundant.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> new file mode 100644
> index 000000000000..0fe07cd1730e
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c

[ ... ]

> +static void reset_cgroups(struct oomd_cgroup_desc *descs, size_t n)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < n; i++) {
> +		descs[i].fd = -1;
> +		descs[i].id = 0;
> +		memory_holder_init(&descs[i].worker);
> +	}
> +}
> +
> +static void cleanup_workers(struct oomd_cgroup_desc *descs, size_t n)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < n; i++) {
> +		memory_holder_cleanup(&descs[i].worker);
> +		if (descs[i].fd >= 0) {
> +			close(descs[i].fd);
> +			descs[i].fd = -1;
> +		}
> +	}
> +}

This isn't a bug, but these helpers look very close to reset_cgroups(),
cleanup_workers() and setup_environment() in test_oom.c.

Could the common cgroup setup and teardown move next to the
memory_holder helpers so both tests share it?

[ ... ]

> +	LIBBPF_OPTS(bpf_cgroup_opts, opts);
> +	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
> +	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
> +	struct test_oomd_reactive *skel = NULL;
> +	int root_cg_fd = -1;

[ ... ]

> +	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
> +						  descs[0].fd, &opts);
> +	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
> +		goto cleanup;
> +
> +	root_cg_fd = get_root_cgroup();
> +	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
> +		goto cleanup;
> +
> +	root_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
> +						root_cg_fd, &root_opts);
> +	if (!ASSERT_OK_PTR(root_link, "attach_oomd_root"))
> +		goto cleanup;

This isn't a bug, but is the second attachment to the root cgroup needed
in run_user_oomd_xattrs_test()?

The /oomd_test link is first in the effective array and always kills
batch-b and returns 1, so bpf_handle_oom() never reaches the root link.
Both links run the same program here, and nothing comments on the second
attach.

It looks like either attachment alone would give the same result.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7149108623541491154==--

