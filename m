Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37763606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7hNAvCj
Received: by kanga.kvack.org (Postfix)
	id 4FFA06B05B5; Thu, 17 Dec 2026 02:44:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AF0D6B05C3; Thu, 17 Dec 2026 02:44:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 377D66B05CA; Thu, 17 Dec 2026 02:44:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C0ED6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 91B6816021A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:26 +0000 (UTC)
X-FDA: 85552687332.17.B366279
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 13562100010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:24 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=J7hNAvCj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493465;
	b=BRgqGqWpodurV0ajGIzZILG6Nd6GjbI/r3I3Axa8/cFlsJPZNPgfc26Kzi4mtIuXW6o2rF
	Id+ORtML8zFPNYS+KQHNsl8inNZ9pRi89B3Qn148ZEKS2kYZ9MB7Xup3Gdwtbk9f3RjL6a
	e2OkMOnynpLlGPGHnkLor/h480QYYC0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5WRrdNMv4d3DgqDDyr2aavc6Jzjyh+2zTDfK7RX5Rtg=;
	b=Ak1l9YJ0fD0pw2H2wSnsW2ODUO/p8nKgjIy+3uEHqVRnlI/zyNPv0wGDjc3sZljPwsR1rt
	TTCb92BB5zlWwmjUQVNsxtfjwvt31J17elN6/kkiJjCGPSNgdQ4Jds0QfGb1uE1q7oK2w4
	Qav96ArLO42hweCTitDOzTQG1Q1S++A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=J7hNAvCj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E44660F97;
	Thu, 17 Dec 2026 07:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF641F00936;
	Thu, 17 Dec 2026 07:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493464;
	bh=5WRrdNMv4d3DgqDDyr2aavc6Jzjyh+2zTDfK7RX5Rtg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=J7hNAvCjMOTfYvfrsZOpYOOAU026p4DoIDbXeTte0+qu1Kztug6eTxvkG/h8t8zef
	 2QhNR3TqS562LJoRnxbNvyan5+ejFH3U3WUUG26uhI59zP6xOLdJ8ZVp7/ztZKDyYW
	 yyJw0JfYyMARWu/QLanpkAC76JUN1rtyOIc/9fLtaNRc3Vawk9HogOyPSdy9beWpNJ
	 QwFvLNERNMkacBK380tLRaGfNIBB130Au56V+1uv4iUWntaKt8p4LpaP7QFhqzpheV
	 OqBZiwsnBEFuUzF6VxF9dVbrMaQSmEAH2j/0TuIqrETo1gAKdd1+oVQU1oFibKpqRI
	 Kcm3KfuLKWmSA==
Content-Type: multipart/mixed; boundary="===============2554955128313523933=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <86d32937f56bb94a32c132f54c9158dbe0b449c644cf4e2b12e4799586542992@mail.kernel.org>
In-Reply-To: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
References: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 6/6] selftests/bpf: Add bpf_memcg_ops protection test
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev, ast@kernel.org, daniel@iogearbox.net,
	john.fastabend@gmail.com, andrii@kernel.org, martin.lau@linux.dev,
	eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
	yonghong.song@linux.dev, jolsa@kernel.org, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
	muchun.song@linux.dev, jp.kobryn@linux.dev,
	akpm@linux-foundation.org, shuah@kernel.org, davem@davemloft.net,
	kuba@kernel.org, hawk@kernel.org, sdf@fomichev.me,
	kpsingh@kernel.org, chen.dylane@linux.dev, yatsenko@meta.com,
	leon.hwang@linux.dev, a.s.protopopov@gmail.com, ameryhung@gmail.com,
	tklauser@distanz.ch, eyal.birger@gmail.com, rongtao@cestc.cn,
	haoluo@google.com, peterz@infradead.org, ojeda@kernel.org,
	nathan@kernel.org, kees@kernel.org, tj@kernel.org,
	jeffxu@chromium.org, mkoutny@suse.com, kernel@jfarr.cc,
	brauner@kernel.org, rdunlap@infradead.org, brgerst@gmail.com,
	masahiroy@kernel.org, willemb@google.com, kerneljasonxing@gmail.com,
	paul.chaignon@gmail.com, lance.yang@linux.dev,
	jiayuan.chen@linux.dev, emil@etsalap.kvack.org, atis.com@kvack.org,
	ihor.solodrai@linux.dev, baohua@kernel.org, geliang@kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: zhuhui@kylinos.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:18 +0000 (UTC)
