Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDEEF606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOjkqf7K
Received: by kanga.kvack.org (Postfix)
	id D82906B05C0; Thu,  3 Dec 2026 10:32:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D33086B05C4; Thu,  3 Dec 2026 10:32:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C21FA6B05C5; Thu,  3 Dec 2026 10:32:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A98456B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:32:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 44EDF806DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:25 +0000 (UTC)
X-FDA: 85503063450.22.BB41284
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B32234001A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LOjkqf7K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311943;
	b=S+K9U6XjnzFtbAS2O2ZtN45l2ans65eYwh74Kej1PuwJTfWNYMgSn94zJstUrrqOoKJse4
	6Sbi4m+aIQotEFz2ofPdjVrP6qU10P/Ssi2s1gZLSycn1Vlam1HvCfZraah9vKAgSQ5Qrc
	28450Tw7Dd+GquSuT8ZBO2bjKg9OuHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=2A+b4UIgOuBXrBqAdSi2H33BGSMxCqbSCkNWA0NmqeU=;
	b=2eumLaJP7fDSzWRQitpw8oXqBOAOhhfcQmALi99YDfAgTPF5kqpGCi5POMePHrAE9E3Vi4
	hlzZ1a0lSPrQYbHFkUO6dUJ0ITEBJAdMaePl5oL1L94LfAF9hO3TE2r0VIIZuhwn7DIGnN
	0GHWgcW0chQuEuCRLr+EYtp6nBSZXBE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LOjkqf7K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37647629FD;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59D71F00893;
	Thu,  3 Dec 2026 15:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311942;
	bh=2A+b4UIgOuBXrBqAdSi2H33BGSMxCqbSCkNWA0NmqeU=;
	h=From:To:Cc:Subject:Date;
	b=LOjkqf7KyTgx+QCMoNjsku4Rqv6IvLxoHof8z06W8xCMhoMg8wyCY674Dc9EnK2JP
	 lszEPzpx7UXl2pKn+IzRC7FrJ0EYZDuWsgFLlP9YASW6qX9/4wPrCHvlIPasWvk9HO
	 GfSlI/eXLOYiE/z5MRNJdqFY9r7Vx0ObUOcpkXEJ18s9OPYg5KDntaNfoQtYAyMGDs
	 07kdyqvtux+hiKo+aDealTZN3lQ2ovmp2bYAaRgP0lWWN31vc/sJAAHi5w1v1r+YzL
	 SZExw7PPzL37gFpq0R9XUJJbtsbUhCWUThwMLRuOTpl0h7DnA5/2PCuIcSPzjuJ3Fz
	 GDQDEDeAldP3w==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon: cleanup memcg_path_leak selftest and fix DAMON_RECLAIM age_ms
Date: Thu,  3 Dec 2026 07:32:12 -0800
Message-ID: <20261203153215.733163-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B32234001A
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: c61tbpixtx6syohzfdn9j5ycnr3tejyk
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796311943-58168
X-HE-Meta: U2FsdGVkX19i8dzsfQ59/AXKen5f960nw/WmvCpZHp2cOJ7Hki58NmkoDyNSSLICMZO0tlovFCAbEtoPVaGUysHuaHU1zCLGQdx0qUFP/zTXIUgD2/RAf69DVmEAG19DnCvNAWMq3NYrWlk46o0QCjWRzhLiuUtKXpNNFwSlAsS2UvIMstvTrAU5B/C+EB/TrcdRHyDrtQBwbzoMD8RRHALJ+wzCR51zylHlFci6XXWNypVUmvHjrK7gGQVmm06xxFIUPO44iQTnfJavWZ7vx5YnxACKLYgaWA8meDMjULI/HON9NwefbFVrb5y+VeSWEbXZ1OMZ7KomhoYdHJ1N1g+pXu7VYx3LkUdX/H/8E29t77Fh8Uu4bTAiqkgs5MxnQ6AmfjQAGGLMtKt/PvrigBSoZCQaheJEUAk9skR3gs8ir2rfLbtyRSastj91h/uaplG+Tyb1uFVfTrxwuTCQ8wPUG+IwiohntCDTudfA/vPwcFlKKu59usVqc73Rw1a/0w9YYzYfhbsQ/d2l0gBqS9Ehf+WWkh9YGKAN2DYR/OQzGkmVVU7vSEquqvWagUfxX9GjytM8/+lARmygitC21g9GMJPcZrLtiX32y1034pTf0lFKF0Z3s2nqOsXRsiJMmAjTbKdxQ7zu5rQEgxR/GFtKtzKPKMPQ87/0rpNP/41wPzs2sj23Lcyo+PqdzqgEHsEEj+ZhCCGlU7pdsMfggY5py8m9IUDHSz3rCAcWCweX2gfb7bxVrSTTkN9/2oNfMA8uYLVXS6x9oq1J9N7cAxQfiRgzxvtY5O7a22a5xL1Tj4YBY6b93QfNJXvSuyyzXyPZRNS6zxrUqV+5bunnsP7lgZvSEVVB4EYrn4CR2nzT0SDKLwV6hpp2kFoOD4JFvtwTCY8koVzEoPRPUHS6Hp/gtsj6s0YscOT1lu7XL7EjB+EF6oxFCvbshoNVQV3iPn/kZwQNSE9rNq4zgXW
 Qm2T+2SF
 9oQkGdpf9Uy7DNIcPNj9SVrKI+SqeA8B3BNC67sJYXh1Q3qSFs2s4rEk09MN6LX8req+BJx3E127XHoW/Tetas4uMOtHvsqGDvhX/lOI1UJrVC3pKg5JRodhYjT6ncaLOaatfjH1X8C4XvhLdYpfSUB/TARDptOQ52qCCiOLumEI3FS4RMzpRr/QA2qStMazYGooVu64kn1xD6L+YYVoHEhherkai5yGdd35YsXbXJho89mZ0QcOa9m0rNwS5bk3597kxeQpzanXCHYNSygD65V3+f+IRFC7bgJKK+7KBGI67qF5HNzSRgvZ01hzZIDqjdPhICSF3lT8JciAzSPRqpqxf3QcVxkgIZgb+SgKJd1QRnBVKoFqk6s5wCDigm6pAffeMt+onpOLcnY6dKQ1zsfFhcQ9O9LOECcZqGvwd0gscC+IDLwIvRfRd/K+JvKl8XuEaD09gUphklUmXahsttR7yAYZrscKjMOlN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cleanup sysfs_memcg_path_leak to consistently use check_dependencies()
helper, via patch 1.  Fixup DAMON_RECLAIM age_ms parameter to use age_ms
DAMOS filter to properly work in the intervals auto-tuning mode.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.

Arijit Desai (1):
  mm/damon/reclaim: use age_ms filter for min_age

Enze Li (1):
  selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()

 mm/damon/reclaim.c                             | 18 ++++++++++++++----
 .../selftests/damon/sysfs_memcg_path_leak.sh   |  8 +++-----
 2 files changed, 17 insertions(+), 9 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3

