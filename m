Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77EB8606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 08:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTItpP8T
Received: by kanga.kvack.org (Postfix)
	id 811196B05B0; Sun, 29 Nov 2026 03:43:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C1E36B05B1; Sun, 29 Nov 2026 03:43:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B1AA6B05B2; Sun, 29 Nov 2026 03:43:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4F6306B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:43:17 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C1B5B1203F7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:43:16 +0000 (UTC)
X-FDA: 85487517192.14.3FDA8F0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4105940007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:43:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gTItpP8T;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795941795;
	b=lfwTaDAIyg/gJOEyRO/jYSE+7T/E/1ILctaEWwhJmDNh19xTq/yK2P7pXUCmvL2mB99cz+
	SUwhkBxpqC+So4fY7z7myUkFyfxQkExaYqClrmCbqTKCu4/UMmiFz1Vv9a0Q3Kte124hhv
	en6Lbsap6Pe44ybKWCpUUmdD70cH7F4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795941795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=;
	b=jCYpFdg94KdX0eMsDoqREE5V7LY9n6S2EF+EDDn3MXagPCBDcFYIV91C2ng5EY/pljWMdl
	qcKAQNoTs7lYMFmBSQpN+wkwrfghBaiHolijzj+FEGsfiFWk569takqGI0niqfPm1F812X
	gH2Fwij0aEkTc+TEf3jHY0YGlGIw6pg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gTItpP8T;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 821AE60D57;
	Sun, 29 Nov 2026 08:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA121F00897;
	Sun, 29 Nov 2026 08:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795941794;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=;
	h=From:To:Cc:Subject:Date;
	b=gTItpP8TH+V0khiZ9KE+FXxTWIParW9ioE54KTHIPuqbxHGdzaa7OLy8jQMMKF3u6
	 kqlc+CbnufdWcDKHzaBgmvcqTyvI0XBj4vd+gnVhZ9lxSwu6YdraJWDMHtIsg+3Cyp
	 o5HOVsQFU1aCj4I6zntJmPVb/9JP8ROPaJFMGsi+BDc2+vuOPj/jBTdu+8cn4cwQWK
	 jc6AX/BStuQC1jKqU7hm3S7nViIxNske55gav3Wx7WcenIZu6SSU07THnMfaO4U7Q3
	 sQAHfk3gAi7VmLew1wl/lrVBupb3yg7cab5mbRFDlH2nffUleeDZvTOlJbYdrUFcSO
	 0geU4b1GDXs9A==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: a fix for 7.4-rc5
Date: Sun, 29 Nov 2026 10:43:08 +0200
Message-ID: <20261129084308.610545-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4105940007
X-Stat-Signature: hygx3q8fgtp4wnkqkwbswpasm8mpau9k
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795941795-413337
X-HE-Meta: U2FsdGVkX19zrMfYuUIzeVIZM2N893nApF+2+PisF6fAWgUrHW8OeZu58FehOFLTAoz7PMYWkYj/Moswbz/qjHJ39aynPY7fdLyYMB7mX7Vvy2V7s51UM+pDFrCL9NNQ/QB0yDsQmS0Y9xxvk+MT/ZfkiiEpbnAPOLSpNLC2WuV9303n8zvzkQ9di+OokiraDU4oxI/P3rM+ZecBXyzX8sL5oDa8Zqtk0KJzGrfd8oAJ6vSnK05tcVMpACRDUoXHyfl1BxFRAxNMQV7zeZ7CLrNUy3SfqdcOJqQyPUTp2FNSzPVR1UOfz3dl6ADZK80VPPYR0l5CFUlf+4jev0ivOZ0f/q+vb/mWsiicjEMGDJZYlj6ENVrMFETpOGTbqQMlcfNU4RPGsEaTN4NNxFJWe6cYHj3Qnw9mmQGVp5smREJdMuEZ9VWbV+SDL0TdaRkhF4gSN2ccuI/UCNGRw8/bDNuTeUo6Mgv8MSelRcFjDeh9f9j3hwOWr6NZs0AKCravP52v6Ed97sZ3Yj9oC6xnMPXddSzSPpM6AVOD6RBrI+23ttOG6zCQ8RlcWTBhoiTIBKa+qGae46WKU91Kd4QWI+KimQfzc8pBRbJY3AtiZfLEs3gcn3FLkSCLiEwkNbzknR8+ZOAh1mgKNP7ve1mcLdULbzw987zOt7pVdPWvwDZsCs0s9/TH5RXocG8Fs+a6Qr4eIEhGEj+kKIOc/WNVI785E2Il3NWk1QDaCbUbucgxSjghuAu28uRTx/6wdoM+bf7YO0pCTObj+ITponb7bKkXR2rcO6HuGhNILYDICWltm18VVNZzERXpzV2gSwcDVtRlNLS+/wvjWGu9tgqI6mXnH/MN1v7MKKBB+SV/Tzg0E1wFWeAJQBSWEHqpe9jRmQJrXAyUYF8I9CwhqhQWae7CltWMEmODHfWUg3RZZJsglcDjZH0fQsZU5wQ+yrvyS94rak7+f0WbN7LbQij
 +KNA0iz4
 6KBjYxMSWQzLsg/YFaWGCNLH9OxBqIxxGOWek9hvKAq8paIm/kvQ5DeA6KpIzHqIcacrZiQ/TdZAukRg80aJ39Q3mZkhw9eRepm4lOIDZoRBwSxiUBCebAHJkN8DWAeyJ/0upB3W3J/wUCLNfeIJRhjZtrNch6u43QHhyUzeHaXfaLvUA5EEclHLVdFdQ3NFBS+nbIRLmWcXNwD+Fj25/2Wy27SjXVoTi2OuHpVokUaMdX8VtBKmjnL0pq0Z9W6iw98KbK3/nnQYU3rad5b+w6hta+OZ9rIyd7InsTPnCSHONyFd1xZknOBl3rROnWNP6n/Tad1WqYNfRu1D4L6iOrCrifC6yHfOrWeP3vn6kbS+ZEMlblceYc+cXbH+CeRlDh2u+4OfTGH81JtdUz3VHqkLH0rMyLllySAhgeuUyJMvIggiHw7A/helXjc/1HLDjc8fTUDRiiBEeGoE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 58c5852ca96c58cdfdb9646870b217fc54d06a97:

  kho: check fdt_phys in is_kho_boot() (2026-11-08 11:20:19 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

for you to fetch changes up to fa1c0f103fd68558613d3df76e222463c6e4fc37:

  kho: do not expose incoming sub-blob contents in debugfs (2026-11-19 13:31:21 +0200)

----------------------------------------------------------------
liveupdate: a fix for 7.4-rc5

debugfs/kho/in/sub_fdts exposes data that KHO users passed from the
previous kernel. KHO does not own that memory, its users may have already
freed it and reading these files can cause a use-after-free.

Drop support for debugfs/kho/in/sub_fdts.

----------------------------------------------------------------
Long Wei (1):
      kho: do not expose incoming sub-blob contents in debugfs

 Documentation/admin-guide/mm/kho.rst       |  4 ---
 kernel/liveupdate/kexec_handover_debugfs.c | 47 ++----------------------------
 2 files changed, 2 insertions(+), 49 deletions(-)

