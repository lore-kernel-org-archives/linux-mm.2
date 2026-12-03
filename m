Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2B2A606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OD+cgopS
Received: by kanga.kvack.org (Postfix)
	id 80A876B05B2; Wed,  2 Dec 2026 22:26:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BB706B05B3; Wed,  2 Dec 2026 22:26:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D1D56B05B4; Wed,  2 Dec 2026 22:26:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CC8B46B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:26:56 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 10B7BC05AA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:26:56 +0000 (UTC)
X-FDA: 85501235232.07.1A48DF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6E68140009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:26:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OD+cgopS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796268414;
	b=TIXd7VOYpGGtVb8tQDQGq0WQwJNx6zVzQyXjPvU6IpjU7yQIroDeP/0v62XsNQPjU8o9IZ
	/fDkkmzTf1oPnz8zO629DnR/QcYZgfhTbcVNJJPoYIUQyP81T8/se/ld75XkL1dmiOlq+k
	XzYPRn8RBoRzzu2pvvA1viWKur9/J04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796268414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WeATwRXHdns1weBIiNKTTB6OSEsp47/NfTPtsch8W+M=;
	b=7svA03bIW11vXtc9r6MAGk3VQ3M/dZU+SkU3tlE0tyU17v3/ptrV86AwNcLh1FdDKnUrJ9
	S6/OZdVeez9yOT8nd71CojaFU1YAsQS9HcWy9fVYbihqUeyfW3TtdeIBwPz9kZ690ff7+4
	TpVD9+sXvsg4DngFsfmf5k9b2kxHAwk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OD+cgopS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FCA442A9D;
	Thu,  3 Dec 2026 03:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C52E1F00898;
	Thu,  3 Dec 2026 03:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268413;
	bh=WeATwRXHdns1weBIiNKTTB6OSEsp47/NfTPtsch8W+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OD+cgopSdEUMIjVSw1NvQXaLCWMPxV5d4z03KmFSu1DQEBREdjYogcQVSy6dYB+2b
	 cG29BlTjprAaScRHJ7EH3OdYMjvbKe4W4ea9EEwxRBG6P+Y/mPpJefqRPt5ku2rrcF
	 3D83WS/rx8saYbuxnDEXwtflcMfWgt9rGu8gHA77RR04IuaatZc7TR75kahweYBjR5
	 tMGEKbeUQ7rMxRGvSj3ohgd+GqqAPdxVDgJDSLem4LR6ht+nnK40tWn5spPyGXQVgO
	 H9mFlduaGLa+E4yOAm6Q/SmepKva2VSK2Vl+nWJCMS1MjRgdRi+oxJKgicfRDd8GGw
	 JWglTn32OPrfw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Wed,  2 Dec 2026 19:26:45 -0800
Message-ID: <20261203032646.1144637-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmF_OGe=geeevstXV+YMauJ2ieZbkhjcW1JCT=F-B8LYgg@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ppdsyufob48tfo37xggyfenum4n8p5h4
X-Rspamd-Queue-Id: 6E68140009
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796268414-314964
X-HE-Meta: U2FsdGVkX1+7975LmeoQkGQfWHaAYdeAOMwn0IGC1YsYID2gbZpxyD2vcsYhijkFFe35EOFHePU3ikox35qB5J/xA0KG0vyzaQNORn2ybgiVO33Xlt/ussRL7tRAscBapJZk13jnhCahFTLvySAurlRgzq4KCbH+7owDIA3occqMwMrRdQl9O6Yid6sNWnOQnTDWeOfWVCyOdgRupYDVznvrvwS9lEmHag+OJ6l7KfWjis4zL03rVBuLGhHrOS2zKwrCnGtIKKgIrzZqNdY7jx6nQnzrPW/xvqT7kVQ9nt7TyZJi/kEpdG2BVKq5Hdp/wNhTp4rpVwZN59o78OCOdotUSvXxptw1FljP3j/hgJZ/IcEOScNO3f/wtuGNb1SD1ivBRfLpkm8CB922N13OMLvkJ4bZRBMo9SsfcBqw/Y8J4b655agKYBtH3OGLHkDdnE3sMB5FYXVei5VkR7m5kcGuT8Ti8pX6UTvWliVRdyvTzP3VPRbivpwBLfVN8JBpinVIGLNJvsB7xEbJVwu/Vw4TCTIPvGymfINpxwpqLyEjze5dFOSx0PFt/1q8KTQ/Wz9Wdxl/mn2P/zD2dPzNNKNCzApEQC0OTyjTIRjkX85AExFQRkZyPlhN7cQCBMXCTUwWWTCnTVLxiVCNWWLxV3IyeV53ADM+yn0ASGrdo1VCB320HiZU7kQQWe039ISKy6WQWMnLb2H1s1FCoodvXAmpIt8SNifCceEK0FKtcCbDjJCRgEFU/6q3/0pgt13cIfp37thgkFMCHcDCpRFDbjv11YxgadqXRMUCLgJoJEtwk3FlJhanxOTikjzRMddowHkdJSJpEjcOggq0dcVXAwmOS1ue1NNbCXpzR/smbj1LsqbcUK7pAPaFITT2GqtSQYKvB55yjjNLwiYh6JqJcX9dxCcFpbYfMPu+nA1QURjW7qcwQHWhQgLQQ8IEZkzVRQOvOc9xlm+C149zNdz
 ce63mjux
 5L5DKNWALE8mxf0vKmKlnzLRX5zY4NNHa8X2PB6DlIPfmIS1WfctzGfxC3Bq/BY0qBZ/wV90OQmLVeu7KmwNEoGUuIJI9MJOrxOFjqLY6SHlkY6KXX3uHjf+frNg5+Ec2xaLuxG9VVMUZzTBTYptlTLsFVjn88QEN9REIKyf45qyXXXi1kilmmYj7CDgMN2A/AGgZGXyB5b/opFO6J+RntIRxVA8yfq2itwPC7VEOV4mLPRVHwNw9tiNtwyuGSYIhpnYxJbQEIC8JWtWwzqZXZjFSXnmC050aWskeavqkuYmi94NwqGiMfXAnY8MS5ZtzlNGrpjYelaXRz0lkXnWCx0IVZz4jsmtsuvBkrD3G8Er4dDdROgILPASrbYPsZJ0jNFsXBi87pJLDMUWDDmdCEl2xqZF7cn3HWMLm23xCH9x+XtA/LkyAt6RUxfMACFWpVjDYn6Yu4Dmov0rPH6Ok312ncVl2ItrOkNnznunBSclHSQ5AOH62uw7OuXozotJmvNcwxZ3OL1Z4dEC+MkrjU0LxAddRa2oUPi1V0lekri45c73lEZItYwV4fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 13:24:39 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Thu, Dec 3, 2026 at 12:39 PM SJ Park <sj@kernel.org> wrote:
> 
> > You're right.  But it is hard to imagine if this will be a common and real
> > problem.  Do you have specific use case that this can be a real problem?
> 
> Yeah, I don't think this will come up in normal use either. So it's up to you
> whether to change it.

Thank you for clarifying.  I will keep it as is.  We could revisit this later
if needed.


Thanks,
SJ

[...]

