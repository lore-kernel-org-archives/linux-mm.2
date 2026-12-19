Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA8CA606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIVFJ1F2
Received: by kanga.kvack.org (Postfix)
	id 846576B05D3; Sat, 19 Dec 2026 08:12:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81E9A6B05DD; Sat, 19 Dec 2026 08:12:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75BC36B05DF; Sat, 19 Dec 2026 08:12:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4082F6B05D3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:12:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8634340CB3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:09 +0000 (UTC)
X-FDA: 85560770778.11.906726C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id D4CB92000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:07 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIVFJ1F2;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685928;
	b=APXLRx5hW9WXRVCQ5NuPiu61LlhxuJRKapwut13SPK7SsqbGAEajOPUeQ8G8PNCWlNE0ir
	NGezWbDjZYO+uYPPWXADCoEC5nJ5tlS3qc4AUC/LrFDqGu7V2/E/2tvVCpauJLMfVkuNr1
	ts3JNvlUfN5Nt4ZE+ajQjxPidWt/PPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=;
	b=hgjXyOSuD6pqtJD2HNLO2OV/zTHGp3OzuOXLYGyE1TE9UlQlGhmoz7T4Xq0UblzpnIVHm8
	AeIkPKKc298iH9e9ADv4afORDV441/JLP9Nie4AaHIBJppdjbZJahUXxSo4yHE7RFhTJy0
	w1FiKpf5SJ0YUtP5pLbH/39UmbTaM9g=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIVFJ1F2;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 247DC43CC6;
	Sat, 19 Dec 2026 13:12:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC401F000D9;
	Sat, 19 Dec 2026 13:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685927;
	bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIVFJ1F2xIZTHJdVq3YcpYKBrS/vwl3L2vbpR7p3Is39Pew2eqK9gs6QpE8t3Mvgr
	 BcPt7NDrP07cmObJCiBp57DYSOWdzfTCsHC8FO1f2b90Ctw0YoRHNiI9bpHRP+C17N
	 a+iEa/E9cP77M4l0vet8gwbY3FdL9hmhYYDDzCppGfdwkUvcc/tSKFNLUd5qbWrNEg
	 g0pxuKdc4pBRbSkzbUocc22rSgKMxhu4hrqlx3ne8X9aVUHqUPRlBEJ8T8ZWhbWrEK
	 /ugTOdohmFYFeEl2XDDTK4f4GGT4Itl5UqavbBJkRnSGm/pQGuuVWDtskocOlIWN0V
	 u/1lTkw69YQwQ==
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
Subject: Re: [PATCH RFC 65/83] pipe: bound how many buffers one lock hold walks
Date: Sat, 19 Dec 2026 14:11:57 +0100
Message-ID: <20261219-haifisch-beckenrand-ironie-226320579316@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278606@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-65-363587629cf2@kernel.org> <sashiko-outbox-278606@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=688; i=brauner@kernel.org; h=from:subject:message-id; bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoKeU2DC4w3cio7SJrkExLI9WzYFGB2zUCQeC 7FhbRAPcp+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCngAKCRCOsFbVPuyx LSMaEADWCXR5xKoqORtFKCpGdnI9F39tGWpVv+OlQHVfMyytK8gZAsz31mSMLqnvm0K0G3ZxMaW iX9BbXXL+33uVN+4lPExdZvV4nP3UW0PDQcd6tiUjkihr59QocU16q6HBH8ig72Q8llIKJOypuk L55/e37OAacJ8bZMAgous/aOjMgGYH2p/zT66xjB24C7zJkijGIL+KzqqkcNbo8byuXEwvU6n0k 2Nj3z+PYFjYdcZoX7q1LyjN2xa4e2Yy05EfO+pbMe2K9/QMJ8yAyMYleAYR/KfEQ2gsga9l4jZJ YN/Ot/CE5AE9wXB0cHL6l0+gs6cjSOzcAskYsWMTpEg+eE9sjE3rovG8lqqouP21Vspm64xk6uY HwZ7+Bwvc8EQ7wlejgP3ZqtyuTSi0+O9RVNMuAeTvFZ+1/g5pGu4jIMYreVNwhafJcCM1rDONdu 4gPmhODoD66wbIKLdnoGAOfS9FaglVDk4dMYtjKIa22gsTZvyi5lPiux5DvlVlUn6LIcTh0VvEf I6hAwWvu8X+tF6SHUjpr2HNUyLH+jQxjjUijztjvHWB+MfuaUNQpS+CCX5bOwZLQsRnFjCs/N7J 92wYSW7eS13IaUIi2soF7QXHF2vIfHWmh4xbB6jQLAzDP4lIeKzeX5pGd+lzuegK34ufWEaQRa1 5TB
 G2egvrk1
 Mt2A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gjtqq1myohffx8c6zhexxdxsw395p6k1
