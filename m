Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4504606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVrP1eSW
Received: by kanga.kvack.org (Postfix)
	id 992EC6B05B4; Thu, 17 Dec 2026 02:44:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 943BD6B05CB; Thu, 17 Dec 2026 02:44:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 832216B05CC; Thu, 17 Dec 2026 02:44:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5A3036B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 82972C022C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:43 +0000 (UTC)
X-FDA: 85552688046.13.FBDF698
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 05545C000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:41 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=XVrP1eSW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493482;
	b=IrCeMcNMJ4eY3gkcprjDWv29R/Ete0EeNn/95uUR8lHQkYBT+XOF1y8HNYBDp0FIk+9XVq
	vZetkPgzYX66BtdKro3Iu/1jSW/poSPbxKEtEkhRGgS+R8byg4NgM4I8MZIjg0Fp0PtGHO
	1xMjvyHsRBeKQtGBJlmK0oRkEZZSPwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ecC0/i9vc3/Ge+/cmK+eq4WLi6cxcVENL1rt8WFy3Gs=;
	b=fQWIuWv4s+7Sx2Kwt0+vCsOBTTBYTVfItdvLJInTsV/5VfZ3vtOdWXU7m2mAhdnKEz9vlE
	uKpImTr7ihkXKlRFsHnbjW/cfiI6AL+QoTqECBrlpgDnGAOyZSQzRfMks+7D+buqv0QU7G
	3pw2/LZXx6dsVAHix0Akj2KPxpev6x4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=XVrP1eSW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2562261240;
	Thu, 17 Dec 2026 07:44:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B75B1F01564;
	Thu, 17 Dec 2026 07:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493480;
	bh=ecC0/i9vc3/Ge+/cmK+eq4WLi6cxcVENL1rt8WFy3Gs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=XVrP1eSWJGRIHHBzRS5IgKEBNWkuuOT+xNBTLAuQ3CabrMAa3EU5GqxhwsMX9C/FW
	 pz8aGLR96fGKjbCs7CucfSdRpq2J1Mn6rYrEp7Gjs/HonSTmdfD8fSjVxMpiXpBh7P
	 NpjhEI1OVJb854hW/uKD578uMInyr3Rt6AbNfZj10rNu5vHYQXTtGFrI6o94P5Ye4Q
	 yEYTu8Gf9BT3ZX680kYXshuF8jB6K+gVxy9h8L0jr6RpWbGZMMYlIty34mHY1YncFd
	 VjKjQSWkhanDnoDy5g0/7iAluX10lHBqyBhRwRDkckOKumj2VgNrpvF4g0i6N36cgx
	 vnew7wHt1Xm3w==
