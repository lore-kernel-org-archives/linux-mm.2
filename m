Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8A1E606A33D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLkoga65
Received: by kanga.kvack.org (Postfix)
	id D4BCC6B05E9; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D24DC6B05EA; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C11AC6B05EC; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 979CD6B05EA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:10:23 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 265AFC0D5B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:23 +0000 (UTC)
X-FDA: 85560766326.09.2272DC7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 78B6620019
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLkoga65;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685821;
	b=EBHyYq7AQhecP7ihAVFMZXuT6WJBw2XTELsmuwGtMec1G3uMNrnKA5hZR18x0pGycYDfdZ
	Cosfc+fYY0tiwbUZZWvasIMr6zN/YbaD2bwZXN7w32APtErTBuA32ES0zznLPAf/icfZBB
	t0ROFrGmUu8W5BLZEVnPQP6ANeN9NdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=;
	b=wb2ELId5tjbtmxFn1zUJ9XrWWu4bQRx4XcZefP2ZDL4aAv4XrQYti1ZvSOvLTkBnQNk1ZC
	QlLPlJ4ckVa5jY2x0qvtyjKg3ilpbtA22jVOD8G+nlUy5lh+HU1IEETkktW+iqdkCdMD37
	wvFta8MWeusCUTQOhmK+3a4iFWG14ag=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLkoga65;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEB5240F73;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F9F1F000DE;
	Sat, 19 Dec 2026 13:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685820;
	bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLkoga65G5uLz5p+JLTbrgWYoaA/DXpPaa27KliNW5qIUHZXA8fqKkGJpUpNrYzBU
	 lIJ1TnYaAELZJG/FvlceB81FB0UQkmNAkOju+F0U/Ut45b4V/zb8I6qZabXQ2vBuKX
	 NDpddcOo3Q4y65PJVI/ME41jDHpxVgYgZevoNKZvufSCdJTl4odDNLB9NMoYEdpu3a
	 NE065eA1eW85+Kn1ehK6JU6ptrzFBE+gVJPK7pB0llHUFKUsFfGw8TnqyeURHCLHH4
	 HxUo2p1jo2vq1W8JPimZJ6TTb88WnlqYcO8+8E+QRFyX9vIjgMYw3i7SxpkuFh48I2
	 YPe7VH+1kNx2w==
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
Subject: Re: [PATCH RFC 61/83] virtio_console: allocate before the pipe is locked in splice_write
Date: Sat, 19 Dec 2026 14:10:09 +0100
Message-ID: <20261219-ersetzbar-befund-mantel-9967408db4fd@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278593@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org> <sashiko-outbox-278593@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=542; i=brauner@kernel.org; h=from:subject:message-id; bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIzfOWhAS3eQezuP474I0zqstAcfvCYKdWfd IGtA43ezeyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCMwAKCRCOsFbVPuyx LQMwD/43oOyI1ssBnKlL/+AbF2qLcl4OuqdOVAZRxz4ctdAf4vwI0Zx0lDRN9oZRKF9e26dDn8S 9tYcGKK4DorK68ua68bydAuWh0NaqqGjdWLaMJ0j7/NbPKQ1wv63B2hT0xHG5Qlaxp6n3sccx6S CTvYQnCiTAdeSwjcmodQSzk5X775c8LBkiL8dKDWf/9XQ21hhcTC9XgB7Auqepj3c20dtvHHYco oM2Sh55cNuQ1nNKDd1PNXB1BGTTg9MNB61IsGrxd0JGCSp8blBGesyhP+Uj3sQJ1YV9NYvg+u2D Rpkt6DSInKdt5XGR+Svf+2ctMO2L98Fl8KPbMO7YdITX8P3a+oOKcLP+cXUmx82l3+sbDkwMEjJ fEsIjK7eyA/rY/05yyZq4sLk8TT/v4JSzM2k/O0yw1CfQVA5PraXSodm9r5G/KiPL/h0iB/+xwL 3KXDNuzrQSAUBcLjK1yiHc/OMhVhvgtNRrqWZxjk9djhIUwHAKBzofLkfx7ySscqCih85hOXKlo g5gbxJIfphqEiYO3Sg7KAqv4WzrrBFxtFv1d8KBZxDJ11jt0WqDOQWP0HwrrhVsNdrLYniiJ5S6 AA49AW9dT3r4nZNgP7qN9bn1b0nr1mWFpcJH1EiVTTuIe7ehJK7H9KIZB77IDJyMlrklw+E5JRi fAV
 J6Ryo/cf
 FW1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hpymocxuybz9r69h4o6rjarxjtmguwhc
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 78B6620019
X-HE-Tag: 1797685821-632618
X-HE-Meta: U2FsdGVkX18IvXa5//TDs9twKrAxA4r/BmkXvExTRq/YGjJjIFyLBG1XlOzHrX9MoDDphqkyhs/l6mffuF8MMue7Kjmx3/MV2th91owC4+ijOkS6hDkTDNxvgpUO8Wwi7+nsRC8YUf0BMg6azGNU4odSmKO/VGxZ2iPcPM4XxxsePpTk6zYFSDcMWYdBetnthu+ZS8cPVm8LkU3Cw+VyCfpWNQW226XxsdqL3gU+1TQfpjPaIvSUgNgZA6FoJ+NHneWwJTHbt7iZy6e5Pdmr/Ak26PKYZe2lqvTFevhAkdS5AEfeyXIOCgyvtQ8M90L8oKs/qSzOlvXf3HosA36Ph5fN+yqYK7tFHeoc2+EBQ7oCoFOBl81vxX8NtVplRFqTUP6UCLoi5VK7l/S6sPW79Gd9LQHojBc3LLovBySkssc/BORuCmV/dsefgH2su6+fEFdPMQM7owfRTSg4HSNh3yw2y2do/vlIX4Wq82CfMoXCJsTUrLJBfWHs5cfGc5t4vfFgua/badSDvVqG7hLLgHPypydGzA9z02BM2+upxAEYjpt560LF+jMl4edc6cQqcvvQeX9k6nd3M9M43s4GOYUqt2V3Kiog+kjLqkD6Nvn/nrvJoTafp/T+mUophSO/dX46mhAA15ZbgTtmHddJqQOFLY+ey5pyoTd7so6Tkv8F6+uFU7jl194jGiLsDJLUbFuG1LZg1AP2iPUbbMVZrlXYNnf9QrX1TFfuxZSy/xLb2MlpNcEK/cWxyFMOLGjfBWGcShYU8aFrFAlyVqoFKlcYqZXX8NAQESeBNZmw15ByJ5O5kTu6irpou18jADQA4UPN92qRSIA+LXy1izh3squgdhnJnH8Xf+iDWrqkl5Nz4xhd04H+8FBiTOrQdkMnK8MFRAt4iTYAG8BPjifNJMHjBoDt0VGd4oTLl5YMelC53eN9B34Jz00Rk2ElCTK6BdtT/Q/gB6omp6pnP94
 NQznaHLR
 LuLSvkiQ9zG2PzYP2DkXw1RILLSG3ho8XqsmeFbiKcBNBnA4d+RQ4V3R+Oo7UppBaRHYLg8xB+94wRb93CvoLCWrtHlpPOJtPqJO/F0V3TfpZIUycfmJmdB1fDT3BIsU2G16OPujGqV8XdK/XmWZx3/6HuOl+nxWlwfExN+W0xybCpqS5n+fkmnoAGfAXlZHVvaXU27ynPX6jan9XROgkVl5PnYOGcEi0hp6BCK+j4oCqse+9yT+pbKgf60pSTrC4wV0pdlceTxyuLWoVkB2rmrbY8144yCGOVMtNghLQ2mqj1tmtZW1L68beT7EBhoKItb3hiK2sZsNm/v/+cOkZpC1oRc42ceWASdYeKhITbN1Zpv7XzPq0mfEkkA95wPpalMprRGT1r6szF4oW/5pGs16YXES7T2PEFWvX7d70st5TxYVfpadwDJ5cDSIJkAMBNZhhDZhre6jDOLlqqFHrUebueuinAHcbaTp7OLvsjCwTC3hVGIdf5V80kqm7co3zUU+EuoWy+5vo522shbA9gB022/Qk38isMVav2dFKoqVm6mGDuxX6uIFPbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:55:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pre-allocating occupancy pages without bounding by len cause quadratic
> allocation churn?

Right, I'll bound it by the length and cap it at 64k.

> [Severity: High]
> Does buf->sg need sg_mark_end(&buf->sg[sgl.n - 1]) before __send_to_port()?

Yes, but this is pre-existing. Since eeebf9b1fc08 ("virtio_ring: assume
sgs are always well-formed.") that happens on mainline for every splice
that takes less than what's in the pipe.

