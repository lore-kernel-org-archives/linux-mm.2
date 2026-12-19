Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34779606A68F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXtg29yS
Received: by kanga.kvack.org (Postfix)
	id 167446B05F1; Sat, 19 Dec 2026 08:11:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13EA76B05F4; Sat, 19 Dec 2026 08:11:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07C2D6B05F5; Sat, 19 Dec 2026 08:11:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DAFB66B05F1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:11:21 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5EF70A0CAF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:11:21 +0000 (UTC)
X-FDA: 85560768762.10.2C0B887
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id A90D240008
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:11:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iXtg29yS;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685879;
	b=OHg9IPSPyXb+GS07lMJU9ksOhWGwHwBIE4YD6Wm0Nyt51cLgX7Wm6EA0oGxBfJPAQBQTYY
	SA1Lk3BsQCHtE6UriB2gT6vE2ax7dGUtKyMfo+NPZHdhrvfieZkQ3Psi0WyqcLB4Z1sEAi
	UIGDe6srhrf4tdURSXPomYjwZxMtKsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=;
	b=zjgkj4UV6CBpxnv4f8lOGJfwNA7wixD/tW/KqV05i5O/iPNvOH0aJAZ4+Hf9amwM75926S
	3JeUAR+7jhsoRu2xR8uNc6uDtyT3cqRQLeFrVgbU/xeFlOicz9u0WOZEtBNHWEzxDHKZWu
	D746pKoaAseiaAzqyPP8XcaXlz6L9BY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iXtg29yS;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E610F407A5;
	Sat, 19 Dec 2026 13:11:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711961F000DA;
	Sat, 19 Dec 2026 13:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685878;
	bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXtg29ySIHx5WiQlTBlQP4qjKpsTyjLoCpkm8xef6vfaDCMD9Qr3b/qqbFC34rlRU
	 BFD1hNwWhgQ4O5+gXq6XJnQCXT52rQCgWHcdZsp5AHhBRj1mB2JRiS+QG8tPnW2n+M
	 xxFW0ua1uK0DYEfp/TiBJcP3OE5+gKjI//QjtyQsWcbryPZMHy/S1Jz9JTT4SAihkl
	 YkkpKI2og+qkU7Fnom8o15ap/CpFmVp8U9RaOQGF1oSC2kpuAn+9p+v98cAOoHibRx
	 2OUqUBJ9MDyHOC0vpq7MxmimTVacLNPi4e6oxK7NC35veCGFc9cxfRbcweb1CJhnPs
	 4Vnk4l+Mz86gQ==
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
Subject: Re: [PATCH RFC 64/83] pipe: bound what is copied under one lock hold
Date: Sat, 19 Dec 2026 14:11:08 +0100
Message-ID: <20261219-wortwahl-zeitbegrenzung-etwas-be90f9f525ae@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278605@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org> <sashiko-outbox-278605@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=530; i=brauner@kernel.org; h=from:subject:message-id; bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoJtWSty4YzavLSYnV1YQCaWSv2UzhaYUq7Me rNB4dqu9bSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCbQAKCRCOsFbVPuyx LWyPD/4lid1L+Mqr4IrSM9AG1CUBd5/6HHg6NbHpxFtEIdZrdVYXPBNTTPH3LpYxCFbECHk1YF+ sXiY1vFnW8RmhB/i5LkZhobkkuD2vA/KqmJdlm641qYUQq3ukgaSsmf6mTcS26BPziq0wbYMBMy m7cPhHAGY3MYU309J1vSDMaLGm1mhv47ZTtukBSXxsUI78ThO31xanmjtb4AhJMTxm/b0DxOcYR VQGp4CyDcsM3rtF1uICD0Lu52H0oYvhQUO7Yct3+OK2gZKdbQ0WO8CB78LsbzQrjCSPWM7yJq+a BnKr+Q8+XZDc8n08+ogkBEGWNwyAAkqSb683nXgvDzWEjDmNZQ6NpBd9DlJOM7MVCoX92WX+B08 ZbpRWu3U3KZPg33r6HleaZAaK5MzqGiHfnLVx4NvWJsS23N4krr8gHHTeuFcL7TSQXt1O8bnWSb wGdSo7s2GcLT11YkE1YP862peJAHGIR+xyTDBAvMpqy+7PDnAMj2aui+XOcZkMG/NwV4fQXXMMh QotTPCnr6MOBA44kE5PDOMwXC3aVQkLhDV8dri0cJ2p6LpVz7GFn7q5oIX50OzAziBIwCsckEBi mQis+a/KGAZ7REGCNJDqz1mrR7WPNVW4p09BFUKv0JczjuzlQpBenrnOJaS6zrrS3anGWgkrbWP 0KU
 b+MymATs
 JQPg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: A90D240008
