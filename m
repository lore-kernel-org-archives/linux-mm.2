Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DA99606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=B9nCgeoF
Received: by kanga.kvack.org (Postfix)
	id 1A0996B05FC; Wed,  9 Dec 2026 20:37:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17D7A6B05FD; Wed,  9 Dec 2026 20:37:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08EAD6B05FE; Wed,  9 Dec 2026 20:37:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C88F06B05FC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:37:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ECF8D1405CE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:59 +0000 (UTC)
X-FDA: 85526359758.01.A563F21
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5F620140010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:56 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=B9nCgeoF;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866618;
	b=o53m+x16Zjh3TWyXIg8mNX3PcAI2LBhKbFMfU74OKIK8hmXMrg/gH094VljB1WYDwJmKrh
	XHhgFrJ7Z0eqLdba2dJPl/0+Ys8pwzUuv7g8xaiwIq8WeKekGCjuiqEjNSAcfKCYTcOuZO
	/BxKC6Wqs/Rr4im34/qHq6BvLf4Sb0M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6UrkCmv8gl6D/EKrsWXlTAKnpyPn6VKcKHpOeMkbvks=;
	b=NVCJ5nIeA3qmjgaiyXkNieiyTudDeJ5OFzA8jqprcvB7n3NhakHdBT2IW7ATp2QL+s1i3V
	+5uAjy5sL02lnwPEc9UReLRso4bvpbfwRpCfdGz4TOEgaZcLNcha8i+wzC+97AI3bgtrvf
	/UauYcBE99GKmjR4qu00mlz0gT/Ll+g=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=B9nCgeoF;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866612; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=6UrkCmv8gl6D/EKrsWXlTAKnpyPn6VKcKHpOeMkbvks=;
	b=B9nCgeoFPA+StFd8fo6uPWKW637yYJY1SQEDc+DkDJI7ObPMt9HpawovpipbukTF76G2EdsxRepHbJ2Z7++aOB5F9IcMrDkP+58XRv8CdkeQLVkVM2GHCszLNcgDDD+xjpKmli/4pHkh/bhb4jNOut2fN5jVC8ZTenN5iUTaHjE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxumq_1796866607;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxumq_1796866607 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:49 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] various fixes for shmem
Date: Thu, 10 Dec 2026 09:36:33 +0800
Message-ID: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5F620140010
X-Rspam-User:
X-Stat-Signature: d3asq6d9ndhtourhrzxbcyjqzrye6crn
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796866616-528012
X-HE-Meta: U2FsdGVkX1/gYw0aTex3wUyPcPLV4MNb8tESpBfbd7BS7o9/pU4qj3C24G89Oa/43G0K/uUMx6z6UQD+muNB8D70xAlZlOPOz7i0foSERcvLOHn1KsEGV6h09OA49rymiXq+0CvWIMC1qnr2+ZsfPkOdu3e5hhcPGyZ0sRs70BQzxYaI3kpsH+QVUSFAxAAN3jZr7HgcCNSPNaK6txWWdg8XfWlpxd/TKjVk1mpjTmN2YmdjHP+zmzL/pQJYl78WusHD51s2CKKyWtatQDlw6PxAsTmfnXnxxnK4bHuapklVRRLqrUMD+OA2m39p5FLRPhOjQpu942S7wL4AbaLXp2GUyAHkimop7m85ThxXJn0CTPljrqacTuCQglRssjPxXQ0wt+N38Stmed/6mrszNpEfgdmschtGmu6Duz5CcVuAMSUwnYBlOiKF+SSxD4YFvUfdvjyLGVjsYNf7O9322J8JPgtqlbBIuuGeoxyvpA4pbqcsEnOYeeoDyk9eRqLTguSGaPWY17JWR/jh92i3YA1OZf0vnhy7+FO2dJxB7ieUVS2cSl3Zs/zz/zAOf7Rh4E+LB5VLZUp/VZoQVP8hHlOu0F/vlnDKugYNgHkmejWMm3UFajSkICEYP4bL7YUMh4DeJCE5VlzvZ94GwvRHdBWQLDaQ/EYmvtAgSrKEnSFt90s/PmIU8GUfKS4R7Hkfc7D3jBgG1HZEoCfQ4cw+CSDk0AD/ie9zF8F4p1vv+awMn2vd/KM+QF2W7TyW2IXm66zpOEA5LooWeY1hCx0iBLQaMVl9GfPQGz7ccxGWEpgM0vSSyirOVNwuCIDnnaBejqiW11oi+aOro1ldOiBJWr7fGElNusn+wUWj1k6/n7D/+Uej1b3FyrnKrB93bBNCCV0nmaffCPliTO+3oDk7AcDgxMfme8Zdeo4lXXJOtPAsWmnr+9my6l4/fBg1AaNWUD5+NrKYMqbL0oVBOUb
 d0XD3509
 enOWYVGVy11kqmtaBCTJ5yQjNC3XfE+yvtfCSaeAfVLtE+rDSYzU2QUm/ieAEkl/Ta5TyQLe1cnjOf1D8k3tQQc3+yGHyTKLeH43FuIYSPeZjo3u10lF9lWq0mxz5Cbezv3R1bspKJTr5Pbr5mA+37xmrAgDA5b/7LdYzT7k2XE5PAmfxnyoBsjjSIKYLIbIfHByxcUOteutKLx5eb2ZsYKMZR+Iif+CFU7mZX6GLZOgXRqOY9t6Slk2yiecYJekOGeARNgzAkMGoiOvPO1MQQBZUpoYzjpDldhK2ZVYnYjlRDQZwHvlKLqWCE1IL7EBnHnIdpWiJ09ydQvYfwYr4T3XXLTR8p+j08hZLLRth/uhLA8op/pI5FVufoYqwgTPh0KaUwy/beowu0gWIALxJIBXpsPyTrCFHaoKh9ImGN99WdotBF8DaCdxcrnV9gFPgR5b+a787Lxga5bqRmxngNsWg7yDeIukP7nCOkwAnVJpcIbbJzIXb0Fste5giZupv3wwW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are various fixes for shmem reported by sashiko, and most are hard
to hit in practice, so there is no urgency. Please see the details in
each patch. Thanks.

Did various shmem testing: swapin, swapout, swapin-error injection, and
the mm selftests. No issues found.

Changes from v2:
 - Collect reviewed tag from David. Thanks.
 - Rebase on the core.git/shmem-7.5.misc branch.

Changes from v1:
 - Collect reviewed tags from Nhat and Jose. Thanks.
 - Propagate errors from shmem_set_folio_swapin_error(), reported by
   sashiko.
 - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.

Baolin Wang (4):
  mm: shmem: exclude swapin-error markers from swap usage
  mm: shmem: poison the full folio range on swapin error
  mm: shmem: retry swapin when the swap slot disappears
  mm: shmem: avoid NULL pointer arithmetic for casefold flag

 mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 18 deletions(-)

-- 
2.47.3


