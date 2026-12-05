Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51C5D606A32C
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 00:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O18uVyuH
Received: by kanga.kvack.org (Postfix)
	id 5D3D06B05B1; Fri,  4 Dec 2026 19:48:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 584CD6B05B2; Fri,  4 Dec 2026 19:48:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 472CA6B05B3; Fri,  4 Dec 2026 19:48:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 23C6E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:48:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A1D181A04B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:48:09 +0000 (UTC)
X-FDA: 85508092698.11.595A01D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 12E614000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:48:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O18uVyuH;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796431688;
	b=YPovut0b8zenJI7UqIKD/zANVxKazrBXJj/+ejK6nnF32hsg2v/9j/G1DU3FSS28CD+GiY
	n8xdU5cl9jo9O6/Y7EhTVjuTEgBYsh30E8raUJnDWiGRbJrdRkpcC8+q52M9LRgCILbJoN
	hcvvjf6va+ambIWPjRhNNZpnLdIU0W8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796431688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TpfDWzbt+IVopPG268wkarE10d5X4awpSb12FusfeD4=;
	b=NrToHTd5HSy5x+hEV0dclFUvAtDs4Tkwc0lxGQRrm8kgbENx4OYn5LxlPK3siBYAUIk4Up
	UhwzV5GIyjRIrPz2AoTTfWHK+bybTfALys5Nsi1X/lxEGubZLEdtUszT4y7uGSYWB/P1Uz
	XRFYbGzgug2bLy9WjYCcZFegjyDOqdg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O18uVyuH;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7AC03605D0;
	Sat,  5 Dec 2026 00:48:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB891F0092B;
	Sat,  5 Dec 2026 00:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431687;
	bh=TpfDWzbt+IVopPG268wkarE10d5X4awpSb12FusfeD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O18uVyuHDkHj+q0DHKizSZO+aM1kpyXgR/DBJJ5hvZm/i50wEvBwYKlDzptoo00gh
	 hAjalYCFTNgiqdggosIM3z9x8Kwt7MfFgVtVMC43ictC1P3ozT6gtTISk5hlc3ZOsa
	 UXgvtJpJyvSSsSkKDjm2XjywoHFmPypnDGAMOOr45gwAtv4QCAvMyxXhDQHxiD/Bzn
	 0kBgrkbRaMnm8vBUj+uVBZqAvXwRXhV3FTOAGaoJb97pgJ2+XyaxVq6rH47e7fop8o
	 K7LyqBH9hTIApmEbBhYe5wPg2MEzbT0K6BfOLwpGese6zYg7cehlnlffw++V5MeFDO
	 6AC+zUf4h76sg==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	linux-mm@kvack.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Date: Fri,  4 Dec 2026 16:47:58 -0800
Message-ID: <20261205004759.95227-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205004602.95055-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 12E614000B
X-Stat-Signature: s38teb3xdf3kw6oph4ttnqzghmhiznz4
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796431687-780448
X-HE-Meta: U2FsdGVkX18ZFNJUEXWYrkBwanBJv3EAZSRGJ2oH4JDvnclkDTtCpFdwg1REkwSGJnd+vrKjCQFZxQ0LNpjhnwOrw8N8/jcnXO3XKgqVUCPYzVGCpxUYIYJyHnFEtX1bel4JI3EcfhzyWDXOJ9p/f0kVYE0nUy7PAJr45tmlCYSn75a/JUzROTozJDcpGaeQY5T3gMD1Cy5Pjru7wjZisMKIYZBXWHEageQP+hT2iNcUHVrVVHsPNTCb4fJDQKF8eRFbIz2W2fMGWlaIJfGVTO+A48NUJqzi/pyfFizJ3idzD8Zyu8D+wXB28ODo1juhe2xWbX0Cg5RN5p5VvvVezQVNmhycRJULUzkcA8G4ncmEq5jyxJ9Y6nNsFJTeKUpGQdNwBuKjWGGsnhHip81JiK1UV8K7WmCfMuSt/IGek1iO3Y+JpKZRmZ2EqkY+JCfJ1G23P10++DQ2PFNmyJNEYdvrBKOxozbqPf5if2XwQhooeTBLjzAahCeNuzFmueBt2lGqSCABdRJW146e2YK0p4xlO8SJhgQ8h1S+ToZxnaL96FRgaHGSFC2eIwSPpB6HMhPW/fdz0eVSJoi3KExStfKZ7ATXwqV4VQX1AGGzAgfIWB6jlPHk62OckBxcbGLYGEQaVUJl0Ntu9zJZCNs9YHFQgUymPNTA8L2INEKUbHxQEGvmttnkjQ+Mw0Q5I4sj24W7t+mZ52druS2KFouYT3PzL2HKhsB5kwmhLYJ972iH2w/Y9+EsfCpF514/1oiDNgHwwQQk+Di/KxUJoSGAhLBQ3SM2aazKWQE1YrLPXQUHjbHDxSls1lD1ve28eTvrqw84Sd8piY2OyN+/jNUKhY9mEOYysnPRf8cF12z2oAHFad0yUcJpDytL/xoRgXFi16zyTHOzkMCmjDojNxlnwvi3dH9kx0YljZBaPxjRsaoQoK4dH5YBZXEB3kETzzAOyVRFZRVcXKE6xYIkmwE
 JoK6b1v+
 +VDW4A84JOq6cj1VHfdfWifahKZ6KkUQQLwdxI/j/mzkHYT/H50iDdGMVb6L0ljDtBHord/7ILdhbifHpBh3GT74cx/daSV/fDx0SsOV6W5W8d5gpXIum3d0Wjxq378YAeULMhj56diJbzy9AlCzwECzSk3HUctKMlXYeNb+aMOWWeUWD3i4cuQPvpNMQ/XOqE56b5aO9qohuxRQrNHQshlUK+RLkS5TOiNDvHgAhSSkiut/zDgQBZFf6uxjqo4lhkgsYd2i6Bgc1NrwNvUPjK5IRaJdC3pgOLAiLGdI47YNYVFGGjm0L+zULnuPJ83d5p2yTXciCddFRpbF21TG57q72XfIFXFAiYqZF6P7Rp1i7doM3ZnaFXjgmEyOI+fgoFZ52UjRw/+QkhzJgPmaTzVYtR9yFzMK0l65vYvXqNdPS/TfuNpQwqnuUvjY6SPA4pVMhm+IsaqILxco=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 16:46:10 -0800 SJ Park <sj@kernel.org> wrote:

> On Fri,  4 Dec 2026 07:32:14 -0800 Usama Arif <usama.arif@linux.dev> wrote:
> 
> > On Fri, 4 Dec 2026 15:14:02 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> [...]
> > Also this is a slightly broader topic. I always used to send non fixes
> > on top of mm-new. Should I still do this?
> > 
> > I see mm-new, but then I also see feature branches in [2] (or is that
> > just sub system fixes?). [2] also doesnt have a zswap tree.
> 
> I'm thinking T: for the source files on MAINTAINERS file as the fundamental
> guideline.  For this case, the T: for mm/shmem.c in MAINTAINERS file is
> git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next.
> 
> Obviously there could be corner cases and complex dependencies that make a
> single rule can't fit all, though.

FWIW, I think the plan in this mail [1] is what currently implemented, and
therefore useful for understanding the current process.

[1] https://lore.kernel.org/bed81e01-7303-4957-bd7d-38e3a094e96f@kernel.org/


Thanks,
SJ

[...]

