Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EA9E606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSp+/qDS
Received: by kanga.kvack.org (Postfix)
	id CB6BF6B05BE; Sat, 19 Dec 2026 08:13:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8DFB6B05FB; Sat, 19 Dec 2026 08:13:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCB576B05FC; Sat, 19 Dec 2026 08:13:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B0D26B05BE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:13:16 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1A65D1C47F9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:13:16 +0000 (UTC)
X-FDA: 85560773592.20.245AEF7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 704C11C0015
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aSp+/qDS";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685994;
	b=EJ9JoE4yBeh9pJR22mNA3qEOL5BGMpKDu+SgNRuqjdtTkCE78zsqXKt3CrbDTmU23/K+hZ
	2OWJrasxgT3KuQavUQ6bTEKVYSCpA/zmnMce1NhiELJQRbXfAZrCy3jNl4Cp41+EPdJQW5
	QPpOiVzDVL1RDUcOcyvbMp73ARjOIPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=;
	b=b8HZdGjIflTzQtludMyw77dQ5r1ta7MqAsnlBiWzO567mj/uDXlIfVvCY+uj8oADm1QdEM
	UZucGF0GgPU30pxSNQoyqO8OPiiFh9aEGi1Lo+xmZwrCD5Q3JucwleR2TjWhLeAAthcVAE
	jKNmzjuyFxAmW2jrxgnooYgTd83q6KI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aSp+/qDS";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B7FC60EE9;
	Sat, 19 Dec 2026 13:13:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AB81F000DC;
	Sat, 19 Dec 2026 13:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685993;
	bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aSp+/qDSa10hb0u775qyZs5Xmhl88VoNnXBSXNc78iznWap3ASbkkchFCR2Qof94U
	 LDFSTBc44y4MvDavL/U17wD+SEijUY3CWPhFjvzp9FZuUM2BfHeRQadUNm4WPTKyne
	 GrSBD694fzjeANith1x0jQWzx4DtCS6ntJmIvZLdItXkwwiNq4575f6X+MAwhbzDkA
	 22bVtuRrQWiRBoNkluF/gDbDqVaGmiE7FGMeH1QziQanLtb8koh9tIK5KKZKA1KCKZ
	 /UyYAIkqoapxqYMmKZDQHfSOTpr0mdXel1LOusTGZqWTOQ48RBvD+wQgbsqHzXX3Qg
	 1Tx6UZ9x0XsVw==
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
Subject: Re: [PATCH RFC 72/83] Documentation: document how pipes are locked
Date: Sat, 19 Dec 2026 14:13:04 +0100
Message-ID: <20261219-althergebrachten-gerahmt-februar-dd3438e144c4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278623@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org> <sashiko-outbox-278623@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=brauner@kernel.org; h=from:subject:message-id; bh=6lfwhhg8jCUiT8Mo/wnElREGWjwMUDJjemOevDdqc9E=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoLg/hAKclTyeDW16E0r4rPd6dZ0HRsGymbju fp22ZoT3EyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaC4AAKCRCOsFbVPuyx LRi1D/0Szl0impDYl71LO8/KM9aU41/zEGH4yYAoVY3QqvkYc6m7+rdqxSSdlHq11fOpNRCPYYN KfA+6IMMFSdrB1k3xrm63CAlcyZtnoPhI0YLzaRekJvI2qFIze8Cvbd25Pd09GfCJmELk6cubQf 05as+M7Psmv+crKzC/5xOJvoSxb9k4UBczfMOuqsbKDDLzmOBoG5/K861YIgqOOdemE6s6PFTU3 zpz42XEDLJq+NRBI++qVbd2sX6NVKborChtV+gr8715gHFA+1EMV+DtE9UlduzZEez5tLELd6xO iQaRZflRmMJW9j9tu40S7CmTrnfkaxqQ8DJi99yJq/0rkwy0MFHP3QuB/BZNwMkG1IaAv2XofVd 4RmG/mEwP0RgC5YgPqRKqFx2/ND/nWu7eOCevPIYZJfTiZe6b/BChE1LuZgUhcWDgFJCXv+gnUz wzwJmEk4jMB1oFVWbJHdNvNqtmMTL5rwJ3JXYh9gfNJ0fnWzlOJpXXqK62NolFlQ8W3CAMzjCgF Y0mtUtyv1Oi8r5TNhTSrpjOkUaUQOnoqEQa5w3Peshmi/nmJjgL1rR41atjz6z+SNP8NJR/35eu pHxa92n+7pTSn6aDrXQY6aGaSpr4caB+Hxu1Vpe9eq9wvpnNns0QG4Z2z0aKYMazJCfyvExLx+U tqt
 LNgrL0v9
 AtGg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 704C11C0015
