Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAF03606A334
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XL32JVcY
Received: by kanga.kvack.org (Postfix)
	id BCAC06B05F9; Sat, 19 Dec 2026 08:12:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7AE86B05FA; Sat, 19 Dec 2026 08:12:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB85A6B05FB; Sat, 19 Dec 2026 08:12:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 851266B05F9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:12:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CE56280CE1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:54 +0000 (UTC)
X-FDA: 85560772668.22.213A788
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2F08110000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:53 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XL32JVcY;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685973;
	b=lrmCmzyEBuRnnkC07WiXpHIBzRODid9gjvmWwLY/qEEaEV3BSQ6/LwnJ7GuVxHlfuQzWec
	ugZBKsoZk6yU+lpDCtH/99s5cFCbLQPZs2ITM+0U4ZremizPytYa9o0g5W3AWj4o+nr6++
	Giwfk3tteWvaypbSV+LjJ4zQEIRj7Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=;
	b=8IjlHqcge+i52d8bkyiSZEuVReuzDrlVT8Qa/ctB50m4ppazjCXB58No3x8rQZ9gjuWX61
	nIIsnUzORcpF0SSJB+lfFCnOB+2Ojmu+0/xpTJcPsFpJx33T5DSKE9FC/cSBuAi9dVbxFI
	ZUqh4k8PtJ0lliK348xuZ+m829f2hcY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XL32JVcY;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 630A7414E4;
	Sat, 19 Dec 2026 13:12:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4161F000D9;
	Sat, 19 Dec 2026 13:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685972;
	bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XL32JVcYcdW7mysTo+GXKGSo7OdfYl4fp3xROTib9YdlQVMo/bv8Ctc5Z7ADT3blC
	 PjXU0NUmXJPzEG5prSPWJ/X5nnOa28ugzkm5nWjD0YPOAvuUdca69vzWfKYH97YIF7
	 /wSIVQiFs62DXK+EzweOLQBhCR8mxWNysa7zvEhAdt3YcGqxhUaRNxcB5dYffhk5sC
	 hwlB/sH/MO7lcQaXB3WfkZ9jlLS2DRK0zvyAwJhSvx73izgk0At714w2YlxQfO3py8
	 30ffq5ELcWFWgtOCUCAN13T5KCVtQEoQnRfSbKRs2BnGvSO8Fgamjx19t0ILX7xC5d
	 sHyfh8okAAKHw==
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
Subject: Re: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if it keeps failing
Date: Sat, 19 Dec 2026 14:12:42 +0100
Message-ID: <20261219-bauzeit-frisch-amtieren-b78fd0ee6ef8@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278610@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org> <sashiko-outbox-278610@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=428; i=brauner@kernel.org; h=from:subject:message-id; bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoLLLaG7mdvo36efJ5TPimQa1vN6wfdzSztNv uN2/NuyOqeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCywAKCRCOsFbVPuyx LR/BEACBFEoD1SyXNRAy4oQNwq6ZQ3xcLu4oMl8hMCL31kqSWjeXZkgZpZcmpGQmO4/xzjdVZyR 1Ht8HOZfgcQThEz2GU+rcSyUkGIyeSGXd0ryvIRnWVtnYnBCxo1BhHGwURpQxizMX+dvSPAMxA6 OkXdAjjMoGKfem1mK9xlA5aVLsVV7w3VNEaHSYlzFTvulN8Oa+OOsBJyXlsgmlVpxCX3oi1biQr 6OP2XxYYmL/Xr+gTAbgH6kfmWB1gR9MLyKkwjS5IL67AtFiIz0QMLx5oxx7HgtMFuzhJT45MHsd bZ/QDpxEKKRWAq8mckl6At/SK44L1tmY0TrAQSxJLeVcfuYIVrDLU6p/13tU8L9YNsXkUuhQiSX cGdnUSFkd64v+ELVTxMJCEbESii6l71KQhSZMPUIp438WWJf97TVxLbTlzDbst382G6lmLJhJJw Wfo9UnCyiVuWE+hLwq0Jwbvvy1iReoSjBUTHGXZEvgngvdMSkU/WMEWTPQxawpiF7Kv/gaD7JWF E5MkO/yCWLevRuCUVtxAipmlGIbgKjVFMrRhyK5Lv3iaJX3+ShRQBNtHJFVSfiqLrfCdeWnMyG+ Q2WrPNNd0OXnPYGqkDEslxEt1iaSvx4zHerdPUKYQ10/HbhiZvAz0NNyntpV9aHwxv7YBkPOHgN qix
 pc//YoFj
 I/JQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2F08110000A
