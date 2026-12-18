Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE179606A6A4
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbt6REbV
Received: by kanga.kvack.org (Postfix)
	id 1E9FE6B05EA; Fri, 18 Dec 2026 14:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 173C26B05EB; Fri, 18 Dec 2026 14:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F091D6B05EC; Fri, 18 Dec 2026 14:20:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B89A96B05EA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:13 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1913A1A0974
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:13 +0000 (UTC)
X-FDA: 85558069506.05.26951F8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 500B140003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tbt6REbV;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621611;
	b=VM6b/0vLQMVoA7KuSSNmlzqiUeCZDc2wWoynG0qfSNKN79eRMcOOviqScncr+hOKA7xXVU
	gX4riE4SxO19eBC3YcrkAL3PLgBo4M7tX4mSDT5yjz2EgH1kN0tvcHQZzScBaB6gkTnFbH
	3pUFbeku5opKw6PWZDjmbpsDgZakffk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xKphHX/T6TLEv1Vay1nosBUjnr8AmOVKF7eB4acBaiE=;
	b=2hhWpnuRzxalPQfhC4ZPhwjIkd+RrLzjIpihbzyOCn2JpYMdWhNfMVasYxrJO19emOj1Kg
	GhaFRxgSvh0jRZmWredAURZ/J2obyXwURyNaL+2c0fmEo9YP9qaYk5VFInaQTlOjT/vQAR
	/A4lKqPJVi/x9NLw0N8qhJIj/92Vq8s=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tbt6REbV;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D99EF62E54;
	Fri, 18 Dec 2026 19:20:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4623E1F000DB;
	Fri, 18 Dec 2026 19:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621610;
	bh=xKphHX/T6TLEv1Vay1nosBUjnr8AmOVKF7eB4acBaiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Tbt6REbV1JeZWQDvXpIVi1CHSqJ0Nvl809rRbCL3Er96Kdf2S/co3L7xVVWUROqYF
	 jNzmB7XT8y11EUIypGsTRE2tp+WJKSf2y/GztVE6wzVu2RK6Cv/CB5bsVNjZR4cu78
	 AAbRy3YCvQyXUlUKpVoftlvBzpx+ey7t2a8MYu77AHNvgjvbxdbweLX35z0/R8x1h4
	 8UxjAkdGrJ4HxAJxi4CRiplVAS72cszB8CUVNO7jYWlGQdkA45esU4la1OczwUWzYo
	 y24I8sy0VdusdwcKnmv4Q2n83amFZ+vc7Ow/mDxj+kLR7qhhiaiWOSAXUegVnoa0Uf
	 k+2U0dsZpEg7A==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:10 +0100
