Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B901606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:09:31 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9C6976B05B9; Tue, 15 Dec 2026 03:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99F9A6B05BA; Tue, 15 Dec 2026 03:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DC866B05BB; Tue, 15 Dec 2026 03:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 67A946B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:09:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E886A120647
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:09:29 +0000 (UTC)
X-FDA: 85545492858.21.6DD1DD2
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4B500120006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:09:28 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322168;
	b=t7tOF9Hi6rGe1tYs5zPMjJBmqrGUmbs/76TT8wqsrI5FCsTjosTgos2/RVUGwDAM+VEGWD
	CC7CQ9ZFp4+Cfn4dhj9RgWbBTbpprKwB5mtcifiFxQiPkDnqbsEHuZTO85Qtruh2tblmxP
	Wx9e9RFgJreoWy6dtcz5FNa8hjo7d/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=YiWxzZfzBPm65WWmYtv3fkzR6BvlKtIuS0mz5bFGrRuEialevjpQbaguWusF3celMapckW
	XJRHE/TUBo8P1teIBeDSh091pq4kOkkOKSKRrsjAO0poXhrPCBbd5f/zTKdP9ofEO36YFS
	WOaoxpYW4O6XzVL856dSvWHmOVFsFnM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7626668D13; Tue, 15 Dec 2026 09:09:25 +0100 (CET)
Date: Tue, 15 Dec 2026 09:09:25 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
Message-ID: <20261215080925.GC27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Stat-Signature: ipxrctrzyn8skftfpusq6dycatzrupd9
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4B500120006
X-HE-Tag: 1797322168-9045
X-HE-Meta: U2FsdGVkX19N3qUKqOGq7bHp7TPdulzMecVaxZP1g0ctQrswGNY84/bsK9+UedtmX8MIVoD9HXWDhGrR5j+K5bb2JLcu+wJQTLOzDxhJHRklRm1DZuvJho4dbb73DOLiBpYq6vhyEc73kvzwgqtyvLu8zyy0DuIHDaPc/9HIz6WWl3vxvcBfH2yzpArGYI249m/hDWqdwhIcImgmfvkm1xSVcKK60BcXjeqmrcojD+6X2qFy5FSgCguD+Yr1gQXGPBMJkyvCyH80K94KiH/xg0bARnun3DMXAJqqP8v/BrlbTsMthmxeSZBNjU2SMwHNUYy/XRBykOFsIimz/etGN5Y3uGAQ/azBLs4AERJNyXrkSjKxBGz9N5NC6w9TlL8oh+JwCtbVz/XxpvWuLyIw9Ur2yJV8XM0dqJy3vztDpZHP917sAR80VmSHQ/rAi+w0HFOvyHQT4ECUyomq+9itY4tUdD8t0QDqjP/WDoKKRvKEkMsDy6uRULJKG5FY0psaKTY8Fo7RdMQoKSXvBMmX5TXssQi5mpp4gZhPfSKzJih3GN3Z23bnTJt5+BTOzhN0mCI2NC1/Dc7u/aDH5CoOiLVTvX286iEQ8Y3MUYEhsFHZYmv30OcVIEGV8MOOfYvtcR8k0oXhTs+WAV5h3mCYexMDgBFRnmuwW7/Moyezd5g+PmfJq5hyp7EG68BaXTEDKfTf8a/37lidI2NgaIMrtSmwtRJ9QPGD+jPMrh3TCbhoxSaQYcv7U8Y4q+kWK6ptfW6eksPzvnjI5eRD//aYGclDB9rJ9CosMIhbAhvgMO9lRvPnk3z8ibJocDqX5pollqF9aqrwwno+aAr/UmFDquP9kPnJX1jQ0PHQ74Uea2xwlvLqhSdPg7xqGLlo4Qi95U2ow37k7PY+op5wGItuFSK6rTWsBwmna5UmpRPfk8TXbOWHzy+vu5HIuoZQ1giZf1nzWp1qbr+E6rxTYMD
 vKrqQaXW
 PGijwh+MdN9YwedhAgIssu3kDX91+mp9Pt/RmJ8UiI7LfXD3UVgrsJ9kbRIZN3JLLkxXbrfH1iSmSu6Cb25oJQYj1TNztpLmk7Xbc/9yliLX79732rlISi5cv7QELZkbeCdXeapP9qV7fHcn8l5CAQS9MonjG0F/IPRDtQdbIVNtTw5tlB5FaPW5Dz3UZXqG1iex8cE24oll7aQ2Oqq3q/OYDLOATuwCp7en2u39g/w3rKPONU5+S170/MDSEFX59sOYMGU6TNVubHQib9OC6el08o7CespT/2J42InLlVFUMNOLdettSRgAlZcG0dNszO+vbQ+FZeLOWigNU9EHKFAX9LSkw7+weWMMxMlL9/iSrXiyYWBup7uxg86r8pBNc2UleJY1zSqIMdwH9Qg2guCifvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