X-Rspam-User:
X-Rspamd-Queue-Id: D4CB92000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685927-28691
X-HE-Meta: U2FsdGVkX19VIAO/m+jw1IG3n7DXUcmng6sIXFKx9ATvkUW4GDivcYT4km+0e2CsixPkL1Rnwgl8UT1YEOaMyAKp7cVdB8nKEA8TDdz+OBPzhZQQGEbOaM0WNwojsGttE2QC/ypghh7lKLAqlMzz20Lsfg2ZmH1QWwBf+m01mmkB8TXuNHWJ4we09HPZCK/HS5vh+kIyRzxIEp0mnfy2QgJ/UYcpIBcnYplgX/+UXdbAGJFafr1UluFaySkuUkBlmjSX9EyYBBYT74X9iAIhPbEBLpB4jmDSJheTpdXHkReC2yIPhI1iilD+1030Uvn8zUOlBta5QrdC69FnrCB7kDg+8eHO4KfRthSg58pZHlYeRL5BAipaEcFLatQm9MDtk0W4PhT9syqgbzfCp12zQ8KgCy58/YgDrgEXcZMN+OTGLeSHmF/WB6weZXO78qzJ8gnICVMFnad8ckSOGQlr0smvq3upWPsgdbI+M8ZUNOpQiXKmfJxL4QXnjE5U3hKDGeWla0l2HCBbsiizNp4FwU6c0ihj1nWfEoOc3Zp8i4agpCmwAoxQlRFs71i3jJ9YHo5sTnOTBMb5CDLIEW4egQ2VAn9vZFF6v+qWrkLm3yfj/qsjG8A6sYCzMBNjW5jlV/s8Vg9bKGR9zY+Vbd/Hb6Dk7K3crPnnNBUMK6qZID7MplGw5UzjxGOLIUijh4Q3Vvg/vP8KvDLoJZolJeB99qYIQkFBk0t/oHN1gW9F6BNAxKSdqUOIbiufFOetsvp+RJHzFz6eemk4/jTuOACY5UtNO715hsKtABIUb9Z5OQCbOwWlXgqeupavHwJdpOCm9VRrYl/ztLYdVqtnI6vzZUv+PqkjZ8KqZFQDn5p58obByFpW+cOEma7yAEeQ6Vhq63DDJqvzlWhZaQwUfko2HL41MwxDy7nK/rgbwKQdwv+cU7bumsNNAftJKXx/SsgwjGiTRucKm8T95thBSor
 2/zu01OV
 W4U7iYc96DF5Df7lKlVYsT53LJZBEhrRw3DCEYMmfVeb+/j3YfgZbhyPqIpCldJETUMopCbWV+8t9f7Fhexe4DfnqQARK0fM9wa7zbjKv5pfGZfgzfHI6qxLIM6MA8m4I3hyGkCghIu/Ykefd0nWrrXAMQO9CYJCDJXPk4LvTPNts88/d74rluIE0cJy/NT0Sqr8LWwW+3l6lfzhcGfFGGIUY39YQMYPjVTuSWMQH3odI+GPkz9AiNTZ2rSrcuf+fPbVaDa9oqlhKod3oZtV5CQPPz0V1vqE4bYRuMgFWDr1GzdBp4EA5ixw0+PiM46RG5CX3KRb2nCUKwyn3J1yMxS6O/TC2fWO/ojfJf1my0Ek58wxB5vP5MWqbgefjwP1SYFV+ouQavnyL8IUYy+h6KcD2BS6w0C7XoP526lZV114SKD1yf362XRVapu79EAaFGe1qOLzQPC0nCxjYy3AJzvefkhfmh4KvzNBg49YQ1xZrJc8jVmlY+np7RK8d4Vr8LxqA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:02:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Do anon_pipe_read() and vmsplice_feed_user() also need to bound buffers
> walked and released?

Indeed. Good catch! I'll bound the buffers they release too.

> [Severity: Medium]
> Can dropping the lock and waking writers every 32 buffers cause
> significant lock and wakeup churn on non-private pipes larger than
> 128 KiB?

Intentional. And wakeup_pipe_writers() only takes the wait queue lock if
a writer is waiting.

> [Severity: Medium]
> Should splice_pipe_to_pipe() and link_pipe() bound buffer iterations
> instead of bytes?

Yes, I'll count buffers in both loops.

