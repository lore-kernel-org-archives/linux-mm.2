Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E0EA606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsnYyMMS
Received: by kanga.kvack.org (Postfix)
	id 627936B05C1; Sat, 19 Dec 2026 07:56:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D7756B05C4; Sat, 19 Dec 2026 07:56:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A05D6B05C5; Sat, 19 Dec 2026 07:56:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 28AF66B05C1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:56:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A36461207BB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:56:28 +0000 (UTC)
X-FDA: 85560731256.24.3C93E54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id DE0A74000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:56:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsnYyMMS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684987;
	b=2v6vcXVsu3To97JHRUhoQhs6yYEEB6yI2GRKHSJCFMl1z1ZLfNottJgbOaHPLH6Yt0XNtY
	On5jHtXiwrNer1gNrDDdtQlXgxHbeOc1YsUG8Ajfoib3BTabB/I706ohqrlCMSaUEH08We
	GygrMfp74san/+C82oE+YSo9GWV92kU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684987;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V6CjcEd8Rxf9t68t2/97H16pbcEdxLsE4X8yYbuaqNw=;
	b=EyGy8CJfLZ24F4I8a7tM8jsCjjB1jjAzuhWwuJd/5+BxZzOyGqgfDZKn1moHJldpBPGAIu
	ax8HpUda8XCKuWqu6pFL9xEnJErLhzLFa26Lv/DDwDPZzPw2vrIxvps6zBKbzzH6t7Sk4K
	Q2VZL1KjMsKUalMkQfEaDHCTOLsNL48=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsnYyMMS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 263A64400C;
	Sat, 19 Dec 2026 12:56:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C761F000D9;
	Sat, 19 Dec 2026 12:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684986;
	bh=V6CjcEd8Rxf9t68t2/97H16pbcEdxLsE4X8yYbuaqNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RsnYyMMSvOLPtqWk/2ZEzhGO48TqJwt4Hxw890UIcd0ZH1xEHZfM08+yzX6ygYOKd
	 QdsE/uXC0dhESVpVV4puq29Hd6zCW3wt6DnymRuMALsNZDKAutrWdIU0L5mgE2CFqd
	 uiZXx+dYVZMmGEJt22oxfBwxe9OO/YDIErD816pQyut4VxUgIKjR9ppaOwl7CGYCey
	 nLTNo02j5C0Oaw25cuklRWU1IPolZVv9+1It6MCPAK6m/qWxNBjUopQzEJN+Eo5ZSV
	 Pf9XqOLkgZw940JDycX/5pEaQlhU1cZIikL7JkueiU4C8uuH+wlK9zHH/WH7mDoNWQ
	 SUUAhLZIld3tw==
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
Subject: Re: [PATCH RFC 09/83] virtio_console: don't wait for the host with the pipe locked
Date: Sat, 19 Dec 2026 13:56:16 +0100
Message-ID: <20261219-report-kuhhandel-anstreben-f0a3f00d5a01@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278554@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org> <sashiko-outbox-278554@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=brauner@kernel.org; h=from:subject:message-id; bh=GaxmwWSoD+6S84XYO22K9CijzKnzI/kbRbW4+tnSOQ0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn7xjxiJY4zmO6lBEYtxfvZvvbU0C0f5kL9W3 k9BPOvWuJ6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+8QAKCRCOsFbVPuyx Lc+jD/9ff4lNmbpO0d5eL3AKR8JQrIq1FgL9tRI7dOOAt15ucFEeaOQypmuG4B49nU6qzyGt1xf SGSL1VFKRqrHo56X+P/My/y6bVJR8hOeFYOI22fEsdd6/gUtLPjrEzSNYdYByz2L2FjD2DDEoPG yZ6Bxe/E2bPm5sW8Us8cU5lNn/tCjhdxytB9OHlkn+HbDRyLZjtHJ2R39Fp3TZSX4TsAgiK4aN6 RkcRu7gpX1egVm8vTCHex/82paKfkdyQbgzLE5NQV1IBqPfJ4eMv8bV5SNqOGAhbRHpxCMgjTG8 wqdmZEn3NOwjeDc05dLiyWOc7uym1o3iJUtQyiGniUAqBskPxZxS/kUK7V0BFe6kWHXEyohAqXy kFFUZbZ5cD1b7v9UxRykJCKAbq4ALbzG1qP9GRuPJ1UDcX/qLHyeuxJ82oJ1xDIgQpZsWz6hniu T5pYxYy/B1il0zp1BEK7xzYYzvJkydpukoQa4NAoB/H5QyBjvr2zqgeO8kmpQcjz8ccvxZr8clD 7V8WqzmYIcqIJNvZdfG3wOcUntr6wcLX+V6T0QA4/swlzCVJ5Nw53+s4jXRjiCstTpDkOMpj3a5 Ai+CiR0I0HnVALmMiXWA3iF7AZQPGCv7d8Drr5u8ep+d/G+cc2z/L2ToWLIel7mH/7UB8TeC/ZJ oK
 26pLsbRA
 J3gHw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: DE0A74000A
