Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9D37606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzVtcgX7
Received: by kanga.kvack.org (Postfix)
	id BC7056B05EF; Sat, 19 Dec 2026 08:11:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9EF36B05F1; Sat, 19 Dec 2026 08:11:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADB526B05F3; Sat, 19 Dec 2026 08:11:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 906536B05EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:11:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1386580CE9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:11:01 +0000 (UTC)
X-FDA: 85560767922.14.00AE6EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6C4111C0017
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OzVtcgX7;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685859;
	b=3N7M/YjU6/SvY4sLcuVqm4aHEpXq0QQCZrA3iUMDEQxFj9Rf06FN9xYSAfee2AiYu6a1oX
	OBNprXwTWZcwDwIhnpYgF7k/mjSJB0B0GzJQdI1HG0CgO3DnjHJAFz+fW+yBJiEbPCy5Gw
	Hk4lTXW7QHZWHEMfhpXw52P9Pb8KT/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=;
	b=qQ8nFKLh8HbxJAjDg6bd7LGqsJlwQ9nM38a1TO6sktXOm3plsBSJJwUIDWKbY3QL8QqvMI
	n+3Wie0xcUG0+Jz4rkORPj5n/pxgwX9u3w19T2kW/KoqcBvryCeKgyc/v1PWu61LcJqxem
	DYueDUg/6YFFkjNeI5rjMOKUTw602B4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OzVtcgX7;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E31FA60DF1;
	Sat, 19 Dec 2026 13:10:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418D91F000D9;
	Sat, 19 Dec 2026 13:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685858;
	bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OzVtcgX7zpL2oahlmrxO8PMjmFTQHNX5N5/+1Z+8aLmTMeTc+vJTwgkoavkD2gFee
	 jdmRZyZQDsJKc/hTFkt3nmuGtCtJbu6MEN+R4i8iXhtKJXlrazJDZUkB6PqIZk9r0g
	 NxPRFrdI/SvitxVs4Sywsk56n03w0MUG672PfpAOX74TQT5zyL4Jir7srmPhIxOWz/
	 Smy9gZSrbqEaFpwweYGCwJRS0idrBJadMnl6o+xdOf0TQUD0UqCQ+HEjPdMVffJd7/
	 u9d/8Bf8IQpk64YLyFjtO42qAZKOVDl5oLhr64CtvxIgWxJr9kjGLMNsyLbq7gf1WC
	 17nOR2/jecIng==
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
Subject: Re: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
Date: Sat, 19 Dec 2026 14:10:47 +0100
Message-ID: <20261219-hergeben-rufen-einstellen-d13e0677250a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278598@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org> <sashiko-outbox-278598@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=428; i=brauner@kernel.org; h=from:subject:message-id; bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGsmglmiLgcOozzVfchUEp4FYbaKiCYVxb+F9jZ30BV1tagt6 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJoJZAAoJEI6wVtU+7LEtI38P/0xW C1bScIV0rKR8SlHaE3Zz/2mxct0cLUDAHsQndtHxmbfHtzXSWe6Dmxh5Y4qblfkakvShnVvAGbZ PlU9gAm9/VzWjghT5KrI6plbQHygB7kO8TnBJwv4Ryk8BIw77YouZ/yB1e97TfAzGzJOya7MGns j1NMPthxhuX5ozUKRIaiQf71UF42gFYFgbN0SxZ5ljqoZ70qk4JqFWON1M7kTYVxHtQwpoqGE7D /ooghPl4+XZzPaUmlwyXjDHww1lz7T4QKwhzThP1PUsbjBBuUammlpDeu5rcRdH8G0HENSe/4A2 LI+VhP+vQUyjffCdDHi/6Yu4mRIy02HGGx7JqPDedjdK7p/iUfSFbSQhZjX6cfsbXtIu+iARJm8 E+YmKV5cWBcen0IYSAhKwRBD1LeFZQ/02Phlibl3jRBRId5defGGDbSSFGBbv/PV0/QOZO0vB2m iVB2EdMR3VZ9UHvAIpCxIyPO8v5OB/mn7XqXmu1QPjmVgYkgVoDyjiLjn97dPVGyh+KqOMB17pm cxTufGt3HcNr9UR05TwVRW6zoVgL0gzfTOtYNOFgSujzFxNBRaxZkz/v0ofAm98bpoisoBKZfhb hYCu3swpNN8shiTZ9FfhnH2bgwff3+yW+kbuVR2VXdPNuPbWmIPdswgs2QdYWnIM9ccXDPOFTid 4ww
 6F
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t3cg9rs1mhsbx5acp9k43cgtm8t1jbpa
X-Rspam-User:
X-Rspamd-Queue-Id: 6C4111C0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685859-827414
X-HE-Meta: U2FsdGVkX1/g3izDNJabhV9R4QGoqR6LGHrU7p+x0jQXac4NdFtd+Tmd5RRhuUt/+LYFT5lc5XCB0ODpaRi1IyRiqw+p1h15LM8/cv1Zc/nFtvEWLuKPq+aycg7zhYu+vVWuJPu8Umj8TV9KTTQfNqkb4t2oRZBUsY4SHiV8qUYEnLW3U53mnsnjDoka5elPLlaiX70bg5dJ+pxYkMfxTW38Ct+Vn9ZWxOU8ZQ4EuXssHB86cuWKJL6oJo2BQJZuDDmBdom8BYhIcOl2RMRHe9csZty8gkKmXH3LWtdWc1YSWbQvFv1p5YD4rIXeZF2IQhJg8ZE+99GoJevWSh6z4N0Ztc/wn9OKoVeSh6s8YXp2qnxXuQ1C229XAj2v3LlnUq8AqGAzHEva2V+TqdedbTNrVho73NA7ZQR6wzGCN+yw96fXFdZxbok5wXCKeESn9LvbpZXR4jzSamV5+bWTdRG977lQUTZVuTeiL4qwfIDNPKupnF/+F4WKnwjQ6vodMkF2d60eAl4k204f5IcLqdGVU+kI+zg+u3eMO5SOKx07FZ4k5+4nTR4OU+c3TdoDiQ2ZLLOa45S5/7d2BYQkTgnNCVcFqRxG6S0bSwCavSEGpZJV1PNpHWwIrgN3yPbvW7XVRwyoMux1sLhG7TYv9ow7DkOd5OgdMeKhZQlyhF1cqv9tSMHX4D/690RPbnErD4bTmN9x4T4m1JhdX7apFqbxmiGPRowN6t7js6AGUoB/R7p1MBCOaiV6c0/QgqFS8wGXkxwTgVYsMp/DksRpDPpmR75TT2mrqwTqsLjkcTv8+oK9D4CAOkhZQhWnxsJZNTxzrbkvUsm5Y/prZeuBOunj/9IVc751Y035iq6PN+VQbjvivFhwdpDY9v/id0mtaOus+m57Y3eKx+73Alu84iwZxlO1mpyZtEswreQY4KLzSl0ZF92MH7pH1FMD1uRECuqQI4jKlgXd4zSnO4/
 hjZ2O2V6
 Vb232/YnpDc4nQMegkZNVezr2UuTvWI4aXM/WzA3/0pit3878DGRqCNTgti7QMc5pcWs7wwnnR0ufcNNGXU7hvBR4AH9jqURcH8ZUfIU3J5MzYCPIvq4s+ieIRBfSseTevMOMeixkb5aPtOq0Ji0sdnplR2aT82TQym3fyezlqI4ArYpHLIKYTYQqHKvzfQotFxYfn2U+Xh42vIbMdE/ngEnnY+hg62RVRycopOqWWcSZE44IZ7xVJXDuzpxNqcFYxjjqrKUZiPk92F/QYycRc4DuD9crdmLexpEZD7RE8STzo8+PZoHHkcfeYuOUQPTr7t6gKx5btypHIpOOXL2qq06tLjqDoJ6r74O9v0OdHQyBnWCXjeEbe39lSQmJU3dyJdsobD44Y4+Ue5grk71x+vpVUahA/r8eg7XYqoZ5rWPSBo03Nwo64XmWdG+PT/G3MBinFfpXUWy9yBFAmASs5AeADoQB9/lUdGgG79wAhHdINpVoM2QYDJOjSVxGyC1PrI3V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:57:11PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does calling non_block_start() around ops->release() break CONFIG_PREEMPT_RT
> kernels with CONFIG_DEBUG_ATOMIC_SLEEP enabled?

Right, I'll skip the check on RT.

> and logs "BUG: scheduling in a
> non-blocking section" if contended.

No, schedule_debug() counts an rtlock wait as preemption so that one
doesn't trigger.