X-Rspam-User:
X-Stat-Signature: traps45f765smehhfy8bgjz9d1ufybc8
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685973-958639
X-HE-Meta: U2FsdGVkX197YGXLyoGu3/7MXhutyGAoR6M6My4Bz5WMep0L2VDcsmtJuOrtuuK2Wi+p0k7nojo+Q73pOuTKapRQgUpjoxX7+0EXMQwNXbTnq3Q2TpQf94Cv/TVHaafdeWhyWtjeIfXv3BLyYNDe8RAgiJ21DPKgejHfnu6e29BRvTah/g+hAU12chSLrnhZp5iyFjO90kUeLevlz6RkeyvkPtqicmLy95iZjm3LOtSq2U52yu95EnFdaMwq6d+gl4y8twJGf/fcUiee2KbT5J6JmflUaoF67xGP5BoyToE2zPiAumCYP96wTVcxw06Pk6C9VFHDF94ploq7tiAEWAdGDXdrR8qgDoLAv132jCI9XwYUnDGl2FNeAmN0jfQAydNeedgJERP4p6Xn7CLtdSK9NSFvJlJjRr7Ka7TyCgISKQszSSm6Icg/dHBp3T3m+8Z6SDYC59bwJsEsoihO3eXBE4QpmghQl/fiphbGu9MCd5VwmyperQ/6yHGxX4w2POIPz7vPNKY8QyG1w10xUyaaxw6i+7uiQl6ziCYIfz6c44HzKi7+IJ12WXkvfV9ExPn4RVFU6bKo1iv+gWAtK33FyGfsk2nSLQdbNKEB2dHbyT/q9ClvkFUrFVeOb9X6GfGgeEKB0s6Wq7EqGl+N1Ekl5Nu1zdVpcxSr++w4RATNDr1GAjsY/m1aN4nxH6R17LS3XxnSSFjDLaHglnz+dEex3FJQnCEZyblH4f2bCzH3/ZkFLyXHa0KL/FtfkXfXAXbV+2xGpz9SAZmIuzYhlWnpGP55+s/Tjl8VjQZ3kBv4dnoDKV/MWUlRI6t6Wrqeq9uVkpdCI6NW/9PcFyL3RrRtAB1BA4zN8Szq770l0LqOetbrXi3zgMH9SzqTp4kpb57zC9mS0CyGy8ICH9RT4wCYciCpgV3+S6LpyyNPo3P/FwCol24Lzft7xsfl8ak/AnDR1NvLTL5Ojhcmj3I
 oAt7WExc
 2If4Gb/5vMNCa/aRnWNOg3dK72ZBzU3pihZJxkkoWgCCX7BcEZAuFQgvpx3Yytr8FIK/NuVuVRcXhdSivzlFYkvfLU/lfOsKBxqNnEifEw7eoSvUfEh/saqXHDG3AQ6Z4zK936aNVVCGtGnqIXPVEv5x080imN7Cb/nhaZXmw4IxQgRJaWgS9aSDDyGtV/RsnHnnDY7M0BeMVcFn2CjNMqSRugAEXonS+so3ZkLXlx7lnTCqFbeIC2yqDLw0dnuXU4fEvggamXW8G7FqPFTxd2PUjZ/VRZLsaVJL63XqAyqq/mV/kskSA9OY6AS1PS11QW9bqUNYifJ98x66TX7lxq6hdoLWG81NE+wAgtub8ArTxgZlp17BQ7N28nWhMWTKvyzm54gP5EcZXRrWfZWttwcBzriRg1BI0sRv+6nB24O6D7YupNPW/Be900fX1V7/E2t0ESNng5YyTWr6s3C6lZWjYfJ1NV0SKRri87sc5A1R3WB6e+qEHS01RgLunUs0yuM1R1v88pboEEi7z4ijdKROh150udr31MyZH3fr3bf8GTqmvnLHnTFwpR2+DlD9tVXX2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:04:56PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pipe_copy_hit() leave miss->skip non-zero after zeroing miss->streak?

Yes, I'll clear skip there too.

> [Severity: Low]
> Should pipe_write_try_locked() decrement write_miss.skip on writes larger
> than PIPE_HOLD_BYTES?

Such a write doesn't copy with the pipe locked either. So it's one of
the calls that skip it.

