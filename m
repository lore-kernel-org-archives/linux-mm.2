Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 600C8606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GMVFLKGW
Received: by kanga.kvack.org (Postfix)
	id 27A9B6B05C8; Tue, 15 Dec 2026 03:48:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 252E96B05C9; Tue, 15 Dec 2026 03:48:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 168126B05CA; Tue, 15 Dec 2026 03:48:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EBF196B05C8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:48:38 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7926B160E5A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:48:38 +0000 (UTC)
X-FDA: 85545591516.23.89284DB
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9B26A40011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:48:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=GMVFLKGW;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf11.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324516;
	b=2b8ix0X5nQLrIChmnrXCRJfPfFlE12G3ITp5ELmEnDBRnsDii5GtSEXVIQZydBUaDraldZ
	BQ+2iiPcYy+KI9YE01r5DZ9Rv658URlEejv5rrUU33W76zAbeANzOuqbFvaCFO7QFxs/gc
	YgIeWG3d2ubVRHi3JqaZCDcOxgmPaXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=M5uS2bxOOP7ZP/KkpGNvjLhPpHvPtJ5LIUa/Rr6XT74QzmjvO6JWjEtZN4athl8leu2beZ
	7I2M6M8BkR1II8rkqkoXaAG0lATzxHGRauvQw0dti2Jg+4vrv1GFag9nYV0Dl55Xh5Ioj1
	jST31VpjUZIyMnMrY1ui4sIM2+8pU5E=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=GMVFLKGW;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf11.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=GMVFLKGWI6ozkGY2GVgExgWWq7
	Y69MpFuhi2MTS8JvIzPZk93zbrj7SJKL3/oLH78Ll+pDHa5JN1AyDWtaVYwkOc3DJs2r/RQUpNMSo
	+fFLNksw6LszY9caNVugKopQk4ECRqcOiufNUGM7haGYQStxD8IQndxbgwk1h0/phvMQNBz+WE/ua
	fOdXXozHngQzzG6AXQT6KViwY6KmrXmJ1tuPD6+hjnfCeS6NPQXQiFOKF54YvzKQmob6MEC8dcGHT
	sWDeBds1dHhfEBIEID2MlqwN3r9Kn1fjEpFC4pHkcB/5tC4bQL8sWZUdKyzKUjJKMRnUJ4H5Buou9
	MgMEZrrQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOD1-00000009wji-1Fav;
	Tue, 15 Dec 2026 08:48:31 +0000
