Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2005606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ITejOd
Received: by kanga.kvack.org (Postfix)
	id 01C416B05CE; Sat, 19 Dec 2026 08:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F360C6B05D0; Sat, 19 Dec 2026 08:03:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E25316B05D1; Sat, 19 Dec 2026 08:03:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBAF16B05CE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:03:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 92E29140D26
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:03:24 +0000 (UTC)
X-FDA: 85560748728.13.632CE5C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id CD372A0014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:03:22 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8ITejOd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685402;
	b=nTq9YqF7YM7y54UzLf8wnbq4hHJmFhOFg0xVDR56iLajrRzimPJapGgYxJlXPvXxQp1BmL
	Ze94tOYKpwHVuXcI7uzak7blkZWLEirjaCZdRzYeRA0gdDzqr1lyuzq3UPX621h0CQIqjQ
	Son7UiauVdAmMTDJ17tMy+pK7K1jmn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=;
	b=crJ7lGAfj5axgzpUoEPKTXrZZf6bi3mqYaT/ph+bFD9Ff37QmBcO0NWPqTpK6YC5clHKt1
	fNeOIKSrYDWUOQwZbuLqFqVHXy5yJIkFRiQ1gSHbY4JIqFkehMxoPKS1jKlAN/JRovOPpv
	279h0q2f11Rym49agPyNDRyqR3btF/g=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8ITejOd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FBED602CC;
	Sat, 19 Dec 2026 13:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6FFC1F000D9;
	Sat, 19 Dec 2026 13:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685402;
	bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8ITejOdMMD+W1cTY0EHczjMmaOURgaQycjy0VvCa7gE4wwPlJe9JyrsI8uetOK1/
	 KGLeGGoa9JOkQorbOTCaUgoUQY6682prlo2zdUj0PZWjFHPeI4IJjql22/mcM3cw4E
	 fa3Po+ar96p5hOxzYxWBlVCQ4WRIjs1dMIvud7yqAqkCnylDTnmnaHzUPmHXvA4E78
	 EixZxRkvxlx6DRYz7UrgJm7Ad4MozOLiRoV/uROClQQufWFMXJ9VEWAz5u255f2YsE
	 FHqswb7KIcalJN5pGolRKy4QljI4JlLA5XouJSZ/yzHDfgGciJ0PgpKFcrNThROmWK
	 87AD7acXQr5lg==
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
Subject: Re: [PATCH RFC 32/83] splice: don't fault with the pipe locked in vmsplice_to_pipe()
Date: Sat, 19 Dec 2026 14:03:12 +0100
Message-ID: <20261219-altglas-gehversuche-leidtragend-6216e015a62a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278573@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org> <sashiko-outbox-278573@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=332; i=brauner@kernel.org; h=from:subject:message-id; bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=; b=owEBbAKT/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoCRd6mFwAH9bJEhD45F3DiqwH5eph8BsTB2p KbZ1uTEjI+JAjIEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAkQAKCRCOsFbVPuyx LT9GD/Y7P+o+jTUilmw6NnI9iLyj8Xdb9IkwqI9VDxyrl/fSUp0P1nENnxY0MM85Fxipz9IVt4D M5t38rZZpxve7Im9Tg4/b3K5e55uw8brY/IHiozhrpr7LZvetVm5ZCwTpA0u4sC9YtRSejM9u/1 0ClmRJCgZwq5nEPXVNLEpiEID2DiiOnlvp8Bmc/tVHKZoDuSa8ZGSr+mS3oLUZu0PdFrUcuCxzl XFRywZuCvPySQrzPlhapNrLNup9XZJ8nGQWLXXeBO1vr1U4sDwdmhDoqw2f/XBxMVES66uVa4yU DbmJKyBgQsPjm+xWpn+9fniKJnO9yR854Qpl7krS/0Qos+lk0my3V60FF5RJC8NtB2uCuKuoIea RAYOEUaP4j14SgY6eWRthCh0tlpGrTu+wJ+DC0lQASOUNfd65YhJ4IQc6RvY5hykNzf0nH5zTeS yaP4RZKYT8FgxVtamL8rL3gdLy63K2vAcRHqzt4isLo2eYXLQKQsG7He6V/xOb1M2DBFmLaW/Od vhaqzwSB9NXGAyGDg3i8c37QHzPpEoMT6Y72M1/XMXPJLf9Bhanqj7cxz3O1QLRKS2CWQ+Eakol vh6oJ9lR149TtDf188UKIitV2XihFU8SNkz80Ox/PvbnLPp5K7jGJNKtXcy/mwmwaepTozzyAmd OfX
 dvbCqFCy
 lp
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CD372A0014
X-Stat-Signature: ni11947ma31hxir8sfqc14pkuikpiiqj
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797685402-151845
X-HE-Meta: U2FsdGVkX19WfgJf6YAkyitvf6P5/pjGcAyiLqGQ3UqeXCjx60o4pwlJAbUmFM6XNgZPxVp3r+1FzLgvlHgnRHwNIRhj5DSDmYSS8Y7Hz2ZNlJiSKiz5QrMegrF2ibvx8txybanaGiZCj9oyr0fJuI5kqKsDVdtHQgw1CiY+KDpccvQ00zrHNPlGx63sKGTnpTWUzALimGkcX3SeTcozbqJ0yXtDEYCcWMms8AJ4ckXAkxkpdDG1EZi4bnt161iGqYODzoij1ESAv7Oj9GRVy550J/gxfO2YcK/uefgZv3bcnaZ7vzgs3JWwP76dwX+OaedtHeLannEl5RLLI7x4ONNdqGManp74CmceO05F3L17zSjT291gSkX0LgKJa2ADM4etWbZMnSdEX85meYNFzndHpibV0AFafOZeLTJ7cV1m7xXG5XMoK2SxzZFYCcTFGscaqjKcrIwpxKZPTxyeLb6K3xqsp7LZ+bX2M/tIsVhq9WaIIDMoi1fv5qcL+d6spoocSHvTU628RFX5Gt52FvjiULk2wPA1QbfrYOVJGa2NzLgx4/iyCZg5zQcwZOwDvYlFw8mzkymykCRllEnjrq5lDE4SDW3s7rhVHqT4NDQqRHIL7u1jj5nljCUoIFkD53C0PpPy/p2Pcb05bLXPG0SJ3BmMToh6fwL60534g0dihwICKrJnwH4ihGNrfBIVugRo3qGbWszLS3+t66A01cD9EPaPhjHjA0rOqBfw5/oSE1P708Mo0LqY7SWH6JoaDlQHI2yQSPTpjLwLAAVBcscCNyyixZNQAkJWjJ0j6CYZl9v4fyuEN+BEzlnWlaJ6AkKHp6BUly7PDcXIx3+FouGSqyUm70dQJ1SHuTRmnY+7mcxl5YbcIqjAIjwYPvFL0V50AfciZhUmGv2aaU8q7ydxjNpVPPABARVgBh6PUYjqhN9o/horqo4St0gaDbeAYOT7DP2kHzWotHRCdhX
 YsrYaiPi
 fiqonoCardGymft+f8LwUjin0ECa0dtNRawJ9X50bJd25eARSbgMoZiZUom8hf5tcY7SRblaA8S4oMqVpmKKkpqdwbeA4N/LdYcDHn2KdSq/Rfdv3VaXaX4kqFfCmDvmZp3GUFAPT4JP5+jmXieTmxcSEgfye7Ql9SVY6zxb4PkmmAWFEyK5baufI4AiSfpqkiWiyIR0mBY9hftmJWD0PujvReezUmtK1vJ1RlXriU2uJdaRp3+Bdb/KDKvD9RFoi7ONZL6XynBg5DyCAkzvqoIZ5c9SYrex6MAuQyM8lJSXqb5YznyPQCUaJdSM4yndVefzC+TJgxkxSIu/wYDx0WZd9Otfj4RdubquA07ewmwJgdofXypljYFf5ol9maAOOPe3C2xnaGfo0MlmFb2guXM5zqUyNX7r9fANckQQS+SE+dlt3iOvkiVNf9808xnTUZmBYlQ4fMX2wZq/MsR2hsG6HFvM0X3ZFnX8tpKZYjLhoFjqLHaNGdVGUN+BQc18HqCNX5oQWtdnukobrVkYsjuQiay6+3z1FkB+5WQGU7d2hZ6g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:46:54PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can a leading zero-length iovec segment force vmsplice_to_pipe() onto the
> slow path even when all pages are resident?

Yes, and it still gets the same pages into the pipe. I don't think a
leading empty iovec is worth caring about.

