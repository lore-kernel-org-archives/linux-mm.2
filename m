Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F279606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpwvppIx
Received: by kanga.kvack.org (Postfix)
	id 8CC7B6B05C8; Sat, 19 Dec 2026 08:02:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 855E36B05C9; Sat, 19 Dec 2026 08:02:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71E6F6B05CA; Sat, 19 Dec 2026 08:02:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4DAE66B05C8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:02:10 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AF06E40CAA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:04 +0000 (UTC)
X-FDA: 85560745368.01.1E6CFAE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id DD49040021
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QpwvppIx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685323;
	b=pEJuPCvgRPauSXPd2QqLsWWsRTryuEeP197wJ5tWdJKVss/Q7b++o8oY1oCU6VrDU3orSe
	dwPLBpZx5QaUulqyeodydJfjd899ZebRB6eKOjOQqtP3F7sLx/H5KItb4ekts9ZXDR/Z+V
	pF0IHdMuUt4iUKZXrTgxhmK9TQ+FoYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=;
	b=PTUKTOxS5Vj940arNLOYC9nSg4QPTqZHOq4ookgdHjdeujvfYGHDIPCqxPYJU+xAojCHNe
	qf5uYbou5/yLT0G3XC/O4mp7EYftvcG973vNiRaCkSI4cKx1iSPR4JJ+c0NL6PnjU37hUv
	DsdK5huhI0aoQKEoHwJoA9uC34E3K04=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QpwvppIx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FC7D602CC;
	Sat, 19 Dec 2026 13:02:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AB01F000D9;
	Sat, 19 Dec 2026 13:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685322;
	bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QpwvppIxsmBynyttuc10blmxIeEo9+47nLQWhJgWuMb6X/3+ExnRTGP0EHDumZK9Y
	 9VZjFmg403zSxepGZagY8BSRPk9dLjYfcRT6OCrRiYJyelCTo1By5WdZ/33h+Ryr+k
	 /rVMn3xPZuoKD8fDc0AJhT1g9teEGBOv9iNqcnxOd2ck09KOzQgOppb41Rua5R9vz+
	 6rWv2bpeaKVKCY7zSSBFTf1ukcQpjruTtHypfLIA5kcuhGnsFdD3daWq/741BJPKML
	 dUton0Q/OAHq7DGttxTmxtGOY0sFZV3Yhh0B6KRenh5EwVMMz0gLy7nCYxEMERk1Sm
	 69eucd3V/8YZQ==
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
Subject: Re: [PATCH RFC 14/83] pipe: top up the page pool when a write has waited for space
Date: Sat, 19 Dec 2026 14:01:52 +0100
Message-ID: <20261219-sogwirkung-dickdarm-laute-03b33e06b10e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278547@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org> <sashiko-outbox-278547@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=344; i=brauner@kernel.org; h=from:subject:message-id; bh=8DHR1IMHqj8n4+pBqTHjvLHM70ctC5FpTPmfl1satdw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBBHiv5h9vOFQ0cQgQWWtdTIQJhYFqNz/zCh iTyhlmUsHiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAQQAKCRCOsFbVPuyx LWoEEADN4XO9RVUxEV0AWkCvP6IkShU1hqqOWcPtJo4DoVxmnGDWwHk781RHL7lTD72UQ8MPAJq nlqaRStqmPX5cFu8NnoNaGjuNdKiNu97grgZwz+qfP7E8Dr19GQRDMAnOoV6FQ5yElnBNwVwc6l hLgicmAoAno3MAvVmudVgJ2AnHCZed4jNUOJd0zPQHpJuBtm0bNfa7sQSrU8F3KJQmnZyMVoPTW fa1mCkdGs1PL3omyxo7/qvGR4qIPjrTXApJHpmgpoQwS7EBetQK9Eusx+h54bcSkGFzRz8beQwS c/OoCIz9sxNrCzPmSZRW3QCcKNtnRnyAbYQPWzMupVnD49aHMlbUJ5jVVB1TSX4afNoKrQZRmUr LVL1jlYSLZqTIE9/a6YKqsW425NwoXxMuGmpCNmiasTDf+VKV94ILEcot8xmxbTkteVzxdVAAei DeA9PWFRFUU6NP19Gbb603xULbQATGfZ2QQsFf/FbPD15ej4uKVf34GJ/APWmZu2e9aZ7CMEPUK bGwW6jO+0uJenWparZn6tMmxKnW7Fv4lvL08ShbKj3ggoWWt2UhchMhE443j67PHyl8vap1CCg4 uN8MEFzLKqV9jMoqhV0SuiSEA//Nzztd2gcVgDd+7jVmOs5Rq32stl1BHmRBDaZIF/YBXD1zLlB LUF
 3Lk87pRQ
 BTAg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: tr3anbbc38yagy173iy1s5t96j439oy5