Subject: [PATCH RFC 12/83] pipe: don't needlessly zero the page arrays of
 the pool
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-12-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1471; i=brauner@kernel.org;
 h=from:subject:message-id; bh=HYEwEBNtxszB3iJynmk8uISZHpPDkVCCmNODOpcsYk4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaxVup3K/8dAF4G1K88kstCFFzRRO9GIq06e
 K84HtIIvZ2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGsQAKCRCOsFbVPuyx
 LbI+EAC9rGIbfej4otWZ34omH9KlLV8SIUdA+j8u023GtOm56HcSA9Sb8q9rbeNQThtZ+OZmPLr
 2pXVFOYrq15YsYzAeU8Ie0NBYcAlIthIwuYbuEoSPPoI/+e2MgvmQw4rJrUKSTV1FJaGgazQSAo
 RivH2nY+Ue5TMewtNCq8Hn8+M79tHSUHED3ExofupIpTCq/ATzC0sOEdSx2BvzTqWDHATfV/hv1
 6Y8Ufv/rBQWioGgUnvBjyma4p4BrYGtH4h+wsIrmFZpk7Z/5JchBYOdD6afFAkCX1j9aMHw1NtF
 qLk5MtyXtKN8sPlu7r++9oEYM1XxY72OqslHrmy8Fiv9Pst91jmqCpJPxJlQIJHFRjg68m4tsU/
 TyxM7AzWkp31m6wVaxUWUJ2LuJPzbyF42QyU2HPJKIWm6otFLBBDss/MjXtqFIersv2kXDAaxc7
 RIsWL39bPl8iFhpyGXLkWtHfARd3rRvxJfNEoaM9JcsbxOIlnGC1rqLg/bCwKXypA3PkzKRSkvv
 r4px6Eb3AjPHdFVYNejmkEy1odC9WrxQf1XbdMb5mKpUaKaBXmc4LzQ1X82/tnbImDyWIm1Qfau
 O0iBbF3X/R7Ktrps+G9fajbwxtqHgeqFqIoUS9GASZmQgx5BkflLJbLGZ+/8kGjA8747ASwbhqT
 poeh9vCJ2fZ6DYQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: nq5qq9dsermx93s6awxmp5jdcow8781o
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 500B140003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797621611-981662
X-HE-Meta: U2FsdGVkX1/I6VJF6sEzXwnSNMb4sbyJFris+0Lf5ODZ21fCHFua33zS2anxB3Z9cdWT6eWbRoXqfWlEitu2mM+CNK8pJU7cqMEGOF/yif2JCmFJ77HS1Ksn6MMst6H5kQc0tGhv6uo7qhI1ZfQoAUc+xVNftRoNU2KpK+gyylY1Y0GBEH9hqXQNTt142dDOdmwyNhIasFtbwd9YY6f0D4diCeMlBPyz6kYTd3kbjgGnIpxzmUv7GcGKammEYdE2s+9LZWEjyzR8rq9K9bT0TITsUhY9ATn9YZBEsoFh74LFTSPb3l2VFQ4sznLZCFxxeYQLrQunKkLO64BnubvMIr2EZ/+uJu8gisTs9ldPQ8QTV+A6QgNnWa8f0cvv44k3b7itfY7kA403DmnoTflp6sQ4fCFscPkX+mHplXaQ745/SjFR1A1J7umyBASaHm4UCYNl8rPdDApBjKLRWDywBBF0lgimZKZxPzW+++b5fQi2wun/fv/dNw0SDld/cTJig6TcaACEgbLynUUe7bo/XiIphWGO2gQ9TBs1V8MafZtpNHqvWW0Jxy6aEmB/cTG0V/PypAhRU9boBfKrr7CEi4gGcZcKsxCVBau7Uxb5D0jYu6hqOg9YRBBjBV5ihrLQKZcj8m//MsVpprDVVesZ/eLuQCon8SIuSY4TAgv5ChplqgotlHmI/zEkMTQ3H97En92yowTGgS54N7MoZHKyezq/VJcHApuheJ5Reqpkn/eGhOXTW6XXR8yh0bworgsJLN+Avgozi3UURu3QTKuVRALjzgthuUvSZfIMH83wUB7Zo1zBWixlcpL7AxZTbyUc3VcVe0oc5Z/ir4NziQxBnlqJfOj5jck7fuNggVwdHFnWgvD2vPM13sW8MWB7+2DdSLKSuobb+SIozt6QizWU+4Q693rHRkrrdrClNy59YTl3CkHBpO/Bc5AawfVWWjDEQWOwLa9yzM3Fjx17Bx0
 I3Nf57QW
 GGsPHET8PlAWqQXHGmkx4YtG4eaj6YDJ5EULsOOyflfd5BmoMpEsCkOL8w+FJsyxYB897dDc+62+ha97BZj0lSX0J/6K5Uk0rsDXUpT1n9iOs0ZzwyRXB2V3gMSorPwybXkMIiQ9/bzwezqzoy8NvECJTlUo9IEeRdFMaLO91OPMVt+LtZxT4tk26dypZ8VMSbt3WnZlUQkrM/pZ6nAC4WpAJ/hF+4UJXZa8ZY4W2pjwfm0TyBQMqEsP9Yq2INvEfgyxMAT60cmQsg++81niQ2BliWdTht5FbH8Jhrn4xaZLg9jilsK15zAvXWHvSUzM/JGXw+cwIHYLpjhtvS3sNZctDKi4TnM77n2hTcQor8nLbv6za32394FpaiCQfK/zyC6Qc0e+Y5g7ybAjbgV0O9VlRHtc0x0KOkbxlODqMmBtoSjQ1as0FhCRq4b2vs2P2wjQXp2U3ElGbsMmIeOQsuwxmaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anon_pipe_prefill_and_lock() and anon_pipe_trim_and_unlock() both keep
an array of pages on the stack. With CONFIG_INIT_STACK_ALL_ZERO that is
initialized to zero on every call. So that happens once when a write
starts and once when a read or a write is done. Both only look at the
entries that they have set before. So mark both as __uninitialized.

This gets rid of 41 instructions for a write() and the read() of it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b5eea3a991c9..d0903aa16a84 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -140,7 +140,7 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
  */
 static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t total_len)
 {
-	struct page *pages[PIPE_PREALLOC_MAX];
+	struct page *pages[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int want, have, need, n = 0;
 
 	want = min_t(unsigned int, DIV_ROUND_UP(total_len, PAGE_SIZE),
@@ -180,7 +180,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t tota
  */
 static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 {
-	struct page *excess[PIPE_PREALLOC_MAX];
+	struct page *excess[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int nexcess = 0;
 
 	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)

-- 
2.53.0


