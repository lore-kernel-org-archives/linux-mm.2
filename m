Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8A27606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1zg0h3Q
Received: by kanga.kvack.org (Postfix)
	id 5AC666B05B1; Thu,  3 Dec 2026 10:43:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55C666B05B5; Thu,  3 Dec 2026 10:43:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 499526B05BB; Thu,  3 Dec 2026 10:43:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 271856B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:43:08 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 369CF40751
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:43:06 +0000 (UTC)
X-FDA: 85503090372.25.8FD9536
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8EFA5A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:43:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B1zg0h3Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312584;
	b=1M+mwW0218vmFBAaEwTqnzZwY4IrBejrLh3FAoKaFyxYNqWH5AcRxKdhZrP8zP+mTB9S5A
	grLdK2nCkpITEelDm2M/wIWJO4ay+hDl0eQBdAcaW5fJK8qtOtL5/1BeMnCRL+TxW7b2w2
	QDduW6G3Qlo/ySaY836ndmdDqs4b1rs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uG5zQdN+e6k2/2DcULxuqDtKtvkcGidc4SDAgr/DzAA=;
	b=INLyXmCETnaw4pK8yUrKTdPMieFq2XtJB6iE1dfg1x/cLyK91JP2UlLP0q8N7iOediozsJ
	F66WBWgf9Xku6ovggAWZYoQJBeFEF19ZlxeE5SpUDFWg+Iy2L1bfXEYoV/7FcgkTr10GEP
	gpBuYo/N7JSaVZ7UHmiVGrgje9RWJeE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B1zg0h3Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 64969629F7;
	Thu,  3 Dec 2026 15:43:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32011F00896;
	Thu,  3 Dec 2026 15:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312583;
	bh=uG5zQdN+e6k2/2DcULxuqDtKtvkcGidc4SDAgr/DzAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B1zg0h3QbG19rn7ImtZgksP51kUVRf9SQ9KPyqWCPbMbnVVUnTDwDDNgpsJy/7fY7
	 yFmJ+dkC5/oyQV1RLijXBdAFGw922U9g0ZI2VIlf6v8K/lY4uyX7u8rV1rxLbnkwkB
	 gDW8IQyB28s4/QvgyM2xeEbSEsbgBBd6jOksqK7Ne1FvGKX0UtDiO96qLnb3wLZ8Hw
	 N4amowvSTKKC+deX0fIHbk+jwa7btRE/LOaDS7U1ATiqaS4NSUKnhFOgmRv3FJYBCH
	 sy33ZkRSdL15R7r9D7wTGmViMaMeF1cEUERVy9SRhPgW6L02Ak6B/FEgKMRBDaUOdz
	 pjQRQVMFFhcFw==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Thu,  3 Dec 2026 07:42:55 -0800
Message-ID: <20261203154256.733792-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 8EFA5A0012
X-Stat-Signature: wx3fjk54a5oaq5efmp8t9didhjfxnh7o
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796312584-625652
X-HE-Meta: U2FsdGVkX189l4Qetz3WBrik6StgJf22yf+08rmbsm7yBt9MIbs9HkC1OuB+Jsv8BS7eLoiNluiAQVF7z8NQpSJHvr9xVoU0wpXSQyenS0PeboFcxHE7V3g4gePoU23xC2BupVBnp70pHukqEQrCPhxrIb2UZYcQp/jC7f4zhlXH4LWmY1XP9s7V8ANDkxChmC5Vyi3vuMzCIfUAoT/Lb32uAJmQlsCiaT6MQ7jU0hMFRSc43tZHkLMADWBfwa1ndGGEm3GimhEKtrFOaJ1GbpvUbSgRuaJBFusIWpBW4lLAugKTR19tvj3VGebvp6dZZ5PDhQfXAVx/r/5HDFyQrNQxIqkWMXRrWueHvnQG9nwyiwZhxBYO2tWWN0cf6i9UxVAGnCraDN4A6qUOSndJ+uEjcEdACVJZfvH60ZIel6xIaW5DZeFnooWFxybTWA9mDy3kGh0XM4vleicyzgaS58VMztBrQFqZvP/OYsKoUpooa35NQ6j9Kjg2tR73gsmVsCf7fuR502tERngb4Gl37F5RKeXf08Wr5YcF0xvmr6hJCkLIuH8ofw+8o4kFkXCbRxxQWyKtUvn2rbcg1hfmzWlcrk5djEDg5At36B7qjMSxSM+GzioYbL0OgG27a9XIpkNYlqvMf635gW5b0lBWIiZAW+cK/3D3yhcIqFSmEhjcnid0s9RxfuoS14Qffma9g5cA+MV/JMx/1CJLfBy/NXC4eQsg2L4KcPwXeYucn9I6yHNAGJ/1IU/9JgBo41JZbqS/kR3IjqRinW1R2ALjmOyv8AswDawZvUlsYwR9pe72AlyWYiShq9zVUAC8eCav1Mmoj78YSYtRSbHT6uhtz4DuB2dL5FYfa/UOV3fPWAW4apRIRfKJCOAvLe4g5gMv9kFH6FeS9gxTYNyuRPCaRqw/WFLOHUi+EH0QgWHTJJVzMKUZvzQmvq0wHbnARCbBCOHruZcIP8OHWoYWLnw
 qQkZdrbf
 c5k0Hvi+/lQLwhM6PGkUP1hqVm1L8fGjnVTc+Sz/z2ErhhVJaP433dEEqw8RsAUzCm2eBJfBP27S0Fk0umyb41qw9V5nm8y/FoXZc512bgCOToxmc1sO6didSRYICmp2FdaIN3QwqSYhX7ypyktAjOTdviU/dETcKFPtf2HomibD9eFTtuAWf3jY/O4a62c5qwBxYQBiaWBTBG4ERgyG2mfTl+pnZC53Jg2ybnHT3JRWI8T7SZFRL58q6tJ+ALcmzMLMFt2h7qQOvET81wJRTxR2Tk2sMe7uRvkrr3dgaAmLhCAqvPwevg/o+cZJ3g60LHJK/hyMPNTc8LILK9yVh388w/I2+qfEHqdSeQvrJjMmyJ53Gq8+F4OyB9Pfx/QyyNepSRvXZPMmKwWBoH1ULb4xGrb4CYP1Qlp2UAMl/3jgd6qsjGwJ4pR4xyGU3KJy+UxGhM+fsdbGc52s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 07:08:16 -0800 SJ Park <sj@kernel.org> wrote:

> DAMOS access pattern and core filters are treated as a primary and a
> secondary target region selection method, respectively.  DAMOS target
> regions are initially selected with the access pattern.  Later core
> filters are applied additionally when needed, in the middle of lower
> level operations.  DAMOS quota goal type eligible_mem_bp is ignoring the
> core filters.
> 
> Core filters are effectively applied on all places that
> damos_access_pattern is applied, except the eligible_mem_bp DAMOS quota
> goal type handling.
> 
> Promote DAMOS core filters to a primary target selection method.  Use it
> in the central high level place that the damos_access_pattern is
> handled. Split out damos_access_pattern to a function and call it
> directly from the eligible_mem_bp handling, to keep the old behavior.
> 
> Remove unit tests that were too duplicated and will fail after the
> change, via patch 1.  Make the promotion via patch 2.  Clarify the
> changed eligible_mem_bp behavior on the kernel-doc comment, via patch 3.

Sashiko found [1] a few things that are better to be fixed.  I will post a new
version with the fixes.

[1] https://lore.kernel.org/20261203154045.733625-1-sj@kernel.org


Thanks,
SJ

[...]