X-Rspamd-Server: rspam03
X-Stat-Signature: xcrwkpewozc8dfkww6z9umcoamgftiao
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685879-639918
X-HE-Meta: U2FsdGVkX184QSemCLVivr7RvB5Ym1TecUOiOjHM3lL2zZz8oO+ra8S0SaYSuXjqSfZDlLld9xXrSDM92Uox3O9sP+O6yoaayLtZf0jd3Gad/TPmjCnNBNDSW8LymbAKEwkPD/oE7xltKwtTzuIlje3C/CHn9px5TAJd9YI8sV/iCsqwx7XqcfDu1ih+nDGaLan4pVhxwGgfmHyOyV0gQ53/fDLfQP9iBiEXM0iXBXS12oaMHsYcr17711RpVIfdjnzYcJx42ViBOy/9KpB1DOXyyRck13zDz8hdENPcmCzptM4KvLQi3ki88GcMxk1wDaG0Y8EyNGICscQ2rl3HN8q/QK2NJFo52OCQHkBAyjxmkiMC+wt968gfTqoIy6bFSHdRfyoamZ0VtHoWUXb/B8RkWr71aZYwbJNlVPYkags3m2kgFtWVAuzKAY/iMjnWx4JtRuNakdFoGJfKr4WXj14yQNxm7+UG8jyNs8rxyX7VEZbndrNyAMTwPqul5n4LAzTwUTDjHZN00zXZJ5SjfJmAq+7iCX3R30sYHLTgEzrBYFIO/lEetDEGmDirL0nzl6vfC04LOMKsvSPXfZbI3OYNKgl5Ga45czBoF6LItZlqHohDMoDi68NSTKTZ+Qax+7vsFrWWYj3/wnjfOmDMGk0HXEnbVqJpu3VnXrriUuv8s93OjOudk9qw0KriI1UBMaU4nZtr8pFULICOJYv76N7DxzA+1ThMxsayURu2wcopUbxiaYwde4o9FolVbsky5SkDslJ3DBGymXuVk1gNFnjHWn8o1VgEgDu+c1W6t5zjc39qWtyfsqphoy3p05/2qEzbqyRAlq8jnjLdz9cPNmC4MtqdWISROzmmE92kraoz/GArQ7zVzcgYAe4ZM6GnbhzbQ43c/de3GMi6L2WNb+VLrhBlZkKb1ZzqmoOGsxIJYOs1A2zQtyBE4Z47cPZzKhOBnGj6Y7HzAUV+Vlx
 gANQkRDm
 i9RCnEAocENPVz0V7mrZI2hCaLKy2DCv+dkcuSBxCyAWKD5MkWks9YQV9KMzTNbgpcDylLHjHZmcqiP7ZOJ5YHTjnYUkwXuyMld0HyJFtmlIERGH0wnk3TZHW/gGssbeh8gFuXhYH6JqpUiwyaaVZBr0AQ9WAhk5cJEOMo8ghEJ/zyqfuFsETHeCIHg+AOqrWD1PUPxrDuinoz1RhELT/8RUA97cWjniyG8FM/gy7dP8M3nk+AQsYmekRr3WAKjstgiS8RiamshwAgVaglYsCXr7gz826WiNyybrqga0xkcOTheeFHxS6x+en4IsKbatNiRLNDIqRzj6rLcSqSZNkKIRq1huIPHtWMvnQ1w7U6odhAODVhNMlH0JjeLQmmnkJfagGz1RJwfOWJfnEtBJq1XRIisos3Ggw3CpIUb76xcEjb77DaS3epAqagjPDGQNJHDPXwjAvVWVDiGQ7V6igFNoXa/1uzd1a40Tgk93603SS/KzQ1MMQdjNm5e1vSl5CUUevjZf9yxvXfW9pkufZjZejKyScks1pTY4zgMDTnA2AKt8nTkCjv956DG1obDWoIFi0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:02:05PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this overshoot PIPE_HOLD_BYTES by up to PAGE_SIZE - 1 (and similarly
> in vmsplice_feed_user() with sd->num_spliced < PIPE_HOLD_BYTES)?

Right, I'll only copy a buffer with the pipe locked if it still fits.

> [Severity: Medium]
> Does sending every fault-free write above PIPE_HOLD_BYTES through
> anon_pipe_write_unlocked() introduce hot-path slab allocation and
> lock-hold overhead on resized pipes?

Intentional.

