Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF8EB606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI7Dc6+G
Received: by kanga.kvack.org (Postfix)
	id D77B16B05BC; Sat, 19 Dec 2026 07:55:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4E8C6B05BD; Sat, 19 Dec 2026 07:55:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8CC56B05BE; Sat, 19 Dec 2026 07:55:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ADEC96B05BC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:55:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 32620A8AF8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:22 +0000 (UTC)
X-FDA: 85560728484.23.704D62F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 71702C0005
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OI7Dc6+G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684920;
	b=cO2mcouLMRRVyBEaacwr2dcm79jCa+qip2qyPkHMGyHXekLvCJ8TcpoA+zhMLBjMi7skTz
	nC1TsVYC6VUiZ/EstZvWmjq8esoPGUzk8fVaB2s5yqTew4lMIMh4uyzVjRdgvYoxAmrtJ6
	bh9bVq0oyVycj6/EYmvaYHvVG8CF/wI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684920;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=;
	b=VdEErNlSNY4Qmun1rxp4p/8zIL3LLJbP9V5jeMw8mJ93M2CaPbs2ThQAlvvMlhhQR9U303
	BUQ/zOYzcRZL+GtSzVI91bT/q19YHM+N0J3rkKa+LtPD5/hJ2k/Hqtccq20+juvy3jDkAU
	Tx7HKOMlJ1KNFErtutHnE/1v9wGZnIM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OI7Dc6+G;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7B44442F7;
	Sat, 19 Dec 2026 12:55:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6511F1F000D9;
	Sat, 19 Dec 2026 12:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684919;
	bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OI7Dc6+GnstcxlxAIBRtW2i2y/cIbLFBgoGXovcDijRtpZvkCtrmpAnpZHmNJabfg
	 89/LGf5hRbP6a/Fh1P4TLv1Woo4xv6GRoi6B2LXNQ5r9+OrcLZAsBPEz4aU3G+/Lrd
	 7NnDoglv0qSbzjSn4ThzRhf7l/cObTKqZjP8P+MGbeGN4NIqX8OY71+nqEqloxWljS
	 o5BnMkkNbIqgxZ+vXQYAbfPoPEb0csv4EPCTXB4nIFxIJ42sjGw79pFXOi04MRYFuX
	 q6fRS9G288Vkg9Lb5TNsLhV7Ortv4Z7YbHu4gV491aowTvakP1VRIPl/JjrrndADoI
	 AD0W9TTD8pToQ==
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
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 05/83] net/smc: handle spliced data that is released out of order
Date: Sat, 19 Dec 2026 13:55:08 +0100
Message-ID: <20261219-lektion-ungeteilt-kureinrichtung-cdcd9859d6c7@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278560@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org> <sashiko-outbox-278560@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=537; i=brauner@kernel.org; h=from:subject:message-id; bh=RBsN/LKMT5Eb/VjfU6qoigWDu7PfVknSODAOL/fLf/w=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6uQ6P6hZiKutOLdDD0y7AhISzxuiLpQHj+C lrtGjHWq0uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+rgAKCRCOsFbVPuyx LfAgD/4zBXNNRXly4vzfwBEsWR30K7s9kcpg66VJMxSOYIgOODEvxif99tIdI5BCEa6zfwizjYU cW19raClOluSGL5xvR4XZ+/ZDZtituIylZruPuCeWlBmJ39nxc5M1i4UVBtZ5+lQ80Yt9KgLxiI 4zNxqC8HTTqcsquypecKHMrpDRix20iePwVL0JsLgac6zJ80KZIg6x1mpGQgrb9xCRsKhJErVQS 57fwHU2ZN2nxS8KwpKD5dy6w1PQpalu0Uwnq6yfHbS7rWmLu3Oz94mfCuNiUbw8YfhScjuJEdB8 2GxymXp3kGZ6aLZip2ZKUS0BqPu46VPjDKWA/oC78fyq6+NcKtMf4BNIOxMVemH6h3PWjOy9cEP 7sNXs3ARG7/yXoT9fneiS+fMHgDg/muafLwtXpo2wlap9r2tNoXYkA7pz5msIDQEc3BI6HLSmdP RQ4Av1O2bgmG/9whAq5QUUKdQC6+ityhZ61HD3F/Pi5huhmZVw4RrXdqnUYOFqXXNKPGKfxATED 7qGHqavd66cGMM0VaK7zXrlH0E2wiYALHUZ+y1zmWP2F/2IL7SwnZlAG8b0B4AI6479Gm6KRyys e4QGFkgby48qTJ1yEcDJcW08XjyjbNIEFPeLqe9qUoi2CLZh0ZdADa/lTCkQ/FcHag5KVGUBA9n uaP
 NViy59y/
 yEWA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: mgfu7ypiumc7hjphuujt4wyr6eeo6p67
