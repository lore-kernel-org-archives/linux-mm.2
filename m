Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFA7C606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uyb31lrN
Received: by kanga.kvack.org (Postfix)
	id DC2C76B05B4; Thu,  3 Dec 2026 04:22:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4C3D6B05B5; Thu,  3 Dec 2026 04:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C624C6B05B6; Thu,  3 Dec 2026 04:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AB5626B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:22:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 387341605CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:22:10 +0000 (UTC)
X-FDA: 85502130420.25.E118426
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf19.hostedemail.com (Postfix) with ESMTP id D11641A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:22:07 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Uyb31lrN;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=none (imf19.hostedemail.com: domain of BATV+fcbd9762cdb9baf8b465+8502+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+fcbd9762cdb9baf8b465+8502+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796289728;
	b=XzgghkRzyerN1eNxYN7UCLT52bTeM+8cEaR1+NbvF+CX6yA93soO/YCc6gbyxbpnVOdDt+
	vwr5hjOp//37/E57o8X5hFmEb3CrcCPXZxQfnT2mclgr98V0DB2+v9l1GBaJ8PU2uu3Fa9
	snZCtSVbJ4G/btXCQaRQkcJmBMCHao4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796289728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A6p0zkubaU42I+Gd5shcJw6MuWN7eH5+G8Xe09dOZYM=;
	b=segteYRsF3WK3tQtkDevUny9t4/i0iw2q40UDkJuyH19B+TjY/o7E4q9unDB7MJXDPqzYz
	WXw1sLi0DIXC94gFGoX7xoUrbWBq0VFUj/zcq9dFaFJEfLo3zOkC52L6TkslYFjfNPZj1S
	V9onoqidPO6In5rzGraPCLZLhbzNNfY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Uyb31lrN;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=none (imf19.hostedemail.com: domain of BATV+fcbd9762cdb9baf8b465+8502+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+fcbd9762cdb9baf8b465+8502+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=A6p0zkubaU42I+Gd5shcJw6MuWN7eH5+G8Xe09dOZYM=; b=Uyb31lrNVdTS2wJmluBaXu7U2F
	uHOhz0ypGDbaOfL5UdMhg03g8Fj5ej37sYFMm+bKpkHy3s3PujXUVCHLdi6fK8DDFLRIMUf/O7nu+
	BmmqF8fFsQ6DF700qBKZQ6q7sB8xmKFs3iDOxzcucOm3W1MinqwqNY7YWVA09Ee3siM5cl6mQrajh
	ArpQvv/v1Ploy8zOcd7aQYGUEXy2djxY7Vr3Hnb+7ZO3qBxmiacSiTEreH1TqZJtOsIEJkdK1EWyl
	PAECV2/1nq3mKwp2QUHsesZGm5fehCFIHSb4/93zuF74XvwHLBUx65TBvruqwXnrVaz9I8TF3vVUf
	SRYYRw3Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ30w-0000000DyF0-0VNy;
	Thu, 03 Dec 2026 09:22:06 +0000
Date: Thu, 3 Dec 2026 01:22:06 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Mike Snitzer <snitzer@hammerspace.com>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axE0vh_NJDG_pSM_@infradead.org>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axCkYqYo0E4DzscV@hammerspace.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: D11641A0012
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: y6ega9qry6s4xikhewb4suunhy1grk9q
X-Rspam-User:
X-HE-Tag: 1796289727-534381
X-HE-Meta: U2FsdGVkX1/jQlR7pNMkO14wMBz3M0IWhzXi2mMCyleBbsh4RTM9zjYB3Ot4zoMqvjYKm4PShuHz0lQ9RWWAs3HpoYVuQIi/oC/Oniv6N70429DbkRUzz0q+AGB78c90Lji7wl0w9BBntTG+TXSRC1JDMbmpPXszJHNgcFlSHDf68kdDa7EK9Uy9MpikRHbjx4si/rZSrU3lvkBx3QIJncNkVlwprlVbOu6kGDsolatjOlTi5nLnkki3JNOtcfsTCJ3X4ZAtYN+/H+3g49AbmXJSpns8/XBVc2GBhKmrbRnX6pU0G5V+qbn5Mc77717MCKIOxChHkBHB1GQJkXtuuU9KCvKrpsEem7SuR8TKtlcswUMBcKLgQu1oWi0z8wLdt1/zOEWzEntXq31KQVsHrFsX2S0iCUGRMQSPDGmtgEtJQnZ6M8CIE2pP90TY/TGyn16TeopdqGS9TBs7Epq3K/YlPzEIyYjzumMTDfUuSzAZiJUAZc2KlDtaFSLjr1eLnWNt32lSf78FeYsHErIBdR+BcjB54K+xKVuVzzbgEw6m/FRVtSbXmAaQMmUYHtzmTK0AUlzMbMW4gPb2TRAgm7sBI7hYxHYiS5wClIrh70ptAF401FlCNCNOI5AUheCYNwMtj1vDwr1q/Q86qxL8ezE8HLyXz3MNdAR1EaiYXH3a/f7MMRuNYNTTfIEThOxFhkfespzAlkH+4+sPE8UeGhK7tuVGchnbdyNzGEVtGIATcVasKPmTa+bD03zipR6/+L6UVLaOc2Hzuu/LZ3e+oRORZ77tnCW0uZ5iPWjB6ya9t6isETV/G8lf0rOGYnd97ToIRf0AYltZ1CQ+bJlP4OkUAGYOcAev5XWsDS3noM4y9qz20AOHQx220aAKT9BfcCmfreyXGzK+q25botDAT2QLxD1FIt1AorQ+24pfN0FN773f1AV3zoUXy151j/ENiiKltXeCM+HQBpWeuzc
 MyvWRf9D
 R0lJhDJOkmuDeQLIFmNxDds3WNUMKWSkvHmMd0Quq5Gk+WR3JuaGgyLBuxdDaB9IuedxUK+rcnoQheJ4yekhqoAOruMg7uN9ooLFC7ON5QG25JL9E61aJg85HFCOuM192AjcvMCmxeBZE9SVMfK4+QrQRTSud3Beqii2NGbqIw6SSo97hiE0n1z7gNPJT4wZnj6n0162T8i+WZf3mT5Ri9vZPhZ8TgtzUGbAeUCCkTKlZk3gbe3xwbZVK9iCW9vXIKAeRoHwrfh/H7N1K1gtcegvhgDBX49yadfelt0lln/s739xKUTLuMbhHcSAYQVE+3rDuRQVA51rnaUvjUX8L8h774I6OswuN2exiQbhn85xEgIBULfrt+f8fPEc0KEIwLPiuDF4N9NjcXMChOo4xnuwvx7lGN8IP1MxwLExFhtVgrsvyXyk6I6TAK0/WKrHTDKyA5xg/fJCoZz5cKA5ZO9OC4t9RvEopl5Xfai6rcqGkBOzBpvxwnRyTYu/HgthbgkuxDF0biVmFZvrcenXAegewH8srehh/H3V5ejD34USkRObUJ+kilbdqHXL5ohbXFpdXGxWkYYgyTTsfySm6pjA+pWeOVUTGYcdGgIuhNyEdBm8nARp1ZyuhhFVCgfCt7dEfWGRafpCiVsG2EO2MGxqhABY/3/O2vr/o3S3SKEY+nxYEOmFvMUYDRC+qsbnG+tCsRXo+5Ee/cEYDN34S1aVsimMS5ack+IxsMvvnS/jKAH4PP9RYhkPVuaNiHfrMlpB2TmYqmq70vOFeOEyZeiY6vg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

even when you drop me from the recipients list, all my points about
forcing this benchmarketing code onto the kernel still stand.