X-Rspamd-Queue-Id: DD49040021
X-HE-Tag: 1797685322-943736
X-HE-Meta: U2FsdGVkX1+lB5n0ss9YWhiDbA7fUU2FKMZI950CZj0tQkVy7asES+LN5H6hKM4AXaP46ag212z8W0u/aFxje0UJYBWmaVWYsnia7EOPvUGQ34gzm6/lM4YJW2GSEyO45sr2uSgU0dyLRkfr6krKB9oMDC+gc78F/vlWITGxGOIWHNEuMUaqTiht+YvAzGJDw5irMuzsL9GEVhPFIKjfiZ3Mvo9rkvHzKL682c99Lb2Oe1XPXeSrXzhvi+f3YW3YASjjKT5RGCXAVJsSId3bJeq/kjlEMKj/knuakcUL//vLSqpIArkmNKWJUkJ5Yd0yupEi5RsYzwKnGtvVQ76IaFBUmTHTcQR5FWBaJWpBrUer85RSMgtan+3m2J6QkpU/4E8qMHW8/mr6L9/PPIYkHrsQWfCZtbfFoyHuths/y+fGK+p4lKpUl2i+0mJPFtYGMqwdya1RUA5fjG4QwZ3+hap3mY49ZqHOn0xxiTYVCrg9K/7bmoSMOA4LEclS2gdNxSqvt63tQ1g7kDPRdEQrd8fiV3h0L3xPlXtmceSPr943qjPr645rGZOB2DNDUJBFAjpRPhDR/vwkRWKHeIClrwfnOe4Ic1seN1RB8sX0KrJ98ZdJWTgL7vOBKMfwgDH1PkmrZPu4xZni+nGuRh9DWN7n4XUU8MLAngMovx8kvIBbD9xqFbHoEyn7hafQ7LlpCk+D4Kzh1nkgb04Y4kA8FvL2MDCZ9EjIblXdQkenku2QttLwKdOGBngmtEopUbBWITEIcK2DCJTGJfuAfxiVtzEormO/Lj6TI4Ei2KkPjqO/mTexUlPeaw/zQWetwMk/Tqa4dJtlMw60kL75BZ7hqw13Y7Tn13qRRQ43f8E/LTKW3BntEbk7BIkluHvOPwvs0DSXrW61hsr1BpYTzpfMPM3TW3y/aHPmDiGsvwrEjw40U66YAXmd0VmRFW03zScSstvcihFxlbjuTlH/UWx
 6gZn+23H
 hOwlJJQet+VmLyFAYJPiuj5SUm2r1siYvPbFYAHbaP/gZDp3jUdUk4QQ31P3WK0If8EDx2n1wbmYf0bOLUph8nGoY5F9a/bgkXbQPxfHYwAjqPy/8oMGjGVPuisSLpxwWBi4Ap7bJp9CPhz1y2p5Ywy1R/jluv+codswtWNpkkYWZsj0zdMCMQKxbtatvh9V1ZXGmB8XtliXD+pGHkm9jgT6mAKzL/UF9yE5EDd5fxcQnLUqRzf8Pn1a3JZ3I5WimyQf+Xme9VWhj4q0tANoUo0/bAvhwxqa7sL8ced/BSu+o+Uq6K8JBdVA6grg5K72pc22Hadd9GBMq/qZxV1xSxV/noiG1NkcWbwB454NwlPrSK9ForK+f0VPSp0aCsV0oj3xndTFggJRLGqxoiuoW0ps8aF4AHSkQgZir6iOM83b0iCMrhS+2hE5y2V4g2HG6VMENG7hua8yJI3m+Oy1chIXPchWvTobtVJKcj8q0UNqYVO7YmKaOW712EqcfJwG6eXp2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:39:34PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should anon_pipe_write() skip anon_pipe_prefill_and_lock() when the wait
> wakes due to a signal or a closed reader?

The pages go into the pool and nothing leaks. I don't think a signal or
the last reader going away is worth a special case.

