Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C014B606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fux/NtvE
Received: by kanga.kvack.org (Postfix)
	id A073D6B05CD; Sat, 19 Dec 2026 08:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B7D66B05CE; Sat, 19 Dec 2026 08:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CD416B05CF; Sat, 19 Dec 2026 08:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6DC916B05CD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:03:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6B0B51A0CFA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:03:09 +0000 (UTC)
X-FDA: 85560748098.29.5DA926C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id F2F6A1A001D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:03:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fux/NtvE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685387;
	b=8m5J7RcOFWW22cZrgJdWC0pWO2gHp0LS0OihPHB4pP/vqhWPRBHD2bPA/67vRl9PHRo9a4
	Q5jl9KIIxTMQ4xSiB2y6lYvk2hWfWx36wHpLsSfpW2+HDrdf7R89re1Z2bZW8DcH3QI1ut
	FCbtNlaUaI8VhEvfwdXWma7VpGrviRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=;
	b=W3P/xpcrEGmow0NMUVieDv1V69tH76z3eRMOOGYzAkVRLzBT1asN0YHuwqxeQG77Er3ZEq
	h0E5kG5FcR7drl/plzYwsOi9GfH3TMYw+iiX1N8he+Ej+MhHlReVJKMfR7m4cEdjDiJVPr
	RoQKvAJldr5wh6+P21r5F6cXH1CXMPk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fux/NtvE";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7492F602CC;
	Sat, 19 Dec 2026 13:03:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D499C1F000D9;
	Sat, 19 Dec 2026 13:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685386;
	bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fux/NtvEEnhzbYKi91wSjsYYhCRXDZHjVwVzvJMKxiRfX71M6PXozB6nKTlseOFar
	 MGTtU2AmgHIycNPreTuzTrKLm42rh4NUTbYZhnpWzn1DWYnyedNFtL/69XHVl2qWML
	 T7Lhx5fs2/4feJsRhyeRv3kI7jyHdWpP0mf3FW6XLvAb8WEG3SxwmycAxPzbt422l1
	 AUHHrnEC2GzySEd42tWo+hqj0cTBzRHGFMjKXrxvX/famiDly+HIqNxOEzwNJjwjdn
	 7lp/Ebud+ezwD7SvX2DZ1TywTN7kkVxXPTf03/dkc4dYVIwwzrl8E+A6XN5V2TuS8I
	 YWCJ87WNU2cag==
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
Subject: Re: [PATCH RFC 30/83] pipe: leave a slot for each task that waits for space
Date: Sat, 19 Dec 2026 14:02:55 +0100
Message-ID: <20261219-haarscharf-senkrecht-teint-ce934183ceeb@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278566@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org> <sashiko-outbox-278566@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=319; i=brauner@kernel.org; h=from:subject:message-id; bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoCAvI6dUoAwPG5iJ70SlvcPA3msi4MQPqubr tgwY1J+bcCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAgAAKCRCOsFbVPuyx LRpvEACqybM4+4NW4BgLi9m68xeiINEDthFHeY/gs1q6N1aCYvMe0omg+npTX7YS3zSAnHDre8h HG4er/HPmgGA3vHd3no5W028uT0NuNa66eHN3ZLoxF0d4XKjfIqjTBWdB/MlPvxwHDVPkxl+aJf iQ9+mDYiD9g4JHgc2iVQ2pn6zCjZC0oa1BQfVPV8VVmaWzwQGrFKp1zhSIWnBvNtj+r+b1JfYnf Q8jWmPwV0r7wuPBjpsuisoJV4oVIOAJWR65JoJUukXbpC/cMUQ2zbVBYyHuDhLm8mRtFePvQoHO VrfB4h3ZRP6lC+lSK1gJE8KxY6vpI09FwX1N1uIUJS5ddLYy5IcwGn0A+hwi09VWj/MOQOJT/K3 rI87ha2wf2Q/qmtGYuBWhzZlVwpEhldldZJccK5XJIGGsb6XoM121jdpLkvQTIXxehv6TsjOkv1 H8URyG212k8Z/K89ndz1X7oy/dc2YXsYRWQRJR4cvOJSu45G6+Tn3ejERirnqQhhEFsMLZVJuPi gkIoJjbZYXBU0T45cESEQpmWG2OasytMhC2ZbO7HccdYZKzU+2TncE0s92QcfRksRxBshDkNxKg OM4fpgkDGvuhNQbrLW94cxkkFZZQ7S/gAkY/vuYKuoyanOQCvw0vrTJeUNPql02Mz35Q28n+VH0 HFr
 XcWKwGoA
 /RDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fgfmt8n1qho48w35ipenm7m64pk8nnyk
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F2F6A1A001D
X-HE-Tag: 1797685386-754328
X-HE-Meta: U2FsdGVkX19Ct4ukv9AqSES6zs6cqNWsD1qqmOmqUh3ybHpt0rLMeUPKR4fF1OTA7P8q6zcwK9ty2eOIumzh36ETVmAy26G6M8h/CscfjfQ0BLPYN3vsjfNj40D7uvG6eOCyVlS/u9Gch20tJtZxolTPL/Ttma6bGapYb2fVqWZMDl5hotnmJapt3vQ2XKUSjjxdXUNcKRAv7tZ73FXQrdtXgpiHGuK5SjP4DDBoMkVSM4rxPMdUbvq5nOE8sJwHp9Xh8SyaidghJULzEaVY8xLYp74J3gPYozamXLEmYN+/+Wjo+hvx3BFEiEwAaglo3QXX4ggo1EEJsRWjnsBlQrW2LkzxEHXGAeK/cB5H+PXss0CYYYa9vXiBjlYiUYGBBC7pZn3uoT6vueheL9F+uBJsUkuA8hWorItK8pHAAFvqJtI2cRtuUoQKrkgq0TYY2vYa0dkKEtVlbC6vhMmxGvMZ7QydD8FNxHUdxtQldRa0xGTYD9Tmveaxy8B9FbiRiQ+JWhfTcCcqi98eVkoW4K1nOViSKH2NbjfqMaDWItnTeK5v8KQtEYB0xzRpVHJGggjHg2tnu7Bc4imkRaqYvCnyTbf3GfXL3t9HtAWPmdmCpJbHPTkKit2MVp4NkCvtuLcIAJUoQLIDNJ3LmiDrsM7lwC6pbUupeVLclW/x34VInVRm4aJdKYUnQxwSUHEQ0fhCi/KRvjEcBWWjXHxOcm5R84Av73Hdzoxssp0SN2sp/OW/aJUyO7BocGkklmucDl2xdrA4Hj+SxWMa7FoK4Dpc5GFsneLBnn0D7exocAlz7Omcg8URPRYlDQabqW0y1JXJpLhYL3eb64MrwkhpWaIOjH2rrYYiR0MWcxWQSPzHX7cmrM4v1u2BXkZpup3agrc8RU1FVBs3afxVZRgLHklpC6CrUDQoSR16twtIVc0pOCcDnA6etR3UGZAyaMaBx5pUxxOOZRbNaGSGEU8
 46R3yfYQ
 IRHwHCx1RbpydhUtSpIKysR1GPnHzOc9Za0vt6zogpRQ2qwiz/HDqDSeD39Kk+hZN11V1T9+zYRp6e6epN+mt/LDnoHvNeqN6J8eJ9RZ8Kz6kFAXrd+veKFHZDhGc4MnkojxUMgYuIsnzsPNsKXgFjZGvi7QKWUZFb6SqaFkPS6woUD0R81Gm4hKgLLOvykX93SDvP4b9VKyij+xZAqRA1gyeEeunMNpcRyLjp42yMZfx6XatEQ4jBcAj4D8wF3Xo1B043w1Kr6H/dtl2In56+9nDLiAycPuJGBMbF/oKUfRz1XMjJM+DoCGpW9pOCjpQqqIRTxHXeiUXgpOh+INeYwQKgp6ZLPHwOYgfBRFU08uIBORXq1SKL6kyJNXM7+ROYgm7H2HSCtecsm2Ji5RGsu322KSI01xd1dW1RepmVhMLA7ZHOYGtbw2vWPx7lMdR4Uchc045eyL8A+71kI6iVyM7m23ezo8EPUZv8kTqc6lGN/K5Rx/fkffISstRKkWCrlm3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:44:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pipe_fill_slots() still exhaust all free slots and starve tasks in
> pipe->space_waiters?

Intentional. The waiters are still woken when there's space again and
get it if they're faster than the next reservation.

