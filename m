Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46FED606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wCTX1/E+
Received: by kanga.kvack.org (Postfix)
	id 6001A6B05CA; Tue, 15 Dec 2026 03:49:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D69E6B05CB; Tue, 15 Dec 2026 03:49:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 513C56B05CC; Tue, 15 Dec 2026 03:49:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 353076B05CA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:49:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5B8BE160418
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:49:30 +0000 (UTC)
X-FDA: 85545593700.13.58F0D39
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8955C140005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:49:28 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="wCTX1/E+";
	spf=pass (imf09.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324568;
	b=yZWjU3OklveKmOxA8YVFF5cV6bA/5ujW5seQw8XaiJVIO4WwjXkY5i9sicbE7NYUn/5any
	128PeXIjTMJRpxkUaTdKSZvLyucSoHwSQeuulFT7vnFdyrR35PhLCB16rzyhsq+/JbMl52
	WD3zbGHAKRi6p9AExfJqJKI1YroZTxU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gpVrU6n/YtrIzCqWWDpF1flBINVckhjk673Jq3LE5go=;
	b=zIctqnKqUTtj88QJj7/ZFTAGVbWjxNJYreISzSLBFwO21ImQI+QcDVdPTJhGCW17/rIH3U
	yvlE2gTtaPyixX2rRAvaCblWWY5a+XRLnP/0gXb4AaCefE0FzN+PNXpO6iwjYTj7ZPazQe
	/Nq6fKRiAGT6xpqsaEAfwWjo4ulA0E0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="wCTX1/E+";
	spf=pass (imf09.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gpVrU6n/YtrIzCqWWDpF1flBINVckhjk673Jq3LE5go=; b=wCTX1/E+Uc8VuHYv0DGJWOu+pD
	omPNNSuY2NJNjVcXeBi9ux0odIVnj6Rby1/W2sBE8K71CnWpTTeavtZzYCgbrdKi26jO37PXVl/4E
	EA3tQYSlMxGYZAbK62jkjaftte2fmvA1lskyL5rlV9t2BOIBpc+SBmWoA9pA1MonK1EH83ZEq7rwo
	ZM7qAZa9OHbw2huA5vqFOo1QTi5GRQav62bQ+n/RVh1sllSJ6q1XGY9hiql7j40IJ/D92Gth2PmK8
	M0RSbznOFBDxY0z/fVKy8yZ3t6ZuED4PDIG5Q4KDiZDGITHPVSeAS1xQR5hcJvue8rFbhrh5iClrE
	WKUv5Jaw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdODr-00000009wrO-0v52;
	Tue, 15 Dec 2026 08:49:23 +0000
Date: Tue, 15 Dec 2026 00:49:23 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Namjae Jeon <linkinjeon@kernel.org>,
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
	Jonathan Corbet <corbet@lwn.net>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, gfs2@lists.linux.dev,
	ntfs3@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
Subject: Re: [PATCH RFC v5 4/4] iomap: don't stop zeroing for a fatal signal
Message-ID: <ayD_E8TZEulKNhdt@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8955C140005
X-Stat-Signature: 6ntah4ya51sespcezgiu6ec1osdrtazi
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324568-652901
X-HE-Meta: U2FsdGVkX1/BITNBDDqe+Arj+jJfAztPDE60OdjRqpVPuLOfpdhsiTksZFIN6gqa+pI2TJOD1kJoGu0jFbjpBvG4TRT8nY3YgFkAUiYLTyL+bP5372CaoiyTj5nzZFq4cehqqTKIhsIZkD1C/Ac05OtBIvzMiy55yLoZsYNzjarZQpo8uEZ12YHAfA4YzBShKqaHBYEjlPB01UaE8m/1J/escRrYDkwg9AhJW6LuCZf76KBK+sHmAeQj04Zcuefv4hc4Nl8UO94NRil8DASY0MKau9ASW8Ky5Ud+HSiWaEzUNagtT+8hu+hhvOm74ZsKLYkwCOpbXm4kT3qfmmWnbicr/g4PEcNNXfGX5SAodd2Y2E7Z+GY86Qz5QYIhZ6Kw4G520qmF0268flKx1jX2EWqJIpKmg27GiHW7WVdZPnY6k8RT70SfbJaluqnQwFwHv24AzqDialgVtY4TQx6us5hCdZ3xMRlw6LjTwR5PvMVBDFolawKmM0QCCI87BMLoLsG6p3CzdoBu4qxRY3pd17FlSYeUr1KPHSCTGQbWzftSBG9BbxUPdZU5P99TpdlIZhP92DssMCFhQyFdr2Mxr5nR2sOY1Xrlzp1CP3W/1pYhE5Jok8nCtFOf7eBqZjz98BeczgcYQltQEc77hYDxLb7x+i3FZs6lwC+XLLmOnSUKbKFNFGzSTgMqEhDIr4mYJB7h2gw89VVB+I6LPg1erOiJ0UQ9NZnO8uYgRSDNPTBzbo4oxGGCJJgQZnBEVhAJKGHtxDC57GiWlXrPJlKQ2jw3jsW5jJv6Js/qHjrYmQzq9mRynbWzATEvIAKnQCeKwaYwh3c14XUby1pkaoR6sKMCOS7aMHV8n1FSkU7CTx5sA2qiRdp6/YfJVFBHIMrMiMKj3fZknZ2UtZ4cD8L+Qov353w9XlJTi2Zk3gfLcotAap13v+2iYP7R+QeA3paf28aFcM47/Rle70yk6bE
 Gz434cFw
 QTEhFro/ZdSKweoKk+NPq0B5Ptztcu10lYTH4vEcYilf3oKeHZTp6ZBwS0XvIj7DqnXKK9TWFYUAwAbxBwKO82ZkO4b19mYv6T3b6l7ZPcrJ1mvtv8FQ+pqcdXCWWpa8UcmUfKeXs7sH/UH5erW+3hvMCoP4YP47XYlNAZI8reSJnibi69W9yMo8Tp9EmrZ59TGSQDYiAi0Fn2ctBQv8zSlD/R4LpQHcGfPadxHzT9YzCkiTkKNsG533zC9wDR/nItK8H7oHef65lfYoCylycazIPc9ZqpN4O4qc13pLrUc0b/tKLHCLe9JzzZ3SaMkaORLAKU4ICyaKyHzUXXZmhOP2wwt8xFoyzVuFLq9f87Huf1ZStIVcE0WUf92GfmR5u5wIvj4B1hj5lH/8Jv1OXSPSR6pi8G2TH/dUkgst+TCu1PvyScs2xVYIGTLbBWvFBr7WNi2LlEVejlf+RzC5xow+AZfoKcYHV5rddlIWcIV6EVjzn2f97ZQJSww4D/eWC6iO6zbRJG14MSkIA6rqDhi6hOMChtLvC3amYqio9W1eA6DRBvrqsVa8M0bl3S2Axtex8gTTTqjtj+DtbIih6KOnkp9B/YygmGHSy1/rxYtiacCMlrjOPwZUEHvKShdWcWQWokvVqnyKTaP+Mw77SKxtcAviRwdifl4WzE7DRkapVTFYmIutUzsxDRFSMAGcKyDGLIfX8zHOukhXyk8EGbh0h9sAh1uCyFU3JPh3R1lJkPAUEkF5ZczhAp7rwhtCLpx3N+oe8uUADSHjSqoYbKoCA88hmgE8JNXyexW/jcNqbNEvb0AvMWc6i4AZI4PEpqh9fuuw2n3ZCbu0f94skk/pxi2Ob1lINgdydLls9o5M5BNS9Lo1RaBTbnqqZrokZYk475rvyvLdHc121ErIg4345o82S9J+vgHiEeI1t2ilQ7N0KDulrf2n3LA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

maybe in the subject line you could add a "unless requested" at the end.

Otherwise looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


