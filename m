Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57624606A337
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6VEvknb
Received: by kanga.kvack.org (Postfix)
	id 61CE86B05E3; Sat, 19 Dec 2026 08:09:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F4486B05E5; Sat, 19 Dec 2026 08:09:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 531F76B05E6; Sat, 19 Dec 2026 08:09:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 285CE6B05E3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:09:16 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 907C61C4687
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:09:15 +0000 (UTC)
X-FDA: 85560763470.10.342455A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E222B1C0018
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:09:13 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B6VEvknb;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685754;
	b=V3sSlECOI2nhExCjWFivaOFjM+3GT/3BOgS0OrgiDYd9JwMfxaoa/roxfjOR8vZNpC/oGR
	X340uKm2e+Nh+cmlp4dkW5eul57FLyeWZXhf5/lykZtEG1Cidxlncs4ArCEooQD8NUAXK5
	w+9rQ7W6/HX7u5R+md2ORkWFHIAsHJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=;
	b=FwMKjME2OUbu/XrEu0rjPbEwOVz9oxAaAMNIYZzMSNkKaO4fMJGqIeWyBBRrUKili9l2Bg
	XQMdB1e+ivTPMwU6i0g7Jr/IFI9xUmBEsbmENn95gaywkP6FtYSPITgUuim1YHJ4jcYobr
	NoeHzEBcF5/y1oHkBPk/fkbBoyVQCsg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B6VEvknb;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CE17411B9;
	Sat, 19 Dec 2026 13:09:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC771F000D9;
	Sat, 19 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685753;
	bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6VEvknbcahFoqen1yPJh68PDa82xaFBvz0922IZ21plKjR/Gz4ZzvSA81oTh1vGi
	 VnuWVyMxzl2Z7nTV00wSVqzzRxNyfYbH5c3S5/ngqQcSHQGttdwPFtvaEIByLkZDon
	 umoE4tEjhqjnre3qSGjHt9Ws7zuU4bb7kpRd2LBBlA4W6nQG3d/tTZE6XXaMM3/8gd
	 42W78nzYnfovSdFdwjP8j5mDT1hxsWpiYdj+k4asEsaOL0VTz3LLy+TeSIuzuXWj50
	 bKO0e7YqSU9C8OJC68cnUaqITx9RIW783gVljZzUVQ2QcXLhIEOpQp22Bua3w+XGkE
	 x6h1/VaHrL0jA==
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
Subject: Re: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode lock
Date: Sat, 19 Dec 2026 14:08:59 +0100
Message-ID: <20261219-ehrlich-nahrung-eruption-0dfc4d170461@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278590@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org> <sashiko-outbox-278590@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=313; i=brauner@kernel.org; h=from:subject:message-id; bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHvjBvdj6g9r5D4u91fDKfpGvZkrIpJIhVdx UuiJbG15o+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaB7wAKCRCOsFbVPuyx LZKUD/9IfvTJpT4+sLbSNADMECFZQHiSAOQxWxN/OI2dPNHJjVj/V9lC1h9ifIaiDtRiDW4LM4i KI6cPYMkDp23mUUmbJx3+6+I+2fpp+XDXBFcA3uKmuJMvbUEVLfvrCjH2otYmTIp8SCY0Hs+2Vi +bXrCjgrkSocMrsDBa4vqHMPXoeOCh4J9N0Bfzz4HuH4/4ZQX7KaPVlE70/bknyXG2HVvmhUhXZ Gq2KmbTEgyjUoxE5JtxQOGIHTc2d95A1YlcU/XtuN7MhaSDl+iEzQ8HZqwenBNDvk0Pi0e+JmRS tFDpeXcCPz/FB5Bs747AduKjilbX3zGYyo1J7PAHHTW2ucmpHMbM+1Fa/eXOss3XkCrzYrwKbNj LA55PZOQAFsiwFzowdi8PisQ8I5QLs13NKPUMnPM9W/kfSkJzWTZggGgFwQRMyKh6B7pk+PMFfu 7oiypF97jWIKwKqGPY0qJEgGR/oCEuRxq+yIKoXgRpd7PoOgpijhNvNYyidbv7iN8aduQC0LTPn lYt5G105s7UZtIFRkIjFGZDuNycmonVyKp4UbFwp/Tbfj9qH3ekj0SzEHZ/OIkKKIXN45wj+nAG 43JFW74oRZtSPOaLY4t1oO4G8Jx0fShd/p1bmK9V5MRhCgjM0Ht/u4813+Mdw3Vq9QWBaCVKpGB qh9
 Xi/AUwfv
 ROlw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E222B1C0018