X-Rspamd-Queue-Id: 71702C0005
X-HE-Tag: 1797684920-843787
X-HE-Meta: U2FsdGVkX1/PHTXEu6Ym9aCzo8tXuuDIamgFZKb6z/fUnJrIbN894u/sJmJLuFxRh4PhY3zEz4hcrxhFDRoRy+/LKcZ03T5ZiHVuToGVMZ1N9VcWGxUqiwTYO1PrQO9egWWhlTN1UFCo+EPjoQO5MzR7zDnDDikmEldHLpyfcVpLXj4KnpXC3iU4qEnAChrnc2si3HWIqQAsk0NjpQx16kxbCo/0I0rg0Jdt+fridEq1741pEqgLJnLRil3NMOACUgbJgAm86sNeXzCG5yHhIWUBCls1GJTwxjYONQBdSPbBJ+P6bbIFbO58A+T/qkbdwiEPSLv3srZ5Wsz08k3JqB2YpBjpJHbhH04A2qZONeM92Bnh9xEz1+eHDiBmbtULyaSMt+uy/BWsix/bWa4j4Pdm1rdN7TnO+HSvd8aI2kJ//qLFmP78i5zJrIqtXurdFt9LhR4ywyO4jqQpRhH8XOzFn+G9C+MweHu142jW/GZXzA+2IQKUpVXNQTq/uzSz2Io/8e5fzGS8L/+/oQQeWUadaeA541Q3Z4SkKDBDHQnpBuwD0Kp1dl2DDQzIkoeBMs+IIEXLRUCBJlwH62bnCgMGe/Eb7FAdp92R2FId1lz30pUFRCMZAdxmugQADBqhfVXkCliHB5Ywi/lqY3vbau4kbh4zd6U03O5TKQX9//xTj3PXrvrSjNhCcjE0y8kigTKjQX8LzZWU8ikiYCIB+xRgBbrlZkqIQv7NjEz8Qb+VYEmmhj3oe5PXPMgdSDkVdbiECq8UJk20fU99CYYSW2QZLBtSlVX2RaAtdNTbptmSfG84xlqTRAKY4UxO9EMpBluzjD3ASElg+OFvp0NpIdqiINbSmfnwn/C7LEpHLfC52Es6Wb0kypP/iJklnYIwsSo9Xo3fvYlnIh9ubj2Qo0eI0FYTDGhoWzlcAl4zK5tyqBw0+8VFbnPnWMGV2uUx5KJp5DKKYdPCJTL/oDP
 ZSbv8p36
 YUf6f0+nmC+GXVQ9bfMkK9dOkslKFTG1ZYx2/yzt+i6XC0G+Bb7I23YJUPO3gc3TmfWVwMhbvnCOZCNBUlaUi8yvtcVETtozGqi8NUtLOBeT/PFaxqj3myOujJniv3Kb5mOLIUiHgU0PoV+U1+z9Awj8NOyVW5Wh3w/87DGwSU0dJrkiHXDjJOyxB0UvmakyoQ0ZFTvESRG5J/eyXBddSGe1NmjWN9xtyvIwNtPbmJsBXFn83DMsBd7jvZzYtKX/zu6I2ClbdGCZCWSn/EF2Ygo+r6oxiLtaDTzLcZ7LHHINMFb42Cr0rbHPOCQwXJafZ+2Xu5QQ21okI6h9w5qjnjsOPj9JHlC+9aDty7zFQHA/H3mM/iiAovPsBwz+E7UiF2ENOD4s0/0X/aW1H/1lgTkzen4uNn1IcuaLgkhbgvUgRz2dof1ETalsMlFXMhII+Av6GPlN5fIVBGHBY9FTPmMjnmc5SF9iH3uhHHFq5O5w2sLxJAeg490EfstPC0u+EbFCy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:42:52PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Could smc_rx_update_cons() be called once after the loop with the accumulated
> len instead of on every entry?

That's what mainline does for each released buffer. The number of CDC
messages is the same.

> [Severity: High]
> Does leaving released entries uncoalesced on conn->splice_list allow an
> unprivileged user to exhaust uncharged slab memory?

Yes, a released entry needs to be folded into the one before it.
Will fix.

