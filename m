Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0323F606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSrIzHv7
Received: by kanga.kvack.org (Postfix)
	id D68806B05D5; Sat, 19 Dec 2026 08:05:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3FBD6B05D7; Sat, 19 Dec 2026 08:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C56346B05D8; Sat, 19 Dec 2026 08:05:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A05046B05D5
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:05:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F2F62A0CB8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:05:56 +0000 (UTC)
X-FDA: 85560755112.13.48B6BC4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3D5291A001A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:05:55 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bSrIzHv7;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685555;
	b=2Y1V0f+m3ejMKTg5YEbP+uUOD4hj/KQ0pAUtbn4F1dgulUCFPjEVpbVXZecMpbEtynes4p
	J17lit6Ok/QWxSTl622ffIGyfnfBKQKHUodY+iuv0Co1jF5z56yFx7OjSmkfITu/tc7JXK
	xzS5NUfaYbVcQYE2oBJWREW1cxfWPsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=;
	b=YnEhxcv3LJhsztvYeTpLOMlbnFBSQ/xGnDrwmLOBAqQF50Zv5JCaA/Fuuxrj0P6DeSVJEg
	83mfSSMlWixl4wbDoJFRmJGK7QldBWyygqasiXeVGqqu8GIE2bgVwY/br5qHuXj3IDYtjp
	xhKIfZ40yzBorx0l1RhxJuUPKVkm6bA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bSrIzHv7;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 790AA413C9;
	Sat, 19 Dec 2026 13:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1665F1F000DD;
	Sat, 19 Dec 2026 13:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685554;
	bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSrIzHv7bVosij0v78HEec6J3ublYibR9PxBco6SBsTV9cxUKAYALwZ1eWtczTYyL
	 hmGNiG+4hdjRnRkVBG/p9w9OtqmWBSzfuenGjK81gXdWgQE+e2hQ6bVxyWyvxjOqs8
	 at7HEPxq5fVWb5iQWOPCkrFvHo4VgAFXds6eqb69q0eeVWl87kpAASyn3ajk+cZWkD
	 TTAwG7prePD9lMv8nZKGq0HJiL0QV+6/XptzDIkgSOaTUBOx8QzzJo5ziLzOcBa/sG
	 zQ8JFiTwD6QC68/719Kx9zEMMSNCq1GWVXjvKyt61cu2DeqNUnRPpHLreM1BhD4Ihe
	 /h8XlK0IgDNEw==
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
Subject: Re: [PATCH RFC 36/83] pipe: let a consumer claim the buffers at the tail
Date: Sat, 19 Dec 2026 14:05:44 +0100
Message-ID: <20261219-tauwetter-basen-strapazen-a419bcb94d6f@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278591@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org> <sashiko-outbox-278591@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=990; i=brauner@kernel.org; h=from:subject:message-id; bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoEphiqAl19tEZaTuOjtKE3dOXmCF3msQKIFD 7rlU0Zz4luJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBKQAKCRCOsFbVPuyx LYEyD/4zRX976WnIYcEHxq5UUtAdfw1NNG770ez+xujEKDYcCNeY+KZKBlh0bediOzu/GMFxttc ViRO37ybkb2ihiRJfdiW42BfHKFsFPiGT1h+KxbMwR6O6B5T2Ms8hxP/dJC2PLiFc/idO5IjygJ RcMgunTsE6lIsaCV0C7+NDFJqgVQbAy+29ohWYP0dMaLsNC6/bRDCKOkkgZnxUSFjBY/I0ET3fB PGBz/NlRuqYESJ/2TcOs4dim96AJvCwvmP03xnFh7batHtiCePsfz14zKoFP9hmjZmPtdbAqd2Q 2BQVfdLB0w/GCCeVpQiCKdn09nawWEPvPAsOBHVeF5/ZrprOSw3228VoWr/M6wQs5aC6AsjU+Yj k7YlVFS/bwNf7ifsifaoloWM9Z4d8lFWTcXvU0sIE1yKSLqS1XSjLzEU+IiH6/zahfysUYUwDaV o2wqfusQU3bom9ZoUgyYBCOux72qkDPcQs/f9Y0fTJ54tBwo0hCt89e40HMgkGI87s4xP2IK9Np Xzvgm9T/QmY3GxdtdgMVEMknWJ5yPPF9JqYGCV5ETO4Tzg2GCDNzgHIlcVFKqrHg5eGEKK0BtPL NWw4DKuhkcsP9gHdTSEplWvj2V/MsAFDeZXUBcRd/WMsfYZujxDQe0yzGXMph3IGH1YFi+ONjbf fqp
 f513p8qx
 GQUA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3D5291A001A
