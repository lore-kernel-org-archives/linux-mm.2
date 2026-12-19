Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFE0E606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWrB73E7
Received: by kanga.kvack.org (Postfix)
	id DEE396B05BF; Sat, 19 Dec 2026 07:55:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC52D6B05C1; Sat, 19 Dec 2026 07:55:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDB176B05C2; Sat, 19 Dec 2026 07:55:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B2DB76B05BF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:55:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3E54D40C99
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:53 +0000 (UTC)
X-FDA: 85560729786.14.7943B9F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 849F2A000B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:55:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWrB73E7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684951;
	b=SNbd29Wt4WW5DFO4V7TfR8XdOby2mqABRbqnD7/rziNQAtSJeKtOEuRNi+d4SVv8Q5EB4l
	vfOvHe8nJ41nkRaHSwAag4D1UhG2Qn1QWKg6oK00k5jXY7cQbdW//wzR8hoXG2AAfofRjQ
	1GmP5Ctk/gg4Cqo1mezJcPnkfNhn8hM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=;
	b=klRMaxW7CnEM4mIsv/8IYrrwzuNzkq1I2qnmoRYg+FyEffUS03DAyLPd5zrk3yNJl/cLEk
	4i3bX9eLzRP2offrRKSKGSYvMHcRIf2Jxeg1w0hjLqr3ic1LdfCoKqryK7pLdx0nDoAT2V
	cNHdATtRuS2f0dsaE3ZFU+vsKVvnhWM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SWrB73E7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFCB942AAC;
	Sat, 19 Dec 2026 12:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F73F1F000D9;
	Sat, 19 Dec 2026 12:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684950;
	bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SWrB73E7tYbkh5qxx4nq4mwySMLCDPHu2ajYHUKYLkup7ahnZdLZmXnJYcIZa29mz
	 GoGWPzXl0S/CfIaKgBgTttOFiXtRh/33FUb686NtZgRzrdwjsSqc3dfboquWAdjxYD
	 2ddJdVwNT7Ts3LvJmGGEpPSZhtRYXADjcKcGy2Zexgtd7o2LFboak6xG3l9N/+xc+w
	 FUXEIGrWM6zojl0bXlW4wtfKk4iEmONNhsyZgQC6kTmqvDvBKcE8+v7drnIab5g7WN
	 5usG0C94HmXMpfK1b0G1y9KGJNt8rgQk3lMRvR0gl+AOZAtkEP5fiXCRG6c3PVFWAy
	 EzsaA3S2LDfUA==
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
Subject: Re: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
Date: Sat, 19 Dec 2026 13:55:40 +0100
Message-ID: <20261219-infekt-leitplanke-wegfielen-0d246d454bd0@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278536@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org> <sashiko-outbox-278536@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=234; i=brauner@kernel.org; h=from:subject:message-id; bh=azLx+uIsKY7YTT6I9m2ZIQ9pXpYbuHBkh28AY7TEJbw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn7OGNRILtDdhjSZ1vFuE/AT4YFbP6uKgfVBC Q7Q4n7K/7GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+zgAKCRCOsFbVPuyx LR5bD/9b3D5sB0cRRSiU2D2spuCCKnh/8F6pzQ7fb1z3zVR0HDaP+7bEMRMyQbw52UzZhu7oV0U 9bZ4k9ZYlACAf9MDixQ6hWI+3ruhNNglATJ+TfoO4o6CY/oOGoc80NsdD/pQK1YkL1bVerE8tHd O4AEbL7LvlsSzFdvB6hjXyN7ZSel+xuAxAhie/dpVoJ6DUGrCzUad+1s0OGBelajHZkW58URYLo iC8v+WDj4NofLhxTHJotqsSctBkdAwXB/qcl8YoLAY1WeMhphGMPZBSNJJoxMRNjV66mDhpGkEy 7xFB4AwwLBUE7Ft3rFBc6I35mQ71P0jZ/72SdzGIOXkYga69Q5XXy44jeC+RHz36LvoHPewryel ZNyDHAQNIVLlHLlFAevTC5Q6NhGKp70Xz6wrfIkzY/V2LTyEHqb8UflqXzLKSYff88aCPOPs0xE 8UoXPR3POWUIF3MZi97m8UYjBBCwkXiMqqEQYDldYf+uO8kmO0yfKu2i9IrcKhIy4rT2FybJY5J x9yYbtNhsIldAfcLjbMadE1FAujGhm77yclqjRaAYiwRHWFupRuaHyHJ5M9auqT45qWNKWkQZWM /MF9gJoMLgCUQm1LkSh+nzAkLDVk7O96MsWPOL7AjLd/z+3CjPV58wdXxB9zKoUaAd16sQtwbjD fv7
 zwu25OtH
 gFLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 849F2A000B