Date: Tue, 15 Dec 2026 00:48:31 -0800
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
Subject: Re: [PATCH RFC v5 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing
 from the initialized size
Message-ID: <ayD-38p2XA8bmFCM@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Queue-Id: 9B26A40011
X-Stat-Signature: 8k3muu8xdx9bq9c649ph7yjg5yb97wq1
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797324516-735458
X-HE-Meta: U2FsdGVkX1/vsUSYyZ8dziePA4w9joKElUJFt8JbV5vjEpj1KZtqF5/WK/rCYYbbyvR/CyYq4uu2LSqaIGmC68XLyavCIdxsUukIF9bbHR1yOCX8W0lXh3pm1j3Va6EFb1bG/fWgEzM6GqDbQgm2MqOWtR6JkLnneMv2cfb4G9I+lUP+kf9KUf/wgP8s6of52gtGBapMtxqPBzRyxFv+ghwvY9tlWPQfVApGRZUcyg7OUiAQVErmfFHPeVSppy9NA46ANrMEPR0u5XjGdawsZ8HcAaG9JZtFS8vcy2R6khs/GXkpPKbC3MelX/A7F1YfLUqW+f9u/WbBr3pM4UDFvHCMppsKP1pm2F24hSSrz+9iYSZFkw7ZZUpSQeX+gahNHbjfeU09jEQbOywosvUE7LHNIXOnaJCwJU80iVwvBZdelZYwpsOiC6VVt3o7KZXLWdc6OM8Co7ThnRZL8/MAIJOIU3cx5DS6oDTdIJmgodQtDiYyMMQNQfKT2XqwKiPzKqYl94iQWya6/LFqCIMkV20iq866sRiBe5vTHKQxWFDMfGgmpbFgF7JTZq2SnND1m81IIwQGHoSci7JVb0+D8z6NGY6YF93EkuYM3UZU7WUDOIoLgABn7bZECw117jX5D3xex/zY327wGRcPaPDpY9GLdgfYFm5oZ6TsQMLZxJ8xXN0RU+NEEhcaCZ/ly3ayKA2uXmjE6nERb3U0nUl/fyV/QFG04mikPVo9FSmunpDHW+oKeUEceCPLic5WaXNN7nNYpW7tGocDyZqKNw6LkDNfCXuWaonPqhfZqfDMJ4dHOEIcjhA+qxbrd665cW1W8Fq96qpbexQYrUh6Se2oWjvdViZZ0inbYRIS7krIUNIdwIoDy2cOO/orhnTmA+QPLTXvyhFylZhTJcwoJTaLtmO76b/WNhjMfoYrJj7QSmRFQtjqam8cDrerMm6+GX4q8y8bBPjjcSRZgAn4HV+
 oJ/ND0NS
 W3FDdEGv5nHRVRYDzR4K6N7WhAyHK2bUmAQ2PksVmnM7iRiRguJ4tl8wHCIXvxQBSHXIbukg8jfxAtUqS+v9pjX99eJSR9SbXUv9vKSeh6nH/4TT867F6nkTbhV3LOqdNlxNZ44wUJ5xmcsNpV5CVGEk/Th9d8HXUgSIXtuwuN814NJShDPojM3ozjKfvJNT20xATl9lFS63TsJFJ+HDbw8e5WCdVBph3uXktNNZtV/vtaXiC4jbFeLvoFFOLI3JnnusalmMT8G1ZhyQT8op6DSTCN4rgPkW8v9BR2xKDNyxC56CTxgFnKKl2+QiCmShgnpTBDpqORzx2awRRn+gDlVp50r3SESeu2zkngNW0qnLiPjOEWaVSA2ODJp9ksTgAYtnqSOXqFQHuEJA9uEJl2ltUdorCPk9ndCRWIHsSyPHBm7incrNDiJYD5pyt2AK403ywpzWyfDY/PVMyMEN6UQM9t/eYRSmLN1+9up8gtRqm3NzkmnUq2h6/DtS/LJHpF5Z2FYKO0SL1KKPtBZfKx7CRtkJrnI6omVW1YJv1RP1bdPby+s2LIYwgR9qXqwYyA28ucZ3QzVRU6lCk+fgvqa7pb2xvcW3bkBQ8jh10El3n9tyzqxqBPVlAMo44jGIKOpnXDMePTxLR8u3JggRxkDhu7Qo9RCKKdzPczAQNF3+SN42M3O7JtVWYfyGFUdQyvNKOLE+d21hpfAdQNU8WEjA/E0ozfFdHbCHsEnp49a5hUQeu/5bi+IneIQzl6eBlV2Rk+Jio32asljME5R5xbSk5L7XfdjveoBV3V/I9Rr+E8GkVmJmkC6kd/bqMeSkf2V62LY9tZLB32CIktReXvwEXq0976WJ/E0M/IGcBrRyDaJXWjNdOQ0B22lia8Q3ULHfEh3HJtRGgA4o1ZzG+3eMvllvptjJtThh5aOTAWkw83Taln/lavsL6FLL2fJ8dhs3czSprwzu+BKVipDkSmlnErOPx
 b5yLAsUh
 MuGKT6HPWcMc6Nfvk05NTpYDuJbc0xVeltJGRuC3GcWSwEjx5eTshFAQyR3K+5qbsxfmmInqJ8vaDLoIz8Fd2jgLQ7ozLZEgFWGWNa1F1jA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