X-Rspam-User:
X-Stat-Signature: wa8ki56k3je4j7n5wbtdxd177b7ezoss
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685555-964111
X-HE-Meta: U2FsdGVkX1+4fP0v9KeS4p3UDEUjzOP0hPc6PZiAyDLfK7yulXWUJZhBS4aZqs6juiNcJmx/YwsrdzKnKPnK7wqp4j+BUJXkhLBObE7/BUkGQwwGqMdipTQFDf7PG9KWUtjFb+WKRKsf3Wn6XS7Z+ClVUEtrlQ5lc7admaMi1Gf/EzbEY8QEAYvyqaNSNutosN5emOKaJZeJQJi5seJfIR6dujOnO+GsAsKeMSlXnjtf9+GVcn6UX42or6Qqdwsnk5g+q9DPK60F/hBu+BM7Njtcwe3NQk4PZIHqKYVeFToqoUclIbLAVoiSwqrLuunqNNozwW3xX9y611Yfn1+Rh5x9RFUgSG9CoDjhcIHEFIZV5oKE84lTy/2YXfPIbhEyvqhS+CPdQUNvPRUPhUbWCEACDOWhXCddW5Qw0vLo03v32zWah64g/hOxRfkPqDnF18UtN2THGCscgZQiaAJbCUqUE3IV9uAGofOdVAROUasxRFTzU0Ozr90PTZergaGnnIhFmP3jKBl2ea88lEsNFLGa1d4rhUT6BkaNW3FRMU+nOODrh5uYxQoNj8fyUwMW+rch37SSLkef1Jq8k1HgbpbfluUv4fx8ok4tHlaAHGJWpYTBHy4uAv5mriN7VOk0aGs48rAijrJTcCceP28fMypcCbbWxnhAuoue7c1rmAu/rjBYwpIWcOY8GTAM8G3L/2wFyUZIKQJStkLINDBGud3iOsZhYlG/F7mU25LbFihHQB1qFd+7YKOxNvDebR1IK97xiarrItE3ZtgxITA4JNYPg7jbSZSjcZZP6ZajYOxdQplzI/UPTnrUt6nFjlgxq/q3DNCzRlozDSyR8pDgodtqk8WMnxDbjBx4chpAgnedwIpguKkbnoNo2cdWI9zYnTh1t/QnyWdrovfi0fQjxLdjk4P2BHdZ3rST/8Gx92eshRUFbeFd2qjBOId4PYHy9mEHY/+Fza73q4iPDsj
 ++DZMUsi
 1m6Fth5dWUd2ts6u5i7jhKjzbnDsM1AqmaKBc/Q71pbp/8dFTBlhDnr+9RxQuB6+Xicwxhg1lm3QmaM7KsI0IKqi8Ccid0f9w/9cUUCR8fj+PJ1NrmaYbxCl7GeEIQ4dhF4DVac7HjF36F5de2Iyj9Hpzh3o3YUYKaer/Ny2+QuheyCz7T+sVRx7VZICNLiS1iPUnax3UMt9H8HsJzVkzo4wM/jf1ThGGrkRVYxy8FcNAolWZ+aOfwTXQKWl6pwPf4VQ24JRX18AHTOBxNLFCeysU8UtrthXh7p9KLTSajZck9JP9bPnocD43UR2eMtmy8Gm2Jl9ctrkZNWJwOrVfYR0Mvv4K9sG8ptH7y1ZcZ7CX3Rhr3iRijl/Kt5L7vL0X+UmWXNMSGCb2K0ZTw1B40lvkkinIZ3NpV9QnpOWlhwoYn1d1ZH3X3X9zp00ghhCVRd+N+hvRpFKAXQCFsQ2doK8HWEul2/dRzYpfPSIV9SjegNXCY0qLdm6oRBDCpVyDnNk6DOFXrh1elsPUKUja7Eb41Es/9EL76M/A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:55:41PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can the unconditional set_bit(PIPE_CLAIM_WAITERS, &pipe->flags) bounce a
> hot cacheline during an active claim?

That only happens while the tail is claimed and the numbers with 256
readers look fine.

> [Severity: Low]
> Can latching PIPE_WAKE_SIGIO here deliver a spurious SIGIO on an empty
> pipe?

Yes, but SIGIO doesn't mean that there's data. Another reader can always
take it first.

> [Severity: Medium]
> Does multiplexing claim waiters onto pipe->rd_wait cause O(N) spinlock
> scans and spurious wakeups while a claim is held?

Yes, while a claim is held. Nothing is lost.

> [Severity: Medium]
> Is setting wake_next_reader = true after pipe_wait_unclaimed() redundant
> with __pipe_unlock_wake()?

No. If the next claim waiter is served __pipe_unlock_wake() doesn't wake
anyone else on rd_wait. So an exclusive reader that waits for data needs
this wakeup.

