Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D0BD606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmNwEeJJ
Received: by kanga.kvack.org (Postfix)
	id 8803A6B05B7; Sat, 19 Dec 2026 08:02:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 830066B05CD; Sat, 19 Dec 2026 08:02:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 745B16B05BA; Sat, 19 Dec 2026 08:02:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0EABD6B05CD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:02:55 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8839FA0CB6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:54 +0000 (UTC)
X-FDA: 85560747468.09.818B310
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id A6E4940019
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:52 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KmNwEeJJ;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685372;
	b=vmiUhm+aBnOCxaOwpjOJBx18+s2JGsKfjtnqdfiWnToCpOS49u5C/xjHIggGeFMYalSgVB
	ee4x0A/+ckbUWEEAFK2TOG17uuDRZ5dOqI5DFbwJcxr4LArfNdlqREFP4FadxxfzXsOVhZ
	mo9qF9GmfA91+kAEdmg/CxRg+dADITI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685372;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=;
	b=Yj1yiClkbsZLUwrHU2+johorBBI4+CRQx9OzD8gDOQIe8Yz3HisCCDmucBMtnuk7WSOtaP
	a0J+/PCpkKdeyZeJEWorumsz2THkwiYqgkERIdPnIZ9UgYSSwQgYe5NrrQ40fHO7naiDFF
	ScSSXyKvj+aaed5fp/2OeMcnupyGmbY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KmNwEeJJ;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2DEB42287;
	Sat, 19 Dec 2026 13:02:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95EEE1F000D9;
	Sat, 19 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685371;
	bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KmNwEeJJ23TD6Hb+2RKUsd1T2OPrU78ajqiDGcSrQcTNJ2qqqai7pG64wUePPh9hH
	 2wlplM1vvaBy6HgFCJU67hSFU50MfE4gTMLbqBSFK4clALgzgTR7xlctts692V1qBQ
	 eqZ1OtPJ5uoYZ2Vbo5eEe6wtfoZdkkemXHdqK2nnbnbhCuF9IhyaX0ZbHqEf0iUuRZ
	 hBdlfGIk0osTZrJ807192RZwDPD+uthrC3hoER/sEoPaQ5MaWYZZdTU0ApMim7fb6u
	 GdrHdRJGFdB6ZRgj6EHpkPYJGdLn9K3Vn7TkWIb+BvsoUPe+g6R7oFMZ+zM3R1kP7X
	 7y00DXy6jOF5w==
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
Subject: Re: [PATCH RFC 29/83] pipe: tell tasks that ran out of space when a reservation ends
Date: Sat, 19 Dec 2026 14:02:42 +0100
Message-ID: <20261219-dystopie-heften-projizieren-998a479c0b4e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278574@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org> <sashiko-outbox-278574@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=824; i=brauner@kernel.org; h=from:subject:message-id; bh=RkQEcw7vsAa60hoiXNs8QwQl0I7FYfJ+aestttKtEB4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBz8rI/SLHIvC5M2Mvdi+yfHZzGp+BVI46g/ VjF57zKm7mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAcwAKCRCOsFbVPuyx LSyKEACY7U/mMy1bKXpbNOAksupU05cdeeQfA7yX0ivmNr60rOe3xh7PrtOVv5KVMyLExUxnCYL I2sJapp+x9nKZZtv0vSrgYzhAeGU9sTKB17wuSToxfRWw3hz0uLjqK/NomlyeEwpJ7HOgczaCR+ w8BQZvlIxsslkCmwiOv/1fqEJLmSBWgSAss1dIPGtxBabpCAUesSpUrAsg+I/KPqGhrcpnF/MT0 jLlcd+j1mgrTU9HcVfny1OME78i4elIDYyli8lj7D53n2KEagz7I7+CrweJmW3oXjjwgPOH9NId 7us0MWyaLYD1B2kNVX1ycZyHmUZGBfE4Ee6OBEsxE3NFFMUeBEMKUxJifCKoo+VUtE9P8LjF6L1 xFI9tbzoDmep8aSPbsLz4GHUCSxNi7MNfOLmR/07pFvU2Nu6BbouVSFa/VR09ddD9COvDFUP7rt 8n1Pj472R3SgJijb/x+Xj9H0SVNsK5HYtzabZ6WvcF+yK5zRW5EgFnU0SfNgPUXggyvo1TcuZ3R HOt5BR5/C0E6CnjrvTcY2xja0ZlzsCkEotg3oX+WBmsMKxmMFggYKKPuH6/8XY727rAc2ZWgM8z F7uW5Ox59aYDdsxD737+IBF3O5+uJocjOAQChamhQhmhQAa+AvhrZD3p1ItTaOTgAz/paguPi1D fCw
 Xsq/zuhl
 FZdw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6mw5iqzckeeanfn4cmwqqo6cdi39adhg
