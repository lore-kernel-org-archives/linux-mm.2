Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93D47606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvemznrD
Received: by kanga.kvack.org (Postfix)
	id 84B5E6B05B3; Thu, 17 Dec 2026 06:40:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FBB56B05B4; Thu, 17 Dec 2026 06:40:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 711926B05B5; Thu, 17 Dec 2026 06:40:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 456E36B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:40:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CDC21802B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:40:21 +0000 (UTC)
X-FDA: 85553281842.14.46621EC
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0175BC0002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:40:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uvemznrD;
	spf=pass (imf28.hostedemail.com: domain of lianux.mm@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797507620;
	b=iuUZkoeg3VxI80r6ZECeF941c2dw1cbSgc0Vc8N0vWhhGSrZBoqQFRNiJWSAou4yltLw6Y
	QH57kNRXlh3F3utZ8uzU59XgI8jU5SJB6jg0HVuGeKfYKwVrz5oHhldnfv0J84SEAOrd+V
	ATvXr1jEUiGBdLW63D2PnoydidMo4UU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797507620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
	b=VxrQNjli94We/6TOUb+YR/nDp/du8THQn2trLDMVfRoadERbj0up3AJmPddFPYeg+cKbFm
	9whTTciaYP4Ny2ITLdkpncy7Nx9YqG4biq0IvNfn0ax1hyvZDPwfrYX70YQRWqU41ywF6r
	710Qsz6Zpe5SQsCdrPr/Y2LRezrTpys=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uvemznrD;
	spf=pass (imf28.hostedemail.com: domain of lianux.mm@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1634129eec.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507619; x=1798112419; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
        b=uvemznrDVodUHr3CDZmhr7DZzWlJ+qFczYQn5nGwtkxGSmqVAxTPNtBOt+8qXT1Lbx
         irm8MvD83Z9DdWWLHWoaf5wdPqxT9j41fIu9ksMo5Whse8ERu6IUBE5cWy1eHTpyZTwy
         eQqZ/WXmiJT43HgTQaNCRtPRt650Kc8HWpr6XnQNtqg8XUCpDbjKjRpFDvjDZ3pwGZGS
         qf2DBIPCkFQqayeLqnKbrBtD4CUzI6NXAVvteMKbfElkLwWfVKxaA/tL7La8I/4WZqA3
         uUQ9j2nalMWvtEFAVgVBhWZtz0YDgy0WfEn3aDOzvnA8rUy04S73Pu65C8SYY8Qvw7z7
         MB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507619; x=1798112419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
        b=yt//iAJHI2j+H3RiJBJYMLUg0x/0VwlwtP2lmVOH/NaPhw6hj5+g60IIQGTxuAwg1M
         f2xz0DDkvAksb3uRsqc72PW5se+ri3+U5pRftE4vEta09H4MWD5XsEo/xGN7NqrjVI5C
         pGetoHtzqM5BN3AT94N8HAR11tlXgAyVa7Ek1JwSvLh9taDtBfhNA+j4WNFhhtv2AEN7
         DReWzT59C0LFM9/By80wZWMGZXld0F3/dLavqRK5LLq5moXZg59psf4/IPo4AgANYoWm
         1sAX+6kQQ9UdMRJhZkO4ndBi5/b9p0J9cGmJDlSYi9xc6aNr47at5m1Ao0vgGyU56dZs
         Z+Yw==
X-Forwarded-Encrypted: i=1; AL+hErFVhvLgIwK7GTOftoCm1x4B4e9B1D7P7QrbobmAAqO9uxF+GHugrP2qGo/7w7xyw5Sy/kFfy4O34g==@kvack.org
X-Gm-Message-State: AB4q+uHBQBxEWPmm7v1PPOJi3XSKdBNqZhIE54nGu0509lhnprl5w2ZU
	57vpZYkuKNboopmM+rv7H/ACuttrrBGhfTAb7n7JvPgG3ZBaeq0ri4Xx
X-Gm-Gg: AZFdTZfJipHMroNgehFRU30i8jv8sCdTKZOjDHX1RdxuNxUpKAU9QNW6R2fooWOL1vT
	V9H4dC7D+jmd281Dmo6FO+IjXnuN19TRQJA8YlnHUuqp09LgazMFhhsERAS+YjFCslqpUEX1DC/
	UEVgRzqrnO6XWiE1o+FV2hVBBVhDu4/TGjad99M/4u1AIDm1mGbqxPU4/UW/4zY7e2kn5DhmorP
	xt06KSuKZCfK5IUFhDP9BDNiBNghMrJFSWeFHBg608H+nrG+koo8NJKgkpaJoEdGg33VH4XH/dY
	TtTLw+/6gM23tz2ZwYHAZz4lO4rmaNiuUqTZYQahHX/t2PLC02OxbkL90TG7dsVsG0GSdY4Oo/F
	6LC0CjiXSETud8E1mBzQdCbzwRrTYyBeL46Cw8Dzk2b2YzBATJFCPejNZRIo+GLWQdAL7SnH7lc
	140Im7zcENP+/aYT7hZm2/Cht50+WZ88FbO99QVWfwMazeCS9icvCdBadpZkUvxl88r2FKV67nR
	QqwU4M+4p6tBzHvLWAc2iQ2oU2qUSPcjumCmBFx0tAU1MNc3sUk7bBLhdKpheBUvDh6fVfZJAxM
	7u+25gdqGyAC0WqxKU73MgaKvtt4EaB1Pq/eIIR8nKmxnqgC6w0HkYgaJyU8+dL0s0JW3s3rqxN
	n/sa6vsQ=
X-Received: by 2002:a05:7300:a2c5:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a72603a77mr2048219eec.20.1797507618655;
        Thu, 17 Dec 2026 03:40:18 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm21379677eec.22.2026.12.17.03.40.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 03:40:18 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Thu, 17 Dec 2026 19:39:44 +0800
Message-ID: <20261217114002.82045-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayIjmOQFqxfKdU8x@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0175BC0002
X-Rspam-User:
X-Stat-Signature: axi88bjrhtkwda4sxwti6zfx3k1ts3wi
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797507619-830482
X-HE-Meta: U2FsdGVkX18L1/WPwGhrpEqSF+xCwJCZEN/AJs+SkTl0OJ2Dy9zBSsQjL2AyfgtLNyym5yXe5dxdA3G19LB6fytcJKI0jhcdIa6UnxqVaYxL/k3Ce8OaWhHUYzRQehbYsAiUuHu00l+27MyB0VmEw60IVhfLV1d57C6NYZNDPLcVJPPPbXYuOcnhT0vUxS7WxFdTPbDlnlS6Hib2QLpHn2D3mJqy3UVN9T5P2xahoE5mEyBNpvh4ElsnPoWAztcsI7CGkjrWKmK9ykRk9Agogdr5uH/PsQ6VkHJc8lKcdZ7UIAFBjCDcK0JjHV/DbqjJ35pztq22hgQna14hDDpEOV4PgarTcTqPcM67MEr2CU2eqD6zVhapDvFdTCPSNxEViRuxZuCHQyaHTbtfQoTYZVsuFZfMO/Nc2Cxd2Pr4EbMktFMTtNCWWLTNqVTMaSokFna+0hWV9m3L2gA/zxhYkRqfzWBXcjYNMLp1rWlfuHIMRKEXh4stq7ASpmD7/0II8PhNO6n6MaEEBEYXXMlyiE4khGllMZwXgla6mPBvcH7nv2Uil05NepEZfcBUzxZaUEW7PGAghBf7J+r9zkDTnU7r6QLF2vIpzgBvQIOWs5zDQ4ttbJXAswofIlgPexcgz0gTKUvoJQNvfOgfE7f3tmWKbkHTtPQrF0C4n8405Hg2JQQEY8FLXtq38/UpsFGltGm5+SSAJ1Gby41qWWvduJACQgvKMYPlTZAGzGdoD8qOWWgdQYSXNeBwv34SNBtPDErL96SAG4GuHxDK5phhCguC/cuJa2VNX6By4bWEwRZ2ri4CHJIWQO9a7bIzvYhr3ww/csyVBa+qsL0fldvOdFiPPBXNbOXo/zRmEJX18Nf30RT7sNeyzSI6nZ4mZ+wvfLPe4+/ZGj/vKAGFDNFgs4ZY26Yntdyo/RWf9qHFIylOKOpnrKELyeelyYrCf4rfdE0Omn9AAJx13r8JR+A
 CjgxR4HT
 V3JC5r4zAbV0oD3EfZvVUAukynCMuAo16NxQi7CFIjFNe54fOn20E7B3Hd98qU0nLumWy1TP+fxVYaKuWZd/cEH2ILwBLzNC00CCkwMHX2oJiggagOoiclDCKq9kDrggl+D8eaBGwy0/iOXFbGTsHvg6x3/ZGpH0j9vxxmNKdeBAeUFL0nlcwDHxBK0WiY7m7/TlMYSLP8Z7sh4WLe1WXNAF0DDaPAStOYztSKH9LV7VSY+wJ+UkcQ9Lvp7RG4v4MBXTqxiwja6WpQg6HIJUp+jJpSzKpw/peLJrpCo7elx2urFsgTGuZ7fK+FaBDMnSPAlsdoMOF+lfHCJxRYsVVH76jU1z325MFJfVOo9Kr0v+qOkKdMftbzBRMuZiwi4rMZQMYAke/s2klnuXNjMOwn6Btc51cCVq/OWofUJ4Sqs5MA1mD3pZQncNy8XnOoNLHS6d7l3yPVpsazV5ViZFpfTifFV6qa2vZwdezvRKCf7S7QFzVvvVEfc0XiqVj+usUWzDWKBNFhi3VejAAKeSeBsz8BbqRNcBzbLgP80QW0D1A0gWsgnilAPhxHsLkXmo1yk0ct3/nBAd8aEyINHTkOJP7zi+/D7Ovzt28U6ordGPF5RIhBZrzfznbTwvPlDOOUIYoZf64OsP93LRpZqYrQEorVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey and Yosry,

On Wed, Dec 16, 2026 at 02:40:51PM +0900, Sergey Senozhatsky wrote:
> > On an uncontended single process with 16 interleaved size classes,
> > sorting adds +8.5% overhead, [...]
>
> That's painful :)

I can help with the data Barry asked for. I'll work with our sandbox
team to collect it from production zram workloads.

For each range of slots being freed, I'll look at batches of up to
32 objects and count both the distinct size classes and the runs of
consecutive objects in the same class. The difference tells us how
many more lock acquisitions we could avoid by sorting.

I've tried both batching and sharding in a few synthetic zram tests.
With a local change to pass ranges of slots to zram, batching helped
during munmap(). On refaults we still freed one object at a time.

Our sandbox team is keen to move quickly, so I expect to have some
initial numbers to share here soon. I'm also looking at ways to
shorten the class->lock critical sections and hope to have an RFC
of my own to share with you both.

If there are other cases you'd like me to cover, I'd be happy to
include them in the tests.

Thanks,
Lian

