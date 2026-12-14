Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 770E1606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xp/YUDMX
Received: by kanga.kvack.org (Postfix)
	id 8C7D06B05BA; Mon, 14 Dec 2026 02:40:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89F1E6B05BB; Mon, 14 Dec 2026 02:40:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DC4A6B05BC; Mon, 14 Dec 2026 02:40:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F3A466B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:40:04 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 81EAC40274
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:40:04 +0000 (UTC)
X-FDA: 85541789928.28.B6DE401
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf16.hostedemail.com (Postfix) with ESMTP id A914518000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:40:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="xp/YUDMX";
	spf=pass (imf16.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797234002;
	b=pG9ZEunQ8KXGl2cquVd843IU6Rg6VR4IZEOlE6O6ueOb01FFhXkBCMgaxGl3w5hboEF9mJ
	Kje5sZWs+YT2laG8tFOUWntmWyHx4p/p+qEadLay5DRdISP8SQiBi2EGRBEccGFJY8l/HB
	s0fLGUbjhnwOIjiptUtvLCYD4Fb/p3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797234002;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MqIhkBIUZlfrHe4v7XdrxU0pOrS3oIEs68W+PrjNlZc=;
	b=D9xnUlnyLDILSG0JRBbWxdsba1yD+hEPMPJ5o7DzatO4r6e0pJcrgLjNrdoCPXsAHnc4PE
	5ZVcDLkdFBKh/tM7eAx3xB5KuOhxaqaB2mblEOlFwVnbEUo2Oca6n5FmydeFXZ2SDrla+H
	vgnFR5wLLYqGJXX7XYiLXQ31c2Cswf0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="xp/YUDMX";
	spf=pass (imf16.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MqIhkBIUZlfrHe4v7XdrxU0pOrS3oIEs68W+PrjNlZc=; b=xp/YUDMX+yMznt+CkRfRvlpBjQ
	2bIztKTWIE87bPMfWp/iaGNb+AJceK9b+GHI0npiZjpf1iGESzJrEdFj+AVdMlTkapyfrFJ3qWF+T
	Hssr5IAFtveKhQXuGBALgP8opIVK0xG6bwLwS7WbDDPo6rTYz/xx9CCgRC5cdVC2FuN+RVyl95aNO
	8kN1JDBNCdFSAhkvRUV8iakM7YwNIiOBuHbzwOBVpqkO7zQpssPmA5J3VBWz8QH8hLj744HRSap22
	pFveAsd4MixwuzN2thw7JUdLFsUhk4G43wuMJ8nIutwXWCj9oRnCb5aLhx3+oVwTkzxe3XW0nEWQy
	+CXfJPhg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0f8-00000006Whq-3Z4f;
	Mon, 14 Dec 2026 07:39:58 +0000
Date: Sun, 13 Dec 2026 23:39:58 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Christopher Lusk <clusk@northecho.dev>
Cc: sashiko-reviews@lists.linux.dev, Christian Brauner <brauner@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>, Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	ntfs3@lists.linux.dev
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Message-ID: <ax-dTsRJog1QOGzu@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
 <sashiko-outbox-266837@kernel.org>
 <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A914518000F
X-Stat-Signature: 3qtfs3dcfwmref6brdkc8os83dn3sq8d
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797234002-695046
X-HE-Meta: U2FsdGVkX19Q5qgu41KtT7YB4l0GZKCLsJ5+OjgfIcY8Gs7DZ+DITxCMa5rJ7QgubO5kv4q14yMOrTuNMwLA4NPoErha9Er2TqqnGk0lyP6Vkotd691a/vYy9SwIbVuJdpVzTbDHeKZzovURRfhha1G/bhG5wOwcBX4WnsQJ0J2FNByfHHW/wlkeEZHuFwZenFdfrRdG4IBGmigFGZ6dkpdV1u3gCMnV5jY8/HvU39wUw9hwFjoaOZZcJ5F+fV20a7b5ThyXuYB0qc+mO5li1b2GeQNlxbovNSR+8l5h+e6ThIZqftTHf7N/My1s8dAg6GDcrrmlgYoAKqMoDaillhNJ+oXaMI42cYSN9AyHbzSVpg7PPmV1/Pgqy0Kc64mNLrqGBwzUNmxP5+E0P1SrJsL1YQTL/xETAOk5rBhZs6AmfPwRth77Wq0g31kghmdei4ESiLb4vtu1rNZ6n0zvxzvdOokv2U1mCCUThmhzELmfbQwvYn4Xo/3U1O23efl7zB/Q5MPov4Es8KVielK0IRn6ZiQ0unw3b9RrArrdyimAr5XGyQOedXXLw9I4MW6h9ImPnzW9IdTQpKm2dHCNqzAz7klvhKQEU13ewE0jIGoAQj6X/xl9KWf1yJjV2JD55Q1i/nRDC3dHZLBbPmsYFQF5nmZphFKFvTYuhnuuPiAv4YqabZdEwh638Bh8+DhG1RC5lofvQgGS6T2mwzQpHkPSQuz769ZfgsaCbU9zblE+UFE2c30msGOSFSQhItwrQS6/I9dv9zg2pYTG49j4d1a+HLC4IAtYReVSdMN2PVRBRbF+FVUw/lN4n6shOgN9qy1znA+wV1epjjmHX62EBRmKVFn2Dk15YS+mqa0kK4rJsLMQwUoszcw6dUsV80lKzqqKxoAWwxCt2YWkzoMb6kEP5KXE4GDrAS1e7CnAdQKy94fxqUYfGNjVaiutoeVMvyuvSRh1OB5VBsiCltz
 LegGkxso
 Nsk5g1iQA98CtnKkdezZaYhMFksb929E09nnHpwhcVUN3ecNE7iV4Aldfc8ctATeBy3kz+L3jIpf4CIMPYZJI6ogJmicUgQzjpORpPgxG2IuX49LPsW3vrXUc1LU6wQYWKtnZ4N9Dsf1awiSoIOLxXzySZLL+39XjHDzNSuaNNkvq2c6Qb+6uuxODSX/vp06RV76lRSCBt8Nn6dnUZMalUopwCvNL6l7Hc0z6/ICDLp/0SPVTnLdKderb2gjJNIzR1A7Bz0biAtI4xYThFL0f6J80KEEl6vszymwDiatVtijI6hHosOdRwaR2tJIyIfQQ7JUJQUDoQgVZw0RqgAMa6tTKLCKzIryb3kZ6VmYEIlPrWJ4YJXeF418UDui//WZQ1Az75D0JgwuZAMaapjbc+yIGeCTJmrNZj4PtGx5K/2YEhND0bVzak0KsGE0u9OMEPPnnZknJV2TR8BoS0jJY5qXlTnML6TxC9x+SpyOmYvNHdkbP6Q/OasWu65iqyXMmltUxl3aqruOa4GViXe7on9K+shSiIGZJpuDKaEbUYMVmP9VHbIuJn4bevc9enWOCGiGYWdJ0viAT6wc9gFW866u9bHFJ7F2/qTZKGgtssopajKjYVU047uP+iCGH2lIMyvsBbfjFyOP8CB3ispfRMQ0i2kXl8JP9pErrQdkezfCeohOmRRJqG/Ji4QYXBlmjd2xWawVH0bGvQYxPUyKcVjZD33XSQNRyNHgSxSbwg6WVuA41HUYbXkv4L0DsN8lfiRpby2E8PK6SNK3LKGWuncGoLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:25:17AM -0500, Christopher Lusk wrote:
> Carlos, Christoph: do you want that zeroing to stay killable?

I'd rather not have it killable at least for now.


