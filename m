Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54870606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7Zmhkp
Received: by kanga.kvack.org (Postfix)
	id 52CC86B05CC; Sat, 19 Dec 2026 08:06:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 503DE6B05D7; Sat, 19 Dec 2026 08:06:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41A946B05D8; Sat, 19 Dec 2026 08:06:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F9196B05CC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:06:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A4E3D160C42
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:06:33 +0000 (UTC)
X-FDA: 85560756666.24.8EFD1ED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id E3284A0024
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:06:31 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sh7Zmhkp;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685592;
	b=vTEUxSwdJzaLDHAU6yes31j/PiM4NMGbu7O/ksuMfp7DlblexdCzkRuO/uX6fv1Z5vfEMS
	4quwOBI6uwsg/ApIZ1f3fOkBkWbW/656YVN27b/Q2dY3nC3UYfqDIyjnp5XqvAheX1yBaE
	RuKe9mFz2mE30YssJ/hJEQSX221vCxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=;
	b=OVe88Hl1pEwyOUbXmDnePu8D1DBTo8i7tTM3AYYrjlBd/J/kd+bbVvx49wdTpdUMBu4B5M
	2p4xzcyI2cajXG3Hk3Iw1V5kV4r50BvxRHoVjgNDkUEpvJo8AzekC6APQRZSNWFL6yr58h
	EX+feAX0Vc9e6wOD+B1v/otpawSRgN0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sh7Zmhkp;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EB3F43D34;
	Sat, 19 Dec 2026 13:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5D81F000D9;
	Sat, 19 Dec 2026 13:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685591;
	bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh7Zmhkp7ljkIJUYilo1F/TIXbfAvhkOv03hlaqofjym35Y44UKVDG0uKONgUBILc
	 NDYG60cR4pHAIb29I31eINXH6SgCsSlnT/anxQ9ZkeD7MFQqOU65S6jMpU1GY/yH84
	 mP8KcgcLFWnxVOfkKs/kE+VjS8ELabKFwof5gG+8fYDGEvNospzlJBQeYEO0/u0XwK
	 Dwd2rcmWn2WCVLQ2/cWaH5QHJJR548gKdF0vVwGaHVCMGrNx5p3y5mO7twzkbtSEwG
	 pq5qJ6MglOajd5PNGIRhgA/B8NXbnWV0u7oMl/vWus9hmunJOaAYg1wYE6f0r6KhJR
	 qX6OppIBCtfMw==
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
Subject: Re: [PATCH RFC 45/83] pipe: don't take page faults with the pipe locked when reading
Date: Sat, 19 Dec 2026 14:06:20 +0100
Message-ID: <20261219-besiedeln-pfoten-huldvoll-8b63cb34ff4a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278597@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org> <sashiko-outbox-278597@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=608; i=brauner@kernel.org; h=from:subject:message-id; bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoFNn+Ye/paW1E5u+S5yYbaniFGSmiSq+xiwf japmzltP+iJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBTQAKCRCOsFbVPuyx LRE5EAClN/0A9xR7uduinAR7TWnVFU/N6mIrs50KD4Ty+Koj7OhUa/XAoaN+ndmovTIVI6iX+VU ZvWs9hFvziA5ds2xltDM6aCTpEFNgzb9CanJ4OavBB+xDI8wQvLk/qBxJKK0ZVZazwVvD/iSWWI m+7btjuhbchZibY7wCRhWMiPMx2e2lwzWclygmtXgwzP+/J6cDucXF8iMrdlbLsn0qU9twyxVyx 0MJXUOni+8XhlvMsIF/KkgFz5ASYrTJ/DQ0sefUrg/c8k4WnE0UrPe18MW47Zxqb8IOFTOOKgAh +ZuoEWGUjWZUXgpFJw8HnUyHCXXbY16y58iQoMvTm41u5LdPogqpCwFPs+Uccp9PGX3pusEE4Z+ 3FMBrsplUQOR+fTKKtdBE09R394We51fwurIzln8DgYKHfvXcD+278Ra/ETThDlZq9hZpqaVOay Jxb1dv2QbpPMfDUv2p67Mts1wq0MRCN2s7x4zIofBjt4MgT3rihYab7i47tGvDXYcZob9T/3Bkg BqDVugdn+p7B814zFIA0PyqcZ1sZfALILC2nRZTmv0PF/pBE7DghpO+a6p/S8A58JBKqQHjP8S3 maf/AHYbNIy3ZmjJS7wpVf9HUW9IEouIdsVpdFsSz9KdO5XT5vMccYbGskyQcrLHeqHUpm09cEF zK2
 1Ow/9vDB
 rHog==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qsuuky7e6ow1b7ixm1p93fp5qyfzu9f9
