Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B09CD606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0lJGyTv
Received: by kanga.kvack.org (Postfix)
	id 913F36B063A; Fri, 18 Dec 2026 17:11:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C3B26B063C; Fri, 18 Dec 2026 17:11:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B5CE6B063D; Fri, 18 Dec 2026 17:11:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F40796B063A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:11:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4BBA71409F0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:11:17 +0000 (UTC)
X-FDA: 85558500594.30.82B7D27
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id AF44BA0003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:11:15 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0lJGyTv;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797631875;
	b=2r4YjwIhhFidm9dsYmAfsbvJRomcpmJgrf0Ynh2jdponEg+8b5q9PpVRUAQTN3EzkZP7m7
	Wedx9l3X3PC+Q5FXnOtE6fdmMb1Ej0mighE3de/It5PK0LvaPgnrhxFVJMtWfuY/9rFzeC
	VcXGwKLWBbcEi5KqV2C6En7h0SIjV2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797631875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8zRfy6FB8MULiB9ZxfI5ebg8abJASnxJ348T2jpQ6y4=;
	b=mJRqxp89FVTL9eIrYCc8lL/IrDB/QiGoeLsHd0auK5VgJ1U6Y+ub5oomJCy7+TRUd2axCx
	gavdHgXT+ZCtOeZs7p8wjBA8cdDtHlgt7twRW27RXxpg3/fXtFl7FX+T4zIW2bPrrQnC5B
	QxDPuteyvyOz5OeZdfqLCMDOHKA+BAE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0lJGyTv;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A865643DD9;
	Fri, 18 Dec 2026 22:11:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6FC1F000D9;
	Fri, 18 Dec 2026 22:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631874;
	bh=8zRfy6FB8MULiB9ZxfI5ebg8abJASnxJ348T2jpQ6y4=;
	h=From:To:Cc:Subject:Date;
	b=Z0lJGyTvv9vR4OZYM5dNGl/Owhs3EJKfLf3BQi6hWhQhu+tmGzLtCTE3wwQ2ZSLFf
	 ZcNc6v69tQICFEMbCLjVeJ35/X9ahuMi0B0uRLrEt64nEzBc+O8vZMMWR1Tg20JeRo
	 hbnlyxZanY+u027XgI8ck1gMBKeu6Mrgnz2kSz0ZJLOC+bso3lU3UHpsww/TX/8sBG
	 TAzmCMd7UrCH7NhDWE/EkbluzUFruoANcAUJu1RkdE9/7HljDcc4C1gWpZOMbCVa36
	 3lbZl8WOfw7v2O4DRnuxD7nQ6J8wgu9W5pTi+Cd7uNkXcus00sL+W/viMc0oI37/p9
	 nYaDBhlkUcyIg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>
Subject: [GIT PULL] Core MM fix for 7.4-rc8
Date: Fri, 18 Dec 2026 23:10:58 +0100
Message-ID: <20261218221100.11943-1-david@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6egyo93gy3egj31e8p3dywb4pizdc98q
X-Rspam-User:
X-Rspamd-Queue-Id: AF44BA0003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797631875-384911
X-HE-Meta: U2FsdGVkX19C5yxPO+yHly8Hd9Ny7o4Xp6ZhgkEPVWR6GnNBjlnypCZn7OWAl+LdAQ0m3sPI9Qj1QyvwvXppbsoIAECp0CLvI3l70SIFJsw0gCL9LcJqEzGgUIPBILSEyEokPLC8cTIXpvpy0gd3mHeknb1n3Ghw3xBCCqwmbsdDPQ+8fejmYgo8z2V2ASOEAHUG3fK6DKkztoh+iptYqmQ0aCAt8uFAUqeNGDprdl8bgocsW5CFtxjIXDBM8c6W8FFKdHTjkhprIoGrQHnZ7vG/SDWHcUh0vNpJno3wqMf3N7+xrt+SbuYRJt9dcMwhtSEO2C9wYMTq1Ijqjfs2d3p6GnozCUmGJKX18IAWXvbFPHZpLbB4MnLNQ5ghhPHwhlMoeGiNOxTqqD2CdhL5tRMFta9tAPlnE4MZPjXR32xvM4Sc7Eg49eKDx1Dyyj80SdLvME0qc+0CBZPfvypNy80L8ZhTKg742t7610oYS+jYtMMlWi86XhkvKgSzS4oxXLZvhfJMNwfUF3761irQ+HlMB6cRzQxTF3lhZ1d9Kc3FVRvWnxkse3WtpWtvqyY2Qznjg54a9Xn5rtc/f1NQL72cJZKhGvJXGXA1u/vhXdULlntePdaPwO4YGSjvET2yq/FgMdn1xAwEv+I7sLaFZpgyIGSq+ArVqgj3kOehPTmsnbpLm69ds4tw84Lia73/pJNZL07dr+BprzH7kf1BJuVppjAGcD+l5S1amAf4vvMR3qGpUH0QmW39OLBRG8vwegw6id+yBJm83/tlxp+d5AIcDyWCI+6ycCKHUcAEDpGGh5OdfqjJZP//9Xx6DEeF97yHmS6KFuL3RQBcMW1diRA/dywPC8Z1B1n0IB/lEmQ7nIMtVp0pR3pzfXQW5AcjFGhH9oviphHo/AyPpO68q1hUgQPpJ90L+X/n4FREFfXBWDkLULCLax/qdgjlbniDv43hd1d4VEeA0yEyZXj
 F7bTuPbx
 my3QFr+8ff3TUg/+/PvGbHDUdFGmhA+7mlx0h8FlYirEkxrroCJ1wQLZanks4ydcujOxaiItvknwVwJMpBGbVuEBPPfQzmi2W/amTusuwsdvAQhQw7EAND/EwHYTcuVgdilwpXk3N/Z83k6n6RoEQ5DlyL/A1+ij8ICMxR3TFhFqjnLa6TxZkNGjBbW4aPKG3wlTWrMK5j4TmqsVY3DjoaNbaSNPPhFMlj8a/k4gTzvSxz+5NOLQRBlPHH26l2QcHZCi7O1xOrDzupO4/iR0/gxM/AXo7J/t6wOQBYrLF6FuTMvHClboxBpHBrTkMMfXFRDf3zkDbMIhQtDOaTtTOsH820dx11sxfp8BVRUzBVi+raz/UPC0glhnHYCUbXn7ebbG4mVg0qxEkC7sIe18kaStB0MZ1/KoCLEa9NOMqMIj32OwlxLXSgKt91yYCIZ1IL28SAGq542C2btQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

please pull this core-MM fix for 7.4-rc8.

As discussed off-list, this fix was staged for 7.5 for longer, but then I
learned last-minute from Chris Mason that it fixes something more urgent.

I adjusted the patch description accordingly. My MM PR on Sunday will
carry the same fix with the old description. I hope that's ok, I don't want
to rip it out there and cause a lot of commit ID changes.

(placing the tag on mm/linux.git instead of mm/core.git because that's
 where most MM PRs to you will come from at this point)

Cheers,

David

----------------------------------------------------------------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8

for you to fetch changes up to 09462829c7cb71d458fe3214fbf169e15c031adf:

  mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load (2026-12-18 18:07:04 +0100)

----------------------------------------------------------------
Core memory management fix for 7.4-rc8

Fix a nasty race that could map an already-freed huge zero folio into
user space.

----------------------------------------------------------------
Zhenwen Liang (1):
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load

 include/linux/mm.h | 5 +++++
 mm/huge_memory.c   | 6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