X-Rspam-User:
X-Rspamd-Queue-Id: A6E4940019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685372-364500
X-HE-Meta: U2FsdGVkX1+bhsuwx2clr9/aX3sJA8AiaMmc+hgqMaR4iVjuXZvM6YpRauo3e4EG44+IVl7WfZ0HVICNoJtKsz6hCLRa34HHbwNmvraUIlN/uBY9MMXg4S4Iy3BSQq87v4x0RRIH/QVj8ATH9XLWaFfZ4vZwkeu/qnrOeA/p//uNjExNq2etz+TulYJwQ9/ZXwVLSt44dG4QcJekHJ9w17M6JZLDChz9+r65hsnz2AXQGRdqScbKTJRcqGxbBRjG6wEokrB9ayNW/mE1S3WPYvjFwZfwSMD593teeKCfBptxOtQ3L9yvllCkygOrRLD9ONwaPJG/clwmF+BPF1P1jeq51/gXwvSbNnK/ckw+IzoklV2WFNT7L9Aleirx/seyyq3859UQgskK/gnYcflaGNuYCXjbepHKKbdLcilbqqwP9ARWTma2pXMkzH3aRSzBEIMIk7MGAKj3eyzd5UdVKYucpxxiBMqVqGGEkXjLKDUcEln5aayyu7GwOGzpcBDoTQhmTsNJ6NmfCG8+JXUwgOGk5J8CKz2vN3J8aRAR6sn5JrPI9q0Ffh5d4g+jcR2c9vw7E0b5X33B74CCH4SM4gpEmUeOmwVVlA3CLcScciYzEsy5gQmdH/Uj5x+qrKat0/59aw/4WlA1QAzYW7E8h9plv+tFS/37L3TGWp48ytLSY4ruLhrY+gkazE+0DoVGRK1XQKObcHOQoSttU32TmwSWxXIofu6nMILptNDDD0RCJFyALSRveyo3MRWzDaDXIg6j1f+aBIwEHXfC1hzz0pZ9XdOwKYgGxl/PaXFWA8olkUu5XszOZr3mi+Alt+CsOeKlVHYA/P4dNGPW6yMvS3vM5RmM8dU4p64J1Gm/hxI3GenI4ixsPzjI9iYkUi4w3aPF19uX6z39Tqw+V/KcCVRdWhflxKENbXQAx07UkwxEf7Vondlz3gBVzX69MQFdJSKVcs8QFr/6Hn1Zk9V
 +HVoS/i8
 oXIteRAsHehx3rOi7oK2MMGQFqr0quUUc0h/MnIy9O9U4d7e/oK2ebJlKuxnjlMDjqdsxqRaTFlZJqhvJPdkiIy9bQSTIjBmDu5vo9c6i5BVViO8oJFl6GTE2VW3H6uzlsZUgKbsbFWpsezcliHeQGBrC2I8z86RGjfNgLWc4sS5iO+3ry24bIJ6OINXyax4X9f+rG6D42TjpROBL5XyNuIx7KuNxpVPwZhLIAU8XX1W703+eH8MyzwQ0EsIQslUvdjACfaCDlCtpVu2fbGQtKunVv31uFGedsz9Bd8Itzdkg5C0N6Jsb7oyrP0t+67+CiMBNZE2+NqtNimL2YUYQ8jMhkeOHRU6QFa7TXGThXlNFtFSDLg9UGWE+LQJX4bLLZTpF1ZQ6CurznO4thaXEadFTZ5WiHV0j/GuzGkT1hR8b5K0byAO+nZt86ivtMmsrCDFz6v39dFn8UD26PWVGfgim9g0iZkmh99xxnHs3ssti8yrS8rp5Mj13o18vyCXkgLBeOeOF2X60izM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:47:31PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should pipe_set_nospace() check whether the needed bits are already set
> before issuing atomic set_bit() operations?

Every caller has just found no space in the pipe. I don't think the
extra atomic matters there.

> [Severity: Medium]
> Does anon_pipe_write() also need pipe_set_nospace() in the
> signal_pending(current) branch right below this when ret > 0?

Yes, will fix.

> [Severity: Low]
> Can pipe_poll_writable() observe a transient, unadjusted pipe->max_usage
> from pipe_resize_ring()?

Same as for 28/83.

> [Severity: Low]
> Should the nonblock path in pipe_shrink_wait() also check
> nr_slots >= pipe_buf_usage(pipe)?

That's one wakeup at most and it only comes when the pipe has space.

