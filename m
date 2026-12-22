Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C9A2606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 13:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwHi5MAH
Received: by kanga.kvack.org (Postfix)
	id B006A6B05B4; Tue, 22 Dec 2026 08:27:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB0F16B05B5; Tue, 22 Dec 2026 08:27:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99FF86B05B6; Tue, 22 Dec 2026 08:27:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 75E9C6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:27:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C9D351402DD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:27:41 +0000 (UTC)
X-FDA: 85571696322.10.0C33806
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 208584000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:27:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IwHi5MAH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797946060;
	b=p7ju8oa0pVQjNVVzZ6Kn+zMIzyEh6gZXd0NM9QHiQzKvEix1CdJfYtJ9KSZqMy5hdGlD9L
	h0+8Dal2RTYLw+FyBeww9KTwo7O9XGTcZjrncBYmKjMn7W2iO7dM10WXXM7xW5LGPeDfeS
	F5ODvjygfadzk4cpKgqK47SBZXLu+3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797946060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n6Hug8W1Vw5uYLntJ5S9c2tXFyhMmSg8cc1cyP2h2ZI=;
	b=ML2Ywg7lVsEnKqUMeLOG+1wgYaP2G/tLgH6aFvhqDy8GKcFJovushXrwDCIMMiVzcmmpDx
	XCPjTd/hhH1VYCxhK3rGDgdcXwZztyjVJuCejZgwJZrMGfLhQ06c2BCoIfwcjBTYLg8BYt
	hpsMY8kxX06pB7lrxK225fl/kFIrW1s=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IwHi5MAH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CAB6561141;
	Tue, 22 Dec 2026 13:27:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CE11F000D9;
	Tue, 22 Dec 2026 13:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946058;
	bh=n6Hug8W1Vw5uYLntJ5S9c2tXFyhMmSg8cc1cyP2h2ZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwHi5MAHoY/i4RIgdxZ9igO37Cugf3ZQqanIRzGyPF9wG7sp+Ip3PIJv7zFKiB24U
	 c3Ln71t+2z6aQie8JDkAH0qEMcaHarr2YK2XI6ipB1q1/QzxN42nhfSzhU935L+WLU
	 5ZsHlEbcooxTOzEX0MSrNduCyPYaiWdE8cKWa8PnAEGuKUMGyv5ODPymgHGNQS0MFc
	 SjqhDKq5HbfGs6Hym/iIhwlA7DQiF2ItzoivsMVXiDEBuBf1u7dE0fJGAbB1JVUnH6
	 IfQiS95u3a2KAfqMRiqIgZGg4XTEM3w3r8RQoYeeo4xQM3I4sGdgMkV+KH4BpcaQbZ
	 HpU6DYcOvI4TA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jeff Layton <jlayton@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	David Hildenbrand <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-unionfs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org,
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	Ahelenia =?utf-8?Q?Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>,
	Kir Kolyshkin <kolyshkin@gmail.com>,
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Date: Tue, 22 Dec 2026 14:27:01 +0100
Message-ID: <20261222-mundtot-schippen-besoffen-56b61d1756c6@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayo6Ae6-AHGdb2pY@infradead.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <ayo6Ae6-AHGdb2pY@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=brauner@kernel.org; h=from:subject:message-id; bh=ZK9/XBK8pJVzdIQSCW5xjzDIPWNC1gbZwAbg/DWn3Bk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKnqmOn253tdP9xO38HFdFAIE5m9oU2cGreHmR jRXXYWjohuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayp6pgAKCRCOsFbVPuyx La8pD/0T/ya1wWdIuyPHruzWtIOKf9mynUU0KZEhziyHR2aEzhb5GvkPOoYq7tcugGxZeY+u2mX 0e6ckbqRdAVLU2V7VuYVZniPd2cw7MUicKVwSEJhL7b9dIy8ho/4R2R06LG1JKf1XRbmKQLf4Qp PiLkcsj4JhR8km4EfnBtLq1vR6DYpMze6sQ3m8PC15+Y0k4A8g117n5ua2SPS5yEJTJO25SNIMO 9ioVQ5It9nC4OcKJp+FG9ydU7BWu8ECTCXYPXvJ2LCzUxlXHge4CUG9Muj1MOcC24ojyJv+aory ZZFU9p3cky4ul9uOj0Hc6QFkANJHBROkQPNbHyXxJCrpLcriUzVoQQM7KnvR+AVTeILP4vTcOFP BAOGGpec7bwH8Cau4vIMuCjc7xRbzLrjo2yri97WDDp4RDQQKpI0BqSpyL9BsbIZqXv57p7hL0m 9alqnbVvJcT09eAT2hwoqExAFIB9foh1BFppg3VFs26pDhPWQpp9Oo6idS3/6k6y6eDvNnFtwLn WrBATJ0Jaip3+NNikZqnzfxG+LfnwB3RlvrHUZldBco3dusvT00tFuNUs6Tuqz5KujsqgGmLo2N 1HyrXmXtQgqGMhYkJvKRkG3Q2gEOuHgeA1+eu4rCx1UrwOzvmhr7K2UbpxlyKIekWHcfLsZSmML Ko
 W2qGZeu7
 82ujg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bd8wjgxscu7pem4hr5ijruspynmgfxwi
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 208584000E
X-HE-Tag: 1797946059-707165
X-HE-Meta: U2FsdGVkX188ZRhHzgqA66eqvxrodS0YCBeWontjhaqv2lXE2Je46/e2obGXsPqDaNQ3jlWCyiIhuW4aLPKteQyZtaqraO/O5Dr6PUwhX7WHULd78tmpjS0HsA/ytp+iiQPPGB0KOLb5+55GFyUzuJIPHlDMgbxSau2GxezlcEyyjUz/sX/XRkhakA1DRmf/p9CLYdTbJSeW9b0dicWRA+k+N9+Kx01k4q0CNFPC0JE3P6oOuA9Tsmes+L6ODUtwLYmCbuxLHIxWGQ5wZIQeRxRtmaVuE+ytKwuFZJzU4pL9z7eKC0SnR3ZAYtfFtUy1ipyvpUcH6EvHFyELr0mIDe3Z4cgz0zyMz+GZHbkCuU8XIVu0xVRsrWxSdWbtC8VaGnDC+MpnmDWDCH5IWhChG0LlkbB9Bn9OkMCh1DnzCfMiCYlaP7Dm24mMcALcsOAvX3HH+h+c/rbNViG0R5Sv3EZQ9dAqUjGRNBk5aRxdgyQRx0F/IgTo9Qdf/sKqqDbsayaPJV2+dT5GWNjsx3kP/SYLv7i8mQ9upAU9+pr9ulfEyPMFzAfey+x8gdSqtVBNvKc9hQooUGOIa+mJL6sTLRaWEtr0x0WJ5O/6gux4iwZ0Z4EOevml9BC6igpHWmupkMb9MRlzLjm1hUtzk5/BykQUPNs3aS2Zy3avZ9zPLgnDNU2VMKpa8NERdm/RVa3FJf7pGrWEvk4RqFqAhXf72vWBgvU7ItoGOry2maoW/8blphXfODntEtBXbem1716/83bS+utXfZ8ghxNxJKby2iFEnFzAd5pWjY1WCvnQPdItQU+THv/8DY6xCb2ggt/epNLVlWsPQLjCDyzl9EUtz9Ny7W3TZB9uH5qyKDDBtFK4HGTClAPsyUcfTy60gvy9G05doMtIbtsBcReEOWOGJohZvWCHQ57BpiV5NDJdbphifpYbeLMuxKejZqQc84CPHK/6mAaCK0jy0Reorwp
 /cyqjje9
 tH3HAe1p7YXL5PA5bNr9PF5l73F/cF/jMcUnr5uS8X4CUf1IhVVxzrdXaTMIF1OyukRPUoj40HonWqorHqqpSfTwv6Dox+977y4Aybl03nXp785oTEvj+6BIMigiTIPnc+zFxVrwL7mUngkgqBny277JiJUREpHUtSyTw5W3u/qhOnuMMXzyjOg9mjdP/OAWpjrf+TZzwEwiGiRFJjq4d3F67H6vPCD1A2jYXVAJ2wrwvcB489ZBC2D3PDbaYmX/Kl9AnsbS4p59bpTSIwR/mr8B81C4hTCmooOkXXpUMssuALAnoTHGDms5mk420PD38fMI9yzQ/fr41Zz+XkTVRnNdPTFTX4BjFaMO6E7mZh/qFk6zYuRd7yLEKwsG3IGThrxfgCiWxBDov2hCeu3AThFjlSehZFtwTmSQkhD5IbKCQ8l+koOZ+6hlblO1v2WglklNFK9hqpLTX8LaVF3Kspe81BYh2CxAGTjEgjQ79KlZ6VdkqpovLNDKKuNg9dYLXyqeHOnBm7428//D7dFuK2mBPGwuWnmg3S4tFIwJ9yGvQvPzEUoa7oGmoEo+wFmI7Q+N+7SQFDi93fJkM2BTOU72lCEcEcS/qZVap3EjpAKK9pDAtNTD7aPPl+dGtrDNrBdCzIYf5OyJQ/2Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:51:13AM -0800, Christoph Hellwig wrote:
> One thing that springs to mind is that the historic reason we require
> a ->splice_write because the pipe_lock contraints were considered a
> blocker due to lock ordering issues with file systems locks, and this
> series fortunately removes this.

Yes.

> So with this it might be a good time to finally make
> iter_file_splice_write the default fallback and drop all the
> boilerplate.

Yes, I already started on this work. It needs care. If we just let
iter_file_splice_write() be the default fallback then every
->write_iter() suddently becomes splice-able. That would include a bunch
of random devices, procfs, kernfs etc. So we need an FOP_* flag to
opt-in to this.

The one remaining problem will likely be fuse_dev_splice_write(). A
reply has to go through fuse_dev_do_write() in one go and
iter_file_splice_write() writes it out in chunks. I really don't like
that fuse has splice support.

But fuse_splice_write() and ovl_splice_write() do the same thing as
their ->write_iter() so we can get rid of them as well.

I deliberately didn't do it on top of this series right away (length and
all).