X-Stat-Signature: zcqohq7i99qrkpji6k1h7znyrtjwmysj
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797684951-271220
X-HE-Meta: U2FsdGVkX1+LlD50Rng0MImvjCqDKakrcPsCb8hOyART6O/kGAQ0HHzU0x93xsgh5708zc1Iz2+O2VEuksEhqDU6SQ9mNaD4JOPVIfSJcigo20S11Iy82EL50H8a34EmwwLzCuwM6otyBcWbWXHikA/DNbckBeacYLpucztokrRp+OkibrWrigTrHml6o2aYsdX1RyV7OTQ0IKFOt0abG6wZIr0eR7nq17E8XRtv2KMDWoQVp286sSWPb+yN9RZaz47MFgG0k3QySSFoVR1xSSsJGgbmij4sYYuAsVv+WnVyLgMsyrk+veL0T5lmcSzwyl9l1IERvrksS353ntxMDnZZ7szomsXheMxZl6CdICSOS12VN5d/9e82UcipOi/Wi6Chb9sO2ghq0Wj1Dg7msw/zok92Dk4cPrAnZsbrbu2r8MJIYtlRU2Vjes+HimL33CDsPC3xDVw4aPVNgrAeWRytO3+pqf+nVJyRrqufJ/mHKuc+OP+XUIv7KIBmADmlvxWLSE7MyMvjcVLWUySIm0gRUzD+u2AHxSItRNR/jFdyeKTiQdcSRmGg1VD/ctlSopWH6Nuv2H02TJtkio+iq9MNlKSrHtJBjYQaOe84YYU+6fWI4JxGeiFGhlGTA9myXDdf+8B/FMOh0sBYhYEeEyKa0aZoex1N4ZYkVY76OdFP61Q+KEiSXgruXVFRxbFBnSWFER7saCOfmTwUKvPeNtOrOl/+XeuLcTAghkbtDmYZnlk23DG7+lvL7i3vdeB5NNOcQLwB+W7hW/EIH7Sw74cbr/BFw4xedb6o5TbVbQhTB60QVVC9DoUArvmhR7K7rRLk+DYSv/u8GciNrrrZAHjWNcOYVaWD09V2R6GGf033xQLAf7gpJzIC8A3nSTNpdeqZMv1dzmysn0iroA4rvp5lTyTJ/7uXIv1QTIqksfThshyqDtBMKYBqA9cHsoJOhMzS2KogJH+ZZzr2LrV
 0+wAzrJJ
 Z3H1Qab6Z7FEOmB+Grha/BeyfxRDr96RttqikpwCFbD5Ppm3zp7gZ7ZYbhvcEicfeTUqZCTdxUo12XnkEqW6cFOYL9CtYzejAFFoj/kuP6dwXRDfhS9FMLBbtA8lxcD4KpNgxcUslQl0QdlpPnju6/t49lTQZOiOJV778FiEKrj9m4vuWOoePpryNrqDB7p+btbrlDzp5UFo7YbldeHELLuVsjPd+RbH4lWafl8i4epYceVfjkLt9+xtkvFOgMRMy6MfNgQBbP414vv6BO1GVo4cwxfEOOTUiRjqmBkAxNGwKlHCB7G5acQCV4m9PnRpk+erfBAx3KLTgmiTt38lcAIF0QRSFNfRoB+hxgRBicpTqOfH9+57h0YbeUm+GqEFffH6n2YhzZ2HkEfCWDBhgpaqqY3zrzs6G9OG8iczxb1US+GEth6fPAKBwj1SUQyLfMTQXzXfBpVxSCS89bHqEtFGNI2kFVKBSvAQ6DIbyQM7lOSR17ImlGsMuuufdYMjcXdGKxFxa8BkhyS+gVIaalJgj1vyRwZDN/qhgoF+Uiq9HDA2IgiD4uMSO9HVSyNIbuNvVu1CVOC9IpX8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:37:02PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can pipe_readable() and pipe_writable() in fs/pipe.c be converted to use
> pipe_is_empty_lockless() and pipe_is_full_lockless()?

Sure.