X-Stat-Signature: iagj6h3k84qix9k51616cqie5qbz8379
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 13562100010
X-Rspamd-Server: rspam07
X-HE-Tag: 1797493464-471018
X-HE-Meta: U2FsdGVkX1/ST+Z72+Aeoyty5qmjmdQv77pMr130UNEuIXrRtAohPeA3NEH8ZrXf2PGrs+3NjYlbVVooaX1OI12OsGFq2lbVcbilzuGioA5IF4ZRjkvEYOGdgDHLF8sjzHFihGVZDSyrcq0+BV+ZOiJfTcLS1Vy9UuUOSJ8SUatomaX3l9Cp/cj3e/DQDw8gVclo+0eV2kY6Zz5Dqd5Wn5CNDIT6tQQvVRnfKIr7lndvVtaUzaR7numT5aLwp91301scg4CsfGJ9yUMZLgI0kj1HwRX9y5PtRpl0ZEQRDwwQlOVpSWh3EsA7qDCbRagPoeAZwck6l76w2QJp2njSwr06igAdTkrAGalv6K0HIv+e5iV4vMTgjfL+pDBbmzlbvo/k+hnTTaXrZ6zyH4BXnupZ11No16oRjB/PGrrMMZ+h/5n7r+f77FF/bre/ajF6pa4VFseq4acIfbeptGkA3gew5sIk7d3SOAa7ZSZmiyO8Ql31xMwepXxwDqTP4oBYz3+p1Tqhrg0YSb3Nagro7HlHTRT6kbo3yNGUND0PZHZ79ioYznrZC29A8ODZkMu1C0NsP9mdD2CyHvCPnqtK83x3XKDWVUQGMu+/BEOkRIgfTPKL4tAM4/UjeniZYdmmm47tVgGb+O9vUtsQ/D5kp9XV1/y9noNco2buSUQ9BqXibKs8ZpjMxmkdyQYn3YQjEsiV3yai/AdPMlIyEhvcI7AaWlJtn5gpP6cKa5iQVdoNKRlBWnkGVroXnDYhuTynMxbERORDwASU+0NtiBE7yElNzEVLgTequY6R/xOsAEJlIvshYpoQlRu+2JqYt+5Tko+D6v5/k7lHd1BJOEWyxNAfjtGIay2XQ91sK2pZyh8lP7Im+jbNd7rVYQzzHIlDhxfTxR9Mycl9umzTrV79752KRdRLHOBir+Jmsz7UqJCK+eUjMROa/S2ZIHDCtGTvKpu5+erqXlFOHEYbize
 z+HDJCrm
 GMCxSyTOHDq4Mpbj5LNEwjBatozkC/Ee1dvRbnGg5p0jfUE3tedbd0ptSje3Mj4h07SXcFaewW12mVwyYafegpjdSNZBK1h3fbg+RQEkglwuHFWVf1les4KOSJf/yYL3zf3oxRVKRWuIAGQSPB0wL+C9vg9q28N+mIhVPGaVI/vYyeKwIoYXX/fh9UOTViZYXQW3SRkpcIwABsoJpgSzSN1toZM+AbDUmekk8R9tTcS2u84+MM02j6Yq8oqeQ6z+jiJ2pvNrm4PgsTkJqvigMqYwlp/H5oSfe+c4cbtFwB8o0ovw6CJORDE0bRZTU/tCAEia+sO3wkdqhZs+Hkidehlunmol28hFuyY0rfirc2FSKU/bgiB/kraSNHG6VH7rkdQ9d8zx5vlB8J9mPOkMAjLH4HhrkN9PJhuwPTUp6FPCRj+Iecu7UuHhimcqiNQm2RwdBvKxeNb5CD2DSRYl3lynHW2mx2Vcra5PluWOv0CvXNLvw+KTLu4TjX9ZxxiqXCSeRucZRH3b7cXOsObUHTEFiiPWSEOWFM+EQ+0hNYc+IJoK/TjuC/9K3IMY4VKUUfPJB4PteHpyYA7ZoZPQJAF1pVAxhjGug2qy5meLrjCk4qWFNvXQDAYKYn3ovS9SChQo89wk6mCCsrspAu8X664/j38Lerogtzo71kXwig+8ixySdgC1xIZalGI09OBDMKEjZS3Oa++z9Pq9Cx+E3KjZYekRK0w929wTsRpCdMliLpWc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2554955128313523933==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add bpf_memcg_ops protection test

TL;DR: Test issue: comments and commit message say memory.events "low" counts
skips of a protected cgroup, but it counts reclaim breaking into protection.
The check may pass only by accident, and could be fragile.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c

[ ... ]

> +	/*
> +	 * Phase 2 - the same request, but now M affords all of it: elow(C)
> +	 * reaches usage, reclaim skips C as protected, and the skip shows
> +	 * up in C's memory.events.  Together with phase 1 this pins the
> +	 * request to the arbitration: same ask, different budget,
> +	 * different outcome.
> +	 */

This isn't a bug, but does memory.events "low" count skips of a protected
cgroup?  The comment here, the header comment ("C's memory.events "low"
counts the passes that skipped C as protected") and the commit message
("granted in full (reclaim skips the victim)") all describe it that way.

In shrink_node_memcgs() the skip path records no event:

    } else if (mem_cgroup_below_low(target_memcg, memcg)) {
        if (!sc->memcg_low_reclaim) {
            sc->memcg_low_skipped = 1;
            continue;
        }
        memcg_memory_event(memcg, MEMCG_LOW);
    }

MEMCG_LOW is counted only after do_try_to_free_pages() finds nothing was
reclaimed, sees memcg_low_skipped, and retries with memcg_low_reclaim = 1.
Documentation/admin-guide/cgroup-v2.rst describes the counter as the number
of times the cgroup is reclaimed even though its usage is under the low
boundary.

The ASSERT_GT(low_after, low_before, "granted_events") check below passes
only because P's subtree holds no unprotected reclaimable memory, so the
first round reclaims nothing and the memcg_low_reclaim fallback always
runs.  If another child or page cache in M ever gave the first round
something to reclaim, C would still be skipped but the counter would not
move.

Could the comments and commit message say that the counter records reclaim
breaking into C's protection after the protected round was skipped?

[ ... ]

> +	low_after = events_low(VICTIM_PATH);
> +	ASSERT_GT(low_after, low_before, "granted_events");

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============2554955128313523933==--