X-Stat-Signature: gji4dj1pimidsj5dt7ofdz89d48unqq8
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685994-971336
X-HE-Meta: U2FsdGVkX1+JYt2Bz7YybwENQM8yFe3Bru+po1H4T/OGGCfsz3LHyA5yU/baTxB1IbYca/m8FDUcWUlA80AdW/4dPi79Q9ghYCkKxI5MiHIyBsnhKCbzYyBPgu28soqJDn2jp1wbyv+1RfkSYN7iD7VxRy2BD1CQCQHwQJ+vjjGcuN4X4Qbk/TQDcggJLlp8RvJcaYI3mXG4YQQ/cdPcZ0ynMPx/DUNBQo7zQhua4mdK4L12TmOFeEzicrcY/+ye9SuN9ON5JesW8iC8UsOb6BBLl+oP7VzHot73sxyhy5Rbkzf1etv2bcQCJ5nSPqwJMhXmTTL7qlTdKOw2R/49PFVZoCEQa+gbbicnZDRffoNqacV2GE8KlBJRk+gk6GHGtBsWqsmDNvagOu1zyYez38ZKTgdsESKaTgTh2lFAtc429S1e8ZXJ4zoEuS/6nxwcFMIkF9evn8Jj3rJHcqzD/iSl8r6vrEtJ5ho0L7F8C2wnxDx0cScQ2srKQGovZAxOUV2HaQcLe6gwZS/Mt7GBL0sCYK1ykW/3plfBVOMj6wH9f4MmobqU7MYZWu6hamVchiYOpAD6T+dtNgaiBOLhv+g0Y3GDDuxYrAknggiT9cy/HJMZKsQzs1C4V3FcjrfFT272nQobBb+nhGeU6l/lcrUOwPCe62J+QyIMarC94DpWM8ZlsPS+jAy4Nv2hR2S0VdEwuM8p/vv90UGwNGmfWzj9J2DkOApSnI9Q113pGcr20VMzZkR78lj1F9DZ63MsYfuOPHt8bzkBy3IOUIM+6LOt4PL3n260thRY4k1TSInTxQwS+tWFn+op+V8+hr0jPiVJFxuDoRw2B4VI1smZyWez57Rc8vciEGMcaLzRktRmAqmur5BLuz5PS7muj6L4s+thnqNojbcvhNz/iXGKPwF+CQi9VW+mWbIjUDV9X1SKO6nkfw3lYyg90ZMMsNncjN3NC5vy9d40zD/fP1x
 FkkysWc3
 afYtLxuonoPuR2HKgIEDVv8xjE3ocL50g9QUt0BlYqywe2r2hOsadx50usy3knu6Y2P7Jk0Wl7GWt6XS/S02mcRrkK/uGgIMiDZoPKXl5I+8Jnp/hRUnBAmupjGW6ven41MoSh20aohmsEid3d5R2OpNPApfHM8uoFkHe1b8/GshAhwSr0XSY/FloUxcYoJ0S03WwcVd0LVx8UPd5bE6IkVUPk6OSUvGaI+KaTySUnWP2SnLxubnb7aU3MTUILQgQkfDtlRx1ZGBa0STtGIyS8fUIwF/h5eWdw45/zcd1rn+LZaAG8IYb4Z4Ih7No6A4nXULjn2ii+rEAmtJmru2TnyBDvq/vpAfRGcebSIP6zflfo46RXvYMFWa/i4Ye9bd8mo1OvsZ1+7rZv1iz7fv/iqmmWMZWDcj9ZMQNsAYX677bp+r8AJ33PqGdfpx4CGlPCtcH8l1ExsuU5ObSRDCjNhNYSR/jEEuRBmdWhWzuQK9GTsMLGTHNKhIpWkT7QVtWgU6I4zJaqTFbKjwNjI7LDVzfqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:13:47PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does pipe_clear_nospace() actually inspect pipe->space_waiters?

No, pipe_end_reserve() and pipe_read_made_space() do. I'll fix that up.

> [Severity: Medium]
> Can anon_pipe_read() and vmsplice_feed_user() release an unbounded number of
> buffers under pipe->lock when only bytes copied are capped at PIPE_HOLD_BYTES?

Yes, I'll bound the buffers they release too.

> [Severity: Low]
> Is this accurate about tee() and pipe-to-pipe splice() returning after
> PIPE_HOLD_BUFS pages?

No, they cap bytes. I'll make them count buffers and fix this line.

> [Severity: Medium]
> Because splice_pipe_to_pipe() and link_pipe() only clamp len to
> PIPE_HOLD_BUFS * PAGE_SIZE, can they hold both pipe spinlocks across far more
> than PIPE_HOLD_BUFS buffers?

Yes, see above.

