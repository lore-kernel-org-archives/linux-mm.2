Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEF70606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoFJ2lkO
Received: by kanga.kvack.org (Postfix)
	id 9E3306B05D4; Sat, 19 Dec 2026 08:04:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BB916B05D5; Sat, 19 Dec 2026 08:04:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D07E6B05D6; Sat, 19 Dec 2026 08:04:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EE68A6B05D4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:04:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B615CC0D62
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:04:38 +0000 (UTC)
X-FDA: 85560751836.15.E4725F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id E814210000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:04:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IoFJ2lkO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685477;
	b=sBIe0B7xKAn9JB6wMvoHFxgxfTGk0sKXhDtV91u5geFHiJIFgjZGkJx305NZj9Uldd1mEB
	m5DCK90Bsg1CZLC8ahm4RXjPyY6ygzAYhKrsG0ZFUO74kg4j7gHvMoFkK0C4jGMrkxQP8K
	CLpVyz6TjgQkzGhd8j2R98FZNQ3uS2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=;
	b=lyoLahYJG6fGBatHp5TjaVad1nEjC9Y5vxSq5qHdF9l2Rv+ixLAMvsJHDAZND3rrIlZqek
	TyavUHJOadLLv8KUG0O2q1yLRhDUd5oZGXkicR5hExl6JASLYnm38Y5QGA7fjeB1c3GV5B
	dRZPo17C0CGF0Y3P0qw+jSZ4gq28VC0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IoFJ2lkO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C1A144566;
	Sat, 19 Dec 2026 13:04:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E511F000D9;
	Sat, 19 Dec 2026 13:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685475;
	bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IoFJ2lkOqCY86BGD2OXhf9kXOXZdz98pN/zmxaeGUXP+3kj3fFLDScvKqHgqk0+2+
	 ZnQCXgP7hIQs9Yr+I9lSKMRNnf2X+cA9uDuz3UP0Si40tD7ODiHKL3DIaUFLZXmzha
	 x/eTuH+MOmWCijgmschnlBEaCVNLB1lTHspwPdfq2gaB85rAp1hy9htO8awopimxwt
	 u/ryMzHM0vT1KNK34SUn9PMtT+NrLeXV2+Ml/TUujlVUjGN48bD83biyckrVEx8qZo
	 W4Uab/cLBaHm3/v5ePZPR8u/tmiPQU/XvpjwBPUEhznoeTYXUTYlMjeFZBWXla/3Pd
	 xDDkRF5QQJnbg==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	=?utf-8?b?QWhlbGVuaWEgWmllbWlhxYRza2E=?= <nabijaczleweli@nabijaczleweli.xyz>,
	"Kir Kolyshkin" <kolyshkin@gmail.com>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 33/83] splice: read into the private pipe when filling a pipe from a file
Date: Sat, 19 Dec 2026 14:04:25 +0100
Message-ID: <20261219-krabben-geknackt-epochal-2285517035a6@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278577@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org> <sashiko-outbox-278577@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=940; i=brauner@kernel.org; h=from:subject:message-id; bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoDaruO+kK0j/06KJhKgytz+yYplA2YC/phVH okyNTxht+yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaA2gAKCRCOsFbVPuyx LeNxD/9jd9gnSIihx++hiVpvwvkEXAYkbuh6rECTXgSnab2rVy9URKKMpBrZoqzAKDV3HJ7sljS LuxIg4htMERDKrtTr5Y0Tm1lsepUpjiM6wrgKlDmfzRNqud7bZIKAGoO6apvOmE09TY4FBwb6qG kF4BC9fORPrH6pzX6GSX/6aiofFpqQ+nryorMFFTGIQ4Y+d01HRrt2TvMxDZ9kUBC1X+sFLF2+S tPUyzxWnZEXLCLWQZokR0ZNu/eQIChJNjrVysx1xXLAZbZpslpgk3q3EPC8OEVFgjjwXxUDp6wk e+C8cWV8CY4OE09lroo0DoN328DaTZQM40UOBnRf1eCbm5mJUe2/W8J+YSD/oQU3bu8F2tIyHX2 GN5aA+g2/+4uAm91c7Qp69hwbQA3SwCSwpHnJCLOyL4YMBGjpuQqP8qArE2pUYIoIY21KrOSrKx Kmvzid5M5AZLsO3lS1KDVB6MedmgpU6SoZxK3jm3/+zCopTHRKnD4OHjw8WzLuX836g6tSxx3xk ug/4PQFKVtSSq+3JXh3aczAPihW8lv1V944t3Rmf2Tv31VT+oRsLL+CqyzXwlhO4DzK6ilxaitL c1jPYJWGK7cwAJp93D2SORsEEX4nIScqGrm/rzSDScEKqL9+OH3Yfvg9ip5LL1I8hSdpmuQ89+M vi2
 WMCoyfDh
 WNgg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jpbqsxc9isdzpqm1k44geo63fkfdf1ef