Content-Type: multipart/mixed; boundary="===============2727818492791952956=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <ac977711749526747a37fb0797f2a439e5ae2a68bebf0471433cca3fc999f9cf@mail.kernel.org>
In-Reply-To: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
References: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 4/6] selftests/bpf: add a prog_tests runner for memcg_ops_lockholder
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
Date: Thu, 17 Dec 2026 07:44:34 +0000 (UTC)
X-Stat-Signature: psrehhbnbr5z3nkcr6aum7wstinxsd8e
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 05545C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797493481-43156
X-HE-Meta: U2FsdGVkX19IQ7YFp7rMYUwD6ga1ZML/jU1EEKkzJam25CosrWrf7JZ7CsGqT9q+iyFqLgDhvIGCIo8Gms72tSM8v/uPVVKJto+qh8BVV7M3up/2FqBpL2/C0QWrltAAxBMeUfFyTl7CkNmkDXSecu9HDtr1rlNlqI/lyDE2npPb8BxMweTNTInUFdhHswG79oHat0ky59BJtueN9gl0A7Bk2cmjB3Fe4m2AM+HzP8bPPeDhoodHGdfuXE+vhtmJ0eIe2sYu91kCV9Nhjmpxk07zKTBGOCg+AX/tk9lMJiWBmJaxoRdhfzzDCAgEYdYRBEcAM5JLBic390QDbj7/VjAWUde0im0rU9ingbHTPCcqw15SUz8lbnO3fYxZex/USaTpeELB4PPL7JnE98PJ+o/3P/UzRPWG7XRHqqT7Atn0LKHd0CVdJvJyuN2S5lHjTwvUY69RZBUUCWw9BGHJJauHc74wHAgy0RUSDgghFH0modxcy4e3/EQzgtVWmChNXOVvKI21U6yE67p67GkM8SyPyEYchL9i9pSJLn5Vosh/TPmcoUTYrlK7jASsRkTBWZNmqo2ANeKpS6GnXU2p31KLsm3+9jjshKYkgobOAPyFKaqSOaIUMTlKysXIScZ1p3JIDS/7wJZWiC9h6jJc9/n9Cu6Kr0JyHM93kjsCp7CPDJsZ8c0wPghyzp/MaYeenKKjj+GNw6apYAm5tOgBYQMA4NdnipfMMVM+xUp5DPwTGNxBSbW0JbFoatDjbbPxDM+uzOexx0IMdSu8lxPS77LdxLoQGJD3Zmy5/Nl/mNyZOOHNuGg6a9GVA5RbOSOzV055AE0RMe501Htbu6V0SqIROg5Nc1cIkVP231RkZZpKh9u82VRMisNHnGF7oVD0hiB+cNzgYJpk+2PntB7WNyis0L1uYRR6qCJ6C5p4M2ut8GERCTKmU820XvxRs1ExeZZW9B6cHaYApvI0eQx
 wsaOEcng
 M+OT0baT1GSUy1w63OD+4ribZZvT9cFJQs4vX40nUHljutk4zl4FB+KQmbQcWOjwsUsNojqKmFTgtdZWzaxNk3Lbp/yBqcNbhhPLBI2/CZYj0GyHeTovXtodsx9h6fwYctIVOqLL3CqsV97Ec/2EVX/zOQijNiVZdhmjnMmlEf089O6fjqV8yLCr5lf26gRHlOAH0t4A0bwFmbqnnoFsYvIv1kdknDUNtTTzvGBvdnljsXKUuzzDAbjt5LpxJzbevsqND1bTPCfFF9o8WbApXce/decjcghrIVkCdFZwyAZFpqTdMw82CjzQh/mkwoRIT2BBgwaz9NgrkzvCVeKXxcNhwzultdX3lDMKO2RZRlEzGwyFypaaVgDQnLWD958ikjhLt3DVXpaC/CTiYfDTwI016NqrZ00kbm7x4m5+9rO7Gs/4S43At6kRgx0EyGXvh3RaiGhDZtJ0VdrPDbSnwT0A5CM5WKf7OlReh2OIUerz6B74wCBq2x9xz3p2Bpnf5NLRxg7yu0zlradwUMg03GxcZYEl2Rr8lCVW4rg4DDS48icLgLs3x3C9FJk0EFL0gwC+6oMXbhS68aHkCDOfwy0TVZ99/mxF8Zs2LyZ+niFRIiAHC0iz6uzrnZWqG4OdSquf9IGobwfBj/9B72VYkGvDOLkX09oXPqup+bpcIF84zxL6riqPEtggKsBwM9coAO/UBPIIzORZWpLZ5xtvd6XNwtK7KHFysZK4BGXkIGPudqXs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2727818492791952956==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: add a prog_tests runner for memcg_ops_lockholder

TL;DR: Comment, file header and commit message may be inaccurate: the kernfs
notify worker likely holds only kernfs_supers_rwsem, not both kernfs locks.
The test itself still works.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c

[ ... ]

> +	/*
> +	 * The notify worker delivers with both kernfs locks held for read, and
> +	 * inotify_init1() records the memcg this task is in as the one that
> +	 * pays for the delivery.
> +	 */
> +	if (watch_memory_events())
> +		_exit(1);

Is this comment accurate for the tree this series is based on?  The same
wording appears in the file header ("while it holds the cgroupfs locks") and
in the commit message ("the kernfs notify worker delivers the events holding
cgroupfs read locks").

Commit 23985e2b1f31 ("kernfs: don't hold kernfs_rwsem across notification
delivery") is an ancestor of this commit, and kernfs_notify_workfn() now
takes only kernfs_supers_rwsem around the fsnotify() delivery:

    down_read(&root->kernfs_supers_rwsem);
    list_for_each_entry(info, &root->supers, node) {
        ...
        fsnotify(FS_MODIFY | FS_EVENT_ON_CHILD, inode, ...);
        ...
    }
    up_read(&root->kernfs_supers_rwsem);

kernfs_rwsem is only held on the child's own mkdir()/rmdir() churn path, so
the deferrals seen from the worker come from kernfs_supers_rwsem alone.  The
test still works since the sample tracks both addresses, but should the
comment, the file header and the commit message say that the worker holds
kernfs_supers_rwsem rather than both kernfs locks?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============2727818492791952956==--