X-Rspam-User:
X-Rspamd-Queue-Id: E3284A0024
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685591-604537
X-HE-Meta: U2FsdGVkX1+3X4fLpTxt8lyCECe6oMDnDzPnaqGI8egZxXYBchl/5leblxsnL7HYWQvasQNWM+fbXN+QQY0W2BNNtUPyNVJSv5ec1QTVaWf1HkTNL+BX7hlQKc14Ul7lKDAViSFOhTTDMoRcfZyMJfzQocguqrVJoJx83ONfGfqXByizDDjBiDAGOTHGgJiBLmoLFd+bUsIJRZhwL8gulub2Qle7CTD1/lRDfXLDt6BG71aF+ePKqxECMKWxucw8YbSksFyQDJmaH7l9qb4x4rmQI5Vov2pwHEnE9A4+C3WdfR+h2VCld7mpAhmM6m87wR+ac9f1ky6+aRNjpR0KtFpveAJh/bHsn9hJv2dp0vCafDUBb5+3qllbZfwwdbqH0dJrdVvV50RugeMcmDiPYf7u/INgQJwEfSlchVji3Z/EYrBrK5c/2VXJihynlhwOuXPBzdtu8EfDFg1cXcd40RBvB1LFag8Z5GRZ7JCeLOLxv5ZbEwQ/rrJHdXhOrmrkhe5YTB1Wllj/PoQo6N9veH6VjwLqQrXkMWImL5OBib5SEl+Psrqifq6C48LgXniKoak0np+TOZmWlZPl1K0OyGP8YEDFGlPeRR6it755m/bN9Wok6sfWtfGKhsb2it4fPhGxP1/lVnGBoXGW2jQT28PEWeYRiVSVWuitTfQbnMdGsmLfyA7OyK1c1zgh/+818FNBt7REZKaNUq5hUyiSmyFjvM80x1tOdMzmECNZK2t0aenatrn2quDpRC736N42pOR1elK/tHYmCtP16MR1nMVEGdqpDxJdXyISY3PdGqe1mwZ0OGit2QRDQfLgDdrwUlnnfFgV5ueBn259OMDTbEbyRyaXWVOVq+ZghfmNiNgGXBKcTTXUQtfV+4bxqRRlFgwvniciZxBC19EWvH9L8x7ngl2larmoS5XW9OwYuXwv5uTyDAVwKhH0vP3zQXjitbXc+2ZxmwVWzK7q3aH
 EXmSKVZg
 Xs9tdclW3Ev4Y+l+jaLXLovi4Usw9Wo2on9PNTHppYGRixO37lQ+i8GmxViDuepphrp8wM6OssFyD2wYHHtjWfzkEGbYemehJfv+H8liABE+7FMAFinjhLBhXK4ozHCc8PIQNME7UGUanD4w1vkKN5OaPLWrotHhTxPKzslKRSzvB9ASIXQEPMYN1gtTh4x+AzQQYjSp5YhEfKMwTU5Vy9mMJUHX5bGtjfdiAzE+MfFN3wsFifLBtBUyvg83BiRM6wK8BqWegVoNj3TDq+e5sVx2sekTBMS7XTMH1cavy2Cef5ZGvKpu7wJYiIikpuRKLXcBhVrShmBXjwi2Rod36z2DuinxEH8beDxR5rWyuuZ7GnFYGt/6Yu0mJ2UQhMMsJqs1FAOf1tRbs+5eK+yRLXMyUyg63eBgFtqmE06kTEsLgoGcKLCqI8ltZOyu80g3hlwbctEt9MJzcBb6OhxrbVcdaKhXC4BL9fDD9sOM/CK9k3bmXXpray05moCacUqY9q6Jy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:57:08PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can anon_pipe_read_unlocked() keep looping and consume bytes written after
> the fault when a concurrent writer merges into the last buffer?

Yes, that's intended. It's less than a page and splice() does the same.

> [Severity: Medium]
> Does skipping pipe_buf_copy_nofault() once rd.unlocked is set cause
> watch_queue reads to thrash pipe->mutex and pipe->wr_wait.lock on every
> notification?

That needs a read of notifications that took a page fault. I don't
think that's worth a special case.