X-Stat-Signature: qxbt4eo5kpg8sthkf31dw67ubjkir1yd
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685753-633259
X-HE-Meta: U2FsdGVkX1/vVoNtpUrU98Dw5E8GLzatmI0fyxWUf2fpaQ5VGOm9uCs4ROMLnbaYW5Anko19EHSyeFEtLghkJCCUdAaJuPBZigTmiz7JuLlDrffS2RAb4J5cWQd6BfLKNmLsOkmKpf7tUi3HS4eNC2XCFjToiDYxCBu9GBLKz/cX3JQlsf4fd09l5rF7HDH0pvnVQvNmmKmjxIwqs78sajrP85JqXt7kmKv11EOAM6Bp4XyJ96YERcsvBoI/KWlPZhEQhk22NANWTjqF6UTocfkzqlvc41FGfaIhpisaZPpH64TTdBlQDPeKJ3cEeWtf5Of8MFnPsy0tMkHQs0HafTkN3tz0643l+kvLvuQB4cttCj9XoH4g4LvNLZD0O++ZTagC+qDRH5pfUeGTOzb/OejvO0Kq19sKRcN26gI6apy17hsrNRx9P20xjvWrM0BSuLdeTanSE1PRSKiCGGTPkI63tYYInzUgPKsM1PySqtHkaQ9k8ez4Fd+E1vpjJOmj2SbCTM6DwKHACM4AWOlWdmGEWkxQzlCf084tMaXLC1qfIxz4f5LbKaa81+Vj6igKkwlejCXpiCdYNcyD4ggcK0sFolOgfdAk1WCFUGyguhI/409bH+TIeknjKL397rigr10T6G4f4vl/ySwRYU6WyHwu3AUVAjLTIwklHb8LucH1uOQVI6UCXGXUmV6DbMlLn/f2TcAelTJI5xVWfudu6TkjLifapmajU31sHHAO/uUdP/wPn0vyprZBSqYoER5cmiRd5Cffso1853F5csg3WNxaJnrww2s1JzA2q1jkSQxRflY8R6Dzbytv/86IIwPl9KEWC840oV5cFXNpaqResdS3MlgNzccnxmOkGurNOTUNp9mOc6y+nE/GjTKTTGkxJWRe3F+VXG1cXvGbLtTMecxMq4y2m8Gofw+9qur74WmFIZsf2OS+3hTznO/3p8ttgoacleChSTfa8cPpvYy
 AUFkKGQ6
 RIJE+hJYsaBM7r4/pC7tvT31YZF7KQHKm1Zng8ml9oQ+zhC4DGjWosY9famVAkvm4hBA77qr5XwIezzS2HEwettocRre3yOQaGrvCt3oyCYeDzcZezwSENL+64eQw6gsaxYJMFO2JQ5pLqgjOpiiBjxvqz07t3hUdpRWM7ltGaOIDM9KhpT99GKa71RQ5ZL2ILIHj51sDsKWpLinHhxdK020HfEPgYKMt+ujpoYxV9Mqvxu7mfJcHLxef4qFYGjx/MDmZo18jyI3s5Jj7KTZZUf2p0Ur1GXn3r3razh/DokYXhOeWCOlxX3w/+YBJKKiIIamj7miBnE3e7+tQ7m2b14Hfyy0DBs5DNA7xwAWJeP5KMn59IVlfHdTNUs+0uecPFixbhegeHtCvIvyEDXk7PFBOaPs3r34exZdqzURiizWh1HBubHcY3lvvo/v269ukeVgiGYfGOKCdIFebLZEo1BHsudb/KjWj5//Zu4nNZQ5b8MwWaAM3xGZEtt+IKyPV5SUSAQF75ctbzuJ6R/2x8bSGjvWYRzGR5907ftglR8dzO4DBBz2SEF+gnw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:55:38PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can taking inode_lock(inode) here let named pipes stall filesystem metadata
> operations and block FIFO teardown on remote or FUSE filesystems?

Yes, I'll allocate the entries first and go back to the pipe lock.