X-Stat-Signature: 89uocnubdk9sswz4mit6uyz6giag1zg9
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797684986-871801
X-HE-Meta: U2FsdGVkX1+SrvvdtndxPmhKishndsFhxNZSiTuE2B5bkO+L7YybrAWdwY0b8DSM83x9c+YZfgwMVJE2QiQBZGYN9Of/xHztzh6zQJsp44D1nXJoY4gP8gf/0UpUFRBI8XedKJI2jjgh46XRQJQPQGYqGBE6zb3pM2vOOehaD7ozl0pqjpr3Uf/DXG/ndyBAzIkmZ4Cq0Iq1jYIRpPgtOvR2vpzyAXMLV1lQODC8qTfRgT8SKtm1BofCVxyrpBoxfF6HmE8E3d+RdKhlUV88VJfWorj917bQ/iufI0XRb+oyQmgCr+RSzL9hTDtv5sah5I1yJXWgk7qzvc/QbriPMSP1MaJ6F4wpNxgNkwg4BNSxLwYJOtfTeD17HUpXIpU384p1ORZnIsRY+HF9gog7SUohwRP3DRCqFOgtbNQzN8ecCd51gO8C1447ufsAv0Qe45AwIF+gw/Iy1yL02tvKOMVIUQ3XooTWuqDXid6/+WMgpRvPC6XsFujrrebtzjvPxFh6apnZuUaSDEJFGFtJ8b6DcQ5Kx2q+M2tRlD/7QswvzZJ6ef7vkufARiTzIjJKDLKmLeyDOZg1YpoS34TReMbTp5KfuOoqChd/rxSlFjLvyYUp86Te19sMQk5t9m3fh44rf1sJ3AA1ne3J81l0ZLjDq6i0rjcgHclsQ5TbhPX7SgDulT9qfH4NJ5Z7BPVw0mezl7RPa3cs4rupGKuTqVxbb2kCcOqEVZJ67ggrIAjTEZu70mWVwVvOlvvjO4REFM+/chTNq3FoYZOTqY8iNR+NMnVd1pbBC89o9lgzGKdjzemzr2qJCuN1f5sq5GuVyRmPt0+1XSYdcC4ixn4ss54WlueEC9EWLNp/9AYGLbkEGXHBSFwODPbSNZGLX8TCnL4ZrowTn9aC6+Bve4CYgj8iTID28OD6JwlxrLvGlRATrG6LscpXYNUcXdswnVlBoDpOl33rpr90zWPcwdj
 +aDT9mFn
 CJYRoLQBvxOBGjEzjva0T6m3uAKfpG+6Jy3znzEcab5HkZS6SFSIjIQX4xTNtudtGat3cjFUuBqPPG8CYXOLu8e6YFzQ6d/0SSE+7zeiNIT+qCaG0CT7PvpVfGtRZxORsar6PVspkStFpxAGn1H0O3Pd/NIJE9C7tF5OFrl9/Dusc/CmdttvRAWkoZSfH/GMXAZc/lsaMyiQi8S2Nm2jhBykp6hgSwlgU0iR23hIftUHVtWzHgnt7ZF5ZsnpY3Ytu5AFcq7wIWyqhB68q4Ga70ANIZlOfUbKXmTZg4BNP0WnbSJkwhecVZ98faDychCU2iYokEKEpPZo7Of9TC6Yj0CGLNh7Lw7Z6hoEa5wMWw7z5UsFOMI7W6n8tNGHZNw8mWMixFsjYKkQ0bBwxwpYSMFdCutA37xg5jzITKbNSfYQJntQnmOrbY2aIXOqT7T0Obk+uvFxnVAdRvmLTxsv4ZGD6/qeR8V6kShpdAnyC+Mu4ae4BZtQhHXCyne2k4kEXkh1JPsXk9Ho59YPbzQABUucqRFc3K+yp9xSJtmCTFcsFoxcZ6CB5qJt6vFZaDbYjXMqXt5A0ZhGX5vmkcFe1yZn67A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:41:52PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Commit eb5e89fc70bb ("virtio/console: Add splice_write support") had
> neither wait_port_writable() nor pipe_lock(pipe).  The lock-held wait was
> introduced later, so should this be:
>
>   Fixes: 2b4fbf029dff ("virtio/console: Add pipe_lock/unlock for splice_write")

Yes, will fix.

> [Severity: Low]
> Can pipe_is_empty_lockless() race with pipe_resize_ring() and return a
> spurious 0 on a non-empty pipe?

Right, 27/83 gets rid of those stores but the backport of this one won't
have that. Will fix.

> [Severity: Medium]
> Can port_fops_splice_write() now return a spurious 0 (EOF) while pipe
> writers are still open?

No, an empty pipe has returned 0 here since 68c034fefe20
("virtio/console: Quit from splice_write if pipe->nrbufs is 0").
Mainline gets the same if another reader empties the pipe right before
it is locked.

> [Severity: High]
> Can a port hot-unplug while blocked on pipe_lock(pipe) cause a NULL
> pointer dereference or use-after-free in alloc_buf()?

This is pre-existing since 2855b33514d2 ("virtio_console: don't tie bufs
to a vq").