X-Rspamd-Queue-Id: E814210000A
X-HE-Tag: 1797685476-312846
X-HE-Meta: U2FsdGVkX18ct8R0NYOTQBkwYOcQwxdq6VT3dwVjerwp2fQSAHZSxeFbxJE6DofjfqeWfQkWzzFOquDI0/xDxSPAmP43sCsgvXYbbdPxvV6zO6iVLJYHFK6wqQfIuwfxiOJc1ZgMeoOc+AprYyb5IDtrCRGQ/+LeRs3tq21B3UJXYNPdMSLMcJDZegCyaLsIO053IqquWYc6cmrHQ7m0ikGbwHMzh/QkGEWWSGVeSCRLEDcinjheNqbsjlqBiTnqAPjSKrYNoGkYkMktetaRCZWbVDNh0Gfqdsh4mJ/+cfp0YaBIyEiZmnlIEV++Dgq84Knk4zdjuysquzerL4l2onUXmi69L7n9QJirI/T53x3JiOwIGHBJ0RDOOGJwXALVw5r0ZqsueC0jWXpid8hCbjgKCl97XWKtu322HASkfE4W4+ZldiMkLpfhbbDlHNxQc3jYZDudprFokatkIvrHjC9COvnyS1UzIovNdH8ccWvAwaG78d0sK8it7BaCVfWTH6vaWlbnufc6rjmMGxSX8SKHTBaClpM1UrSzko9m+fRVT2uAcJ4teCml3y5dWgCK9cwqHpHkRvQCOzwJg5tKqzAFYMNJeldjXVIOptNOdOVCv0PjMYwqaRmwOY6rD6fJQFoDCCsMxaDSQ8WTg+ANXiL3q9rncEdk05Raztu2aQiPRl5r54KCOf9qPkXy9KrdkYZdmecMXRj9/IL/3+Bc5nhir/ow3cVMdkgfQ2nxXw8wE2/N3GgiokAVK3fIKxZjxeKIVHED1DTRmS2BOxTSu+hOBdbBSVqcrUJ2kn0uv0wKmK6OFB81YmVxsZwrVgUObanV0Jf+EicR3NR1vXHNJnKWmV93iE5+pgtLI4+y0SBM6TRhr8eZN1BftK9RLHOW+7ZgfHQnlahbWSUPhau1p0ebEyjeU6Bksza57EGtnwYCwRD7wvroGReGfrVd14wgxv+AFRBdoQ2719CXqQd
 bQrbG3st
 68sywBgG0v2KRrw8JdkLrPlgSiCb61vmtMduK2ZgHKcDpC+KBWq7nUr2Cp7EK7mCWkKpOs/p4Nt8H2sdNtmN8isxQ0vP8eE3Ra/PMhURDMeiNSGEFlilVspWvSAI/r6lzA9eyVCEPqNoprL0YyVzdykFwEY9zrgDqhTkxYf7mtIHf+a5UEAuq2YRfqwF/0a8ZLrGBs35vhRDhe6/ufK+nrWK7oSIIbkCUp5EG4joy4o6no4qZjaoCY6z944+cxBS3yjSlJys5Q6IpK/FqAijBJLv9+PKGYr/jwc21RC1hpdZHfhLDizyRfHOpMqpgQYgqRYg7aTzPyTvY9K5coaTN2yaJufilg3dWFdZg9hFbF5llueilr/vxgCzBNdvpO8D6IgSb0eU6O9lT9tUQ2c+ltPnsSqyirUc77Jfh74qTU5K+FxX2tv4dbpxFzS4zHGWIEnWRRi4RGj3GEHdu/GrW+tLloTdoPjD62ccEj0RM2coZ4ma8BcIoLDzu81H1y9/u1Jint0Qmyji7XZI1Vk8yZVkc5z5Ri+yr285v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:49:53PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does splice_read_slots() under-reserve slots for /dev/fuse scatter-gather
> direct I/O writes?

_Maybe_, for /dev/fuse the number of buffers doesn't follow from len. It could
use all free slots of the pipe like on mainline. But I hate this FUSE codepath
with a passion and it should be git rm -rfed.

> [Severity: High]
> Can the PIPE_HOLD_BUFS (256-slot) cap in __pipe_reserve() break splice()
> from /dev/fuse on pipes enlarged via F_SETPIPE_SZ?

Indeed. Good catch! /dev/fuse fails instead of returning a short count
so it can't be capped either. Same fix as above.

> [Severity: Medium]
> Will setting PIPE_NOSPACE right before pipe_end_reserve() unconditionally
> take wr_wait.lock on every short splice when opipe is not full?

Intentional. That wakeup is the EPOLLOUT edge an EPOLLET caller needs
after a short count.

